#!/usr/bin/env python3
"""Kiểm thử hành vi trang công khai bằng Playwright (không cần mạng ngoài).
Chạy: python3 tests/e2e_site.py   (ở thư mục gốc repo)  — yêu cầu: pip install playwright && playwright install chromium"""
import subprocess, sys, time, re
from playwright.sync_api import sync_playwright

PORT = 8731
BASE = f"http://localhost:{PORT}"
results = []
def check(name, cond, extra=""):
    results.append((name, bool(cond), extra)); print(("PASS " if cond else "FAIL ") + name + (f"  [{extra}]" if extra and not cond else ""))

srv = subprocess.Popen([sys.executable, "-m", "http.server", str(PORT)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
time.sleep(1)
try:
  with sync_playwright() as p:
    br = p.chromium.launch()
    def page(vw=1280, vh=900):
        ctx = br.new_context(viewport={"width": vw, "height": vh}); pg = ctx.new_page()
        pg.errors = []; pg.dialogs = []
        pg.on("pageerror", lambda e: pg.errors.append(str(e)))
        pg.on("dialog", lambda d: (pg.dialogs.append(d.message), d.dismiss()))
        # Google Fonts không truy cập được trong môi trường kiểm thử: chặn để không gây nhiễu
        pg.route(re.compile(r"https://fonts\.(googleapis|gstatic)\.com/.*"), lambda r: r.abort())
        return pg

    # 1. Menu: trang hiện tại được đánh dấu
    for url, label in (("/lich-cong-giao.html", "Lịch Công Giáo"), ("/tin-tuc.html", "Tin Tức"), ("/", "Trang Chủ"), ("/thu-vien.html", "Thư Viện")):
        pg = page(); pg.goto(BASE + url); pg.wait_for_selector("#main-nav a")
        active = pg.locator("#main-nav a.active")
        check(f"nav active đúng ở {url}", active.count() == 1 and active.first.inner_text().strip().lower() == label.lower(), active.all_inner_texts())
        check(f"aria-current ở {url}", active.count() == 1 and active.first.get_attribute("aria-current") == "page")

    # 2. Menu mobile
    pg = page(390, 800); pg.goto(BASE + "/"); pg.wait_for_selector("#mobile-btn")
    btn = pg.locator("#mobile-btn")
    check("nút menu là <button>", btn.evaluate("e=>e.tagName") == "BUTTON")
    check("menu đóng lúc đầu", not pg.locator("#main-nav ul").is_visible())
    btn.click(); check("menu mở sau khi bấm", pg.locator("#main-nav ul").is_visible() and btn.get_attribute("aria-expanded") == "true")
    pg.keyboard.press("Escape"); check("Esc đóng menu", not pg.locator("#main-nav ul").is_visible() and btn.get_attribute("aria-expanded") == "false")
    btn.focus(); pg.keyboard.press("Enter"); check("bàn phím (Enter) mở được menu", pg.locator("#main-nav ul").is_visible())

    # 3. Canonical
    pg = page(); pg.goto(BASE + "/index.html?utm=x#a"); pg.wait_for_selector("#main-nav a")
    check("trang chủ có đúng 1 canonical", pg.locator('link[rel=canonical]').count() == 1)
    pg = page(); pg.goto(BASE + "/chien-binh-2026.html?fbclid=abc#top"); pg.wait_for_selector("#main-nav a")
    hrefs = pg.eval_on_selector_all('link[rel=canonical]', "els=>els.map(e=>e.href)")
    check("bài viết: 1 canonical, không có ?query/#hash", len(hrefs) == 1 and "?" not in hrefs[0] and "#" not in hrefs[0], hrefs)

    # 4. Gallery + modal (bài viết)
    pg = page(); pg.goto(BASE + "/chien-binh-2026.html"); pg.wait_for_selector(".post-gallery img")
    n = pg.locator(".post-gallery img").count(); check("gallery bài viết dựng đủ 6 ảnh (319-324)", n == 6, n)
    src = pg.locator(".post-gallery img").first.get_attribute("src"); check("gallery dùng thumbnail", "/thu_vien/thumb/" in src, src)
    pg.locator(".post-gallery img").first.click()
    check("click ảnh mở modal", pg.locator("#image-modal").is_visible())
    check("modal dùng ảnh gốc", "/thu_vien/319.jpg" in pg.locator("#modal-img").get_attribute("src"))
    pg.keyboard.press("Escape"); check("Esc đóng modal", not pg.locator("#image-modal").is_visible())
    pg.locator(".post-gallery img").nth(1).focus(); pg.keyboard.press("Enter"); check("Enter trên ảnh mở modal (bàn phím)", pg.locator("#image-modal").is_visible())

    # 5. Thư viện: modal dùng chung, nút 'Xem thêm'
    pg = page(); pg.goto(BASE + "/thu-vien.html"); pg.wait_for_selector(".gallery-card")
    check("thư viện hiển thị 36 ảnh đầu", pg.locator(".gallery-card").count() == 36)
    pg.locator("#load-more-btn").click(); check("Xem thêm: lên 72 ảnh", pg.locator(".gallery-card").count() == 72)
    pg.locator(".gallery-card").first.click(); check("thư viện: click mở modal", pg.locator("#image-modal").is_visible())
    pg.keyboard.press("Escape"); check("thư viện: Esc đóng modal", not pg.locator("#image-modal").is_visible())
    check("thư viện: không lỗi JS", not pg.errors, pg.errors)

    # 6. Lọc + tìm kiếm tin tức
    pg = page(); pg.goto(BASE + "/tin-tuc.html"); pg.wait_for_selector(".card")
    total = pg.locator(".card").count(); check("tin-tuc có 88 bài", total == 88, total)
    pg.locator('.filter-btn[data-filter="xu-doan"]').click()
    vis = pg.locator(".card:visible").count(); check("lọc 'Xứ Đoàn' thu hẹp kết quả", 0 < vis < total, vis)
    check("nút lọc đang chọn có aria-pressed", pg.locator('.filter-btn[data-filter="xu-doan"]').get_attribute("aria-pressed") == "true")
    pg.locator('.filter-btn[data-filter="all"]').click()
    check("'Tất cả': hiện 12 bài đầu + nút 'Xem thêm' (phân trang)", pg.locator(".card:visible").count() == 12 and pg.locator("#news-more").is_visible())
    check("hiện bộ đếm 'Đang hiển thị 12 / 88 bài'", "12 / 88" in pg.inner_text(".load-more-count"), pg.inner_text(".load-more-count"))
    pg.click("#news-more"); check("'Xem thêm' mở thêm 12 bài (24)", pg.locator(".card:visible").count() == 24)
    check("lọc 'Xứ Đoàn' hiện đủ kết quả và ẩn nút 'Xem thêm'", (pg.locator('.filter-btn[data-filter="xu-doan"]').click() or True) and pg.locator(".card:visible").count() == 10 and not pg.locator("#news-more").is_visible())
    pg.locator('.filter-btn[data-filter="all"]').click()
    pg.fill("#search-input", "trai he")  # không dấu
    check("tìm 'trai he' (không dấu) có kết quả", 0 < pg.locator(".card:visible").count() < total)
    check("có gợi ý tìm kiếm", pg.locator("#search-suggestions a").count() > 0)
    pg.fill("#search-input", "zzzzkhongco"); check("tìm không ra → 0 thẻ", pg.locator(".card:visible").count() == 0)

    # 7. XSS: bài có tiêu đề độc hại không được thực thi / không tạo phần tử lạ
    evil = '''<article class="card"><a href="javascript:alert(1)"><img src="x" onerror="alert('xss-img')"></a><div class="card-body"><span class="tag">"><script>alert('xss-tag')</script></span><h3 class="card-title"><a href="javascript:alert(2)"><img src=x onerror=alert('xss-title')>Tiêu đề</a></h3><p class="card-desc"><img src=x onerror=alert('xss-desc')></p><p class="card-date">1/1/2026</p></div></article>'''
    html = open("tin-tuc.html", encoding="utf-8").read()
    html = re.sub(r'(<div class="news-grid">)', r"\1" + evil.replace("\\", "\\\\"), html, count=1)
    import json as _json
    evil_json = {"posts": [{"slug": "x", "url": "javascript:alert(1)", "title": "<img src=x onerror=alert('xss-title')>Tiêu đề", "excerpt": "<script>alert('xss-desc')</script>",
                            "category": "\"><script>alert('xss-tag')</script>", "date": "1/1/2026", "cover": "javascript:alert(2)", "cover_alt": "\" onerror=\"alert('xss-alt')"}]}
    pg = page()
    pg.route("**/data/posts.json", lambda r: r.fulfill(status=200, content_type="application/json", body=_json.dumps(evil_json)))
    pg.goto(BASE + "/"); pg.wait_for_selector("#dynamic-news-container .hero-card"); pg.wait_for_timeout(500)
    check("XSS (trang chủ): không có alert", not pg.dialogs, pg.dialogs)
    check("XSS (trang chủ): không chèn <script>/<img onerror> từ dữ liệu", pg.locator("#dynamic-news-container script").count() == 0 and pg.locator("#dynamic-news-container [onerror]").count() == 0)
    hrefs = pg.eval_on_selector_all("#dynamic-news-container a", "els=>els.map(e=>e.getAttribute('href'))")
    check("XSS: không còn href javascript:", not any((h or "").lower().startswith("javascript:") for h in hrefs), hrefs)
    # Kịch bản CMS: dữ liệu độc hại được lưu như VĂN BẢN rồi hiển thị trong danh sách tin
    pg = page(); pg.goto(BASE + "/tin-tuc.html"); pg.wait_for_selector(".card")
    pg.evaluate("""() => {
      const card = document.createElement('article'); card.className = 'card';
      const a = document.createElement('a'); a.href = 'javascript:alert("xss-href")';
      const h = document.createElement('h3'); h.className = 'card-title';
      h.append(a); a.textContent = '<img src=x onerror=alert("xss-title")>Tiêu đề độc hại';
      const t = document.createElement('span'); t.className = 'tag'; t.textContent = '"><script>alert("xss-tag")</script>';
      card.append(t, h); document.querySelector('.news-grid').prepend(card);
    }""")
    pg.fill("#search-input", "Tiêu đề độc hại"); pg.wait_for_selector("#search-suggestions a"); pg.wait_for_timeout(300)
    check("XSS (gợi ý tìm kiếm): không có alert", not pg.dialogs, pg.dialogs)
    check("XSS (gợi ý): không có phần tử lạ", pg.locator("#search-suggestions [onerror], #search-suggestions script, #search-suggestions img").count() == 0)
    check("XSS (gợi ý): hiển thị tiêu đề như văn bản", "<img" in pg.locator("#search-suggestions").inner_text())
    sug = pg.locator("#search-suggestions a").first.get_attribute("href")
    check("XSS (gợi ý): href javascript: bị vô hiệu", not (sug or "").lower().startswith("javascript:"), sug)

    # 8. Trạng thái tải tin trang chủ: lỗi / rỗng / bình thường
    pg = page(); pg.route("**/tin-tuc.html", lambda r: r.fulfill(status=500, body="err")); pg.route("**/data/posts.json", lambda r: r.fulfill(status=500, body="err"))
    pg.goto(BASE + "/"); pg.wait_for_selector(".news-status"); pg.wait_for_timeout(300)
    check("lỗi tải tin → thông báo thân thiện + link", "Không tải được" in pg.locator("#dynamic-news-container").inner_text() and pg.locator("#dynamic-news-container a[href='tin-tuc.html']").count() == 1)
    pg = page(); pg.route("**/data/posts.json", lambda r: r.fulfill(status=200, content_type="application/json", body='{"posts":[]}'))
    pg.goto(BASE + "/"); pg.wait_for_function("document.querySelector('#dynamic-news-container').innerText.includes('Chưa có')")
    check("chưa có bài → thông báo rỗng", "Chưa có tin tức" in pg.locator("#dynamic-news-container").inner_text())
    pg = page(); pg.route("**/data/posts.json", lambda r: r.fulfill(status=404, body="no")); pg.goto(BASE + "/"); pg.wait_for_selector("#dynamic-news-container .hero-card")
    check("thiếu posts.json → tự dùng tin-tuc.html dự phòng", pg.locator("#dynamic-news-container article.card").count() == 3)
    pg = page(); pg.goto(BASE + "/"); pg.wait_for_selector("#dynamic-news-container .hero-card")
    check("trang chủ: 1 Tin Hot + 3 thẻ gần đây", pg.locator(".hero-card").count() == 1 and pg.locator("#dynamic-news-container article.card").count() == 3)

    # 9. Không lỗi JS ở các trang chính
    for url in ("/", "/tin-tuc.html", "/lich-cong-giao.html", "/to-chuc.html", "/dong-gop.html", "/thu-quy.html", "/chien-binh-2026.html"):
        pg = page(); pg.goto(BASE + url); pg.wait_for_selector("#main-nav a"); pg.wait_for_timeout(300)
        check(f"không lỗi JS: {url}", not pg.errors, pg.errors)

    # 10. Trang 404 (GitHub Pages phát cho mọi URL sai, kể cả lồng nhau) và SEO tĩnh
    pg = page(); pg.goto(BASE + "/404.html"); pg.wait_for_selector("#main-nav a"); pg.wait_for_selector(".footer-wrapper")
    check("404: header + footer nạp được", pg.locator("#main-nav a").count() >= 5 and pg.locator(".footer-wrapper").count() == 1)
    check("404: noindex", pg.locator('meta[name=robots]').get_attribute("content").startswith("noindex"))
    check("404: không lỗi JS", not pg.errors, pg.errors)
    pg = page(); pg.goto(BASE + "/chien-binh-2026.html"); pg.wait_for_selector("#main-nav a")
    check("bài viết: canonical tĩnh trỏ đúng URL", pg.locator('link[rel=canonical]').get_attribute("href") == "https://gxhoagiang.github.io/chien-binh-2026.html")
    check("bài viết: có og:image tuyệt đối", pg.locator('meta[property="og:image"]').get_attribute("content").startswith("https://gxhoagiang.github.io/img/"))
    check("bài viết: JSON-LD NewsArticle hợp lệ", '"NewsArticle"' in pg.locator('script[type="application/ld+json"]').inner_text())

    # 11. Trải nghiệm điện thoại
    ctx = br.new_context(viewport={"width": 390, "height": 844}, is_mobile=True, has_touch=True); pg = ctx.new_page(); pg.errors = []
    pg.on("pageerror", lambda e: pg.errors.append(str(e)))
    pg.goto(BASE + "/"); pg.wait_for_selector(".tabbar"); pg.wait_for_selector("#dynamic-news-container .hero-card")
    check("điện thoại: có thanh tab dưới với 5 mục", pg.locator(".tabbar a").count() == 5 and pg.locator(".tabbar").is_visible())
    check("thanh tab đánh dấu trang hiện tại (Trang chủ)", pg.locator('.tabbar a[aria-current="page"] span').inner_text() == "Trang chủ")
    boxes = [pg.locator(f".tabbar a >> nth={i}").bounding_box() for i in range(5)]
    check("mục tab đủ lớn cho ngón tay (≥ 44px)", all(b["height"] >= 44 and b["width"] >= 44 for b in boxes), boxes[0])
    check("trang chủ có đúng 1 thẻ h1 và 4 lối tắt", pg.locator("h1").count() == 1 and pg.locator(".quick-link").count() == 4)
    qb = [pg.locator(f".quick-link >> nth={i}").bounding_box() for i in range(4)]
    check("lối tắt đủ lớn để bấm (cao ≥ 56px)", all(b["height"] >= 56 for b in qb), qb[0])
    check("không cuộn ngang ở 390px", pg.evaluate("document.documentElement.scrollWidth <= window.innerWidth"))
    pg.keyboard.press("Tab"); check("phím Tab đầu tiên rơi vào 'Bỏ qua đến nội dung'", "skip-link" in (pg.evaluate("document.activeElement.className") or ""))
    pg.goto(BASE + "/tin-tuc.html"); pg.wait_for_selector(".card")
    row = pg.evaluate("(() => { const r=[...document.querySelectorAll('.filter-btn')].map(b=>Math.round(b.getBoundingClientRect().top)); return new Set(r).size })()")
    check("điện thoại: các chip lọc nằm trên MỘT hàng (vuốt ngang)", row == 1, row)
    b = pg.locator(".news-grid .card").first.bounding_box(); check("thẻ tin ở điện thoại là dạng ngang gọn (cao < 160px)", b["height"] < 160, b)
    pg.goto(BASE + "/chien-binh-2026.html"); pg.wait_for_selector(".post-gallery img")
    check("bài viết: khối chia sẻ có liên kết Facebook đúng canonical", "sharer.php?u=https%3A%2F%2Fgxhoagiang.github.io%2Fchien-binh-2026.html" in pg.locator('.share a').get_attribute("href"))
    pg.wait_for_selector(".related .card"); check("bài viết: có 'Bài viết khác' (3 bài)", pg.locator(".related .card").count() == 3)
    pg.locator(".post-gallery img").first.click(); pg.wait_for_selector("#image-modal.is-open")
    check("lightbox hiện bộ đếm 1 / 6", pg.inner_text("#modal-counter") == "1 / 6", pg.inner_text("#modal-counter"))
    first = pg.get_attribute("#modal-img", "src"); pg.click(".modal-next"); check("nút Sau chuyển sang ảnh kế (2 / 6)", pg.inner_text("#modal-counter") == "2 / 6" and pg.get_attribute("#modal-img", "src") != first)
    pg.keyboard.press("ArrowLeft"); check("phím mũi tên Trái quay lại ảnh 1", pg.inner_text("#modal-counter") == "1 / 6")
    pg.keyboard.press("ArrowLeft"); check("ảnh đầu → ảnh cuối (vòng lặp 6 / 6)", pg.inner_text("#modal-counter") == "6 / 6")
    check("khi mở ảnh, trang phía sau bị khóa cuộn", pg.evaluate("document.documentElement.style.overflow") == "hidden")
    pg.keyboard.press("Escape"); check("đóng ảnh: mở khóa cuộn", pg.evaluate("document.documentElement.style.overflow") == "")
    pg.goto(BASE + "/"); pg.wait_for_selector("#mobile-btn"); pg.click("#mobile-btn")
    check("menu bung có các mục đủ lớn (≥ 48px)", pg.locator("#main-nav a").first.bounding_box()["height"] >= 48)
    pg.click("#main-nav a >> nth=2"); pg.wait_for_url("**/tin-tuc.html")
    check("điện thoại: không lỗi JS suốt phiên", not pg.errors, pg.errors)
    ctx.close()
    pg = page(); pg.goto(BASE + "/"); pg.wait_for_selector("#main-nav a")
    check("máy tính: không hiện thanh tab dưới", not pg.locator(".tabbar").is_visible())
    check("máy tính: menu ngang hiển thị, không có nút ☰", pg.locator("#main-nav ul").is_visible() and not pg.locator("#mobile-btn").is_visible())
    br.close()
finally:
  srv.terminate()
fails = [r for r in results if not r[1]]
print(f"\n{len(results)-len(fails)}/{len(results)} kiểm thử đạt")
sys.exit(1 if fails else 0)

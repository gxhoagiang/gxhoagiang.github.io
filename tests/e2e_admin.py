#!/usr/bin/env python3
"""E2E trang quản trị bằng trình duyệt thật + PostgREST/PostgreSQL thật (xem tests/gateway.py cho phần giả lập).
Chạy:  GX_TEST_SCRIPT=tests/e2e_admin.py bash supabase/tests/run_db_tests.sh"""
import io, json, os, re, subprocess, sys, time, uuid
import jwt
from PIL import Image
from playwright.sync_api import sync_playwright
sys.path.insert(0, os.path.dirname(__file__))
from gateway import Gateway

ROOT = os.environ["GX_ROOT"]; REST = os.environ["GX_REST"]; SECRET = os.environ["GX_JWT_SECRET"]; PGPORT = os.environ["GX_PGPORT"]
PORT = 3800; BASE = f"http://localhost:{PORT}"
results = []
def check(name, cond, extra=""):
    results.append((name, bool(cond))); print(("PASS " if cond else "FAIL ") + name + (f"   [{extra}]" if (extra and not cond) else ""), flush=True)

def sql(q):
    r = subprocess.run(["su", "postgres", "-c", f"psql -h /tmp -p {PGPORT} -U postgres -d gx_test -At -v ON_ERROR_STOP=1"], input=q, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr).strip()

USERS = {}
def mk(name, role, active=True):
    uid = str(uuid.uuid4()); email = f"{name}@test.local"
    assert sql(f"insert into auth.users (id,email) values ('{uid}','{email}')")[0] == 0
    sql(f"update public.profiles set role='{role}', is_active={'true' if active else 'false'}, full_name='{name.upper()}' where id='{uid}'")
    USERS[email] = {"id": uid, "password": f"pw-{name}-123"}; return uid
ID = {n: mk(n, r, a) for n, r, a in [("ed", "editor", True), ("ad", "admin", True), ("vw", "viewer", True), ("sa", "super_admin", True), ("gone", "editor", False)]}
sql(f"insert into auth.users (id,email) values ('{uuid.uuid4()}','nobody@test.local')")   # có Auth nhưng sẽ là hồ sơ chưa kích hoạt
USERS["nobody@test.local"] = {"id": sql("select id from auth.users where email='nobody@test.local'")[1], "password": "pw-nobody-123"}

anon_key = jwt.encode({"role": "anon", "exp": int(time.time()) + 36000}, SECRET, algorithm="HS256")
gw = Gateway(ROOT, REST, SECRET, PGPORT, PORT, USERS, anon_key)

def until(fn, timeout=12, step=0.15):
    end = time.time() + timeout
    while time.time() < end:
        try:
            if fn(): return True
        except Exception: pass
        time.sleep(step)
    raise AssertionError('hết thời gian chờ: ' + getattr(fn, '__name__', 'điều kiện'))

def png(w=900, h=600, color=(30, 90, 160)):
    b = io.BytesIO(); Image.new("RGB", (w, h), color).save(b, "PNG"); return b.getvalue()

def anon_get(path):
    import requests
    return requests.get(REST + "/" + path, headers={"Authorization": "Bearer " + anon_key}, timeout=15)

with sync_playwright() as p:
    br = p.chromium.launch()
    def page():
        ctx = br.new_context(viewport={"width": 1366, "height": 900}); pg = ctx.new_page()
        pg.errors, pg.csp, pg.dialogs = [], [], []
        pg.on("pageerror", lambda e: pg.errors.append(str(e)))
        pg.on("console", lambda m: pg.csp.append(m.text) if "Content Security Policy" in m.text or "Refused to" in m.text else None)
        pg.on("dialog", lambda d: (pg.dialogs.append(d.message), d.dismiss()))
        return pg
    def login(pg, name, pw=None):
        pg.goto(f"{BASE}/admin/login.html"); pg.fill("#email", f"{name}@test.local"); pg.fill("#pw", pw or f"pw-{name}-123"); pg.click("#go")

    print("== Đăng nhập & phiên ==")
    pg = page(); pg.goto(f"{BASE}/admin/posts.html"); pg.wait_for_url("**/login.html**")
    check("chưa đăng nhập → chuyển về login (kèm trang đích)", "next=posts.html" in pg.url, pg.url)
    login(pg, "ed", "sai-mat-khau"); pg.wait_for_selector("#msg .notice-error")
    check("sai mật khẩu → thông báo chung, không lộ thông tin", "Email hoặc mật khẩu không đúng" in pg.inner_text("#msg"), pg.inner_text("#msg"))
    check("ở lại trang login", "login.html" in pg.url)
    pg.goto(f"{BASE}/admin/login.html?next=https://evil.test/"); pg.fill("#email", "ed@test.local"); pg.fill("#pw", "pw-ed-123"); pg.click("#go"); pg.wait_for_url("**/admin/index.html")
    check("tham số next ngoài site bị bỏ qua (chống open redirect)", pg.url.endswith("/admin/index.html"), pg.url)
    pg.wait_for_selector(".stat strong")
    check("dashboard hiện lời chào + số liệu thật", "ED" in pg.inner_text("#app") and pg.locator(".stat strong").count() == 5)
    total = int(pg.locator(".stat strong").first.inner_text()); db_total = int(sql("select count(*) from public.posts")[1])
    check("tổng số bài khớp CSDL", total == db_total, f"{total} vs {db_total}")
    check("editor thấy mục 'Viết bài mới', không thấy 'Tài khoản'", pg.locator('.nav a:has-text("Viết bài mới")').count() == 1 and pg.locator('.nav a:has-text("Tài khoản")').count() == 0)
    check("không vi phạm CSP / không lỗi JS ở dashboard", not pg.csp and not pg.errors, (pg.csp + pg.errors)[:2])
    pg.click("#logout"); pg.wait_for_url("**/login.html")
    pg.goto(f"{BASE}/admin/index.html"); pg.wait_for_url("**/login.html**"); check("đăng xuất xong không vào lại được nếu không đăng nhập", True)
    pg = page(); login(pg, "gone"); pg.wait_for_url("**/admin/index.html"); pg.wait_for_selector("text=chưa được kích hoạt")
    check("tài khoản bị khóa: đăng nhập được Auth nhưng không vào được quản trị", "chưa được kích hoạt" in pg.inner_text("body"))
    pg = page(); login(pg, "vw"); pg.wait_for_url("**/admin/index.html"); pg.goto(f"{BASE}/admin/users.html"); pg.wait_for_selector("text=không có quyền")
    check("viewer mở trang Tài khoản → bị chặn", "không có quyền" in pg.inner_text("body"))

    print("== Danh sách bài viết ==")
    pg = page(); login(pg, "ed"); pg.wait_for_url("**/admin/index.html")
    pg.goto(f"{BASE}/admin/posts.html"); pg.wait_for_selector("table.data tbody tr")
    check("danh sách phân trang 15 bài/trang", pg.locator("table.data tbody tr").count() == 15)
    check("hiện tổng số bài", f"{db_total} bài viết" in pg.inner_text("#pager"), pg.inner_text("#pager"))
    pg.click("#next"); until(lambda: 'Trang 2/' in pg.inner_text('#pager'))
    check("sang trang 2 được, địa chỉ có ?page=2", "page=2" in pg.url, pg.url)
    pg.fill("#q", "trại hè"); until(lambda: 0 < pg.locator('table.data tbody tr').count() < 15)
    n = pg.locator("table.data tbody tr").count(); check("tìm 'trại hè' (có dấu) ra kết quả hẹp hơn", 0 < n < 15, n)
    check("tìm kiếm quay về trang 1", "page=" not in pg.url)
    pg.fill("#q", "zzzkhongco"); pg.wait_for_selector("text=Không có bài viết phù hợp"); check("tìm không ra → thông báo rõ ràng", True)
    pg.fill("#q", ""); pg.select_option("#status", "draft"); pg.wait_for_selector("text=Không có bài viết phù hợp"); check("lọc 'Bản nháp' → chưa có bài nháp", True)

    print("== Soạn bài mới → lưu nháp → xuất bản ==")
    pg = page(); login(pg, "ed"); pg.wait_for_url("**/admin/index.html")
    pg.goto(f"{BASE}/admin/post-edit.html"); pg.wait_for_selector(".ql-editor")
    pg.fill("#title", "Thánh Lễ Giáng Sinh 2026 – Thông Báo")
    check("slug tự sinh từ tiêu đề (bỏ dấu)", pg.input_value("#slug") == "thanh-le-giang-sinh-2026-thong-bao", pg.input_value("#slug"))
    pg.fill("#excerpt", "Giờ lễ Giáng Sinh năm 2026 tại giáo xứ.")
    pg.select_option("#cat", label="Phụng Vụ")
    pg.click(".ql-editor"); pg.keyboard.type("Kính mời cộng đoàn tham dự "); pg.keyboard.press("Control+b"); pg.keyboard.type("Thánh Lễ Giáng Sinh"); pg.keyboard.press("Control+b"); pg.keyboard.type(" lúc 19h00.")
    # ảnh đại diện: tải ảnh mới trong hộp chọn ảnh
    pg.click("#cv-change"); pg.wait_for_selector("#mb-file", state="attached")
    pg.set_input_files("#mb-file", {"name": "giang-sinh.png", "mimeType": "image/png", "buffer": png()})
    pg.wait_for_selector(".media-item"); pg.click(".media-item"); pg.click("#p-ok")
    pg.wait_for_selector("#cover-box img"); check("tải ảnh đại diện + chọn từ thư viện", pg.locator("#cover-box img").count() == 1)
    check("ảnh đã được nén/chuyển WebP và lưu ở thư mục năm/tháng", re.search(r"/\d{4}/\d{2}/[0-9a-f-]+\.webp$", pg.get_attribute("#cover-box img", "src")) is not None, pg.get_attribute("#cover-box img", "src"))
    pg.fill("#cover-alt", "Hang đá Giáng Sinh")
    # chèn ảnh vào nội dung (chú thích)
    pg.click("#ql-fig"); pg.wait_for_selector(".media-item"); pg.click(".media-item"); pg.click("#p-ok")
    pg.wait_for_selector("#f-cap"); pg.fill("#f-alt", "Hang đá"); pg.fill("#f-cap", "Hang đá tại sân nhà thờ"); pg.click("#f-ok")
    pg.wait_for_selector(".ql-editor figure"); check("chèn ảnh có chú thích vào bài", "Hang đá tại sân nhà thờ" in pg.inner_text(".ql-editor figure"))
    pg.click("#save")
    try: pg.wait_for_selector(".toast.ok:has-text('Đã lưu')", timeout=8000)
    except Exception: pass
    check("lưu nháp thành công, địa chỉ có ?id=", "id=" in pg.url, pg.url + " | alert: " + pg.inner_text("#alert"))
    row = sql("select status::text, created_by, category_id is not null, cover_image_url is not null, author_name from public.posts where slug='thanh-le-giang-sinh-2026-thong-bao'")[1]
    check("CSDL: bài ở trạng thái draft, người tạo là editor, có danh mục + ảnh bìa", row.startswith("draft|" + ID["ed"]) and "|t|t|" in row, row)
    content = sql("select content_html from public.posts where slug='thanh-le-giang-sinh-2026-thong-bao'")[1]
    check("nội dung lưu đúng: có in đậm, có figure + figcaption + ảnh", "<strong>Thánh Lễ Giáng Sinh</strong>" in content and "<figure" in content and "<figcaption>Hang đá tại sân nhà thờ</figcaption>" in content and "<img" in content, content[:300])
    check("nội dung KHÔNG chứa thuộc tính nguy hiểm/contenteditable", "contenteditable" not in content and "onerror" not in content and "<script" not in content, content[:200])
    check("bài nháp CHƯA hiện công khai", anon_get("posts?slug=eq.thanh-le-giang-sinh-2026-thong-bao&select=slug").json() == [])
    check("không lỗi JS / CSP khi soạn bài", not pg.csp and not pg.errors, (pg.csp + pg.errors)[:3])
    # xem trước
    pg.click("#preview"); pg.wait_for_selector(".preview-frame")
    fr = pg.frame_locator(".preview-frame"); fr.locator("h1.article-title").wait_for()
    check("xem trước dựng đúng tiêu đề + kiểu website", fr.locator("h1.article-title").inner_text() == "Thánh Lễ Giáng Sinh 2026 – Thông Báo" and fr.locator(".cms-body figure figcaption").count() == 1)
    pg.click("#pv-close")
    # xuất bản
    calls = gw.build_calls
    pg.click("#publish"); until(lambda: pg.input_value('#status') == 'published')
    row = sql("select status::text, published_at is not null from public.posts where slug='thanh-le-giang-sinh-2026-thong-bao'")[1]
    check("xuất bản: status published + có published_at", row == "published|t", row)
    check("bài đã xuất bản hiện công khai qua API khách", len(anon_get("posts?slug=eq.thanh-le-giang-sinh-2026-thong-bao&select=slug").json()) == 1)
    time.sleep(0.5); check("xuất bản kích hoạt yêu cầu dựng lại website", gw.build_calls > calls, gw.build_calls)
    check("slug của bài đã xuất bản bị khóa với editor", pg.get_attribute("#slug", "readonly") is not None)
    check("bài đã có trong danh sách với nhãn 'Đã xuất bản'", True)
    pg.goto(f"{BASE}/admin/posts.html?q=giáng sinh"); pg.wait_for_selector("table.data tbody tr")
    check("tìm thấy bài mới trong danh sách (đã xuất bản)", "Đã xuất bản" in pg.inner_text("table.data tbody") and "Giáng Sinh" in pg.inner_text("table.data tbody"))
    check("editor không thấy nút Xóa cho bài đã xuất bản", pg.locator("[data-del]").count() == 0)

    print("== Sửa bài cũ có định dạng đặc biệt ==")
    legacy = sql("select id||'|'||slug||'|'||to_char(published_at at time zone 'UTC','HH24:MI:SS') from public.posts where content_html like '%prize-box%' and legacy_path is not null order by slug limit 1")[1].split("|")
    lid, lslug, lsec = legacy
    pg = page(); login(pg, "ed"); pg.wait_for_url("**/admin/index.html"); pg.goto(f"{BASE}/admin/post-edit.html?id={lid}"); pg.wait_for_selector("#htmlbox:not(.hidden)")
    check("bài cũ phức tạp mở ở chế độ Mã HTML + có giải thích", "chế độ Mã HTML" in pg.inner_text("#mode-note") and pg.locator("#visual.hidden").count() == 1)
    check("nội dung gốc (prize-box) hiện trong ô HTML", "prize-box" in pg.input_value("#html"))
    pg.fill("#html", pg.input_value("#html") + '<p class="u-mb-15">Đoạn bổ sung từ kiểm thử.</p>'); pg.click("#save")
    until(lambda: "Đoạn bổ sung từ kiểm thử" in sql(f"select content_html from public.posts where id='{lid}'")[1])
    c = sql(f"select content_html from public.posts where id='{lid}'")[1]
    check("lưu bài cũ KHÔNG làm mất định dạng đặc biệt (prize-box, class tiện ích)", "prize-box" in c and "u-mb-15" in c)
    row = sql(f"select legacy_path is not null, status::text, to_char(published_at at time zone 'UTC','HH24:MI:SS') from public.posts where id='{lid}'")[1]
    check("giữ nguyên legacy_path, trạng thái và phần giây của ngày đăng (thứ tự bài cùng ngày)", row == f"t|published|{lsec}", row)
    pg.click("#m-visual"); pg.wait_for_selector("text=KHÔNG giữ được"); check("chuyển sang trực quan có cảnh báo mất định dạng", True)
    pg.click('[data-act="no"]'); check("hủy chuyển → vẫn ở chế độ HTML", pg.locator("#htmlbox.hidden").count() == 0)

    print("== An toàn: XSS & ghi đè ==")
    pid = sql("select id from public.posts where slug='thanh-le-giang-sinh-2026-thong-bao'")[1]
    pg.goto(f"{BASE}/admin/post-edit.html?id={pid}"); pg.wait_for_selector("#title")
    pg.click("#m-html"); pg.fill("#html", '<p>ok</p><script>alert(1)</script><img src="x" onerror="alert(2)"><a href="javascript:alert(3)">bấm</a><iframe src="https://evil.test"></iframe><div class="floating-widgets" style="position:fixed;top:0">x</div>')
    pg.click("#save"); until(lambda: "ok" in sql(f"select content_html from public.posts where id='{pid}'")[1] and "<script" not in sql(f"select content_html from public.posts where id='{pid}'")[1])
    c = sql(f"select content_html from public.posts where id='{pid}'")[1]
    check("HTML độc hại bị làm sạch ngay ở trình duyệt trước khi lưu", not re.search(r"<script|onerror|javascript:|<iframe|floating-widgets|position", c) and "<p>ok</p>" in c, c[:200])
    check("không có hộp thoại alert nào bị kích hoạt", not pg.dialogs, pg.dialogs)
    # ghi đè đồng thời
    pg2 = page(); login(pg2, "ed"); pg2.wait_for_url("**/admin/index.html"); pg2.goto(f"{BASE}/admin/post-edit.html?id={pid}"); pg2.wait_for_selector("#title")
    sql(f"update public.posts set excerpt='sửa ở nơi khác' where id='{pid}'")
    pg2.fill("#excerpt", "bản của tôi"); pg2.click("#save"); pg2.wait_for_selector("#alert .notice-error")
    check("hai người cùng sửa: bị chặn ghi đè + hướng dẫn", "người khác sửa" in pg2.inner_text("#alert"), pg2.inner_text("#alert"))
    check("dữ liệu của người sửa trước không bị ghi đè", sql(f"select excerpt from public.posts where id='{pid}'")[1] == "sửa ở nơi khác")

    print("== Viewer (chỉ xem) ==")
    pg = page(); login(pg, "vw"); pg.wait_for_url("**/admin/index.html"); pg.goto(f"{BASE}/admin/post-edit.html?id={pid}"); pg.wait_for_selector("#title")
    check("viewer: các ô bị khóa, không có nút Lưu/Xuất bản/Xóa", pg.is_disabled("#title") and pg.locator("#save,#publish,#delete").count() == 0)
    check("viewer: có thông báo chỉ xem", "chỉ có quyền xem" in pg.inner_text("#app"))
    pg.goto(f"{BASE}/admin/posts.html"); pg.wait_for_selector("table.data tbody tr"); check("viewer: danh sách không có nút Xóa/Viết bài", pg.locator("[data-del]").count() == 0 and pg.locator('a:has-text("Viết bài mới")').count() == 0)
    pg.goto(f"{BASE}/admin/post-edit.html"); pg.wait_for_selector("text=không có quyền tạo"); check("viewer mở trang tạo bài → bị chặn", True)
    pg.goto(f"{BASE}/admin/media.html"); pg.wait_for_selector("text=chỉ có quyền xem"); check("viewer: thư viện ảnh không có khu tải lên", pg.locator("#mb-file").count() == 0)

    print("== Admin: tài khoản, danh mục, xóa, ảnh ==")
    pg = page(); login(pg, "ad"); pg.wait_for_url("**/admin/index.html"); pg.goto(f"{BASE}/admin/users.html"); pg.wait_for_selector("table.data tbody tr")
    opts = pg.locator(f'[data-role="{ID["vw"]}"] option').all_inner_texts()
    check("admin chỉ thấy vai trò Người xem/Biên tập viên khi phân quyền", sorted(opts) == ["Biên tập viên", "Người xem"], opts)
    check("admin không sửa được super_admin và chính mình", pg.is_disabled(f'[data-role="{ID["sa"]}"]') and pg.is_disabled(f'[data-role="{ID["ad"]}"]'))
    pg.select_option(f'[data-role="{ID["vw"]}"]', "editor"); until(lambda: sql(f"select role::text from public.profiles where id='{ID['vw']}'")[1] == "editor")
    check("admin nâng viewer → editor (qua RPC có kiểm tra quyền)", True)
    pg.check(f'[data-active="{ID["gone"]}"]'); until(lambda: sql(f"select is_active from public.profiles where id='{ID['gone']}'")[1] == "t"); check("admin kích hoạt lại tài khoản bị khóa", True)
    sql(f"select public.bootstrap_super_admin('sa@test.local')")
    pg = page(); login(pg, "sa"); pg.wait_for_url("**/admin/index.html"); pg.goto(f"{BASE}/admin/users.html"); pg.wait_for_selector("table.data tbody tr")
    check("super_admin thấy đủ 4 vai trò để cấp", sorted(pg.locator(f'[data-role="{ID["gone"]}"] option').all_inner_texts()) == sorted(["Người xem", "Biên tập viên", "Quản trị viên", "Quản trị tối cao"]))
    pg = page(); login(pg, "ad"); pg.wait_for_url("**/admin/index.html"); pg.goto(f"{BASE}/admin/categories.html"); pg.wait_for_selector("#n-name")
    pg.fill("#n-name", "Hành Hương"); pg.click('#add button[type=submit]'); until(lambda: sql("select count(*) from public.categories where slug='hanh-huong'")[1] == "1"); check("thêm danh mục 'Hành Hương' (slug tự sinh)", True)
    pg.wait_for_selector('input[value="Hành Hương"]'); pg.click('[data-del]:near(input[value="Hành Hương"])', timeout=3000) if False else None
    pg.locator('tr:has(input[value="Hành Hương"]) [data-del]').click(); pg.click('[data-act="yes"]'); until(lambda: sql("select count(*) from public.categories where slug='hanh-huong'")[1] == "0"); check("xóa danh mục có xác nhận", True)
    sql("insert into public.posts (slug,title,status) values ('xoa-thu-nghiem','Bài để xóa thử nghiệm','draft')")
    pg.goto(f"{BASE}/admin/posts.html?q=xóa thử nghiệm"); pg.wait_for_selector("[data-del]"); pg.click("[data-del]"); check("xóa bài hiện hộp xác nhận (không dùng confirm() của trình duyệt)", pg.locator(".dialog").count() == 1 and not pg.dialogs)
    pg.click('[data-act="yes"]'); until(lambda: sql("select count(*) from public.posts where slug='xoa-thu-nghiem'")[1] == "0"); check("admin xóa bài thành công", True)
    check("hành động xóa được ghi vào nhật ký kiểm toán", int(sql("select count(*) from public.audit_log where action='DELETE' and table_name='posts' and actor_email='ad@test.local'")[1]) >= 1)
    pg.goto(f"{BASE}/admin/media.html"); pg.wait_for_selector(".media-item"); n0 = pg.locator(".media-item").count()
    pg.locator(".media-item").first.click(); pg.wait_for_selector("#d-del"); pg.click("#d-del"); pg.wait_for_selector(".dialog")
    check("xóa ảnh đang được bài viết dùng → cảnh báo rõ số bài", "đang được dùng trong" in pg.inner_text(".dialog"), pg.inner_text(".dialog")[:120])
    pg.click('[data-act="no"]'); check("hủy → ảnh còn nguyên", int(sql("select count(*) from public.media")[1]) >= 1)
    pg.set_input_files("#mb-file", {"name": "khong-dung.png", "mimeType": "image/png", "buffer": png(400, 300, (200, 50, 50))}); until(lambda: pg.locator(".media-item").count() == n0 + 1)
    pg.locator('.media-item:has-text("khong-dung")').click(); pg.click("#d-del"); pg.click('[data-act="yes"]')
    until(lambda: sql("select count(*) from public.media where filename like 'khong-dung%'")[1] == "0"); nfiles = lambda: len([f for _r, _d, fs in os.walk(gw.storage_dir) for f in fs])
    try: until(lambda: nfiles() == n0, timeout=6)
    except AssertionError: pass
    check("xóa ảnh không dùng: mất cả dòng CSDL lẫn tệp", nfiles() == n0, f"{nfiles()} tệp, mong đợi {n0}")
    pg.set_input_files("#mb-file", {"name": "doc.txt", "mimeType": "text/plain", "buffer": b"khong phai anh"}); pg.wait_for_selector(".toast.error")
    check("tải tệp không phải ảnh bị từ chối ở giao diện", "chỉ nhận ảnh" in pg.inner_text(".toasts"), pg.inner_text(".toasts"))

    print("== Toàn tuyến: CSDL → trang web được sinh ==")
    sql("insert into public.posts (slug,title,status,content_html) values ('bai-nhap-khong-cong-khai','Bài nháp không được lộ','draft','<p>bí mật</p>')")
    sql("insert into public.posts (slug,title,status,published_at,content_html) values ('bai-hen-gio-tuong-lai','Bài hẹn giờ chưa tới','scheduled', now() + interval '3 days','<p>chưa tới giờ</p>')")
    hid = sql("select slug from public.posts where legacy_path is not null order by slug limit 1")[1]
    sql(f"update public.posts set status='hidden' where slug='{hid}'")
    env = {**os.environ, "SUPABASE_URL": BASE, "SUPABASE_ANON_KEY": "sb_publishable_khoa_thu_nghiem_khong_phai_jwt"}   # khóa kiểu mới (không phải JWT)
    import hashlib
    guard = {f: hashlib.sha256(open(os.path.join(ROOT, f), "rb").read()).hexdigest() for f in ("data/posts.json", "sitemap.xml", "tin-tuc.html", "chien-binh-2026.html")}
    r = subprocess.run([sys.executable, "tools/build_site.py", "--source", "supabase", "--out", "/tmp/site_db"], cwd=ROOT, env=env, capture_output=True, text=True)
    check("build_site.py chạy được với nguồn Supabase (qua API khách, khóa anon)", r.returncode == 0, (r.stdout + r.stderr)[-300:])
    now_h = {f: hashlib.sha256(open(os.path.join(ROOT, f), "rb").read()).hexdigest() for f in guard}
    check("dựng từ CSDL KHÔNG làm thay đổi file nào trong repository nguồn (data/posts.json, sitemap, tin-tuc, bài)", now_h == guard, [f for f in guard if guard[f] != now_h[f]])
    out = "/tmp/site_db"; rd = lambda f: open(os.path.join(out, f), encoding="utf-8").read() if os.path.exists(os.path.join(out, f)) else None
    page_html = rd("thanh-le-giang-sinh-2026-thong-bao.html")
    check("bài mới xuất bản có trang riêng (URL = /slug.html)", page_html is not None)
    check("trang có tiêu đề, danh mục, nội dung đã làm sạch, ảnh, canonical, OG", page_html and "Thánh Lễ Giáng Sinh 2026" in page_html and 'class="tag">Phụng Vụ' in page_html and "<p>ok</p>" in page_html and "<script>alert" not in page_html
          and 'rel="canonical" href="https://gxhoagiang.github.io/thanh-le-giang-sinh-2026-thong-bao.html"' in page_html and 'property="og:image"' in page_html and "cms-body" in page_html)
    check("trang bài mới có JSON-LD hợp lệ", page_html and '"@type": "NewsArticle"' in page_html.replace('"@type":"NewsArticle"', '"@type": "NewsArticle"'))
    check("bài NHÁP không có trang công khai", rd("bai-nhap-khong-cong-khai.html") is None and "bí mật" not in (rd("tin-tuc.html") or "") and "bai-nhap-khong-cong-khai" not in (rd("data/posts.json") or ""))
    check("bài HẸN GIỜ chưa tới không có trang công khai", rd("bai-hen-gio-tuong-lai.html") is None and "bai-hen-gio-tuong-lai" not in (rd("data/posts.json") or ""))
    check("bài cũ bị ẨN trong CMS bị gỡ khỏi website (trang, thẻ tin, sitemap, posts.json)", rd(hid + ".html") is None and f'href="{hid}.html"' not in rd("tin-tuc.html") and f"/{hid}.html" not in rd("sitemap.xml") and f'"slug":"{hid}"' not in rd("data/posts.json"))
    pj = json.loads(rd("data/posts.json"))["posts"]
    check("posts.json: bài mới nhất nằm đầu, đủ bài cũ còn công khai", pj[0]["slug"] == "thanh-le-giang-sinh-2026-thong-bao" and len(pj) == 88 - 1 + 1, f"{pj[0]['slug']} / {len(pj)}")
    check("tin-tuc.html có thẻ của bài mới + nút lọc 'Phụng Vụ'", 'href="thanh-le-giang-sinh-2026-thong-bao.html"' in rd("tin-tuc.html") and 'data-filter="phung-vu"' in rd("tin-tuc.html"))
    check("sitemap có URL bài mới và không có bài ẩn", "/thanh-le-giang-sinh-2026-thong-bao.html" in rd("sitemap.xml"))
    check("các bài cũ còn công khai giữ nguyên URL", all(os.path.exists(os.path.join(out, f)) for f in ("chien-binh-2026.html", "ban-hoa-tet.html", "cao-pho-duc-hong-y.html") if f[:-5] != hid))
    sql(f"update public.posts set status='published' where slug='{hid}'")
    # trang sinh ra mở được trên trình duyệt như trang thật
    import http.server, threading, functools
    srv = http.server.ThreadingHTTPServer(("127.0.0.1", 3801), functools.partial(type("Q", (http.server.SimpleHTTPRequestHandler,), {"log_message": lambda *a: None}), directory=out)); threading.Thread(target=srv.serve_forever, daemon=True).start()
    pg = page(); pg.goto("http://localhost:3801/thanh-le-giang-sinh-2026-thong-bao.html"); pg.wait_for_selector("#main-nav a"); pg.wait_for_selector(".cms-body")
    check("trang bài mới hiển thị đúng trên trình duyệt (header, nội dung, không lỗi JS)", pg.locator("h1.article-title").inner_text().startswith("Thánh Lễ") and pg.locator(".article-img").count() == 1 and not pg.errors, pg.errors)
    pg.goto("http://localhost:3801/"); pg.wait_for_selector("#dynamic-news-container .hero-card")
    check("trang chủ lấy bài mới làm 'Tin Hot' từ posts.json", "Thánh Lễ Giáng Sinh" in pg.inner_text(".hero-card"))
    srv.shutdown()

    failed = [n for n, ok in results if not ok]
    print(f"\n{len(results)-len(failed)}/{len(results)} kiểm thử đạt"); br.close()
gw.stop(); sys.exit(1 if failed else 0)

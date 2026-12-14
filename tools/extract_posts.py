#!/usr/bin/env python3
"""Trích xuất các bài viết HTML cũ thành dữ liệu có cấu trúc để nạp vào CMS.

Đầu ra:
  supabase/seed/legacy_posts.json   — dữ liệu đầy đủ (nguồn chuẩn cho trình sinh trang khi chưa nối Supabase)
  supabase/seed/legacy_posts.sql    — câu lệnh INSERT cho Supabase (idempotent: ON CONFLICT (slug) DO NOTHING)
  supabase/seed/url_map.csv         — bảng đối chiếu URL cũ -> URL mới (giữ nguyên, kèm trạng thái)

Chạy:  python3 tools/extract_posts.py            (đọc các trang gốc ở thư mục hiện tại)
Không sửa bất kỳ file HTML nào.
"""
import csv, json, os, re, sys
from bs4 import BeautifulSoup

CATEGORY_MAP = {  # nhãn cũ (bỏ dấu, chữ thường) -> slug danh mục chuẩn
    "thong bao": "thong-bao", "phung vu": "phung-vu", "tin giao xu": "tin-giao-xu", "xu doan": "xu-doan",
    "thieu nhi": "thieu-nhi", "sinh hoat": "sinh-hoat", "bac ai": "bac-ai", "thien nguyen": "thien-nguyen", "bon mang": "bon-mang",
}

def fold(s):
    import unicodedata
    s = unicodedata.normalize("NFD", s).replace("đ", "d").replace("Đ", "D")
    return "".join(c for c in s if unicodedata.category(c) != "Mn").lower().strip()

def one_line(s): return " ".join(s.split())

CITE = re.compile(r"\s*\[cite:\s*[\d,\s]+\]")   # rác do công cụ AI để lại khi sao chép văn bản

def collapse(html):
    return re.sub(r"\s*\n\s*", "\n", html).strip()

def main():
    soup = BeautifulSoup(open("tin-tuc.html", encoding="utf-8").read(), "html.parser")
    cards = soup.select(".card")
    posts, url_rows, problems = [], [], []
    n = len(cards)
    for idx, card in enumerate(cards):
        a = card.select_one(".card-title a") or card.select_one("a[href]")
        fn = os.path.basename(a["href"].split("#")[0])
        slug = fn[:-5]
        if not os.path.exists(fn):
            problems.append((fn, "file không tồn tại")); continue
        page = BeautifulSoup(open(fn, encoding="utf-8").read(), "html.parser")
        art = page.select_one("main article.card")
        img = art.select_one("img.article-img")
        heading = one_line(art.select_one("h1.article-title").get_text())
        card_title = one_line(a.get_text())
        title = card_title                       # tiêu đề ở danh sách/SEO/chia sẻ
        heading = None if heading == card_title else heading   # <h1> riêng trong bài (nếu khác)
        page_title = one_line((page.title.get_text() if page.title else "") or "")
        meta = CITE.sub("", one_line(art.select_one(".article-meta").get_text()))
        source = (re.search(r"Nguồn:\s*([^|]+?)\s*(?:\||$)", meta) or [None, None])[1]
        m = re.search(r"(\d{1,2})/(\d{1,2})/(\d{4})", meta)
        if not m: problems.append((fn, "không đọc được ngày đăng")); continue
        d, mo, y = int(m.group(1)), int(m.group(2)), int(m.group(3))
        # tin-tuc.html xếp mới -> cũ; cùng ngày thì bài đứng trước là bài mới hơn => lệch vài giây để giữ đúng thứ tự
        published_at = f"{y}-{mo:02d}-{d:02d}T12:00:{(n - idx) % 60:02d}+07:00" if (n - idx) < 60 else f"{y}-{mo:02d}-{d:02d}T12:{((n - idx)//60) % 60:02d}:{(n - idx) % 60:02d}+07:00"
        tag = one_line(card.select_one(".tag").get_text())
        cat = CATEGORY_MAP.get(fold(tag))
        if not cat: problems.append((fn, f"danh mục lạ: {tag}"))
        author = re.search(r"#(\w+)", meta)
        body_nodes = [c for c in img.find_next_siblings(True) if "post-gallery" not in (c.get("class") or [])]
        content = collapse(CITE.sub("", "\n".join(str(c) for c in body_nodes)))
        content = re.sub(r'src="(?:\./)?img/', 'src="/img/', content)   # ảnh trong bài: đường dẫn gốc site
        # gallery: trong thẻ hoặc sau thẻ (mọi vị trí) -> chỉ cần dải số
        g = page.select_one(".post-gallery")
        gs = ge = None
        if g and g.get("data-start") and g.get("data-end"):
            gs, ge = int(g["data-start"]), int(g["data-end"])
        src = re.sub(r"^(\./|/)", "", img.get("src", ""))
        if not os.path.exists(src): problems.append((fn, f"ảnh bìa không tồn tại: {src}"))
        desc = one_line(card.select_one(".card-desc").get_text()) if card.select_one(".card-desc") else ""
        posts.append({
            "slug": slug, "title": title, "heading": heading, "excerpt": desc[:400], "category_slug": cat,
            "author_name": "Ban Truyền Thông", "source_name": source, "status": "published", "published_at": published_at,
            "cover_image_url": "/" + src, "cover_image_alt": one_line(img.get("alt", "")),
            "content_html": content, "seo_title": page_title or None, "seo_description": None,
            "gallery_start": gs, "gallery_end": ge, "legacy_path": fn, "_tag_label": tag, "_order": idx,
        })
        url_rows.append((fn, f"/{fn}", "giữ nguyên (không đổi URL)", "OK"))
    os.makedirs("supabase/seed", exist_ok=True)
    json.dump(posts, open("supabase/seed/legacy_posts.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    with open("supabase/seed/url_map.csv", "w", encoding="utf-8", newline="") as f:
        w = csv.writer(f); w.writerow(["url_cu", "url_moi", "ghi_chu", "trang_thai"]); w.writerows(url_rows)

    def q(v):
        if v is None: return "null"
        if isinstance(v, int): return str(v)
        tag = "gx"
        while f"${tag}$" in str(v): tag += "x"
        return f"${tag}${v}${tag}$"
    cols = ["slug","title","heading","excerpt","category_id","author_name","source_name","status","published_at","cover_image_url","cover_image_alt","content_html","seo_title","seo_description","gallery_start","gallery_end","legacy_path"]
    sql = ["-- Sinh tự động bởi tools/extract_posts.py — KHÔNG sửa tay.", "-- Nạp 88 bài cũ vào CMS (chạy sau schema + seed.sql). An toàn khi chạy lại.", "begin;"]
    for p in posts:
        vals = []
        for c in cols:
            if c == "category_id": vals.append(f"(select id from public.categories where slug = {q(p['category_slug'])})")
            elif c == "published_at": vals.append(f"{q(p[c])}::timestamptz")
            elif c == "status": vals.append("'published'")
            else: vals.append(q(p[c]))
        sql.append(f"insert into public.posts ({', '.join(cols)}) values ({', '.join(vals)}) on conflict (slug) do nothing;")
    sql += ["commit;", ""]
    open("supabase/seed/legacy_posts.sql", "w", encoding="utf-8").write("\n".join(sql))
    print(f"Đã trích xuất {len(posts)}/{n} bài; vấn đề: {problems or 'không có'}")
    return 0 if not problems else 1

if __name__ == "__main__":
    sys.exit(main())

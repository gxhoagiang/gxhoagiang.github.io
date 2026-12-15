#!/usr/bin/env python3
"""Sinh website tĩnh từ dữ liệu CMS.

    python3 tools/build_site.py --source supabase --out dist     # dùng thật (cần SUPABASE_URL, SUPABASE_ANON_KEY)
    python3 tools/build_site.py --source file --out /tmp/site    # dữ liệu seed (kiểm thử, không cần mạng)

Quy trình:
  1. Lấy bài ĐÃ XUẤT BẢN (khóa anon + RLS đảm bảo bài nháp/ẩn/chưa tới giờ không bao giờ có trong kết quả).
  2. Sao chép site hiện có vào thư mục --out (hardlink nếu được).
  3. Sinh <slug>.html cho từng bài (ghi đè trang cũ cùng tên => URL cũ giữ nguyên).
  4. Gỡ trang bài cũ mà CMS không còn công khai (đã ẩn/nháp/xóa).
  5. Cập nhật vùng gx:cards / gx:filters trong tin-tuc.html và ghi data/posts.json.
  6. Sinh lại sitemap.xml.
Không sửa file nào trong thư mục nguồn.
"""
import argparse, csv, json, os, re, shutil, subprocess, sys, urllib.parse, urllib.request
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from tools.cms import render

EXCLUDE = {".git", ".github", "tools", "tests", "supabase", "node_modules", "__pycache__", "dist", "docs", ".vscode"}
PUBLIC_COLS = ("id,slug,title,heading,excerpt,content_html,cover_image_url,cover_image_alt,category_id,author_name,source_name,"
               "status,published_at,updated_at,seo_title,seo_description,gallery_start,gallery_end,legacy_path")


def load_categories_seed():
    sql = open("supabase/seed.sql", encoding="utf-8").read()
    rows = re.findall(r"\('([a-z-]+)',\s*'([^']+)',\s*(\d+)\)", sql)
    return [{"id": i + 1, "slug": s, "name": n, "sort_order": int(o)} for i, (s, n, o) in enumerate(rows)]


def source_file():
    cats = load_categories_seed(); by_slug = {c["slug"]: c["id"] for c in cats}
    posts = json.load(open("supabase/seed/legacy_posts.json", encoding="utf-8"))
    for p in posts: p["category_id"] = by_slug.get(p.get("category_slug"))
    return posts, cats


def rest_get(base, key, path, page=1000):
    out, start = [], 0
    while True:
        headers = {"apikey": key, "Range-Unit": "items", "Range": f"{start}-{start + page - 1}"}
        if key.count(".") == 2:      # khóa anon kiểu cũ là JWT; khóa "sb_publishable_…" KHÔNG phải JWT nên chỉ gửi qua apikey
            headers["Authorization"] = f"Bearer {key}"
        req = urllib.request.Request(f"{base}/rest/v1/{path}", headers=headers)
        with urllib.request.urlopen(req, timeout=30) as r:
            chunk = json.load(r)
        out += chunk
        if len(chunk) < page: return out
        start += page


def source_supabase():
    base = os.environ["SUPABASE_URL"].rstrip("/"); key = os.environ["SUPABASE_ANON_KEY"]
    cats = rest_get(base, key, "categories?select=id,slug,name,sort_order&order=sort_order.asc")
    posts = rest_get(base, key, f"posts?select={PUBLIC_COLS}&status=in.(published,scheduled)&order=published_at.desc,id.asc")
    now = render.datetime.now(render.timezone.utc)
    posts = [p for p in posts if render.parse_ts(p["published_at"]) <= now]     # phòng khi API trả bài chưa tới giờ
    return posts, cats


def write_text(path, text, newline=None):
    """Ghi file mà KHÔNG ghi xuyên hardlink: bản sao trong --out dùng hardlink tới file nguồn, nên phải gỡ liên kết trước khi ghi,
    nếu không sẽ làm hỏng chính file trong repository (đã từng xảy ra: dữ liệu thử lọt vào data/posts.json)."""
    if os.path.lexists(path): os.remove(path)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline=newline) as f: f.write(text)


def copy_site(dst):
    if os.path.exists(dst): shutil.rmtree(dst)
    def ignore(d, names): return [n for n in names if (os.path.abspath(d) == os.getcwd() and n in EXCLUDE) or n == "__pycache__"]
    def link(s, d):
        try: os.link(s, d)
        except OSError: shutil.copy2(s, d)
    shutil.copytree(".", dst, ignore=ignore, copy_function=link)


def legacy_files():
    path = "supabase/seed/url_map.csv"
    if not os.path.exists(path): return set()
    with open(path, encoding="utf-8") as f: return {r["url_cu"] for r in csv.DictReader(f)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--source", choices=["supabase", "file"], required=True)
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    posts, cats = source_supabase() if a.source == "supabase" else source_file()
    posts.sort(key=lambda p: (render.parse_ts(p["published_at"]), p["slug"]), reverse=True)
    by_id = {c["id"]: c for c in cats}
    out = os.path.abspath(a.out)
    copy_site(out)

    # 3. trang bài viết
    public_files = set()
    for p in posts:
        c = by_id.get(p.get("category_id")) or {}
        fn = p["slug"] + ".html"; public_files.add(fn)
        dest = os.path.join(out, fn)
        write_text(dest, render.render_article(p, c.get("name")))

    # 4. gỡ trang cũ không còn công khai
    removed = []
    for fn in sorted(legacy_files() - public_files):
        f = os.path.join(out, fn)
        if os.path.exists(f): os.remove(f); removed.append(fn)

    # 5. tin-tuc.html: bộ lọc + thẻ
    f = os.path.join(out, "tin-tuc.html"); html = open(f, encoding="utf-8", newline="").read()
    used = sorted({p["category_id"] for p in posts if p.get("category_id")}, key=lambda i: by_id[i]["sort_order"])
    cards = "\n".join(render.render_card(p, (by_id.get(p.get("category_id")) or {}).get("name"), (by_id.get(p.get("category_id")) or {}).get("slug")) for p in posts) or \
            '        <p class="news-status">Chưa có tin tức nào được đăng.</p>'
    html = re.sub(r"(<!-- gx:cards:start -->).*?(<!-- gx:cards:end -->)", lambda m: m.group(1) + "\n" + cards + "\n        " + m.group(2), html, flags=re.S)
    html = re.sub(r"(<!-- gx:filters:start -->).*?(<!-- gx:filters:end -->)", lambda m: m.group(1) + "\n" + render.render_filters([by_id[i] for i in used]) + "\n          " + m.group(2), html, flags=re.S)
    write_text(f, html, newline="")
    write_text(os.path.join(out, "data", "posts.json"), render.post_index(posts, by_id))

    # 6. sitemap (chạy trong thư mục kết quả)
    subprocess.run([sys.executable, os.path.join(os.path.dirname(os.path.abspath(__file__)), "build_sitemap.py")], cwd=out, check=True, stdout=subprocess.DEVNULL)
    print(f"Đã sinh {len(posts)} bài → {out} | gỡ {len(removed)} trang cũ không còn công khai {removed[:5]}")


if __name__ == "__main__":
    main()

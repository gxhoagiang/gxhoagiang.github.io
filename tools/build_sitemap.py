#!/usr/bin/env python3
"""Sinh sitemap.xml từ các trang HTML (bỏ trang noindex, trang xác minh, 404).
lastmod: ngày đăng (bài viết) hoặc ngày commit gần nhất (trang chức năng).
    python3 tools/build_sitemap.py            # ghi sitemap.xml
    python3 tools/build_sitemap.py --check    # kiểm tra sitemap.xml đã khớp chưa"""
import glob, re, subprocess, sys
SITE = "https://gxhoagiang.github.io"

def meta(fn):
    head = re.search(r"<head>(.*?)</head>", open(fn, encoding="utf-8").read(), re.S).group(1)
    noindex = bool(re.search(r'name="robots" content="noindex', head))
    pub = re.search(r'property="article:published_time" content="(\d{4}-\d{2}-\d{2})', head)
    return noindex, pub.group(1) if pub else None

def git_date(fn):
    r = subprocess.run(["git", "log", "-1", "--format=%cs", "--", fn], capture_output=True, text=True)
    return r.stdout.strip() or None

pages, newest = [], ""
for fn in sorted(glob.glob("*.html")):
    if fn.startswith("google") or fn == "404.html": continue
    noindex, pub = meta(fn)
    if noindex: continue
    pages.append((fn, pub)); newest = max(newest, pub or "")

def lastmod(fn, pub):
    if pub: return pub
    if fn in ("index.html", "tin-tuc.html"): return newest or git_date(fn)
    return git_date(fn) or newest

core_order = ["index.html", "tin-tuc.html", "lich-cong-giao.html", "thu-vien.html", "to-chuc.html"]
pages.sort(key=lambda p: (0, core_order.index(p[0])) if p[0] in core_order else (1 if not p[1] else 2, "" if not p[1] else "".join(chr(255 - ord(c)) for c in p[1]), p[0]))
rows = []
for fn, pub in pages:
    loc = SITE + "/" if fn == "index.html" else f"{SITE}/{fn}"
    rows.append(f"  <url>\n    <loc>{loc}</loc>\n    <lastmod>{lastmod(fn, pub)}</lastmod>\n  </url>")
xml = '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n' + "\n".join(rows) + "\n</urlset>\n"
if "--check" in sys.argv:
    ok = open("sitemap.xml", encoding="utf-8").read() == xml
    print("OK" if ok else "sitemap.xml chưa khớp — chạy tools/build_sitemap.py"); sys.exit(0 if ok else 1)
import os
open("sitemap.xml.tmp", "w", encoding="utf-8").write(xml)
os.replace("sitemap.xml.tmp", "sitemap.xml")     # thay thế nguyên tử: không ghi xuyên hardlink
print(f"sitemap.xml: {len(rows)} URL")

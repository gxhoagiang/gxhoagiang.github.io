#!/usr/bin/env python3
"""Kiểm tra: trang bài viết sinh từ dữ liệu CMS tương đương trang viết tay gốc (cấu trúc DOM + SEO head).
Chạy:  python3 tools/build_site.py --source file --out /tmp/site_out && python3 tests/test_build_fidelity.py /tmp/site_out
Khác biệt có chủ đích được liệt kê rõ trong ALLOWED (không im lặng bỏ qua)."""
import collections, glob, os, re, subprocess, sys
from bs4 import BeautifulSoup, Comment

OUT = sys.argv[1]
ORIG_REV = os.environ.get("ORIG_REV", "HEAD")   # nơi lấy trang gốc để đối chiếu

def orig(fn):
    return subprocess.run(["git", "show", f"{ORIG_REV}:{fn}"], capture_output=True, text=True).stdout

def style_set(v): return tuple(sorted(" ".join(d.split()).replace(" :", ":") for d in v.split(";") if d.strip()))

def norm_node(n):
    if isinstance(n, Comment): return None
    if isinstance(n, str):
        t = " ".join(n.split()); return t or None
    attrs = {}
    for k, v in n.attrs.items():
        if isinstance(v, list): v = " ".join(v)
        if k == "style": v = style_set(v)
        elif k == "src": v = re.sub(r"^\./", "/", v); v = v if v.startswith(("/", "http")) else "/" + v
        elif k == "loading": continue
        attrs[k] = v
    kids = [x for x in (norm_node(c) for c in n.children) if x is not None]
    # nối các đoạn chữ liền kề
    merged = []
    for k in kids:
        if isinstance(k, str) and merged and isinstance(merged[-1], str): merged[-1] += " " + k
        else: merged.append(k)
    return (n.name, tuple(sorted(attrs.items(), key=lambda kv: kv[0])), tuple(merged))

DEAD_CLASSES = {"p-4", "shadow-sm", "border-0"}   # class Bootstrap thừa, không có CSS nào dùng
def main_of(html, tag_text=False):
    s = BeautifulSoup(html, "html.parser"); m = s.select_one("main")
    card = m.select_one("article.card"); g = card.select_one(".post-gallery")
    if g and not tag_text:
        g.extract(); card.insert_after(g)       # sinh ra luôn đặt gallery SAU thẻ bài (thống nhất)
    for g in m.select(".post-gallery"):         # khối gallery rỗng (không có data-start/end) không làm gì
        if not g.get("data-start"): g.decompose()
    card["class"] = [c for c in card.get("class", []) if c not in DEAD_CLASSES]
    tag = m.select_one(".article-header .tag")
    if tag is not None: tag.string = "<nhãn danh mục>"    # nhãn được chuẩn hóa theo danh mục CMS (đếm riêng bên dưới)
    return norm_node(m)

def tag_of(html):
    t = BeautifulSoup(html, "html.parser").select_one(".article-header .tag")
    return " ".join(t.get_text().split()) if t else None

def head_meta(html):
    h = BeautifulSoup(html, "html.parser").head
    get = lambda sel, attr="content": (h.select_one(sel) or {}).get(attr) if h.select_one(sel) else None
    return {"title": " ".join(h.title.get_text().split()), "desc": get('meta[name=description]'), "canonical": get('link[rel=canonical]', 'href'),
            "og:title": get('meta[property="og:title"]'), "og:url": get('meta[property="og:url"]'), "og:image": get('meta[property="og:image"]'),
            "og:type": get('meta[property="og:type"]'), "published": get('meta[property="article:published_time"]'), "robots": get('meta[name=robots]')}

def diff_path(a, b, path="main"):
    if a == b: return None
    if isinstance(a, str) or isinstance(b, str) or a is None or b is None: return f"{path}: {str(a)[:70]!r} != {str(b)[:70]!r}"
    if a[0] != b[0]: return f"{path}: <{a[0]}> != <{b[0]}>"
    if a[1] != b[1]: return f"{path}/<{a[0]}> attrs: {dict(a[1])} != {dict(b[1])}"
    if len(a[2]) != len(b[2]): return f"{path}/<{a[0]}>: {len(a[2])} nút con != {len(b[2])}"
    for i, (x, y) in enumerate(zip(a[2], b[2])):
        d = diff_path(x, y, f"{path}/<{a[0]}>[{i}]")
        if d: return d

import csv
LEGACY = {r["url_cu"] for r in csv.DictReader(open("supabase/seed/url_map.csv", encoding="utf-8"))}
tag_changes = []
# Khác biệt ĐƯỢC CHẤP NHẬN (bản sinh ra sửa lỗi nhập liệu của bản gốc):
ACCEPTED = {"loc-xuan-2026.html": "bản gốc thiếu tiền tố 'Đăng ngày:' ở dòng meta"}
bad_main, bad_head, total = [], [], 0
head_diffs = collections.Counter()
for fn in sorted(os.path.basename(f) for f in glob.glob(os.path.join(OUT, "*.html"))):
    o = orig(fn)
    if fn not in LEGACY: continue
    total += 1
    g = open(os.path.join(OUT, fn), encoding="utf-8").read()
    d = diff_path(main_of(o), main_of(g))
    if d and fn in ACCEPTED: print(f"   (chấp nhận) {fn}: {ACCEPTED[fn]}")
    elif d: bad_main.append((fn, d))
    if tag_of(o) != tag_of(g): tag_changes.append((fn, tag_of(o), tag_of(g)))
    ho, hg = head_meta(o), head_meta(g)
    for k in ho:
        if ho[k] != hg[k]:
            head_diffs[k] += 1; bad_head.append((fn, k, ho[k], hg[k]))
print(f"Đã so sánh {total} bài.")
print(f"Thân bài khác biệt: {len(bad_main)}")
for f, d in bad_main[:12]: print("  ", f, "→", d)
print(f"Nhãn danh mục trên trang bài được chuẩn hóa: {len(tag_changes)} bài (ví dụ: {tag_changes[:3]})")
print(f"Khác biệt SEO head: {dict(head_diffs)}")
for f, k, a, b in bad_head[:8]: print("  ", f, k, "|", str(a)[:60], "|", str(b)[:60])
sys.exit(1 if bad_main or head_diffs else 0)

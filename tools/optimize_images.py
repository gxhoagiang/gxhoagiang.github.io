#!/usr/bin/env python3
"""Tối ưu ảnh: tạo bản WebP nhiều cỡ (img/opt/), rồi ghi srcset + kích thước thật vào ảnh bìa các trang bài viết.
Ảnh gốc KHÔNG bị sửa.
    python3 tools/optimize_images.py            # tạo ảnh + cập nhật HTML
    python3 tools/optimize_images.py --check    # chỉ kiểm tra (dùng trong CI)
Idempotent."""
import glob, json, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from PIL import Image, ImageOps
from tools.cms import images as I

WIDTHS = (320, 640, 1024)
QUALITY = 76
check_only = "--check" in sys.argv
changes = []

def make(src, stem, widths, alpha=False):
    im = ImageOps.exif_transpose(Image.open(src)).convert("RGBA" if alpha else "RGB")
    done = []
    for w in widths:
        w = min(w, im.width)
        if w in done: continue
        done.append(w)
        out = f"{I.OPT}/{stem}-{w}.webp"
        if os.path.exists(out) and os.path.getmtime(out) >= os.path.getmtime(src): continue
        changes.append(out)
        if check_only: continue
        os.makedirs(I.OPT, exist_ok=True)
        im.resize((w, round(im.height * w / im.width)), Image.LANCZOS).save(out, "WEBP", quality=QUALITY, method=6)
    return sorted(done)

manifest = {}
covers = {p["cover_image_url"].lstrip("/") for p in json.load(open("supabase/seed/legacy_posts.json", encoding="utf-8")) if p.get("cover_image_url")}
for src in sorted(covers):
    if os.path.isfile(src):
        stem = os.path.splitext(os.path.basename(src))[0]
        manifest["/" + src] = {"stem": stem, "widths": make(src, stem, WIDTHS)}
make("img/logo.png", "logo", (96, 192), alpha=True)
make("img/background.jpg", "background", (799,))
mp = f"{I.OPT}/manifest.json"
new_manifest = json.dumps(manifest, indent=0, ensure_ascii=False)
if not os.path.exists(mp) or open(mp, encoding="utf-8").read() != new_manifest:
    changes.append(mp)
    if not check_only: open(mp, "w", encoding="utf-8").write(new_manifest)
I._manifest = manifest

TAG = re.compile(r"<img\b(?:[^>\"']|\"[^\"]*\"|'[^']*')*?class=\"article-img\"(?:[^>\"']|\"[^\"]*\"|'[^']*')*>", re.S)
def fix(tag):
    a = I.parse_attrs(tag)
    if "src" not in a: return tag
    new = I.cover_attrs(a["src"], a.get("alt", ""))
    return I.build_tag(new)

pages = 0
for f in sorted(glob.glob("*.html")):
    s = open(f, encoding="utf-8", newline="").read()
    o = TAG.sub(lambda m: fix(m.group(0)), s)
    if o != s:
        pages += 1
        if not check_only: open(f, "w", encoding="utf-8", newline="").write(o)
total = sum(os.path.getsize(x) for x in glob.glob(f"{I.OPT}/*.webp")) if os.path.isdir(I.OPT) else 0
print(f"{'Cần' if check_only else 'Đã'} tạo/cập nhật {len(changes)} tệp, {pages} trang | {I.OPT}: {total/1048576:.1f} MB")
sys.exit(1 if check_only and (changes or pages) else 0)

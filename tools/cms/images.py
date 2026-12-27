"""Ảnh bìa: danh sách bản WebP nhiều cỡ (img/opt/manifest.json) -> srcset, kích thước thật, dựng thẻ <img> theo thứ tự cố định.
Dùng chung cho tools/optimize_images.py (trang viết tay) và tools/cms/render.py (trang sinh từ CMS)."""
import json, os, re
from PIL import Image

OPT = "img/opt"
ORDER = ["src", "srcset", "sizes", "alt", "class", "width", "height", "loading", "decoding", "fetchpriority"]
SIZES_ARTICLE = "(min-width: 48rem) 704px, 100vw"
SIZES_CARD = "(min-width: 64rem) 22rem, (min-width: 40rem) 45vw, 7rem"
SIZES_HERO = "(min-width: 64rem) 36rem, 92vw"

_manifest = None
def manifest():
    global _manifest
    if _manifest is None:
        p = f"{OPT}/manifest.json"
        _manifest = json.load(open(p, encoding="utf-8")) if os.path.exists(p) else {}
    return _manifest

def norm(url): return "/" + re.sub(r"^(\./|/)", "", url or "")

def local_size(url):
    f = norm(url).lstrip("/")
    if url.startswith("http") or not os.path.isfile(f): return None
    return Image.open(f).size

def srcset(url, include_original=False, max_w=None):
    """Chuỗi srcset từ các bản WebP; include_original=True thêm ảnh gốc làm bậc cao nhất."""
    m = manifest().get(norm(url))
    if not m: return None
    parts = [f"/{OPT}/{m['stem']}-{w}.webp {w}w" for w in m["widths"] if not max_w or w <= max_w]
    if include_original:
        size = local_size(url)
        if size and size[0] > max(m["widths"]): parts.append(f"{norm(url)} {size[0]}w")
    return ", ".join(parts) or None

def thumb(url, width=640):
    m = manifest().get(norm(url))
    if not m: return url
    w = min(m["widths"], key=lambda x: (abs(x - width), x))
    return f"/{OPT}/{m['stem']}-{w}.webp"

def parse_attrs(tag):
    inner = re.sub(r"^<img\b|\s*/?>$", "", tag.strip(), flags=re.S)
    return {k: (v if v is not None else "") for k, v in re.findall(r'([a-zA-Z][\w-]*)(?:="([^"]*)")?', inner)}

def build_tag(attrs):
    keys = [k for k in ORDER if k in attrs] + [k for k in attrs if k not in ORDER]
    return "<img " + " ".join(f'{k}="{attrs[k]}"' for k in keys) + " />"

def cover_attrs(url, alt, cls="article-img"):
    a = {"src": url, "alt": alt, "class": cls, "decoding": "async", "fetchpriority": "high"}
    ss = srcset(url, include_original=True)
    if ss: a["srcset"], a["sizes"] = ss, SIZES_ARTICLE
    size = local_size(url)
    if size: a["width"], a["height"] = str(size[0]), str(size[1])
    return a

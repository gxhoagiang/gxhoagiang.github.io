#!/usr/bin/env python3
"""Chuẩn hóa <head> cho mọi trang: meta description, canonical, Open Graph, Twitter Card, JSON-LD,
khối biểu tượng/manifest và font. Chạy lại bao nhiêu lần cũng cho cùng kết quả (idempotent).

    python3 tools/seo_apply.py            # áp dụng
    python3 tools/seo_apply.py --check    # chỉ kiểm tra: không ghi, thoát mã 1 nếu cần thay đổi

Dữ liệu bài viết (tiêu đề, mô tả, ảnh, ngày) lấy từ các thẻ trong tin-tuc.html.
Cùng khuôn mẫu này sẽ được trình sinh trang từ CMS (tools/build_site.py) dùng lại.
"""
import glob, html, json, os, re, sys
from bs4 import BeautifulSoup

SITE = "https://gxhoagiang.github.io"
SITE_NAME = "Giáo Xứ Hòa Giang"
DEFAULT_IMG = "img/og-default.jpg"
THEME = "#0b1d3a"

# Trang chức năng: (mô tả, noindex?)
CORE = {
 "index.html": ("Website chính thức của Giáo Xứ Hòa Giang – Xứ Đoàn Phê-rô Đoàn Công Quý, Giáo phận Long Xuyên: tin tức, thông báo, lịch phụng vụ và hình ảnh sinh hoạt giáo xứ.", False),
 "tin-tuc.html": ("Tin tức, thông báo phụng vụ và hoạt động mới nhất của Giáo Xứ Hòa Giang, Xứ Đoàn Phê-rô Đoàn Công Quý.", False),
 "lich-cong-giao.html": ("Lịch phụng vụ và giờ lễ của Giáo Xứ Hòa Giang: Thánh Lễ Chúa Nhật, lễ ngày thường và các giờ sinh hoạt.", False),
 "thu-vien.html": ("Thư viện hình ảnh sinh hoạt của Giáo Xứ Hòa Giang: lễ lạc, trại hè, thiếu nhi và các hoạt động cộng đoàn.", False),
 "to-chuc.html": ("Cơ cấu tổ chức Xứ Đoàn Phê-rô Đoàn Công Quý, Giáo Xứ Hòa Giang: Ban Điều Hành, các ban và đoàn sinh.", False),
 "doan-sinh.html": ("Danh sách các lớp giáo lý và đoàn sinh của Xứ Đoàn Phê-rô Đoàn Công Quý, Giáo Xứ Hòa Giang.", False),
 "truong-xu-doan.html": ("Giới thiệu Trưởng Xứ Đoàn Phê-rô Đoàn Công Quý, Giáo Xứ Hòa Giang.", False),
 "ban-sinh-hoat.html": ("Giới thiệu Ban Sinh Hoạt của Xứ Đoàn Phê-rô Đoàn Công Quý, Giáo Xứ Hòa Giang.", False),
 "ban-truyen-thong.html": ("Giới thiệu Ban Truyền Thông của Giáo Xứ Hòa Giang: chuyên trách hình ảnh, tin tức và website giáo xứ.", False),
 "dong-gop.html": ("Trang Đóng Góp & Ủng Hộ Trực Tuyến của Giáo Xứ Hòa Giang đang được nâng cấp.", False),
 "thu-quy.html": ("Công khai sổ quỹ đóng góp của Giáo Xứ Hòa Giang theo từng tài khoản.", False),
 "to-chuc1.html": ("Trang đang cập nhật của Giáo Xứ Hòa Giang.", True),
}
SKIP = {"google815227d00e95f80d.html", "404.html"}

HOME_JSONLD = {
 "@context": "https://schema.org", "@type": "Church", "name": SITE_NAME,
 "alternateName": "Xứ Đoàn Phê-rô Đoàn Công Quý", "url": SITE + "/",
 "logo": SITE + "/img/logo.png", "image": SITE + "/" + DEFAULT_IMG,
 "email": "gxhoagiang1997@gmail.com",
 "address": {"@type": "PostalAddress", "streetAddress": "128 tổ 5, ấp Kinh I", "addressLocality": "xã Hòa Điền",
             "addressRegion": "tỉnh An Giang", "addressCountry": "VN"},
 "parentOrganization": {"@type": "Organization", "name": "Giáo phận Long Xuyên"},
 "sameAs": ["https://www.facebook.com/gxhoagiangxdpherodoancongquy", "https://www.youtube.com/@giaoxuhoagiang1997", "https://www.tiktok.com/@gxhoagiang"],
}

def esc(s): return html.escape(s, quote=True)
def one_line(s): return " ".join(s.split())
def clip(s, n=158):
    s = one_line(s)
    if len(s) <= n: return s
    cut = s[:n].rsplit(" ", 1)[0].rstrip(" ,;:-–")
    return cut + "…"
def iso_date(d):
    m = re.search(r"(\d{1,2})/(\d{1,2})/(\d{4})", d or "")
    return f"{m.group(3)}-{int(m.group(2)):02d}-{int(m.group(1)):02d}" if m else None
def abs_url(path):
    if path.startswith("https://"): return path
    return SITE + "/" + path.lstrip("./").lstrip("/")

def load_articles():
    soup = BeautifulSoup(open("tin-tuc.html", encoding="utf-8").read(), "lxml")
    out = {}
    for c in soup.select(".card"):
        a = c.select_one(".card-title a") or c.select_one("a[href]")
        if not a: continue
        f = os.path.basename(a["href"].split("#")[0])
        t = lambda sel: one_line(c.select_one(sel).get_text()) if c.select_one(sel) else ""
        img = c.select_one("img")
        img_src = (img.get("src") if img else "") or ""
        img_src = re.sub(r"^(\./|/)", "", img_src)
        m = re.match(r"img/opt/(.+)-\d+\.webp$", img_src)      # thẻ tin dùng ảnh nhỏ; ảnh chia sẻ (og:image) luôn phải là ảnh GỐC lớn
        if m:
            mp = "img/opt/manifest.json"
            if os.path.exists(mp):
                for k, v in json.load(open(mp, encoding="utf-8")).items():
                    if v["stem"] == m.group(1): img_src = k.lstrip("/"); break
        out[f] = dict(title=one_line(a.get_text()), desc=t(".card-desc"), tag=t(".tag"), date=iso_date(t(".card-date")),
                      img=img_src if img_src and os.path.exists(img_src) else DEFAULT_IMG)
    return out

ICONS = """<!-- icons:start -->
    <link rel="icon" href="./favicon/favicon.ico" sizes="any" />
    <link rel="icon" type="image/png" sizes="32x32" href="./favicon/favicon-32x32.png" />
    <link rel="icon" type="image/png" sizes="96x96" href="./favicon/favicon-96x96.png" />
    <link rel="icon" type="image/png" sizes="16x16" href="./favicon/favicon-16x16.png" />
    <link rel="apple-touch-icon" sizes="180x180" href="./favicon/apple-icon-180x180.png" />
    <link rel="manifest" href="./favicon/manifest.json" />
    <meta name="theme-color" content="%s" />
    <meta name="msapplication-TileColor" content="%s" />
    <meta name="msapplication-TileImage" content="./favicon/ms-icon-144x144.png" />
    <!-- icons:end -->""" % (THEME, THEME)

FONTS = """<!-- fonts:start -->
    <link rel="preload" href="/fonts/inter-latin-wght-normal.woff2" as="font" type="font/woff2" crossorigin />
    <link rel="preload" href="/fonts/inter-vietnamese-wght-normal.woff2" as="font" type="font/woff2" crossorigin />
    <link rel="preload" href="/fonts/playfair-display-latin-wght-normal.woff2" as="font" type="font/woff2" crossorigin />
    <link rel="preload" href="/fonts/playfair-display-vietnamese-wght-normal.woff2" as="font" type="font/woff2" crossorigin />
    <!-- fonts:end -->"""

def seo_block(fn, title, desc, image, kind, published, section, noindex):
    url = SITE + "/" if fn == "index.html" else f"{SITE}/{fn}"
    img = abs_url(image)
    L = ['<!-- seo:start -->',
         f'    <meta name="description" content="{esc(desc)}" />',
         f'    <link rel="canonical" href="{url}" />',
         '    <meta name="robots" content="%s" />' % ("noindex,follow" if noindex else "index,follow,max-image-preview:large"),
         f'    <meta property="og:site_name" content="{SITE_NAME}" />',
         '    <meta property="og:locale" content="vi_VN" />',
         f'    <meta property="og:type" content="{kind}" />',
         f'    <meta property="og:title" content="{esc(title)}" />',
         f'    <meta property="og:description" content="{esc(desc)}" />',
         f'    <meta property="og:url" content="{url}" />',
         f'    <meta property="og:image" content="{img}" />',
         f'    <meta property="og:image:alt" content="{esc(title)}" />',
         '    <meta name="twitter:card" content="summary_large_image" />',
         f'    <meta name="twitter:title" content="{esc(title)}" />',
         f'    <meta name="twitter:description" content="{esc(desc)}" />',
         f'    <meta name="twitter:image" content="{img}" />']
    if kind == "article":
        if published: L.append(f'    <meta property="article:published_time" content="{published}T00:00:00+07:00" />')
        if section: L.append(f'    <meta property="article:section" content="{esc(section)}" />')
    ld = None
    if fn == "index.html": ld = HOME_JSONLD
    elif kind == "article":
        ld = {"@context": "https://schema.org", "@type": "NewsArticle", "headline": title[:110], "description": desc,
              "image": [img], "mainEntityOfPage": {"@type": "WebPage", "@id": url}, "inLanguage": "vi",
              "author": {"@type": "Organization", "name": SITE_NAME},
              "publisher": {"@type": "Organization", "name": SITE_NAME, "logo": {"@type": "ImageObject", "url": SITE + "/img/logo.png"}}}
        if published: ld["datePublished"] = published; ld["dateModified"] = published
    if ld:
        L.append('    <script type="application/ld+json">' + json.dumps(ld, ensure_ascii=False).replace("</", "<\\/") + "</script>")
    L.append("    <!-- seo:end -->")
    return "\n".join(L)

def head_block(fn, title, desc, image, kind="website", published=None, section=None, noindex=False):
    """Khối <title> + SEO + biểu tượng + font. Dùng chung cho trang viết tay và trang sinh từ CMS."""
    return "\n    ".join([f"<title>{esc(title)}</title>", seo_block(fn, title, desc, image, kind, published, section, noindex), ICONS, FONTS])

# Những thứ sẽ bị gỡ khỏi <head> trước khi chèn lại bản chuẩn
STRIP = [
 r"<!--\s*seo:start\s*-->.*?<!--\s*seo:end\s*-->", r"<!--\s*icons:start\s*-->.*?<!--\s*icons:end\s*-->", r"<!--\s*fonts:start\s*-->.*?<!--\s*fonts:end\s*-->",
 r"<!--[^>]*?(?:favicon|Favicon|Apple Touch|icon)[^>]*?-->", r"<!--\s*-->",
 r"<link\b[^>]*\brel=\"(?:apple-touch-icon|icon|manifest|preconnect|canonical)\"[^>]*>",
 r"<link\b[^>]*\bhref=\"https://fonts\.googleapis\.com[^>]*>",
 r"<meta\b[^>]*\bname=\"(?:msapplication-TileColor|msapplication-TileImage|theme-color|description|robots|twitter:[a-z:]+)\"[^>]*>",
 r"<meta\b[^>]*\bproperty=\"(?:og|article):[a-z_:]+\"[^>]*>",
]

def process(fn, articles, check):
    src = open(fn, encoding="utf-8", newline="").read()
    m = re.search(r"<head>(.*?)</head>", src, re.S)
    if not m: return None
    nl = "\r\n" if src.count("\r\n") > src.count("\n") / 2 else "\n"   # giữ kiểu xuống dòng của từng file
    head = m.group(1).replace("\r\n", "\n")
    tm = re.search(r"<title>(.*?)</title>", head, re.S)
    title = one_line(html.unescape(tm.group(1)))
    for pat in STRIP: head = re.sub(pat, "", head, flags=re.S)
    head = re.sub(r"<title>.*?</title>", "", head, flags=re.S)

    noindex = False
    if fn in articles:
        a = articles[fn]; kind = "article"; desc = clip(a["desc"] or title); image = a["img"]; published = a["date"]; section = a["tag"]
    else:
        desc, noindex = CORE.get(fn, (title, False)); kind = "website"; image = DEFAULT_IMG; published = None; section = None
        desc = clip(desc)
    block = head_block(fn, title, desc, image, kind, published, section, noindex)
    head = re.sub(r"\n\s*\n+", "\n", head).rstrip()
    # chèn ngay sau viewport (hoặc sau charset)
    anchor = re.search(r"<meta\b[^>]*name=\"viewport\"[^>]*>", head)
    if not anchor: raise SystemExit(f"{fn}: thiếu meta viewport")
    new_head = head[:anchor.end()] + "\n    " + block + head[anchor.end():] + "\n  "
    if nl == "\r\n": new_head = new_head.replace("\n", "\r\n")
    out = src[:m.start(1)] + new_head + src[m.end(1):]
    if out != src and not check:
        open(fn, "w", encoding="utf-8", newline="").write(out)
    return out != src

if __name__ == "__main__":
    check = "--check" in sys.argv
    arts = load_articles(); changed = []; skipped = []
    for fn in sorted(glob.glob("*.html")):
        if fn in SKIP: continue
        r = process(fn, arts, check)
        if r is None: skipped.append(fn)
        elif r: changed.append(fn)
    print(f"{'Cần cập nhật' if check else 'Đã cập nhật'}: {len(changed)} trang | bài trong tin-tuc: {len(arts)} | bỏ qua: {skipped}")
    sys.exit(1 if check and changed else 0)

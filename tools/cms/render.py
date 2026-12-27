"""Dựng HTML từ dữ liệu bài viết (cùng markup với các trang viết tay hiện có)."""
import html
import os
import json
from datetime import datetime, timedelta, timezone

from tools import seo_apply
from tools.cms import images as I
from tools.cms.sanitize import clean_html

TZ = timezone(timedelta(hours=7))          # giờ Việt Nam
SUFFIX = " - Giáo Xứ Hòa Giang"
esc = html.escape


def parse_ts(value):
    return datetime.fromisoformat(value.replace("Z", "+00:00")).astimezone(TZ)


def date_vi(value):
    return parse_ts(value).strftime("%d/%m/%Y")


def page_title(post):
    return post.get("seo_title") or (post["title"] + SUFFIX)


def description(post):
    return post.get("seo_description") or post.get("excerpt") or post["title"]


def render_article(post, category_name):
    """Trang bài viết hoàn chỉnh."""
    fn = post["slug"] + ".html"
    title = page_title(post)
    head = seo_apply.head_block(
        fn, title, seo_apply.clip(description(post)), post.get("cover_image_url") or seo_apply.DEFAULT_IMG,
        "article", parse_ts(post["published_at"]).strftime("%Y-%m-%d"), category_name, False)

    cover = ""
    if post.get("cover_image_url"):
        attrs = I.cover_attrs(esc(post["cover_image_url"]), esc(post.get("cover_image_alt") or post["title"]))
        cover = "        " + I.build_tag(attrs) + "\n\n"
    body = clean_html(post.get("content_html") or "")
    if body.strip() and not post.get("legacy_path") and "article-content" not in body:   # bài mới (trình soạn thảo): bọc để có kiểu chữ chuẩn
        body = f'        <div class="article-content cms-body">\n{body}\n        </div>'
    gallery = ""
    if post.get("gallery_start") and post.get("gallery_end"):
        gallery = f'      <div class="post-gallery" data-start="{post["gallery_start"]}" data-end="{post["gallery_end"]}"></div>\n'
    h1 = post.get("heading") or post["title"]
    source = f' | Nguồn: {esc(post["source_name"])}' if post.get("source_name") else ""

    return f'''<!doctype html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    {head}
    <link rel="stylesheet" href="css/style.css" />
  </head>
  <body>
    <!-- Trang này được sinh tự động từ CMS (tools/build_site.py). Hãy sửa bài trong trang quản trị, không sửa file này. -->
    <header id="header-placeholder"></header>

    <main class="container section-padding article-container">
      <a href="tin-tuc.html" class="back-link">&larr; Quay lại danh sách tin tức</a>

      <article class="card article-card">
        <div class="article-header">
          <span class="tag">{esc(category_name or "Tin Giáo Xứ")}</span>
          <h1 class="article-title">{esc(h1)}</h1>
          <p class="article-meta">Đăng ngày: {date_vi(post["published_at"])}{source} | #gxhoagiang</p>
        </div>

{cover}{body}
      </article>
{gallery}    </main>

    <footer id="footer-placeholder"></footer>

    <script src="js/script.js" defer></script>
  </body>
</html>
'''


def render_card(post, category_name, category_slug):
    url = post["slug"] + ".html"
    img = ""
    if post.get("cover_image_url"):
        cu = post["cover_image_url"]
        attrs = {"src": esc(I.thumb(cu)), "alt": "", "class": "card-img", "width": "640", "height": "400", "loading": "lazy", "decoding": "async"}
        ss = I.srcset(cu)
        if ss: attrs["srcset"], attrs["sizes"] = ss, I.SIZES_CARD
        img = (f'          <a href="{url}" class="card-media" tabindex="-1" aria-hidden="true">\n            '
               + I.build_tag(attrs) + "\n          </a>\n")
    return f'''        <article class="card" data-category="{esc(category_slug or "tin-tuc")}">
{img}          <div class="card-body">
            <span class="tag">{esc(category_name or "Tin Giáo Xứ")}</span>
            <h3 class="card-title">
              <a href="{url}">{esc(post["title"])}</a>
            </h3>
            <p class="card-desc">{esc(post.get("excerpt") or "")}</p>
            <p class="card-date">{date_vi(post["published_at"])}</p>
            <a href="{url}" class="card-link" tabindex="-1" aria-hidden="true">Xem Chi Tiết &rarr;</a>
          </div>
        </article>'''


def render_filters(categories_in_use):
    btns = ['          <button class="filter-btn active" data-filter="all">Tất cả</button>']
    for c in categories_in_use:
        btns.append(f'          <button class="filter-btn" data-filter="{esc(c["slug"])}">{esc(c["name"])}</button>')
    return "\n".join(btns)


def post_index(posts, cats_by_id):
    """data/posts.json: chỉ trường công khai, đủ cho trang chủ/tìm kiếm."""
    out = []
    for p in posts:
        c = cats_by_id.get(p.get("category_id")) or {}
        out.append({
            "slug": p["slug"], "url": p["slug"] + ".html", "title": p["title"], "excerpt": p.get("excerpt") or "",
            "category": c.get("name") or "Tin Giáo Xứ", "category_slug": c.get("slug") or "tin-giao-xu",
            "published_at": p["published_at"], "date": date_vi(p["published_at"]),
            "cover": p.get("cover_image_url") or "", "thumb": I.thumb(p.get("cover_image_url") or ""), "srcset": I.srcset(p.get("cover_image_url") or "") or "", "cover_alt": p.get("cover_image_alt") or p["title"],
        })
    return json.dumps({"generated_at": datetime.now(TZ).isoformat(timespec="seconds"), "posts": out}, ensure_ascii=False, separators=(",", ":"))

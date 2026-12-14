#!/usr/bin/env python3
"""Một lần: chuyển inline style của các trang chức năng sang class/selector có tên.
CSS của mỗi quy tắc được sinh TRỰC TIẾP từ inline style gốc (tránh gõ nhầm).
Cách dùng: python3 tools/migrations/inline_styles_pages.py"""
import re, sys, collections

PAGES = ['index.html','tin-tuc.html','lich-cong-giao.html','to-chuc.html','doan-sinh.html',
         'truong-xu-doan.html','ban-sinh-hoat.html','ban-truyen-thong.html','thu-vien.html','thu-quy.html']
TAG = re.compile(r'<([a-zA-Z][a-zA-Z0-9]*)((?:[^>"\']|"[^"]*"|\'[^\']*\')*)>')
STYLE = re.compile(r'\s+style="([^"]*)"'); CLASS = re.compile(r'\bclass="([^"]*)"'); ID = re.compile(r'\bid="([^"]*)"')
norm = lambda s: ' '.join(s.replace('&quot;', '"').replace('\n', ' ').split()).rstrip(';')

# (tag, lớp bắt buộc|None, tiền tố style chuẩn hóa) -> ('strip',) | ('class', tên[, extra_classes]) | ('id',) | ('utils', [lớp])
RULES = [
 ('a', None, 'text-decoration: none; color: inherit', ('strip',)),                      # trùng luật `a` toàn cục
 ('p', 'dir-name', 'font-size: 1.05rem', ('utils', ['u-fs-105'])),
 ('p', 'dir-desc', 'margin-top: 6px', ('utils', ['u-mt-6'])),
 ('article', 'card', 'padding: 30px', ('utils', ['article-card'])),
 ('h1', 'article-title', 'font-size: 1.8rem; margin-top: 10px', ('utils', [])),
 ('div', 'article-content', 'font-size: 1.05rem; line-height: 1.7; color: #333', ('utils', [])),
 ('div', 'article-content', 'font-size: 1.05rem; line-height: 1.7; color: #333; margin-top: 10px', ('utils', ['u-mt-10'])),
 ('p', None, 'margin-bottom: 15px', ('utils', ['u-mb-15'])),
 ('p', None, 'margin-bottom: 20px', ('utils', ['u-mb-20'])),
 ('h3', None, 'color: var(--navy-blue); margin-bottom: 12px; font-size: 1.05rem', ('class', 'article-subheading-sm')),
 ('div', None, 'display: flex; flex-direction: column; align-items: center; text-align: center !important', ('class', 'page-intro')),
 ('h1', 'card-title', 'text-align: center !important; width: 100% !important', ('class', 'page-intro-title')),
 ('p', None, 'text-align: center !important; width: 100% !important; color: #666; margin: 0 0 6px 0', ('class', 'page-intro-lead')),
 ('p', None, 'text-align: center !important; width: 100% !important; color: #666; margin: 0', ('class', 'page-intro-sub')),
 ('p', None, 'text-align: center !important; max-width: 620px', ('class', 'page-intro-note')),
 ('section', 'schedule-section', 'margin-top: 35px', ('utils', ['u-mt-35'])),
 ('li', None, 'color: red; text-align: center; font-weight: 600', ('class', 'schedule-alert')),
 ('div', None, 'margin-top: 30px; text-align: center', ('utils', ['u-mt-30', 'u-center'])),
 ('article', 'info-box', 'padding: 30px', ('utils', ['u-p-30'])),
 ('section', 'container', 'padding-top: 20px; padding-bottom: 30px', ('class', 'home-news')),
 ('div', None, 'text-align: center; margin-bottom: 30px', ('class', 'section-intro')),
 ('h2', None, 'color: var(--navy-blue); font-family: "Playfair Display"', ('class', 'section-intro-title')),
 ('div', None, 'text-align: center; margin: 40px 0 20px 0', ('class', 'home-calendar-link')),
 ('a', None, 'color: #0f2b5c; font-weight: bold; font-size: 1.05rem', ('class', 'btn-calendar')),
 ('div', None, 'text-align: center; margin: 10px 0 25px 0', ('class', 'page-hero')),
 ('h1', None, 'color: var(--navy-blue); font-size: 2rem; font-family: "Playfair Display"', ('class', 'page-hero-title')),
 ('p', None, 'color: #666; font-size: 15px', ('class', 'page-hero-sub')),
 ('div', 'news-filter-wrapper', 'margin: 0 auto 35px auto', ('class', 'news-filter-wrapper--page')),
 ('div', None, 'position: relative; margin-bottom: 18px; width: 70%', ('class', 'news-search')),
 ('input', None, 'width: 100%; padding: 16px 20px 16px 50px', ('class', 'news-search-input')),
 ('div', None, 'display: none; position: absolute; top: calc(100% - 5px)', ('class', 'news-suggestions')),
 ('div', None, 'display: flex; flex-wrap: nowrap; justify-content: center; gap: 10px', ('class', 'news-filter-bar')),
 ('div', 'page-header', 'text-align: center; margin-bottom: 30px', ('class', 'page-header--lg')),
 ('div', 'page-header', 'text-align: center; margin-bottom: 25px', ('class', 'page-header--md')),
 ('h1', None, 'color: var(--navy-blue); font-size: 2rem; margin-bottom: 10px', ('class', 'page-header-title--lg')),
 ('h1', None, 'color: var(--navy-blue); font-size: 1.8rem; margin-bottom: 8px', ('class', 'page-header-title--md')),
 ('p', None, 'color: #666; font-size: 0.95rem; max-width: 600px; margin: 0 auto', ('class', 'page-header-sub--narrow')),
 ('p', None, 'color: #666', ('class', 'page-header-sub')),
]
DEAD = {'flex-wrap: nowrap'}   # bị `#filter-container{flex-wrap: wrap !important}` đè từ trước
css_out = collections.OrderedDict(); stats = collections.Counter()

def rewrite(m):
    tag, attrs = m.group(1).lower(), m.group(2)
    sm = STYLE.search(attrs)
    if not sm: return m.group(0)
    st = norm(sm.group(1)); cm = CLASS.search(attrs); classes = cm.group(1).split() if cm else []
    for t, c, prefix, action in sorted(RULES, key=lambda r: -len(r[2])):  # luật dài (cụ thể) trước
        if t == tag and (c is None or c in classes) and st.startswith(prefix):
            break
    else:
        stats['kept'] += 1; return m.group(0)
    new = STYLE.sub('', attrs, count=1)
    kind = action[0]
    add = []
    if kind == 'utils': add = action[1]
    elif kind == 'class':
        add = [action[1]]
        decls = [d.strip() for d in sm.group(1).replace('&quot;', '"').replace('\n', ' ').split(';') if d.strip()]
        decls = [' '.join(d.split()) for d in decls if ' '.join(d.split()) not in DEAD]
        css_out.setdefault(action[1], decls)
    stats[kind] += 1
    if add:
        if cm:
            new = CLASS.sub('class="%s"' % ' '.join(classes + [a for a in add if a not in classes]), new, count=1)
        else:
            new = ' class="%s"' % ' '.join(add) + new
    return f'<{m.group(1)}{new}>'

for f in PAGES:
    s = open(f, encoding='utf-8', newline='').read()
    o = TAG.sub(rewrite, s)
    if o != s: open(f, 'w', encoding='utf-8', newline='').write(o)
open('/tmp/generated_page_rules.css', 'w', encoding='utf-8').write(
    ''.join(f".{n} {{\n" + ''.join(f"  {d};\n" for d in ds) + "}\n\n" for n, ds in css_out.items()))
print(dict(stats), '| lớp sinh CSS:', len(css_out))

#!/usr/bin/env python3
"""Một lần: chuyển inline style lặp lại trong các bài viết sang class (css/src/pages/article.css + utilities/spacing.css).
Chỉ thay thuộc tính style/class trong thẻ mở; không định dạng lại phần còn lại của file.
Cách dùng: python3 tools/migrations/inline_styles_articles.py [--dry]
Những style không có trong bảng ánh xạ được giữ nguyên inline."""
import re, sys, glob, collections

CORE = {'index.html','tin-tuc.html','thu-vien.html','lich-cong-giao.html','to-chuc.html','to-chuc1.html',
        'dong-gop.html','doan-sinh.html','truong-xu-doan.html','thu-quy.html','ban-sinh-hoat.html','ban-truyen-thong.html'}

def decls(style):
    out = []
    for d in style.replace('\n', ' ').split(';'):
        d = d.strip()
        if not d: continue
        k, v = d.split(':', 1)
        out.append(f"{k.strip().lower()}:{' '.join(v.split())}")
    return frozenset(out)

D = decls
# (tag, class cần có hoặc None, tập khai báo) -> class thêm vào
COMPONENT = [
 ('article', None, D('padding: 30px'), ['article-card']),
 ('h1', 'article-title', D('font-size: 1.8rem; margin-top: 10px'), []),
 ('div', 'article-content', D('font-size: 1.05rem; line-height: 1.7; color: #333'), []),
 ('div', 'prize-box', D('background-color: #f8f9fa; border: 1px solid #d1d5db; padding: 20px; border-radius: 8px; margin-bottom: 20px'), []),
 ('div', 'prize-box', D('background-color: #f8f9fa; border: 1px solid #d1d5db; padding: 20px; border-radius: 8px; margin: 20px 0'), ['u-my-20']),
 ('div', 'notice-box', D('background-color: #f8f9fa; border-left: 4px solid var(--navy-blue); padding: 15px; margin-top: 20px; border-radius: 4px'), []),
 ('div', None, D('background: #fdfaf6; border-left: 4px solid #27ae60; padding: 20px; margin: 20px 0; border-radius: 0 8px 8px 0'), ['callout-success']),
 ('h3', None, D('color: var(--navy-blue); margin-bottom: 12px; font-size: 1.15rem'), ['article-subheading']),
 ('h3', None, D('color: var(--navy-blue); margin: 25px 0 10px 0'), ['article-section-heading']),
]
# ảnh chính: mọi biến thể margin khác nhau đều không có tác dụng thật (xem article.css)
IMG_IMPORTANT = {'width:100% !important','height:auto !important','object-fit:contain !important'}
IMG_DEAD = {'border-radius:8px','margin-top:15px','margin-bottom:10px','margin-bottom:25px','margin-bottom:20px'}

UTIL = {
 'margin-bottom:0':'u-mb-0','margin-bottom:0px':'u-mb-0','margin-bottom:5px':'u-mb-5','margin-bottom:8px':'u-mb-8','margin-bottom:10px':'u-mb-10',
 'margin-bottom:12px':'u-mb-12','margin-bottom:15px':'u-mb-15','margin-bottom:20px':'u-mb-20',
 'margin-top:5px':'u-mt-5','margin-top:10px':'u-mt-10','margin-top:15px':'u-mt-15','margin-top:20px':'u-mt-20','margin-top:25px':'u-mt-25',
 'margin:5px 0':'u-my-5','margin:20px 0':'u-my-20',
 'padding-left:0':'u-pl-0','padding-left:20px':'u-pl-20',
 'text-align:center':'u-center','text-align:right':'u-right',
 'font-weight:600':'u-fw-600','font-weight:bold':'u-fw-bold','font-style:italic':'u-italic',
 'line-height:1.6':'u-lh-16','list-style:none':'u-list-none',
}

TAG = re.compile(r'<([a-zA-Z][a-zA-Z0-9]*)((?:[^>"\']|"[^"]*"|\'[^\']*\')*)>')
STYLE = re.compile(r'\s+style="([^"]*)"')
CLASS = re.compile(r'\bclass="([^"]*)"')

stats = collections.Counter()

def rewrite(m):
    tag, attrs = m.group(1).lower(), m.group(2)
    sm = STYLE.search(attrs)
    if not sm: return m.group(0)
    ds = decls(sm.group(1))
    cm = CLASS.search(attrs); classes = cm.group(1).split() if cm else []
    add = None
    if tag == 'img' and 'article-img' in classes and IMG_IMPORTANT <= ds and ds - IMG_IMPORTANT <= IMG_DEAD:
        add = []
    if add is None:
        for t, c, dset, extra in COMPONENT:
            if t == tag and (c is None or c in classes) and ds == dset:
                add = extra; break
    if add is None and ds and all(d in UTIL for d in ds):
        add = [UTIL[d] for d in sorted(ds, key=lambda x: list(UTIL).index(x))]
        stats['utility'] += 1
    elif add is not None:
        stats['component'] += 1
    if add is None:
        stats['kept_inline'] += 1
        return m.group(0)
    new_attrs = STYLE.sub('', attrs, count=1)
    if add:
        if cm:
            merged = classes + [a for a in add if a not in classes]
            new_attrs = CLASS.sub(f'class="{" ".join(merged)}"', new_attrs, count=1)
        else:
            new_attrs = f' class="{" ".join(add)}"' + new_attrs
    return f'<{m.group(1)}{new_attrs}>'

dry = '--dry' in sys.argv
changed = 0
for f in sorted(glob.glob('*.html')):
    if f in CORE or f.startswith('google'): continue
    src = open(f, encoding='utf-8', newline='').read()
    out = TAG.sub(rewrite, src)
    if out != src:
        changed += 1
        if not dry: open(f, 'w', encoding='utf-8', newline='').write(out)
print(dict(stats), 'files changed:', changed, '(dry run)' if dry else '')

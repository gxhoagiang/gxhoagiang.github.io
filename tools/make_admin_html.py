#!/usr/bin/env python3
"""Sinh các trang HTML của khu quản trị từ một khuôn mẫu duy nhất (mỗi trang chỉ khác tiêu đề + module JS).
    python3 tools/make_admin_html.py"""
import os
CSP = ("default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'; "
       "img-src 'self' https: data: blob: http://localhost:* http://127.0.0.1:*; "
       "connect-src 'self' https://*.supabase.co http://localhost:* http://127.0.0.1:*; "
       "font-src 'self' data:; object-src 'none'; base-uri 'self'; form-action 'self'; frame-src 'self'")
PAGES = {  # tệp: (tiêu đề, module, dùng trình soạn thảo?)
    "login.html": ("Đăng nhập", "login", False), "index.html": ("Tổng quan", "dashboard", False),
    "posts.html": ("Bài viết", "posts", False), "post-edit.html": ("Soạn bài viết", "editor", True),
    "media.html": ("Thư viện ảnh", "media", False), "users.html": ("Tài khoản", "users", False),
    "categories.html": ("Danh mục", "categories", False),
}
T = """<!doctype html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>{title} – Quản trị Giáo Xứ Hòa Giang</title>
    <meta name="robots" content="noindex,nofollow" />
    <meta http-equiv="Content-Security-Policy" content="{csp}" />
    <link rel="icon" href="../favicon/favicon.ico" sizes="any" />
    <link rel="stylesheet" href="../css/admin.css" />{quill_css}
  </head>
  <body>
    <noscript><p style="padding:2rem">Trang quản trị cần bật JavaScript.</p></noscript>
    <div id="boot" style="padding:2rem;text-align:center;color:#667085">Đang tải…</div>
    <script src="../js/vendor/supabase-js-2.119.2.umd.js"></script>{quill_js}
    <script type="module" src="js/pages/{module}.js"></script>
  </body>
</html>
"""
QUILL_CSS = '\n    <link rel="stylesheet" href="../js/vendor/quill-2.0.3.snow.css" />'
QUILL_JS = '\n    <script src="../js/vendor/quill-2.0.3.js"></script>\n    <script src="../js/vendor/dompurify-3.5.0.min.js"></script>'
for fn, (title, module, quill) in PAGES.items():
    open(os.path.join("admin", fn), "w", encoding="utf-8").write(T.format(title=title, module=module, csp=CSP,
         quill_css=QUILL_CSS if quill else "", quill_js=QUILL_JS if quill else ""))
print(f"Đã sinh {len(PAGES)} trang quản trị")

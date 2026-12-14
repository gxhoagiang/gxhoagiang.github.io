#!/usr/bin/env python3
"""Ghép các module trong css/src/ thành css/style.css (file duy nhất mà các trang HTML nạp).

Cách dùng (ở thư mục gốc repo):
    python3 tools/build-css.py          # ghi css/style.css
    python3 tools/build-css.py --check  # chỉ kiểm tra css/style.css có khớp với css/src/ không (dùng cho CI)

Thứ tự file được quy định trong css/src/manifest.txt. Sửa CSS ở css/src/, KHÔNG sửa trực tiếp css/style.css.
"""
import sys
from pathlib import Path

# Hai gói độc lập: website công khai và trang quản trị (admin không tải CSS công khai và ngược lại)
BUNDLES = [(Path("css/src"), Path("css/style.css")), (Path("css/src/admin"), Path("css/admin.css"))]

def build(src, out):
    names = [l.strip() for l in (src / "manifest.txt").read_text(encoding="utf-8").splitlines()
             if l.strip() and not l.startswith("#")]
    return names, "".join((src / n).read_text(encoding="utf-8") for n in names)

status = 0
for src, out in BUNDLES:
    if not (src / "manifest.txt").exists():
        continue
    names, built = build(src, out)
    if "--check" in sys.argv:
        ok = out.exists() and out.read_text(encoding="utf-8") == built
        print(f"OK: {out} khớp {src}/" if ok else f"LỖI: {out} không khớp {src}/ — chạy tools/build-css.py")
        status |= 0 if ok else 1
    else:
        out.write_text(built, encoding="utf-8")
        print(f"Đã ghép {len(names)} module -> {out} ({len(built)} ký tự)")
sys.exit(status)

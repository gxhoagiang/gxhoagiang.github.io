#!/usr/bin/env python3
"""Phép dựng website KHÔNG ĐƯỢC sửa bất kỳ file nào trong repository nguồn.
(Lỗi từng xảy ra: bản sao dùng hardlink nên ghi vào --out làm hỏng data/posts.json và sitemap.xml của repo.)
Chạy:  python3 tests/test_build_isolation.py"""
import hashlib, os, subprocess, sys, tempfile

def snapshot():
    files = subprocess.run(["git", "ls-files", "-z", "--", "*.html", "*.xml", "*.json", "*.css", "*.js", "*.txt"], capture_output=True, text=True).stdout.split("\0")
    return {f: hashlib.sha256(open(f, "rb").read()).hexdigest() for f in files if f and os.path.isfile(f) and not f.startswith("thu_vien/")}

before = snapshot()
out = tempfile.mkdtemp(prefix="gx_iso_")
r = subprocess.run([sys.executable, "tools/build_site.py", "--source", "file", "--out", os.path.join(out, "site")], capture_output=True, text=True)
if r.returncode != 0: print("Dựng lỗi:", r.stderr[-400:]); sys.exit(2)
after = snapshot()
changed = sorted(f for f in before if before[f] != after.get(f))
print(f"Đã đối chiếu {len(before)} file nguồn trước/sau khi dựng.")
if changed:
    print("LỖI: phép dựng đã sửa file trong repository:", changed[:10]); sys.exit(1)
print("OK: repository nguồn không bị thay đổi.")

"""
Tạo ảnh thu nhỏ cho thư viện ảnh Giáo Xứ Hòa Giang.

Cách dùng (chạy ở thư mục gốc của web, nơi có thư mục thu_vien/):
    python3 tao-thumb.py

- Ảnh gốc trong thu_vien/ KHÔNG bị sửa hay xóa.
- Ảnh nhỏ được lưu vào thu_vien/thumb/ với CÙNG TÊN (1.jpg, 2.jpg, ...).
- Chạy lại nhiều lần được: ảnh nào đã có ảnh nhỏ thì bỏ qua,
  nên khi thêm ảnh mới chỉ cần chạy lại là xong.
"""
from pathlib import Path
from PIL import Image, ImageOps

SRC = Path("thu_vien")
DST = SRC / "thumb"
WIDTH = 640    # chiều rộng ảnh nhỏ (px) - đủ nét cho màn hình điện thoại
QUALITY = 75   # chất lượng JPEG

if not SRC.is_dir():
    raise SystemExit("Không thấy thư mục thu_vien/. Hãy chạy script ở thư mục gốc của web.")

DST.mkdir(exist_ok=True)

files = [p for p in SRC.iterdir() if p.is_file() and p.suffix.lower() in (".jpg", ".jpeg") and p.stem.isdigit()]
files.sort(key=lambda p: int(p.stem))

made = skipped = failed = 0
for f in files:
    out = DST / f"{f.stem}.jpg"
    if out.exists():
        skipped += 1
        continue
    try:
        with Image.open(f) as im:
            im = ImageOps.exif_transpose(im)  # giữ đúng chiều ảnh chụp bằng điện thoại
            im = im.convert("RGB")
            if im.width > WIDTH:
                height = round(im.height * WIDTH / im.width)
                im = im.resize((WIDTH, height), Image.LANCZOS)
            im.save(out, "JPEG", quality=QUALITY, optimize=True, progressive=True)
        made += 1
    except Exception as e:
        failed += 1
        print(f"Lỗi ở {f.name}: {e}")

print(f"Đã tạo mới: {made} | Bỏ qua (đã có): {skipped} | Lỗi: {failed}")

# Báo những số ảnh bị thiếu ảnh nhỏ (vd. file gốc đặt tên lạ hoặc bị thiếu)
if files:
    top = int(files[-1].stem)
    missing = [i for i in range(1, top + 1) if not (DST / f"{i}.jpg").exists()]
    if missing:
        preview = ", ".join(map(str, missing[:20])) + (" ..." if len(missing) > 20 else "")
        print(f"Chưa có ảnh nhỏ cho {len(missing)} số: {preview}")
    else:
        print(f"Đủ ảnh nhỏ từ 1 đến {top}.")

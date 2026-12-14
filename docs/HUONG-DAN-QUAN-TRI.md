# Hướng dẫn vận hành website Giáo Xứ Hòa Giang 2.0

Tài liệu dành cho người quản trị. Phần A thiết lập một lần; phần B dùng hằng ngày; phần C là khôi phục sự cố.

> **Trạng thái hiện tại:** mã nguồn đã sẵn sàng và đã kiểm thử, nhưng **chưa nối với một dự án Supabase thật** (cần tài khoản của giáo xứ). Cho tới khi hoàn thành phần A, website vẫn chạy bình thường bằng các trang tĩnh trong repository.

---

## A. Thiết lập một lần

### A0. Việc khẩn: mật khẩu lộ trong nhánh `master`
Nhánh `master` của repository có file `admin.html` chứa **mật khẩu viết thẳng trong mã** (kiểu kiểm tra bằng `prompt()` phía trình duyệt). Repository công khai nên ai cũng đọc được, kể cả trong lịch sử.
1. Nếu bạn đang dùng mật khẩu đó ở nơi khác → **đổi ngay**.
2. Vào GitHub → Settings → Pages để xem website đang phát hành từ nhánh nào. Nếu là `master`, hãy chuyển sang `main` (hoặc làm bước A5).
3. Sau khi chắc chắn không còn cần, xóa nhánh `master` (hoặc xóa `admin.html` khỏi nó). Lưu ý: lịch sử git vẫn giữ file cũ, nên bước 1 là bắt buộc.

### A1. Sao lưu trước khi đổi gì
Trên máy có git, tại thư mục repository:
```bash
git tag backup-pre-2.0 f45f418          # f45f418 = commit "Thêm bài đăng mới" ngày 12/12/2026, trước mọi thay đổi 2.0
git push origin backup-pre-2.0
```
Từ tag này bạn luôn khôi phục được nguyên trạng website cũ (xem phần C).

### A2. Tạo dự án Supabase
1. Vào supabase.com, tạo dự án mới (vùng gần Việt Nam, ví dụ Singapore). Đặt **mật khẩu cơ sở dữ liệu mạnh** và cất ở nơi an toàn (không đưa vào repository).
2. **Authentication → Sign In / Providers → Email:** *tắt* "Allow new users to sign up" (chỉ Quản trị viên mới được mời người). Đặt độ dài mật khẩu tối thiểu từ 12 ký tự. Khuyến nghị bật xác thực hai lớp (MFA) cho tài khoản quản trị.
3. **Authentication → URL Configuration:** Site URL = `https://gxhoagiang.github.io`.
   *(Tên mục có thể khác đôi chút tùy phiên bản giao diện Supabase.)*

### A3. Tạo cơ sở dữ liệu
Vào **SQL Editor**, chạy **lần lượt, từng file một**, nội dung các file sau (sao chép từ repository):
1. `supabase/migrations/20261213000001_schema.sql`: bảng, trigger, quy tắc dữ liệu
2. `supabase/migrations/20261213000002_rls.sql`: phân quyền (RLS)
3. `supabase/migrations/20261213000003_storage.sql`: kho ảnh `media`
4. `supabase/seed.sql`: 9 danh mục chuẩn
5. `supabase/seed/legacy_posts.sql`: **nạp 88 bài cũ** (chạy lại nhiều lần cũng không tạo trùng)

### A4. Tạo tài khoản quản trị đầu tiên (Super Admin)
1. **Authentication → Users → Add user → Create new user:** nhập email và mật khẩu mạnh của bạn.
2. Trong **SQL Editor**, chạy (thay email của bạn):
   ```sql
   select public.bootstrap_super_admin('email-cua-ban@example.com');
   ```
   Lệnh này **chỉ chạy được trong SQL Editor**, không ai gọi được từ website hay API.
3. Người khác: tạo tài khoản như bước 1; họ sẽ ở trạng thái *chưa kích hoạt* cho tới khi bạn vào **Tài khoản** (trong trang quản trị) chọn vai trò và bật hoạt động.

### A5. Nối website với Supabase
1. Lấy **Project URL** và khóa **anon** (Project Settings → API).
2. Sửa `admin/js/config.js`: điền `SUPABASE_URL` và `SUPABASE_ANON_KEY`, rồi commit.
   *Khóa anon là công khai theo thiết kế (an toàn nhờ RLS). **Tuyệt đối không** dán khóa `service_role` hay mật khẩu cơ sở dữ liệu vào repository.*
3. GitHub → **Settings → Pages → Build and deployment → Source = "GitHub Actions"**.
4. GitHub → **Settings → Secrets and variables → Actions → tab Variables:** thêm `SUPABASE_URL` và `SUPABASE_ANON_KEY` (cùng hai giá trị trên).
5. Vào tab **Actions → "Dựng và triển khai website" → Run workflow**. Sau vài phút, mở website kiểm tra.

### A6. Nút "Xuất bản" tự cập nhật website (Edge Function)
Không bắt buộc, nhưng nếu thiếu thì bài chỉ lên website ở lần dựng định kỳ (mỗi giờ).
1. GitHub → Settings → Developer settings → **Fine-grained token**: chỉ cho repository này, quyền **Actions: Read and write**, không cần quyền khác.
2. Cài Supabase CLI, rồi:
   ```bash
   supabase login && supabase link --project-ref <mã-dự-án>
   supabase secrets set GITHUB_TOKEN=<token> GITHUB_REPO=gxhoagiang/gxhoagiang.github.io GITHUB_REF=main ALLOWED_ORIGIN=https://gxhoagiang.github.io
   supabase functions deploy trigger-build
   ```

---

## B. Dùng hằng ngày

Địa chỉ quản trị: `https://gxhoagiang.github.io/admin/login.html`

### Đăng bài mới
1. **Viết bài mới** → nhập **Tiêu đề** (địa chỉ bài tự sinh), **Mô tả ngắn** (hiện ở danh sách và khi chia sẻ Facebook/Zalo).
2. Chọn **Danh mục** và **Ảnh đại diện** (bấm *Chọn / tải ảnh*, kéo ảnh vào; ảnh được tự thu nhỏ và nén).
3. Viết nội dung. Để chèn ảnh trong bài: **🖼 Chèn ảnh** → chọn → nhập mô tả (alt) và chú thích. Bấm vào ảnh đã chèn để sửa chú thích.
4. **Lưu** (bản nháp, chưa công khai) hoặc **Xuất bản**. Xem trước bằng **Xem trước**. Phím tắt: Ctrl+S.
5. Bài lên website sau khoảng **1–3 phút**.

**Hẹn giờ:** đổi *Trạng thái* thành "Hẹn giờ", chọn ngày giờ, bấm **Xuất bản**. Bài lên website ở lần dựng kế tiếp sau giờ hẹn (tối đa trễ ~1 giờ).
**Ẩn bài:** đổi trạng thái thành "Đã ẩn" và lưu: bài biến khỏi website (kể cả trang cũ), nhưng vẫn giữ trong hệ thống.

### Sửa bài cũ
Mở bài trong **Bài viết**. Bài cũ có định dạng đặc biệt (khung nổi bật, bảng giờ lễ, hai cột…) tự mở ở **chế độ Mã HTML** để không mất định dạng; bạn vẫn sửa chữ bình thường. *Đừng* chuyển sang "Soạn thảo trực quan" với các bài này, hệ thống sẽ cảnh báo vì định dạng đặc biệt sẽ mất.

### Vai trò
| Vai trò | Được làm |
|---|---|
| **Super Admin** | Mọi thứ; cấp quyền Admin / Super Admin |
| **Admin** | Quản lý bài (kể cả xóa, đổi slug), danh mục, ảnh; kích hoạt/khóa và phân quyền Editor/Viewer |
| **Editor** | Tạo, sửa, xuất bản bài; tải ảnh; xóa *bản nháp của chính mình* |
| **Viewer** | Chỉ xem (kể cả bản nháp) |
Mọi quy tắc trên được thực thi ở cơ sở dữ liệu (RLS), không chỉ ở giao diện. Nhật ký mọi thay đổi nằm trong bảng `audit_log` (Admin xem được).

### Quên mật khẩu / khóa tài khoản
Super Admin vào Supabase → Authentication → Users để đặt lại mật khẩu; vào **Tài khoản** để khóa người đã nghỉ.

---

## C. Khôi phục khi có sự cố

| Tình huống | Cách xử lý |
|---|---|
| Website lỗi sau khi nối CMS | GitHub → Settings → Pages → Source về **"Deploy from a branch"** (nhánh `main`). Website quay lại dùng thẳng các file HTML trong repository (các trang bài cũ vẫn còn nguyên trong repo). |
| Cần quay về nguyên trạng website cũ | `git checkout backup-pre-2.0` (hoặc tạo nhánh từ tag đó). |
| Workflow dựng lỗi | Website **giữ nguyên bản đang chạy** (workflow thất bại thì không triển khai). Xem tab Actions để biết lý do. Thường là sai `SUPABASE_URL`/khóa hoặc Supabase tạm ngưng. |
| Lỡ xóa bài | Phục hồi từ bản sao lưu Supabase (Project → Database → Backups), hoặc nạp lại bài cũ bằng `legacy_posts.sql`. Nên xuất sao lưu định kỳ. |
| Supabase ngừng hoạt động | Chữ của mọi bài và toàn bộ bài cũ **vẫn hiển thị bình thường** (trang đã sinh sẵn thành file tĩnh, người đọc không gọi Supabase). Chỉ có: trang quản trị tạm không dùng được, và **ảnh của bài mới** (lưu trên Supabase Storage) tạm không hiện. |

## D. Chạy bộ kiểm thử (dành cho người bảo trì)
```bash
pip install -r tools/requirements.txt -r tests/requirements.txt && playwright install chromium
python3 tools/build-css.py --check && python3 tools/seo_apply.py --check
python3 tests/e2e_site.py                                  # website công khai
python3 tools/build_site.py --source file --out /tmp/site_out && python3 tests/test_build_fidelity.py /tmp/site_out
bash supabase/tests/run_db_tests.sh                        # CSDL + RLS (cần PostgreSQL 16 + PostgREST, chạy bằng root)
GX_TEST_SCRIPT=tests/e2e_admin.py bash supabase/tests/run_db_tests.sh   # trang quản trị
```
**Sửa CSS:** sửa trong `css/src/…`, rồi chạy `python3 tools/build-css.py` (tạo `css/style.css` và `css/admin.css`; đừng sửa tay hai file này).

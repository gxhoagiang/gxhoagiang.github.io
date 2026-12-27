# Kiến trúc & báo cáo nâng cấp website Giáo Xứ Hòa Giang 2.0

Báo cáo dành cho người bảo trì. Số liệu lấy từ các lần chạy thật trong quá trình thực hiện (xem mục 7).

## 1. Kiến trúc

```
                    (người đọc)                                   (người quản trị)
                         │                                               │
            GitHub Pages: file tĩnh                          /admin/*.html  (HTML+JS, CSP)
   ┌────────────────────┴───────────────┐                                │ Supabase Auth (JWT)
   │ index.html, tin-tuc.html, <slug>.html,                              │ PostgREST + RLS
   │ data/posts.json, sitemap.xml, ảnh…  │◄─── GitHub Actions ◄────────── Supabase
   └─────────────────────────────────────┘   tools/build_site.py        (PostgreSQL + Storage)
        ▲ sinh lại khi: xuất bản (Edge Function trigger-build),
          mỗi giờ (bài hẹn giờ), mỗi lần push vào main
```
**Nguyên tắc:** website công khai là **file tĩnh**; người đọc không gọi cơ sở dữ liệu. Lý do: (1) Facebook/Zalo chỉ đọc được thẻ Open Graph có sẵn trong HTML, trang dựng bằng JavaScript sẽ mất ảnh/tiêu đề khi chia sẻ; (2) URL ổn định (`/<slug>.html`, giữ nguyên 88 URL cũ); (3) Supabase gián đoạn không làm sập website. Đánh đổi: bài mới lên sau ~1–3 phút.

**Nguồn dữ liệu duy nhất:** cơ sở dữ liệu. Các trang bài cũ trong repository được giữ làm *dự phòng và đường lui*; khi dựng, trang sinh từ CMS **ghi đè** trang cũ cùng tên, và trang cũ mà CMS không còn công khai (đã ẩn/xóa) bị gỡ khỏi bản triển khai.

## 2. Cấu trúc repository mới
```
css/src/{base,layout,components,pages,utilities}/  →  css/style.css   (website, ghép bởi tools/build-css.py)
css/src/admin/                                      →  css/admin.css   (trang quản trị, gói riêng)
admin/                 7 trang quản trị + js/{core,media-lib,richtext}.js + js/pages/*.js
js/script.js, library.js   mã website công khai;  js/vendor/  Quill, DOMPurify, supabase-js (đã ghim phiên bản, kèm giấy phép)
components/            header.html, footer.html
data/posts.json        chỉ mục bài cho trang chủ (sinh bởi build_site.py)
supabase/              migrations/ (schema, RLS, storage), seed.sql, seed/ (88 bài cũ + bảng URL), functions/trigger-build, tests/
tools/                 build-css, build_site, seo_apply, build_sitemap, extract_posts, make_admin_html, cms/{render,sanitize}, migrations/
tests/                 e2e_site, e2e_admin, gateway (giả lập), test_build_fidelity
.github/workflows/     deploy.yml (dựng + Pages), ci.yml (kiểm tra)
docs/                  tài liệu này + HUONG-DAN-QUAN-TRI.md
```

## 3. Cơ sở dữ liệu (Supabase / PostgreSQL)
| Bảng | Vai trò |
|---|---|
| `posts` | bài viết: slug, title, heading, excerpt, content_html, cover, category, status (`draft/published/scheduled/hidden`), published_at, SEO, gallery (bài cũ), legacy_path |
| `categories` | 9 danh mục chuẩn (đã gộp 13 cách viết cũ) |
| `media` | metadata ảnh (tệp nằm ở Storage, bucket `media`) |
| `profiles` | hồ sơ + vai trò + `is_active`, tạo tự động khi có tài khoản Auth (mặc định *viewer, chưa kích hoạt*) |
| `audit_log` | nhật ký mọi thay đổi (chỉ trigger ghi; Admin đọc) |

**Bảo mật ở tầng dữ liệu (RLS), không dựa vào giao diện:**
- Khách (`anon`) chỉ đọc *một số cột* của bài **đã xuất bản và tới giờ**; `select=*`, `created_by`, `search_text` bị từ chối.
- `role`/`is_active` **không có quyền ghi** từ API; chỉ RPC `admin_set_user` đổi được, với quy tắc: không tự đổi mình, Admin không đụng/không cấp Admin hay Super Admin, luôn còn ≥1 Super Admin.
- Không có chính sách `INSERT` cho `profiles`: không ai tự đăng ký rồi tự nhận quyền. Super Admin đầu tiên chỉ tạo được trong SQL Editor.
- Quy tắc nghiệp vụ trong trigger: slug không trùng trang hệ thống, đổi slug bài đã xuất bản chỉ Admin, `created_by` không đổi/mạo danh được, `published_at` tự điền, hẹn giờ đã qua → đã xuất bản.
- Ràng buộc dữ liệu: định dạng slug, URL ảnh (chặn `javascript:`/`data:`), kích thước & loại ảnh, độ dài trường.
- Storage: chỉ editor trở lên tải ảnh, đường dẫn bắt buộc dạng `YYYY/MM/tên`, tối đa 5 MB, chỉ JPG/PNG/WebP/GIF.

**Làm sạch nội dung (nhiều lớp):** DOMPurify ở trình duyệt khi lưu → `nh3` (danh sách cho phép; chặn script/iframe/on*/javascript:/data:, giới hạn class & style) ở bước dựng trang → khi hiển thị trên trang quản trị/chủ, mọi giá trị đều được thoát ký tự (`escapeHtml`/mẫu `html` tự thoát).

## 4. Việc đã làm so với yêu cầu ban đầu
| Hạng mục | Kết quả |
|---|---|
| Audit | Đọc/quét toàn bộ 1.097 file; phát hiện lỗi nghiêm trọng (mục 6) |
| CSS | `style.css` 1.071 dòng → 22 module + gói admin riêng (5 module); inline style **851 → 17**; footer gom từ 3 nơi ghi đè nhau về 1; thống nhất bảng màu 3 trang tự ghi đè màu thương hiệu; `!important` còn 159 |
| CMS | Đăng nhập, dashboard, bài viết (tạo/sửa/xóa có xác nhận/nháp/xuất bản/ẩn/hẹn giờ/tìm/lọc/phân trang), WYSIWYG, thư viện ảnh (tải, nén, tìm, phân loại, xóa), tài khoản, danh mục, nhật ký |
| Tự động hiển thị | Trang chủ, Tin tức, trang chi tiết, bộ lọc danh mục động (có trạng thái đang tải/lỗi/rỗng), sitemap |
| Phân quyền | 4 vai trò, thực thi bằng RLS, đã thử tấn công leo thang quyền |
| SEO | Meta description, canonical tĩnh, Open Graph, Twitter Card, JSON-LD, ảnh chia sẻ 1200×630, sitemap 99 URL, robots, 404, manifest; 100/100 trang hợp lệ |
| Hiệu năng | 853 ảnh thu nhỏ (60 MB thay vì 329 MB cho các lưới ảnh), lazy loading, ảnh mới tự nén |
| Migration | 88/88 bài chuyển sang CMS; **URL giữ nguyên** (bảng `supabase/seed/url_map.csv`); metadata SEO giữ nguyên (`seo_title` = `<title>` gốc) |
| Xóa file | **0 file bị xóa**; 90 file thêm (chưa tính 853 ảnh thu nhỏ), 107 sửa |

## 5. Thay đổi hiển thị CÓ CHỦ ĐÍCH (khác "giống hệt bản cũ")
Mọi thứ còn lại đã được chứng minh giống hệt (xem mục 7). Các thay đổi này được tách commit để hoàn tác riêng:
1. **Gallery** của 16 bài có gallery thật nằm *trong* thẻ bài: không còn co hẹp còn ~40% bề ngang với ảnh vuông 190px; giống 23 bài còn lại có gallery ngoài thẻ (commit `b4dd74c`, ghi 21 vì lúc đó đếm cả khối gallery rỗng). Bản sinh từ CMS luôn đặt gallery sau thẻ bài. 49 bài chỉ có một khối gallery **rỗng** không hoạt động (chừa 28px trống cuối trang) nên bản sinh ra bỏ khối này.
2. **Màu** của `dong-gop`, `thu-quy`, `to-chuc1`: từng tự ghi đè `--navy-blue`/`--gold-accent`; nay theo bảng màu chung.
3. **Menu** "Lịch Công Giáo" nay sáng khi đang ở trang đó (trước đây sai `data-page`).
4. **Nhãn danh mục** trên 28 trang bài được chuẩn hóa theo danh mục CMS (dữ liệu cũ tự mâu thuẫn giữa trang bài và thẻ tin); thêm nút lọc cho "Tin Giáo Xứ" và "Bổn Mạng" (trước đây bài của hai danh mục này không lọc được).
5. **Thứ tự** danh sách tin: theo ngày đăng giảm dần (danh sách cũ xếp tay, có 2 cặp sai thứ tự).
6. **Nội dung:** gỡ 14 ký tự rác `[cite: n]` (do công cụ AI để lại) đang hiện trên 2 bài; sửa ký tự backtick làm hỏng `bon-mang-gk-2a.html` (đẩy trang vào chế độ quirks); bài `loc-xuan-2026` được thêm tiền tố "Đăng ngày:".
7. **Ô tìm kiếm** trang Tin tức: viền khi focus hoạt động trở lại (trước bị inline style vô hiệu hóa).
8. **Font Inter** nay tải đủ độ đậm 700 (trước đây CSS dùng 700 nhưng chỉ tải 400/600).

## 6. Lỗi/rủi ro phát hiện trong hiện trạng
- 🔴 `admin.html` trên nhánh `master` chứa mật khẩu viết thẳng trong JavaScript, công khai (xem hướng dẫn A0).
- Chỉ 1/101 trang có meta description/Open Graph; không có ảnh chia sẻ; sitemap thiếu gần nửa số trang; không có trang 404.
- Gallery tải ảnh gốc (thư mục `thu_vien/thumb` chưa từng được tạo) → trang nhiều ảnh nặng hàng chục MB.
- `openModal`/`closeModal` khai báo hai lần; thẻ `<p>` nằm trong `<h4>`; canonical sinh bằng JS (trùng ở trang chủ).
- Footer có 2 liên kết `tel:xxx xxx xxxx` (chưa điền số).

## 7. Kết quả kiểm thử (lần chạy cuối)
| Bộ kiểm thử | Cách chạy | Kết quả |
|---|---|---|
| Website công khai (trình duyệt thật: menu, modal, gallery, lọc/tìm, XSS, 404, SEO tĩnh, trạng thái tải/lỗi/rỗng) | `tests/e2e_site.py` | **57/57** |
| Trang sinh từ CMS tương đương trang viết tay (DOM + SEO head, 88 bài) | `tests/test_build_fidelity.py` | **0 khác biệt** ngoài danh sách đã chấp nhận |
| CSDL + RLS qua PostgREST bằng JWT thật (5 vai trò, mạo danh, leo thang, storage policy, nạp 88 bài cũ) | `supabase/tests/run_db_tests.sh` | **102/102** |
| Trang quản trị (đăng nhập, soạn/xuất bản, tải ảnh, bài cũ, XSS, ghi đè đồng thời, phân quyền, danh mục, xóa, toàn tuyến CSDL→website) | `tests/e2e_admin.py` | **78/78** |
| So sánh hiển thị với bản gốc (vị trí/kích thước/30 thuộc tính style từng phần tử) | công cụ đo trong quá trình làm | 88 bài × desktop & mobile: **0 lệch** (ngoài mục 5) |

**Các lỗi mà kiểm thử đã bắt được và đã sửa** (minh chứng kiểm thử có giá trị): thân bài sinh ra làm mất dòng "Nguồn:" và `display:grid`; Quill 2 đổi mọi dấu cách thành `&nbsp;` (đoạn văn không xuống dòng); lưu bài cũ làm mất phần giây dùng xếp thứ tự; ràng buộc URL ảnh bìa không nhất quán với bảng media; slug vẫn sửa được ngay sau khi xuất bản trong cùng phiên.

## 8. Giới hạn của việc kiểm thử — những điều CHƯA được thử thật
Trung thực về phạm vi, vì môi trường làm việc không truy cập được Supabase hay GitHub:
- **Supabase Auth (GoTrue) và Storage thật chưa được thử.** Đăng nhập và lưu tệp trong E2E là *bản giả lập* (`tests/gateway.py`). Cơ sở dữ liệu, RLS, trigger, PostgREST và policy Storage trong PostgreSQL là **thật**. Hãy chạy thử đăng nhập/tải ảnh trên dự án thật ngay sau khi thiết lập.
- **Edge Function `trigger-build` chưa chạy** (không có Deno). **Workflow GitHub Actions chưa chạy trên GitHub**; chỉ chạy được các lệnh của chúng trong môi trường sạch cục bộ.
- Migration chạy trên PostgreSQL 16 với phần giả lập schema `auth`/`storage`; chưa chạy trên một dự án Supabase thật (khác biệt phiên bản/mặc định có thể cần chỉnh nhỏ).
- Chỉ kiểm thử bằng **Chromium**; chưa thử Safari/Firefox hay điện thoại thật. Google Fonts bị chặn trong môi trường thử nên **chữ thật (Inter/Playfair) chưa được kiểm tra bằng mắt**.
- Trải nghiệm soạn thảo được kiểm thử tự động; chưa có người thật dùng thử.

## 9. Vấn đề còn tồn tại / việc nên làm tiếp
1. Thiết lập Supabase + GitHub theo hướng dẫn rồi chạy thử toàn tuyến (mục 8).
2. `--font-body` (Inter) được khai báo nhưng **không gán cho `body`**: phần lớn site đang dùng font mặc định của trình duyệt. Đây là quyết định thiết kế chữ toàn site, chưa tự ý đổi.
3. Còn 159 `!important` trong CSS (nhiều chỗ đang dựa vào chúng); gỡ dần kèm đo hiển thị.
4. Trang Tin tức hiển thị **toàn bộ** bài trong một trang (88 bài, nặng dần theo thời gian) → nên phân trang/“Xem thêm”.
5. Kho ảnh Supabase miễn phí có giới hạn dung lượng: kiểm tra giới hạn gói hiện hành. 853 ảnh cũ được giữ trong repository (không chuyển lên Storage); Pages giới hạn kích thước site ~1 GB (hiện ~408 MB).
6. Nội dung cần chủ site quyết định: số điện thoại footer (`tel:xxx`), sổ quỹ `thu-quy.html` (toàn số 0), trang `to-chuc1.html` (bản trùng, đã đặt `noindex`), 7 ảnh không được tham chiếu (`cha_xu.jpg`, `gx_hoagiang.png`, `phaolo.webp`, `su_phu.jpg`, `call_icon.webp`, `mess_icon.webp`, `background.webp`), ảnh thư viện số 95.
7. Chưa có: đặt lại mật khẩu ngay trong giao diện (dùng bảng điều khiển Supabase), thống kê lượt xem (không có nguồn số liệu đáng tin nên cố ý bỏ qua), bình luận/xem lịch sử phiên bản bài viết (có `audit_log` nhưng chưa có giao diện).
8. Lịch Công Giáo (`lich-cong-giao.html`) vẫn là trang viết tay; chưa đưa vào CMS.

---

## 10. Phiên bản 3.0: thiết kế lại giao diện (ưu tiên điện thoại)

**Hướng thiết kế:** giữ bản sắc (xanh navy, vàng đồng, logo, chữ Playfair Display cho tiêu đề), nền giấy ngà ấm thay cho ảnh nhà thờ mờ phủ toàn site, chữ thân Inter, bố cục *mobile-first* (viết cho điện thoại trước, mở rộng dần lên máy tính bảng và máy tính).

| Hạng mục | Thay đổi |
|---|---|
| Chữ | Font **tự lưu** (Inter + Playfair Display, có tiếng Việt, 106 KB) thay Google Fonts; chữ thân nay thật sự là Inter (trước đó trình duyệt dùng Times mặc định) |
| Điều hướng | Header gọn 60px, menu bung toàn chiều ngang với mục cao ≥ 52px, **thanh tab cố định phía dưới** (5 mục chính), liên kết "Bỏ qua đến nội dung", nút mạng xã hội chuyển xuống chân trang |
| Trang chủ | Mặt tiền ảnh nhà thờ + 2 hành động chính, 4 lối tắt, Tin Hot, tin gần đây, dải mời xem lịch lễ; máy tính: hai cột (chữ \| ảnh) để ảnh 799px không bị mờ |
| Danh sách tin | Điện thoại: thẻ ngang gọn, cả thẻ bấm được; chip lọc **vuốt ngang một hàng**; **"Xem thêm"** (12 bài/lần) thay vì tải 88 bài một lúc |
| Bài viết | Chữ 17px, dòng 1.75, cột đọc ~68 ký tự, khung phẳng (hết "thẻ trong thẻ"), ảnh bìa nguyên khổ, khối **chia sẻ** (Chia sẻ hệ thống / Facebook / Sao chép liên kết) và **bài liên quan** |
| Xem ảnh | Toàn màn hình, **vuốt trái/phải**, nút Trước/Sau, bộ đếm, phím mũi tên, khóa cuộn nền |
| Tổ chức / Lịch lễ | Mục lục vuốt ngang, thẻ hồ sơ gọn; thẻ giờ lễ đọc nhanh, không lồng thẻ |
| Ảnh | Bản **WebP nhiều cỡ** (`img/opt/`, srcset) cho ảnh bìa, thẻ tin, logo (114 KB → 4 KB) và ảnh nền; ghi sẵn width/height (không giật trang). Ảnh chia sẻ (og:image) vẫn là ảnh gốc lớn |

**Kết quả đo (giả lập điện thoại 390px, mạng 4G chậm, tại máy phát triển; số liệu thực tế trên GitHub Pages có nén và CDN thường tốt hơn):**
- Lighthouse: hiệu năng ~93–98, truy cập 98–100, thực hành tốt 100, SEO 100, CLS 0.
- `tests/quality_mobile.py` **45/45**: không tràn ngang ở 7 cỡ màn hình (320→1440px) trên 101 trang; vùng bấm ≥ 44px; CLS < 0,1; font nạp đúng; không yêu cầu mạng lỗi; axe-core (WCAG 2.1 AA) không lỗi.
- `tests/e2e_site.py` **81/81**, `tests/e2e_admin.py` **79/79**, `supabase/tests/run_db_tests.sh` **102/102**, so khớp 88 bài sinh từ CMS với bản gốc: **0 khác biệt**.

**Thay đổi hành vi cần biết:** danh sách tin phân trang "Xem thêm"; bài cũ hiển thị bằng CSS mới (markup không đổi); các nút nổi mạng xã hội chỉ còn trên máy tính; footer bỏ 2 liên kết `tel:xxx` chưa có số (có sẵn dòng chú thích trong `components/footer.html` để thêm số thật).

**Công cụ mới:** `tools/optimize_images.py` (tạo ảnh WebP + srcset; chạy lại khi thêm ảnh bìa bài cũ), `tests/quality_mobile.py`.
**Việc chưa làm:** ảnh bìa của *bài mới đăng qua CMS* dùng ảnh đã nén 1600px (chưa có nhiều cỡ); thêm cỡ nhỏ khi tải lên là bước tối ưu tiếp theo.

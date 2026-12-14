-- Sinh tự động bởi tools/extract_posts.py — KHÔNG sửa tay.
-- Nạp 88 bài cũ vào CMS (chạy sau schema + seed.sql). An toàn khi chạy lại.
begin;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$legio-mariae-tong-hoi-thuong-nien$gx$, $gx$AD JESUM PER MARIAM – NHỜ MẸ MARIA, ĐẾN VỚI CHÚA GIÊSU$gx$, null, $gx$Hội Legio Mariae Giáo xứ Hòa Giang tham dự Tổng hội thường niên Legio Mariae cấp Comitium, Cụm Long Xuyên 1 tại Giáo xứ Tân Long...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-12-12T12:01:28+07:00$gx$::timestamptz, $gx$/img/legio_mariae_tong_hoi_thuong_nien.jpg$gx$, $gx$Hội Legio Mariae Giáo xứ Hòa Giang tham dự Tổng hội thường niên Legio Mariae tại Giáo xứ Tân Long$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Hội Legio Mariae Giáo xứ Hòa Giang tham dự Tổng hội thường niên Legio Mariae cấp Comitium, Cụm Long Xuyên 1
tại Giáo xứ Tân Long, đồng thời hiệp thông trong Thánh lễ mừng kính Đức Maria Vô Nhiễm Nguyên Tội
(12/12/2026).
</p>
<p class="u-mb-15 u-mt-20 u-fw-600 u-italic">
Nguyện xin Mẹ Maria luôn đồng hành, nâng đỡ và hướng dẫn các hội viên trong sứ mạng tông đồ.
</p>
<p style="color: #666; font-size: 0.95rem">Ảnh: BTT Giáo xứ Tân Long.</p>
</div>$gx$, $gx$Ad Jesum Per Mariam – Hội Legio Mariae - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$legio-mariae-tong-hoi-thuong-nien.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$chuan-bi-cho-don-giang-sinh$gx$, $gx$CHUẨN BỊ – CHỜ ĐÓN HÀI NHI GIÊSU GIÁNG SINH$gx$, null, $gx$Giữa những ngày Mùa Vọng thánh thiêng, Giáo xứ Hòa Giang cũng đang khoác lên mình chiếc áo mới, với những công trình hang đá, tiểu cảnh và ánh đèn rực rỡ được chăm chút...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-12-10T12:01:27+07:00$gx$::timestamptz, $gx$/img/chuan_bi_cho_don_hai_nhi_giesu_giang_sinh.jpg$gx$, $gx$Chuẩn bị - Chờ đón Hài Nhi Giêsu Giáng Sinh$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Giữa những ngày Mùa Vọng thánh thiêng, khi niềm mong đợi Chúa Giáng Sinh đang dần lan tỏa, Giáo xứ Hòa Giang cũng đang khoác lên mình chiếc áo mới, với những công trình hang đá, tiểu cảnh và ánh đèn rực rỡ được chăm chút bằng tất cả lòng nhiệt thành.
</p>
<p class="u-mb-15">
Từng đôi tay chung sức, từng công việc âm thầm, từng góc nhỏ được hoàn thiện… tất cả đang góp nên một bản hòa ca của yêu thương và hiệp nhất, như những đóa hoa lòng thành kính dâng lên Hài Nhi Giêsu.
</p>
<p class="u-mb-15">
Không chỉ dựng xây một khung cảnh Giáng Sinh bên ngoài, nhưng hơn hết, mỗi người còn đang chuẩn bị một hang đá trong chính tâm hồn mình – nơi Chúa Hài Đồng được ngự đến và sưởi ấm bằng đức tin, tình yêu và niềm hy vọng.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Giáng Sinh đang đến gần! Xin cho mỗi công trình được hoàn thành cũng là lúc mỗi tâm hồn được đổi mới, sẵn
sàng mở rộng cửa lòng để đón mừng Ngôi Hai Thiên Chúa giáng trần.
</p>
</div>$gx$, $gx$Chuẩn Bị – Chờ Đón Hài Nhi Giêsu Giáng Sinh - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$chuan-bi-cho-don-giang-sinh.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$sinh-hoat-sau-gio-giao-ly$gx$, $gx$SINH HOẠT SAU GIỜ GIÁO LÝ – KHOẢNH KHẮC CHA CON TRONG GIA ĐÌNH XỨ ĐOÀN$gx$, null, $gx$Hàng tháng sau những giờ giáo lý, cùng nhau ngồi lại, trò chuyện, chia sẻ những câu chuyện vui buồn, tâm tình với nhau. Đây cũng là dịp để cha con gần gũi hơn...$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-12-09T12:01:26+07:00$gx$::timestamptz, $gx$/img/sinh_hoat_sau_gio_giao_ly_xu_doan.jpg$gx$, $gx$Sinh hoạt sau giờ giáo lý - Gia đình Xứ Đoàn$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Hàng tháng sau những giờ giáo lý, đôi khi cũng cần thay đổi không khí một chút, cùng nhau ngồi lại, trò
chuyện, chia sẻ những câu chuyện vui buồn, tâm tình với nhau. Đây cũng là dịp để cha con gần gũi hơn, lắng
nghe nhau nhiều hơn, đồng thời cùng bàn bạc, chuẩn bị cho những chương trình sắp tới của Xứ đoàn. Đơn giản
vậy thôi, nhưng cũng là những khoảnh khắc rất đáng quý của tình cha con trong gia đình Xứ đoàn.
</p>
</div>$gx$, $gx$Sinh Hoạt Sau Giờ Giáo Lý - Xứ Đoàn - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$sinh-hoat-sau-gio-giao-ly.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-duc-maria-vo-nhiem$gx$, $gx$THÔNG BÁO THÁNH LỄ KÍNH ĐỨC MARIA VÔ NHIỄM NGUYÊN TỘI$gx$, null, $gx$Trân trọng kính mời quý cộng đoàn cùng hiệp thông tham dự Thánh Lễ kính Đức Maria Vô Nhiễm Nguyên Tội lúc 04g45, Thứ Ba, ngày 08/12/2026...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-12-07T12:01:25+07:00$gx$::timestamptz, $gx$/img/thanh_le_duc_maria_vo_nhiem_nguyen_toi.jpg$gx$, $gx$Thánh lễ kính Đức Maria Vô Nhiễm Nguyên Tội$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong tâm tình yêu mến và tôn kính Đức Maria, cộng đoàn cùng hướng lòng về Mẹ. Trân trọng kính mời quý cộng
đoàn cùng hiệp thông tham dự Thánh Lễ. Nguyện xin Mẹ Maria luôn đồng hành, chở che và dẫn dắt mỗi người
chúng ta trên hành trình đức tin.
</p>
<!-- Khung thông tin sự kiện -->
<div style="
background: #fdfaf6;
border-left: 4px solid #27ae60;
padding: 20px;
margin: 20px 0 0 0;
border-radius: 0 8px 8px 0;
">
<p class="u-my-5">🕓 <strong>Thời gian:</strong> 04g45, Thứ Ba, ngày 08/12/2026</p>
</div>
</div>$gx$, $gx$Thánh Lễ Kính Đức Maria Vô Nhiễm Nguyên Tội - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thanh-le-duc-maria-vo-nhiem.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$hoi-ca-thanh-ca-hat-ha-tien$gx$, $gx$CA ĐOÀN CECILIA – GIÁO XỨ HÒA GIANG THAM DỰ HỘI CA – GIAO LƯU THÁNH CA HẠT HÀ TIÊN$gx$, $gx$🎶 CA ĐOÀN CECILIA – GIÁO XỨ HÒA GIANG THAM DỰ HỘI CA – GIAO LƯU THÁNH CA HẠT HÀ TIÊN$gx$, $gx$Ca đoàn Cecilia – Giáo xứ Hòa Giang tham dự Hội Ca Giao lưu Thánh ca Hạt Hà Tiên, được tổ chức tại Giáo xứ Kiên Lương vào ngày 03/12/2026...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-12-03T12:01:24+07:00$gx$::timestamptz, $gx$/img/hoi_ca_giao_luu_thanh_ca_hat_ha_tien.jpg$gx$, $gx$Ca đoàn Cecilia tham dự Hội ca - Giao lưu Thánh ca Hạt Hà Tiên$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong tâm tình hiệp thông và yêu mến lời ca tiếng hát phụng vụ, Ca đoàn Cecilia – Giáo xứ Hòa Giang tham dự
Hội Ca Giao lưu Thánh ca Hạt Hà Tiên, được tổ chức tại Giáo xứ Kiên Lương vào ngày 03/12/2026.
</p>
<p class="u-mb-15">
Đây là dịp để các ca đoàn gặp gỡ, giao lưu, chia sẻ niềm vui phục vụ và cùng dâng lên Thiên Chúa những lời
ca tiếng hát thấm đượm tâm tình đức tin.
</p>
</div>$gx$, $gx$Ca Đoàn Cecilia Tham Dự Hội Ca Hạt Hà Tiên - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$hoi-ca-thanh-ca-hat-ha-tien.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bon-mang-cha-so$gx$, $gx$THÁNH LỄ MỪNG KÍNH THÁNH PHANXICÔ XAVIÊ – BỔN MẠNG CHA SỞ$gx$, null, $gx$Trong niềm vui mừng kính Thánh Phanxicô Xaviê, cộng đoàn Giáo xứ Hòa Giang cùng hiệp dâng Thánh lễ cầu nguyện và chúc mừng bổn mạng Cha sở Phanxicô Xaviê Trịnh Quốc Đạt...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-12-03T12:01:23+07:00$gx$::timestamptz, $gx$/img/bon_mang_cha_so_phanxico_xavie.jpg$gx$, $gx$Thánh lễ mừng kính Thánh Phanxicô Xaviê - Bổn mạng Cha sở$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-fw-600 u-italic">
“Tôi có là gì cũng là nhờ ơn Thiên Chúa.” (1 Cr 15,10)
</p>
<p class="u-mb-15">
Tất cả là hồng ân, tất cả là ân tình Thiên Chúa. Trong niềm vui mừng kính Thánh Phanxicô Xaviê, cộng đoàn
Giáo xứ Hòa Giang cùng hiệp dâng Thánh lễ cầu nguyện và chúc mừng bổn mạng Cha sở Phanxicô Xaviê Trịnh Quốc
Đạt.
</p>
<p class="u-mb-15">
Nguyện xin Thiên Chúa, qua lời chuyển cầu của Thánh Quan Thầy, tuôn đổ muôn ơn lành trên Cha, ban cho Cha
sức khỏe, bình an và lòng nhiệt thành, để Cha luôn vững bước trên hành trình mục tử, tận tâm phục vụ và dẫn
dắt đoàn chiên trong tình yêu Chúa.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Kính chúc Cha luôn tràn đầy ân sủng, để mỗi ngày trong sứ vụ đều trở thành lời tạ ơn và chứng tá sống động
cho tình yêu Thiên Chúa. 🙏
</p>
</div>$gx$, $gx$Thánh Lễ Mừng Kính Thánh Phanxicô Xaviê – Bổn Mạng Cha Sở - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$bon-mang-cha-so.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-mung-kinh-thanh-phanxico-xavie$gx$, $gx$THÔNG BÁO | THÁNH LỄ MỪNG KÍNH THÁNH PHANXICÔ XAVIÊ$gx$, null, $gx$Kính mời cộng đoàn sốt sắng hiệp dâng Thánh lễ mừng kính Thánh Phanxicô Xaviê – Bổn mạng Cha sở. Giờ lễ 04h45, thứ Năm, ngày 03/12/2026, tại Nhà thờ Giáo xứ Hòa Giang...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-12-01T12:01:22+07:00$gx$::timestamptz, $gx$/img/thanh_le_mung_kinh_thanh_phanxico_xavie.jpg$gx$, $gx$Thánh lễ mừng kính Thánh Phanxicô Xaviê - Bổn mạng Cha sở$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong tâm tình tạ ơn và hiệp thông, kính mời cộng đoàn cùng quy tụ bên bàn tiệc Thánh Thể, sốt sắng hiệp
dâng Thánh lễ mừng kính Thánh Phanxicô Xaviê – Bổn mạng Cha sở Phanxicô Xaviê Trịnh Quốc Đạt.
</p>
<!-- Khung thông tin sự kiện -->
<div class="callout-success">
<p class="u-my-5">⏰ <strong>Giờ lễ:</strong> 04h45, thứ Năm, ngày 03/12/2026</p>
<p class="u-my-5">⛪ <strong>Địa điểm:</strong> Nhà thờ Giáo xứ Hòa Giang</p>
</div>
<p class="u-mt-20 u-fw-600 u-italic">
Nguyện xin cộng đoàn cùng hiệp lời cầu nguyện, dâng lên Thiên Chúa tâm tình tri ân và những lời chúc lành
dành cho Cha.
</p>
</div>$gx$, $gx$Thánh Lễ Mừng Kính Thánh Phanxicô Xaviê - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thanh-le-mung-kinh-thanh-phanxico-xavie.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$logo-nam-muc-vu-2027$gx$, $gx$LOGO NĂM MỤC VỤ 2027 – MỖI GIA ĐÌNH CÔNG GIÁO LÀ MỘT CỘNG ĐOÀN THỪA SAI$gx$, null, $gx$Biểu trưng cho sứ mạng loan báo Tin Mừng khởi đi từ mỗi gia đình, nơi tình yêu Thiên Chúa được vun đắp, đức tin được nuôi dưỡng và tinh thần hiệp thông, yêu thương, phục vụ được lan tỏa...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-27T12:01:21+07:00$gx$::timestamptz, $gx$/img/logo_nam_muc_vu_2027.jpg$gx$, $gx$Logo Năm Mục vụ 2027 - Mỗi gia đình Công giáo là một cộng đoàn thừa sai$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Biểu trưng cho sứ mạng loan báo Tin Mừng khởi đi từ mỗi gia đình, nơi tình yêu Thiên Chúa được vun đắp, đức
tin được nuôi dưỡng và tinh thần hiệp thông, yêu thương, phục vụ được lan tỏa đến mọi người.
</p>
</div>$gx$, $gx$Logo Năm Mục Vụ 2027 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$logo-nam-muc-vu-2027.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thong-bao-quy-cha-tinh-tam-2026$gx$, $gx$THÔNG BÁO QUÝ CHA TĨNH TÂM NĂM 2026$gx$, null, $gx$Từ chiều thứ Hai (23/11) đến hết thứ Sáu (27/11/2026), Quý Cha tham dự kỳ tĩnh tâm năm. Giáo xứ tạm ngưng cử hành Thánh lễ, Thánh lễ trở lại vào sáng thứ Bảy (28/11)...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-24T12:01:20+07:00$gx$::timestamptz, $gx$/img/thong_bao_quy_cha_tinh_tam_2026.jpg$gx$, $gx$Thông báo Quý Cha tĩnh tâm năm 2026$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Từ chiều thứ Hai (23/11) đến hết thứ Sáu (27/11/2026), Quý Cha tham dự kỳ tĩnh tâm năm. Vì thế, Giáo xứ tạm
ngưng cử hành Thánh lễ trong những ngày này. Thánh lễ sẽ trở lại vào sáng thứ Bảy (28/11).
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Kính mời cộng đoàn hiệp ý cầu nguyện, xin Chúa tuôn đổ muôn ơn lành và nâng đỡ Quý Cha trong những ngày tĩnh
tâm, để các ngài thêm vững bước trên hành trình sứ vụ.
</p>
</div>$gx$, $gx$Thông Báo Quý Cha Tĩnh Tâm Năm 2026 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thong-bao-quy-cha-tinh-tam-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$xu-doan-tri-an-nha-giao$gx$, $gx$XỨ ĐOÀN PHÊRÔ ĐOÀN CÔNG QUÝ - TRI ÂN NGÀY NHÀ GIÁO VIỆT NAM 20/11$gx$, null, $gx$Hòa chung niềm vui mừng Ngày Nhà giáo Việt Nam 20/11, Xứ đoàn xin gửi trao những phần quà thân thương đến Cha sở, quý Soeur, các cô Giáo lý viên cùng các anh chị Huynh trưởng - Dự trưởng...$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-22T12:01:19+07:00$gx$::timestamptz, $gx$/img/tri_an_ngay_nha_giao_xu_doan.jpg$gx$, $gx$Xứ Đoàn Phêrô Đoàn Công Quý tri ân Ngày Nhà giáo Việt Nam 20/11$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Hòa chung niềm vui mừng Ngày Nhà giáo Việt Nam 20/11, Xứ đoàn Phêrô Đoàn Công Quý xin gửi trao những phần quà thân thương đến Cha sở, quý Soeur, các cô Giáo lý viên cùng các anh chị Huynh trưởng - Dự trưởng đang tận tụy đồng hành và hướng dẫn các em thiếu nhi.
</p>
<p class="u-mb-15">
Mỗi món quà là một lời cảm ơn chân thành, tri ân những hy sinh thầm lặng, những giờ phút tận tâm và tình yêu thương mà quý Cha, quý Soeur, các cô và các anh chị đã dành cho đàn em thơ trên hành trình học hỏi Lời Chúa, nuôi dưỡng đức tin và lớn lên trong tình yêu Thiên Chúa.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Nguyện xin Chúa Giêsu Thánh Thể luôn tuôn đổ muôn hồng ân, ban thêm sức mạnh và lòng nhiệt thành để mỗi người
tiếp tục trở nên những người gieo mầm Tin Mừng, dẫn đưa các em đến gần Chúa hơn mỗi ngày.
</p>
</div>$gx$, $gx$Xứ Đoàn Tri Ân Ngày Nhà Giáo Việt Nam 20/11 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$xu-doan-tri-an-nha-giao.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bon-mang-ca-doan-xu$gx$, $gx$THÁNH LỄ BỔN MẠNG CA ĐOÀN XỨ$gx$, $gx$THÁNH LỄ BỔN MẠNG CA ĐOÀN XỨ 🎼$gx$, $gx$Mừng kính Thánh nữ Cecilia - Người nữ của lời ca và lòng mến. Cộng đoàn cùng hòa chung niềm vui tạ ơn, dâng lên Thiên Chúa những lời ca chúc tụng và tâm tình tri ân sâu lắng...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-21T12:01:18+07:00$gx$::timestamptz, $gx$/img/thanh_le_bon_mang_ca_doan_xu.jpg$gx$, $gx$Thánh lễ bổn mạng Ca đoàn Xứ - Thánh nữ Cecilia$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Mừng kính Thánh nữ Cecilia - Người nữ của lời ca và lòng mến.
</p>
<p class="u-mb-15">
Có những lời kinh được cất lên từ đôi môi, có những giai điệu được viết nên bằng cung đàn, nhưng cũng có những lời ca được dệt bằng cả một tâm hồn yêu mến Thiên Chúa. Và nơi Ca đoàn, mỗi tiếng hát không đơn thuần là âm thanh, mà còn là lời nguyện cầu, là tâm tình hiến dâng và là nhịp cầu nối kết lòng người với Thiên Chúa.
</p>
<p class="u-mb-15">
Trong ngày hồng phúc mừng kính Thánh nữ Cecilia - Quan thầy Ca đoàn Xứ, cộng đoàn cùng hòa chung niềm vui tạ ơn, dâng lên Thiên Chúa những lời ca chúc tụng và tâm tình tri ân sâu lắng. Noi gương Thánh nữ, ước mong mỗi thành viên ca đoàn luôn biết dùng lời ca tiếng hát để ngợi khen Chúa, dùng trái tim để phục vụ và dùng chính đời sống mình để viết tiếp bản trường ca của đức tin và tình yêu.
</p>
<p class="u-mb-15">
Nguyện xin Thánh nữ Cecilia chuyển cầu cùng Chúa, ban cho Ca đoàn luôn giữ mãi ngọn lửa nhiệt thành, một lòng hiệp nhất và một trái tim quảng đại. Để dù ở bất cứ nơi đâu, trong từng lời ca, tiếng hát, mỗi thành viên vẫn luôn là người gieo niềm hy vọng, lan tỏa yêu thương và dâng lên Thiên Chúa những giai điệu đẹp nhất của cuộc đời.
</p>
<p class="u-mb-15">
Bởi lẽ, lời ca đẹp nhất không chỉ vang lên từ cung đàn, mà còn ngân mãi từ một trái tim biết yêu thương và phụng sự.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Chúc mừng bổn mạng Ca đoàn Xứ! Xin cho tiếng hát hôm nay và mai sau luôn là đóa hoa lòng dâng kính Thiên
Chúa.
</p>
</div>$gx$, $gx$Thánh Lễ Bổn Mạng Ca Đoàn Xứ - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$bon-mang-ca-doan-xu.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$ngay-nha-giao-viet-nam-2026$gx$, $gx$CHÚC MỪNG NGÀY NHÀ GIÁO VIỆT NAM 20/11$gx$, $gx$🌻 CHÚC MỪNG NGÀY NHÀ GIÁO VIỆT NAM 20/11 🌻$gx$, $gx$Nhân ngày 20/11, Giáo xứ Hòa Giang xin gửi lời chúc mừng và tri ân đến quý cô Giáo lý viên cùng quý thầy cô trong Giáo xứ...$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-20T12:01:17+07:00$gx$::timestamptz, $gx$/img/chuc_mung_ngay_nha_giao_viet_nam_2026.jpg$gx$, $gx$Chúc mừng Ngày Nhà giáo Việt Nam 20/11 - Giáo xứ Hòa Giang$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Nhân ngày 20/11, Giáo xứ Hòa Giang xin gửi lời chúc mừng và tri ân đến quý cô Giáo lý viên cùng quý thầy cô trong Giáo xứ.
</p>
<p class="u-mb-15">
Xin cảm ơn quý cô, quý thầy cô đã luôn tận tình dạy dỗ, hướng dẫn và đồng hành cùng các thế hệ học trò. Không chỉ trao truyền kiến thức, quý cô, quý thầy cô còn góp phần nuôi dưỡng đức tin và dạy chúng em biết sống yêu thương.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Nguyện xin Thiên Chúa luôn ban nhiều sức khỏe, niềm vui và bình an, để quý cô, quý thầy cô luôn vững bước
trên hành trình gieo chữ và gieo mầm đức tin.
</p>
</div>$gx$, $gx$Chúc Mừng Ngày Nhà Giáo Việt Nam 20/11 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$ngay-nha-giao-viet-nam-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bon-mang-thanh-nu-cecilia$gx$, $gx$THÁNH LỄ MỪNG BỔN MẠNG THÁNH NỮ CÉCILIA$gx$, null, $gx$Kính mời toàn thể cộng đoàn sốt sắng tham dự Thánh Lễ lúc 04h45 sáng Thứ Bảy, ngày 21/11/2026, mừng bổn mạng Thánh Nữ Cécilia - Quan Thầy của thánh nhạc và các ca đoàn...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-17T12:01:16+07:00$gx$::timestamptz, $gx$/img/thanh_le_bon_mang_thanh_nu_cecilia.jpg$gx$, $gx$Thánh lễ mừng bổn mạng Thánh Nữ Cécilia - Giáo xứ Hòa Giang$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Thánh Nữ Cécilia là một vị trinh nữ tử đạo sống tại Rôma vào những thế kỷ đầu của Kitô giáo. Ngài được Giáo Hội tôn kính là vị Thánh Quan Thầy của thánh nhạc, các ca đoàn và những người phục vụ âm nhạc trong phụng vụ. Lễ Kính Ngài được cử hành vào ngày 22 tháng 11 hằng năm.
</p>
<p class="u-mb-15">
Theo truyền thống, Thánh Nữ Cécilia luôn giữ trong tâm hồn một khúc ca ngợi khen Thiên Chúa. Dù phải đối diện với những thử thách và bách hại, Ngài vẫn một lòng trung thành với Đức Kitô, trở nên mẫu gương sáng ngời về đức tin, lòng yêu mến và sự hy sinh.
</p>
<p class="u-mb-15">
Cuộc đời Thánh Nữ nhắc nhở chúng ta rằng: Hát thánh ca không chỉ là cất lên những giai điệu đẹp, mà còn là dâng lên Thiên Chúa cả tâm hồn, tình yêu và lòng thành kính.
</p>
<p class="u-mb-15">
Kính mời toàn thể cộng đoàn cùng hiệp lòng, hiệp ý, sốt sắng tham dự Thánh Lễ vào sáng <strong>Thứ Bảy</strong> lúc <strong>04h45 ngày 21 tháng 11 năm 2026</strong> để xin Chúa, qua lời chuyển cầu của Thánh Nữ Cécilia, luôn nâng đỡ, thánh hóa và gìn giữ các ca viên, để mỗi lời ca tiếng hát được cất lên bằng cả trái tim yêu mến, góp phần làm cho các cử hành phụng vụ thêm trang nghiêm, sốt sắng và thánh thiện.
</p>
</div>$gx$, $gx$Thánh Lễ Mừng Bổn Mạng Thánh Nữ Cécilia - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$bon-mang-thanh-nu-cecilia.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bon-mang-lop-mose-2$gx$, $gx$MỪNG LỄ CÁC THÁNH TỬ ĐẠO VIỆT NAM - BỔN MẠNG LỚP MÔSÊ 2$gx$, null, $gx$Sáng ngày 15/11/2026, tại Giáo xứ Hòa Giang, quý Trưởng Huấn luyện viên lớp Môsê 2 đã long trọng tổ chức mừng lễ bổn mạng, hòa chung niềm vui trong ngày kính Các Thánh Tử Đạo Việt Nam...$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-16T12:01:15+07:00$gx$::timestamptz, $gx$/img/bon_mang_lop_mose_2.jpg$gx$, $gx$Mừng lễ Các Thánh Tử Đạo Việt Nam - Bổn mạng lớp Môsê 2$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Sáng ngày 15/11/2026, tại Giáo xứ Hòa Giang - Giáo hạt Hà Tiên, quý Trưởng Huấn luyện viên lớp Môsê 2 đã long trọng tổ chức mừng lễ bổn mạng, hòa chung niềm vui trong ngày kính Các Thánh Tử Đạo Việt Nam.
</p>
<p class="u-mb-15">
Thánh lễ do Cha Phanxicô Xaviê Trịnh Quốc Đạt - Phó Tuyên úy Liên đoàn chủ tế, đồng tế có Cha Phaolô Nguyễn Đức Thiện - Tuyên úy Liên đoàn, cùng sự hiệp thông sốt sắng của cộng đoàn dân Chúa Giáo xứ Hòa Giang.
</p>
<p class="u-mb-15">
Trong bài giảng, Cha Phaolô đã nhấn mạnh ý nghĩa đích thực của việc mừng kính Các Thánh Tử Đạo Việt Nam. Đây không chỉ là dịp tưởng nhớ và tri ân những chứng nhân đức tin, nhưng còn là cơ hội để mỗi người nhìn lại hành trình sống đạo, noi gương các bậc tiền nhân đã can trường hy sinh mạng sống để bảo vệ và làm chứng cho niềm tin vào Thiên Chúa.
</p>
<p class="u-mb-15">
Đặc biệt, Cha mời gọi các Huynh trưởng hãy can đảm sống đức tin giữa những thách đố của xã hội hôm nay; đừng chạy theo vật chất, danh vọng, nhưng biết chọn con đường thập giá, con đường của tình yêu và sự hy sinh. Qua hành trình Horeb - Tabor - Golgotha, mỗi Huynh trưởng được mời gọi không ngừng biến đổi bản thân, biết từ bỏ cái tôi, trở nên những “Môsê mới”, sẵn sàng đồng hành và dẫn dắt các em thiếu nhi vượt qua những khó khăn, thử thách trong cuộc sống.
</p>
<p class="u-mb-15">
Noi gương Các Thánh Tử Đạo Việt Nam, ước mong mỗi Huynh trưởng luôn giữ vững ngọn lửa đức tin, sống tinh thần dấn thân và phục vụ bằng tất cả lòng nhiệt thành. Bởi lẽ, chứng tá đẹp nhất không chỉ được thể hiện qua những lời tuyên xưng, mà còn qua từng việc làm nhỏ bé, những hy sinh âm thầm và tình yêu chân thành dành cho các em thiếu nhi, để cuộc đời mỗi người trở thành lời chứng sống động cho Tin Mừng giữa lòng thế giới hôm nay.
</p>
<p class="u-mb-15">
Xin cảm ơn Ban Truyền Thông Liên Đoàn Emmanuel Lê Văn Phụng đã ghi lại những khoảnh khắc đặc biệt trong ngày lễ.
</p>
</div>$gx$, $gx$Mừng Lễ Các Thánh Tử Đạo Việt Nam - Bổn Mạng Lớp Môsê 2 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$bon-mang-lop-mose-2.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$mung-kinh-117-thanh-tu-dao$gx$, $gx$MỪNG KÍNH 117 VỊ THÁNH TỬ ĐẠO VIỆT NAM - KHI ĐỨC TIN ĐƯỢC VIẾT BẰNG TÌNH YÊU$gx$, null, $gx$Hôm nay, khi hướng lòng về 117 vị Thánh Tử Đạo Việt Nam, chúng ta không chỉ nhớ đến những trang sử hào hùng của Giáo Hội, mà còn chiêm ngắm những con người bình dị đã sống một đức tin phi thường...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-15T12:01:14+07:00$gx$::timestamptz, $gx$/img/117_vi_thanh_tu_dao_viet_nam.jpg$gx$, $gx$Mừng kính 117 vị Thánh Tử Đạo Việt Nam$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-fw-600 u-italic">
“Ai muốn theo Thầy, phải từ bỏ chính mình, vác thập giá mình hằng ngày mà theo.” (Lc 9,23)
</p>
<p class="u-mb-15">
Hôm nay, khi hướng lòng về 117 vị Thánh Tử Đạo Việt Nam, chúng ta không chỉ nhớ đến những trang sử hào hùng của Giáo Hội, mà còn chiêm ngắm những con người bình dị đã sống một đức tin phi thường.
</p>
<p class="u-mb-15">
Các Ngài là những giám mục, linh mục, thầy giảng, những người cha, người mẹ, người lính và cả những người trẻ tuổi. Mỗi người có một cuộc đời và hoàn cảnh khác nhau, nhưng tất cả đều gặp nhau ở một điểm: yêu mến Chúa Kitô và trung thành với đức tin đến cùng.
</p>
<p class="u-mb-15">
Các Thánh không phải là những người không biết sợ, nhưng là những người đã để tình yêu Chúa lớn hơn nỗi sợ hãi. Các Ngài đã chọn tha thứ thay vì oán hận, chọn trung thành thay vì chối bỏ, chọn tình yêu thay vì đánh mất niềm tin.
</p>
<p class="u-mb-15">
Ngày nay, chúng ta không phải đối diện với những thử thách giống các Ngài, nhưng vẫn được mời gọi làm chứng cho Chúa qua những việc nhỏ bé mỗi ngày: Một lời nói chân thật, một hành động bác ái, một sự tha thứ, một lần can đảm sống ngay lành giữa những điều không tốt.
</p>
<p class="u-mb-15">
Tử đạo hôm nay còn là dám sống cho Chúa, dám yêu thương và dám làm điều đúng, ngay cả khi phải chịu thiệt thòi.
</p>
<p class="u-mb-15 u-fw-600 u-italic">
Ước gì máu đào của các Thánh Tử Đạo năm xưa trở thành hạt giống đức tin trong tâm hồn mỗi người Việt Nam, để
chúng ta không chỉ tự hào là con cháu các Ngài, mà còn biết tiếp nối chứng tá đức tin ấy bằng chính cuộc
sống của mình.
</p>
</div>$gx$, $gx$Mừng Kính 117 Vị Thánh Tử Đạo Việt Nam - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$mung-kinh-117-thanh-tu-dao.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bon-mang-huan-luyen-vien-mose$gx$, $gx$MỪNG BỔN MẠNG HUẤN LUYỆN VIÊN MÔSÊ - THÁNH TỬ ĐẠO VIỆT NAM$gx$, null, $gx$Cộng đoàn Giáo xứ Hòa Giang hiệp lời cầu nguyện và chúc mừng Bổn mạng Huấn luyện viên Môsê. Thánh lễ lúc 09g30, Chúa Nhật ngày 15/11/2026...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-11T12:01:13+07:00$gx$::timestamptz, $gx$/img/bon_mang_huan_luyen_vien_mose.jpg$gx$, $gx$Mừng bổn mạng Huấn luyện viên Môsê - Thánh Tử Đạo Việt Nam$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-fw-600 u-italic">
“Không có tình thương nào cao cả hơn tình thương của người đã hy sinh tính mạng vì bạn hữu của mình.” (Ga
15,13)
</p>
<p class="u-mb-15">
Tình yêu ấy đã được viết nên bằng chính cuộc đời của các Thánh Tử Đạo Việt Nam - những chứng nhân anh dũng
đã lấy máu đào làm chứng cho Đức Tin, lấy lòng trung kiên đáp đền tình yêu Thiên Chúa. Các ngài đã gieo
xuống mảnh đất quê hương những hạt giống Đức Tin, để hôm nay trổ sinh những mùa hoa hy vọng và thắp sáng
hành trình Hội Thánh.
</p>
<p class="u-mb-15">
Noi gương các bậc tiền nhân, mỗi người chúng ta được mời gọi tiếp nối ngọn lửa ấy bằng một đời sống trung
tín, can đảm làm chứng cho Tin Mừng, quảng đại yêu thương và nhiệt thành phục vụ.
</p>
<p class="u-mb-15">
Trong niềm hân hoan mừng kính, cộng đoàn Giáo xứ Hòa Giang đặc biệt hiệp lời cầu nguyện và chúc mừng Bổn
mạng Huấn luyện viên Môsê. Nguyện xin các Thánh Tử Đạo Việt Nam chuyển cầu cùng Chúa, để quý anh chị luôn
vững vàng trong Đức Tin, bền bỉ trong sứ vụ và cháy mãi ngọn lửa nhiệt thành trên hành trình đào luyện những
mầm non của Giáo Hội.
</p>
<p class="u-mb-15">
Ước mong mỗi bước chân phục vụ là một lời chứng, mỗi hy sinh là một hạt giống yêu thương và mỗi tâm hồn được
đào luyện là một đóa hoa Đức Tin dâng lên Thiên Chúa.
</p>
<!-- Khung thông tin -->
<div style="
background: #fdfaf6;
border-left: 4px solid #27ae60;
padding: 20px;
margin: 20px 0 0 0;
border-radius: 0 8px 8px 0;
">
<p class="u-my-5">⛪ <strong>Thánh lễ:</strong> 09g30 | Chúa Nhật, ngày 15/11/2026.</p>
</div>
</div>$gx$, $gx$Mừng Bổn Mạng Huấn Luyện Viên Môsê - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$bon-mang-huan-luyen-vien-mose.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$moi-kito-huu-la-mon-de-thua-sai$gx$, $gx$MỖI KITÔ HỮU LÀ MỘT MÔN ĐỆ THỪA SAI$gx$, null, $gx$Trao yêu thương - Gieo mầm Tin Mừng. Từ tình yêu Thiên Chúa, những nghĩa cử yêu thương được nối dài qua từng phần quà trao gửi đến những gia đình nghèo, những người già neo đơn...$gx$, (select id from public.categories where slug = $gx$bac-ai$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-08T12:01:12+07:00$gx$::timestamptz, $gx$/img/moi_kito_huu_la_mot_mon_de_thua_sai.jpg$gx$, $gx$Mỗi Kitô hữu là một môn đệ thừa sai - Trao yêu thương, gieo mầm Tin Mừng$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-fw-600">
Trao yêu thương - Gieo mầm Tin Mừng
</p>
<p class="u-mb-15">
Từ tình yêu Thiên Chúa, những nghĩa cử yêu thương được nối dài qua từng phần quà trao gửi đến những gia đình
nghèo, những người già neo đơn trong Giáo xứ Hòa Giang.
</p>
<p class="u-mb-15">
Mỗi món quà là một lời sẻ chia, mỗi bàn tay trao đi là một chứng tá Tin Mừng. Bởi sứ mạng thừa sai bắt đầu
từ trái tim biết yêu thương và được viết tiếp bằng những hành động phục vụ âm thầm.
</p>
<p class="u-mb-15">
Giáo xứ Hòa Giang xin chân thành tri ân Nhóm Bác Ái Nghĩa Sinh đã quảng đại yêu thương, sẻ chia và trao gửi
những phần quà nghĩa tình đến bà con nghèo, những hoàn cảnh khó khăn trong giáo xứ.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Nguyện xin Thiên Chúa tuôn đổ muôn hồng ân và chúc lành cho quý ân nhân.
</p>
</div>$gx$, $gx$Mỗi Kitô Hữu Là Một Môn Đệ Thừa Sai - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$moi-kito-huu-la-mon-de-thua-sai.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-cau-cho-tin-huu-da-qua-doi$gx$, $gx$THÁNH LỄ CẦU CHO CÁC TÍN HỮU ĐÃ QUA ĐỜI - THẮP NẾN TƯỞNG NHỚ TẠI ĐẤT THÁNH$gx$, null, $gx$Tháng 11 - tháng cầu nguyện cho các Đẳng Linh Hồn, cộng đoàn Giáo xứ Hòa Giang cùng quy tụ nơi Đất Thánh, hiệp dâng Thánh lễ cầu nguyện cho những người đã an nghỉ trong Chúa...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-02T12:01:11+07:00$gx$::timestamptz, $gx$/img/thanh_le_cau_cho_tin_huu_da_qua_doi.jpg$gx$, $gx$Thánh lễ cầu cho các tín hữu đã qua đời - Thắp nến tưởng nhớ tại Đất Thánh$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-fw-600 u-italic">
“Ta là sự sống lại và là sự sống. Ai tin vào Ta, dù đã chết, cũng sẽ được sống.” (Ga 11,25)
</p>
<p class="u-mb-15">
Tháng 11 - tháng cầu nguyện cho các Đẳng Linh Hồn, cộng đoàn Giáo xứ Hòa Giang cùng quy tụ nơi Đất Thánh,
hiệp dâng Thánh lễ cầu nguyện cho những người đã an nghỉ trong Chúa.
</p>
<p class="u-mb-15">
Sau Thánh lễ, cộng đoàn cùng thắp những ngọn nến trên các phần mộ, dành phút giây lắng đọng để tưởng nhớ
những người thân yêu đã khuất. Mỗi ánh nến là một lời nguyện xin, mỗi lời kinh là một nhịp cầu yêu thương,
nối kết những người còn sống với những người đã đi trước trong niềm tin và hy vọng.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Tháng 11 nhắc nhở chúng ta rằng: dù thời gian có trôi qua, tình yêu và lòng biết ơn dành cho những người đã
khuất vẫn luôn còn mãi.
</p>
</div>$gx$, $gx$Thánh Lễ Cầu Cho Các Tín Hữu Đã Qua Đời - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thanh-le-cau-cho-tin-huu-da-qua-doi.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thang-11-cau-nguyen-linh-hon$gx$, $gx$THÁNG 11 - THÁNG CẦU NGUYỆN CHO CÁC LINH HỒN$gx$, $gx$THÁNG 11 - THÁNG CẦU NGUYỆN CHO CÁC LINH HỒN 🕯️$gx$, $gx$Cộng đoàn cùng quy tụ dâng lời kinh Mân Côi cầu nguyện cho các đẳng linh hồn. Thời gian: 18h00 hằng ngày trong tháng 11, tại Nhà làm lễ Đất Thánh Giáo xứ...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-11-01T12:01:10+07:00$gx$::timestamptz, $gx$/img/thang_11_cau_nguyen_cho_cac_linh_hon.jpg$gx$, $gx$Tháng 11 - Tháng cầu nguyện cho các linh hồn$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-fw-600 u-italic">
“Xin cho các linh hồn được nghỉ yên muôn đời. Và cho ánh sáng ngàn thu chiếu soi trên các linh hồn ấy.”
</p>
<p class="u-mb-15">
Trong tâm tình hiệp thông và tưởng nhớ những người đã an nghỉ, cộng đoàn cùng quy tụ bên nhau, dâng lời kinh
Mân Côi để cầu nguyện cho các đẳng linh hồn, xin Thiên Chúa giàu lòng thương xót đón nhận và ban cho các
ngài được hưởng ánh sáng vĩnh cửu.
</p>
<!-- Khung thông tin -->
<div class="callout-success">
<p class="u-my-5">🕕 <strong>Thời gian:</strong> 18h00 - Hằng ngày trong tháng 11.</p>
<p class="u-my-5">📍 <strong>Địa điểm:</strong> Nhà làm lễ Đất Thánh Giáo xứ.</p>
</div>
<p class="u-mb-15">
Kính mời cộng đoàn cùng tham dự, hiệp ý cầu nguyện và dâng lên Chúa những lời kinh yêu thương, như món quà
thiêng liêng dành cho các linh hồn đã qua đời.
</p>
</div>$gx$, $gx$Tháng 11 - Tháng Cầu Nguyện Cho Các Linh Hồn - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thang-11-cau-nguyen-linh-hon.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$mot-tam-long-mot-long-hieu-thao$gx$, $gx$MỘT TẤM LÒNG - MỘT LÒNG HIẾU THẢO$gx$, null, $gx$Trong những ngày chuẩn bị cho ngày lễ, cộng đoàn Dân Chúa Giáo xứ Hòa Giang đã cùng nhau quy tụ, chung tay dọn dẹp và sửa sang khuôn viên Đất Thánh...$gx$, (select id from public.categories where slug = $gx$tin-giao-xu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-31T12:01:09+07:00$gx$::timestamptz, $gx$/img/mot_tam_long_mot_long_hieu_thao.jpg$gx$, $gx$Một tấm lòng - Một lòng hiếu thảo$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-fw-600 u-italic">
“Anh em hãy mang gánh nặng cho nhau, như thế là anh em chu toàn luật Đức Kitô.” (Gl 6,2)
</p>
<p class="u-mb-15">
Trong những ngày chuẩn bị cho ngày lễ, cộng đoàn Dân Chúa Giáo xứ Hòa Giang đã cùng nhau quy tụ, chung tay
dọn dẹp và sửa sang khuôn viên Đất Thánh.
</p>
<p class="u-mb-15">
Với sự nhiệt thành và tinh thần trách nhiệm, mỗi người một việc, mỗi người một chút công sức, tất cả đã góp
phần làm cho nơi an nghỉ của những người thân yêu thêm sạch đẹp, khang trang và trang nghiêm.
</p>
<p class="u-mb-15">
Xin tri ân những tấm lòng quảng đại đã âm thầm góp sức, để việc chuẩn bị cho ngày lễ được chu toàn trong
tình hiệp thông và yêu thương.
</p>
</div>$gx$, $gx$Một Tấm Lòng - Một Lòng Hiếu Thảo - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$mot-tam-long-mot-long-hieu-thao.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tron-nghia-tri-an$gx$, $gx$TRỌN NGHĨA TRI ÂN - VẸN TÌNH HIẾU THẢO$gx$, null, $gx$Trong tháng cầu nguyện cho các linh hồn, kính mời quý gia đình dành chút thời gian đến Đất Thánh để dọn dẹp cỏ rác, lau chùi và chỉnh trang phần mộ của ông bà, cha mẹ...$gx$, (select id from public.categories where slug = $gx$tin-giao-xu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-27T12:01:08+07:00$gx$::timestamptz, $gx$/img/tron_nghia_tri_an_ven_tinh_hieu_thao.jpg$gx$, $gx$Trọn nghĩa tri ân - Vẹn tình hiếu thảo$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong tháng cầu nguyện cho các linh hồn, kính mời quý gia đình dành chút thời gian đến Đất Thánh để dọn dẹp
cỏ rác, lau chùi và chỉnh trang phần mộ của ông bà, cha mẹ cùng những người thân đã an nghỉ.
</p>
<p class="u-mb-15">
Đó không chỉ là việc làm sạch đẹp nơi an nghỉ của những người đã khuất, mà còn là nghĩa cử thể hiện lòng hiếu
kính, sự tri ân và tình yêu thương của người còn sống dành cho những người thân yêu. Xin mỗi việc làm nhỏ bé
trở thành một lời cầu nguyện chân thành, mỗi nén hương là một dấu chỉ yêu thương, và mỗi lời kinh là món quà
thiêng liêng dâng lên các linh hồn.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Nguyện xin Thiên Chúa giàu lòng thương xót đón nhận các linh hồn vào hưởng ánh sáng và bình an muôn đời bên
Ngài.
</p>
</div>$gx$, $gx$Trọn Nghĩa Tri Ân - Vẹn Tình Hiếu Thảo - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$tron-nghia-tri-an.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$chuong-trinh-phung-vu-thang-11$gx$, $gx$CHƯƠNG TRÌNH PHỤNG VỤ THÁNH LỄ TRONG THÁNG 11 - GIÁO XỨ HÒA GIANG$gx$, null, $gx$Chương trình phụng vụ Thánh lễ trong tháng 11 của Giáo xứ Hòa Giang. Xin quý cộng đoàn xem chi tiết trong bài.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-26T12:01:07+07:00$gx$::timestamptz, $gx$/img/chuong_trinh_phung_vu_thang_11.jpg$gx$, $gx$Chương trình phụng vụ Thánh lễ trong tháng 11 Giáo xứ Hòa Giang$gx$, $gx$$gx$, $gx$Chương Trình Phụng Vụ Thánh Lễ Tháng 11 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$chuong-trinh-phung-vu-thang-11.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$ban-on-goi-giao-xu$gx$, $gx$BAN ƠN GỌI GIÁO XỨ HÒA GIANG$gx$, null, $gx$Giữa muôn nẻo đường đời, xin mỗi người trẻ biết lắng nghe tiếng Chúa thì thầm trong tim, can đảm đáp lại lời mời gọi yêu thương và quảng đại dấn thân...$gx$, (select id from public.categories where slug = $gx$tin-giao-xu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-25T12:01:06+07:00$gx$::timestamptz, $gx$/img/ban_on_goi_giao_xu.jpg$gx$, $gx$Ban Ơn Gọi Giáo Xứ Hòa Giang$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Giữa muôn nẻo đường đời, xin mỗi người trẻ biết lắng nghe tiếng Chúa thì thầm trong tim, can đảm đáp lại lời
mời gọi yêu thương và quảng đại dấn thân trên hành trình ơn gọi.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
“Lạy Chúa, này con đây, xin hãy sai con.”
</p>
</div>$gx$, $gx$Ban Ơn Gọi Giáo Xứ Hòa Giang - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$ban-on-goi-giao-xu.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$hoc-giao-ly-thang-man-coi$gx$, $gx$HỌC GIÁO LÝ THÁNG MÂN CÔI$gx$, null, $gx$Học giáo lý tháng Mân Côi - Siêng năng lần chuỗi, thêm yêu mến Mẹ Maria.$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-18T12:01:05+07:00$gx$::timestamptz, $gx$/img/hoc_giao_ly_thang_man_coi.jpg$gx$, $gx$Học giáo lý tháng Mân Côi$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Học giáo lý tháng Mân Côi - Siêng năng lần chuỗi, thêm yêu mến Mẹ Maria.
</p>
</div>$gx$, $gx$Học Giáo Lý Tháng Mân Côi - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$hoc-giao-ly-thang-man-coi.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$chuong-trinh-muc-vu-thuong-nhat$gx$, $gx$CHƯƠNG TRÌNH MỤC VỤ THƯỜNG NHẬT - GIÁO XỨ HÒA GIANG$gx$, null, $gx$Chương trình mục vụ thường nhật của Giáo xứ Hòa Giang. Xin quý cộng đoàn xem chi tiết trong bài.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-15T12:01:04+07:00$gx$::timestamptz, $gx$/img/chuong_trinh_muc_vu_thuong_nhat.jpg$gx$, $gx$Chương trình mục vụ thường nhật Giáo xứ Hòa Giang$gx$, $gx$$gx$, $gx$Chương Trình Mục Vụ Thường Nhật - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$chuong-trinh-muc-vu-thuong-nhat.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$theo-chan-nhung-chuyen-di$gx$, $gx$THEO CHÂN NHỮNG CHUYẾN ĐI - GHI LẠI NHỮNG KHOẢNH KHẮC ĐỨC TIN$gx$, $gx$THEO CHÂN NHỮNG CHUYẾN ĐI - GHI LẠI NHỮNG KHOẢNH KHẮC ĐỨC TIN ❤️$gx$, $gx$Ngày 13/10 - Hành trình đến với công việc phục vụ ngày lễ kính Đức Mẹ hiện ra tại Fatima. Dù đường xa hay công việc có bận rộn, ekip vẫn luôn sẵn sàng lên đường...$gx$, (select id from public.categories where slug = $gx$tin-giao-xu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-14T12:01:03+07:00$gx$::timestamptz, $gx$/img/theo_chan_nhung_chuyen_di.jpg$gx$, $gx$Theo chân những chuyến đi - Ghi lại những khoảnh khắc đức tin$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Ngày 13/10 - Hành trình đến với công việc phục vụ ngày lễ kính Đức Mẹ hiện ra tại Fatima.
</p>
<p class="u-mb-15">
Dù đường xa hay công việc có bận rộn, ekip vẫn luôn sẵn sàng lên đường, góp một phần nhỏ bé để lan tỏa những
hình ảnh đẹp, những giây phút sốt sắng và thiêng liêng đến cộng đoàn. 🙏
</p>
<p class="u-mb-15">
📷 Chụp ảnh | 🎬 Quay phim | 🔴 Livestream | 🎞️ Dựng phim theo yêu cầu
</p>
<p class="u-mb-15">
⛪ <strong>Xuân Trường</strong> - Tận tâm trong từng khung hình, trọn vẹn trong từng khoảnh khắc!<br/>
Công ty Truyền thông Xuân Trường KG
</p>
<p style="color: #666; font-size: 0.95rem">
#XuanTruong #NgayLeDucMeFatima #QuayPhimNhaTho #LivestreamThanhLe #ChupAnhSuKien
</p>
</div>$gx$, $gx$Theo Chân Những Chuyến Đi - Ghi Lại Khoảnh Khắc Đức Tin - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$theo-chan-nhung-chuyen-di.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-bon-mang-giao-khu-4$gx$, $gx$THÁNH LỄ MỪNG BỔN MẠNG GIÁO KHU 4$gx$, null, $gx$Thánh lễ mừng bổn mạng Giáo khu 4 đã diễn ra trong bầu khí trang nghiêm, sốt sắng và tràn đầy niềm vui. Cộng đoàn cùng quy tụ bên Chúa, dâng lời tạ ơn và hiệp nguyện cho từng gia đình...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-08T12:01:02+07:00$gx$::timestamptz, $gx$/img/thanh_le_bon_mang_giao_khu_4.jpg$gx$, $gx$Thánh Lễ Mừng Bổn Mạng Giáo Khu 4$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Thánh lễ mừng bổn mạng Giáo khu 4 đã diễn ra trong bầu khí trang nghiêm, sốt sắng và tràn đầy niềm vui. Cộng
đoàn cùng quy tụ bên Chúa, dâng lời tạ ơn và hiệp nguyện cho từng gia đình trong Giáo khu.
</p>
<p class="u-mb-15">
Nguyện xin Đức Mẹ Mân Côi luôn đồng hành, gìn giữ và dẫn đưa cộng đoàn Giáo khu 4 trên hành trình đức tin.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
📷 Những khoảnh khắc sau Thánh lễ | 07.10.2026
</p>
</div>$gx$, $gx$Thánh Lễ Mừng Bổn Mạng Giáo Khu 4 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thanh-le-bon-mang-giao-khu-4.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$mung-bon-mang-thanh-teresa$gx$, $gx$MỪNG BỔN MẠNG THÁNH TÊRÊSA HÀI ĐỒNG GIÊSU$gx$, null, $gx$01/10 - một ngày thật đặc biệt của Ca đoàn Têrêsa và Ban Lễ Sinh. Một bữa tiệc nhỏ, vài món quà nhỏ, nhưng đổi lại là cả một bầu trời tiếng cười và những kỷ niệm thật đẹp...$gx$, (select id from public.categories where slug = $gx$tin-giao-xu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-04T12:01:01+07:00$gx$::timestamptz, $gx$/img/mung_bon_mang_thanh_teresa.jpg$gx$, $gx$Mừng bổn mạng Thánh Têrêsa Hài Đồng Giêsu$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
01/10 - một ngày thật đặc biệt của Ca đoàn Têrêsa và Ban Lễ Sinh.
</p>
<p class="u-mb-15">
Một bữa tiệc nhỏ, vài món quà nhỏ, nhưng đổi lại là cả một bầu trời tiếng cười và những kỷ niệm thật đẹp.
</p>
<p class="u-mb-15">
Cảm ơn vì đã cùng nhau phục vụ, cùng nhau cố gắng và cùng nhau tạo nên những khoảnh khắc đáng nhớ. Mong
chúng ta sẽ luôn giữ được ngọn lửa nhiệt thành này, để mỗi lần gặp nhau không chỉ là phục vụ, mà còn là một
lần được lớn lên cùng nhau.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
🌷 Chúc mừng bổn mạng! Xin Thánh Têrêsa Hài Đồng Giêsu luôn đồng hành và cầu bầu cho tất cả chúng ta. 🙏
</p>
</div>$gx$, $gx$Mừng Bổn Mạng Thánh Têrêsa Hài Đồng Giêsu - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$mung-bon-mang-thanh-teresa.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$phat-qua-dau-thang$gx$, $gx$PHÁT QUÀ ĐẦU THÁNG$gx$, null, $gx$Tháng mới bắt đầu bằng những nụ cười thật trong trẻo của các em thiếu nhi Giáo xứ Hòa Giang. Nhân dịp đầu tháng, Cha Sở và Cha Phó đã gửi những phần quà nhỏ đến các em...$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-04T12:01:00+07:00$gx$::timestamptz, $gx$/img/phat_qua_dau_thang.jpg$gx$, $gx$Phát quà đầu tháng cho thiếu nhi Giáo xứ Hòa Giang$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Tháng mới bắt đầu bằng những nụ cười thật trong trẻo của các em thiếu nhi Giáo xứ Hòa Giang.
</p>
<p class="u-mb-15">
Nhân dịp đầu tháng, Cha Sở Phanxicô Xaviê và Cha Phó Tôma Thiện đã gửi những phần quà nhỏ đến các em thiếu
nhi trong Giáo xứ, như một lời yêu thương, quan tâm và chúc lành dành cho những mầm non của Giáo hội.
</p>
</div>$gx$, $gx$Phát Quà Đầu Tháng - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$phat-qua-dau-thang.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$mung-bon-mang-ca-doan-teresa$gx$, $gx$MỪNG BỔN MẠNG CA ĐOÀN TÊRÊSA & BAN LỄ SINH$gx$, $gx$🌹 MỪNG BỔN MẠNG CA ĐOÀN TÊRÊSA & BAN LỄ SINH 🌹$gx$, $gx$Trong niềm vui mừng kính Thánh Têrêsa Hài Đồng Giêsu - bổn mạng của Ca đoàn Têrêsa và Ban Lễ sinh, xin gửi đến tất cả các bạn lời chúc mừng thân thương và những lời cảm ơn chân thành nhất...$gx$, (select id from public.categories where slug = $gx$tin-giao-xu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-10-01T12:00:59+07:00$gx$::timestamptz, $gx$/img/mung_bon_mang_ca_doan_teresa.jpg$gx$, $gx$Mừng bổn mạng Ca đoàn Têrêsa và Ban Lễ Sinh$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong niềm vui mừng kính Thánh Têrêsa Hài Đồng Giêsu - bổn mạng của Ca đoàn Têrêsa và Ban Lễ sinh, xin gửi
đến tất cả các bạn lời chúc mừng thân thương và những lời cảm ơn chân thành nhất.
</p>
<p class="u-mb-15">
Cảm ơn các bạn đã luôn âm thầm phục vụ, góp phần làm cho những Thánh lễ thêm sốt sắng và trang nghiêm. Dù là
tiếng hát, tiếng đàn hay từng bước chân phục vụ nơi cung thánh, mỗi sự hy sinh và cố gắng của các bạn đều
thật đáng quý.
</p>
<p class="u-mb-15">
Có thể đôi lúc mệt mỏi, có những lúc chưa hoàn hảo, nhưng mong rằng các bạn vẫn luôn giữ được niềm vui, tinh
thần phục vụ và một trái tim đơn sơ như Thánh Têrêsa.
</p>
<p class="u-mb-15">
Xin Chúa qua lời chuyển cầu của Thánh Têrêsa luôn đồng hành, ban thêm sức mạnh và lòng nhiệt thành để Ca đoàn
Têrêsa và Ban Lễ sinh ngày càng đoàn kết, trưởng thành và phục vụ bằng tất cả tình yêu.
</p>
<p class="u-mb-15">
💐 Chúc mừng bổn mạng! Cảm ơn vì đã cùng nhau phục vụ và viết nên những điều thật đẹp cho cộng đoàn.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
🌹 “Hãy làm những việc nhỏ bé với một tình yêu lớn lao.”
</p>
</div>$gx$, $gx$Mừng Bổn Mạng Ca Đoàn Têrêsa & Ban Lễ Sinh - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$mung-bon-mang-ca-doan-teresa.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$mung-kinh-thanh-teresa$gx$, $gx$THÔNG BÁO | MỪNG KÍNH THÁNH TÊRÊSA HÀI ĐỒNG GIÊSU - BỔN MẠNG CA ĐOÀN THIẾU NHI & BAN LỄ SINH$gx$, null, $gx$Giờ lễ 04g45, ngày 01/10/2026, tại Giáo xứ Hòa Giang. Kính mời cộng đoàn cùng tham dự Thánh lễ và hiệp thông cầu nguyện cho Ca đoàn Thiếu Nhi & Ban Lễ Sinh.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-09-30T12:00:58+07:00$gx$::timestamptz, $gx$/img/thanh_le_bon_mang_ca_doan_thieu_nhi.jpg$gx$, $gx$Mừng kính Thánh Têrêsa Hài Đồng Giêsu - Bổn mạng Ca đoàn Thiếu Nhi và Ban Lễ Sinh$gx$, $gx$<div class="article-content">
<!-- Khung thông tin sự kiện -->
<div style="
background: #fdfaf6;
border-left: 4px solid #27ae60;
padding: 20px;
margin: 0 0 20px 0;
border-radius: 0 8px 8px 0;
">
<p class="u-my-5">⏰ <strong>Giờ lễ:</strong> 04g45</p>
<p class="u-my-5">📅 <strong>Ngày:</strong> 01/10/2026</p>
<p class="u-my-5">⛪ <strong>Tại:</strong> Giáo xứ Hòa Giang</p>
</div>
<p class="u-mb-15">
Kính mời cộng đoàn cùng tham dự Thánh lễ và hiệp thông cầu nguyện cho Ca đoàn Thiếu Nhi &amp; Ban Lễ Sinh.
</p>
</div>$gx$, $gx$Mừng Kính Thánh Têrêsa Hài Đồng Giêsu - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$mung-kinh-thanh-teresa.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-bon-mang-khu-3$gx$, $gx$THÔNG BÁO | THÁNH LỄ BỔN MẠNG KHU 3$gx$, null, $gx$Mừng kính Ba Tổng Lãnh Thiên Thần Michael - Raphael - Gabriel. Kính mời cộng đoàn cùng tham dự Thánh lễ và hiệp thông cầu nguyện cho Khu 3.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-09-27T12:00:57+07:00$gx$::timestamptz, $gx$/img/thanh_le_bon_mang_khu_3.jpg$gx$, $gx$Thánh Lễ Bổn Mạng Khu 3$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Mừng kính Ba Tổng Lãnh Thiên Thần Michael - Raphael - Gabriel. Kính mời cộng đoàn cùng tham dự Thánh lễ và
hiệp thông cầu nguyện cho Khu 3.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Tổng lãnh Thiên Thần Michael - Raphael - Gabriel, xin cầu bầu cho chúng con!
</p>
</div>$gx$, $gx$Thánh Lễ Bổn Mạng Khu 3 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thanh-le-bon-mang-khu-3.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$vui-trung-thu$gx$, $gx$VUI TRUNG THU CÙNG CHÚA GIÊ-SU$gx$, $gx$VUI TRUNG THU CÙNG CHÚA GIÊ-SU 🌕💛$gx$, $gx$Vậy là một mùa Trung thu nữa lại qua… Có tiếng cười, có những chiếc lồng đèn, có những phần quà nhỏ và thật nhiều khoảnh khắc đáng nhớ...$gx$, (select id from public.categories where slug = $gx$tin-giao-xu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-09-25T12:00:56+07:00$gx$::timestamptz, $gx$/img/vui_trung_thu.jpg$gx$, $gx$Vui Trung Thu Cùng Chúa Giê-su$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Vậy là một mùa Trung thu nữa lại qua… Có tiếng cười, có những chiếc lồng đèn, có những phần quà nhỏ và thật
nhiều khoảnh khắc đáng nhớ. 🥹✨
</p>
<p class="u-mb-15">
Cảm ơn các bạn thiếu nhi đã đến và cùng nhau tạo nên một đêm Trung thu thật rộn ràng. Cảm ơn vì đã mang đến
cho Giáo xứ những nụ cười thật đẹp. 🫶🏻
</p>
<p class="u-mb-15">
Trung thu hết rồi, nhưng kỷ niệm thì vẫn còn ở đây. Hẹn gặp lại các bạn nhỏ trong những mùa Trung thu tiếp
theo nhé! 🌙🎁
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Vui Trung Thu - Vui cùng Chúa Giê-su! ❤️
</p>
</div>$gx$, $gx$Vui Trung Thu Cùng Chúa Giêsu - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$vui-trung-thu.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$cong-tac-chuan-bi-vui-trung-thu$gx$, $gx$CÔNG TÁC CHUẨN BỊ | VUI TRUNG THU CÙNG CHÚA GIÊSU$gx$, null, $gx$Không khí Trung Thu đang dần rộn ràng tại Giáo xứ Hoà Giang! Những ngày qua, các bạn Huynh trưởng - Dự trưởng đang tất bật chuẩn bị...$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-09-23T12:00:55+07:00$gx$::timestamptz, $gx$/img/cong_tac_chuan_bi_vui_trung_thu.jpg$gx$, $gx$Công tác chuẩn bị vui Trung Thu$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Không khí Trung Thu đang dần rộn ràng tại Giáo xứ Hoà Giang!
🏮
</p>
<p class="u-mb-15">
Những ngày qua, các bạn Huynh trưởng - Dự trưởng đang tất bật chuẩn
bị cho ngày Trung Thu: người lo kiếm rơm, người chuẩn bị lồng đèn,
ngôi sao, dây nơ, đèn trang trí... Mỗi người một việc, cùng nhau góp
sức để không gian Nhà xứ trở nên thật ấm áp và rực rỡ.
</p>
<p class="u-mb-15">
Từng bó rơm, từng chiếc đèn, từng góc trang trí đều chứa đựng sự
nhiệt tình và tinh thần phục vụ của các Trưởng, với mong muốn mang
đến cho các em một mùa Trung Thu thật vui và ý nghĩa.
</p>
<p class="u-mb-15 u-fw-600">
Hẹn gặp các bạn Thiếu Nhi không phân biệt Tôn giáo và các bạn Thiếu
Nhi Hoà Giang vào:
</p>
<ul class="u-mb-15 u-pl-20">
<li>📅 Thứ Năm, 24/09/2026</li>
<li>⛪ Thánh Lễ lúc 18h00</li>
<li>🎁 Sau Thánh Lễ: Phát quà Trung Thu</li>
</ul>
<p class="u-mt-20 u-fw-600 u-italic">
Không có đêm hội, nhưng vẫn có ánh trăng, niềm vui và Chúa Giêsu
hiện diện giữa cộng đoàn. 🏮
</p>
</div>$gx$, $gx$Công Tác Chuẩn Bị | Vui Trung Thu Cùng Chúa Giêsu - Giáo Xứ Hòa Giang$gx$, null, 548, 853, $gx$cong-tac-chuan-bi-vui-trung-thu.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$khai-giang-giao-li-2026-2027$gx$, $gx$THÁNH LỄ | KHAI GIẢNG NĂM HỌC GIÁO LÝ 2026-2027 & NGHI THỨC NÂNG KHĂN$gx$, null, $gx$Trong niềm vui của ngày khai giảng, cộng đoàn Giáo xứ Hoà Giang cùng quy tụ bên Chúa, hân hoan bước vào năm học mới với chủ đề Học cùng Chúa Giêsu...$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-09-15T12:00:54+07:00$gx$::timestamptz, $gx$/img/khai_giang_giao_li_2026-2027.jpg$gx$, $gx$Khai Giảng Năm Học Giáo Lý 2026-2027 & Nghi Thức Nâng Khăn$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong niềm vui của ngày khai giảng, cộng đoàn Giáo xứ Hoà Giang cùng
quy tụ bên Chúa, hân hoan bước vào năm học mới với chủ đề:
</p>
<p style="
margin-bottom: 15px;
text-align: center;
font-weight: 600;
color: #b8860b;
">
✨ “Học cùng Chúa Giêsu - Sống yêu thương phục vụ” ✨
</p>
<p class="u-mb-15">
Từ nghi thức chào cờ, nâng khăn, trao quà khích lệ quý GLV và HĐMV
Giáo xứ đến lời cảm ơn của các em thiếu nhi, mỗi khoảnh khắc đều là
một lời tạ ơn và sự hiệp nhất trong tình yêu Chúa.
</p>
<p class="u-mb-15">
Tiếng gọi khai mạc năm học của Cha Tuyên úy cùng Thánh Lễ khai giảng
đã mở ra hành trình mới, nơi mỗi bài học Giáo lý trở thành hạt giống
đức tin được gieo vào tâm hồn các em. 🙏
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Nguyện xin Chúa Giêsu, người Thầy chí ái, luôn đồng hành và dẫn bước
chúng con, để biết học nơi Chúa, sống yêu thương và phục vụ anh chị
em mình.
</p>
</div>$gx$, $gx$Khai Giảng Năm Học Giáo Lý 2026-2027 & Nghi Thức Nâng Khăn - Giáo Xứ Hòa Giang$gx$, null, 832, 848, $gx$khai-giang-giao-li-2026-2027.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-bon-mang-gioi-hien-mau-2026$gx$, $gx$THÁNH LỄ BỔN MẠNG GIỚI HIỀN MẪU$gx$, null, $gx$Sáng ngày 27/08, gần 100 bà mẹ Công Giáo cùng quy tụ trong đoàn rước, nối dài những bước chân tiến vào Thánh đường, mang theo lời kinh...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-27T12:00:53+07:00$gx$::timestamptz, $gx$/img/thanh_le_bon_mang_gioi_hien_mau_2026.jpg$gx$, $gx$Thánh Lễ Bổn Mạng Giới Hiền Mẫu$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Sáng ngày 27/08, gần 100 bà mẹ Công Giáo cùng quy tụ trong đoàn
rước, nối dài những bước chân tiến vào Thánh đường, mang theo lời
kinh, niềm tin và những ước nguyện cho gia đình.
</p>
<p class="u-mb-15">
Thánh Lễ được cử hành trong bầu khí trang nghiêm và sốt sắng, với sự
hiện diện của Cha sở Phanxicô Xaviê và Cha Giáo Giuse. Qua bài giảng
của Cha Giáo Giuse, cộng đoàn được mời gọi noi gương Mẹ Maria, sống
đức tin bằng tình yêu, sự hy sinh và lòng phó thác trong từng mái
ấm.
</p>
<p class="u-mb-15">
Khép lại Thánh Lễ là những lời cảm ơn chân thành từ đại diện Giới
Hiền Mẫu, như một nốt nhạc dịu dàng dâng lên Chúa và Mẹ, kết lại một
ngày mừng Bổn mạng tràn đầy hồng ân.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Cùng thánh nữ Mônica bước đi, cùng vun đắp những mái ấm ngập tràn
yêu thương. Amen! 🌿
</p>
</div>$gx$, $gx$Thánh Lễ Bổn Mạng Giới Hiền Mẫu - Giáo Xứ Hòa Giang$gx$, null, 817, 831, $gx$thanh-le-bon-mang-gioi-hien-mau-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tinh-tam-xung-toi-gioi-hien-mau$gx$, $gx$TĨNH TÂM & XƯNG TỘI - GIỚI HIỀN MẪU$gx$, null, $gx$Lắng đọng tâm hồn, trở về bên Chúa và kín múc bình an nơi lòng thương xót Ngài. Cùng tĩnh tâm và lãnh nhận Bí tích Hòa Giải...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-26T12:00:52+07:00$gx$::timestamptz, $gx$/img/tinh_tam_xung_toi_hien_mau.jpg$gx$, $gx$Tĩnh Tâm & Xưng Tội - Giới Hiền Mẫu$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Lắng đọng tâm hồn, trở về bên Chúa và kín múc bình an nơi lòng
thương xót Ngài. Cùng tĩnh tâm và lãnh nhận Bí tích Hòa Giải, chuẩn
bị tâm hồn mừng ngày Bổn mạng.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
“Hãy trở về với Ta hết lòng” | 26.08.2026 🌿
</p>
</div>$gx$, $gx$Tĩnh Tâm & Xưng Tội - Giới Hiền Mẫu - Giáo Xứ Hòa Giang$gx$, null, 810, 816, $gx$tinh-tam-xung-toi-gioi-hien-mau.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tinh-tam-va-thanh-le-mung-bon-mang-hien-mau$gx$, $gx$THÔNG BÁO | TĨNH TÂM VÀ THÁNH LỄ MỪNG BỔN MẠNG HIỀN MẪU$gx$, null, $gx$Trân trọng thông báo đến cộng đoàn và quý hội viên Hiền Mẫu Giáo xứ Hòa Giang về chương trình Tĩnh tâm và Thánh lễ mừng kính Bổn mạng...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-24T12:00:51+07:00$gx$::timestamptz, $gx$/img/hien_mau_2026.jpg$gx$, $gx$Tĩnh Tâm và Thánh Lễ Mừng Bổn Mạng Hiền Mẫu$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trân trọng thông báo đến cộng đoàn và quý hội viên Hiền Mẫu Giáo xứ
Hòa Giang về chương trình Tĩnh tâm và Thánh lễ mừng kính Bổn mạng.
</p>
<p class="u-mb-15">
Kính mời quý bà, quý chị em hiệp thông tham dự đầy đủ để cùng nhau
lắng đọng tâm hồn, dâng lời tạ ơn Chúa và cầu xin ơn thiêng qua lời
chuyển cầu của vị thánh bổn mạng.
</p>
<p class="u-mt-20 u-fw-600 u-italic">
Nguyện xin Chúa chúc lành cho gia đình và sứ mạng của các bà mẹ
trong gia đình và cộng đoàn giáo xứ. 🌸
</p>
</div>$gx$, $gx$Thông Báo: Tĩnh Tâm Và Thánh Lễ Mừng Bổn Mạng Hiền Mẫu - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$tinh-tam-va-thanh-le-mung-bon-mang-hien-mau.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-mung-bon-mang-khu-1$gx$, $gx$THÁNH LỄ MỪNG BỔN MẠNG KHU 1$gx$, null, $gx$Trong niềm vui và tâm tình tạ ơn, cộng đoàn Khu 1 - Giáo xứ Hoà Giang hân hoan quy tụ bên bàn tiệc Thánh Thể, mừng kính Đức Maria Nữ Vương...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-21T12:00:50+07:00$gx$::timestamptz, $gx$/img/thanh_le_mung_bon_mang_khu_1.jpg$gx$, $gx$Thánh Lễ Mừng Bổn Mạng Khu 1$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong niềm vui và tâm tình tạ ơn, cộng đoàn Khu 1 - Giáo xứ Hoà
Giang hân hoan quy tụ bên bàn tiệc Thánh Thể, mừng kính Đức Maria Nữ
Vương - Bổn mạng Khu 1.
</p>
<p class="u-mb-15">
Xin Mẹ luôn chuyển cầu cùng Chúa, chở che từng gia đình và dẫn bước
cộng đoàn trên hành trình đức tin.
</p>
<p class="u-mb-15 u-fw-600">
Mừng lễ Bổn mạng - mừng một cộng đoàn cùng sống, cùng tin và cùng
yêu thương trong Chúa. 🌿
</p>
</div>$gx$, $gx$Thánh Lễ Mừng Bổn Mạng Khu 1 - Giáo Xứ Hòa Giang$gx$, null, 801, 809, $gx$thanh-le-mung-bon-mang-khu-1.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$loi-cam-on-cha-so-2026$gx$, $gx$LỜI CẢM ƠN CHA SỞ$gx$, null, $gx$Chúng con xin chân thành cảm ơn Cha Sở Phanxicô Xaviê Trịnh Quốc Đạt đã yêu thương, quan tâm và tạo điều kiện cho Huynh trưởng - Dự trưởng Giáo xứ Hoà Giang...$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-22T12:00:49+07:00$gx$::timestamptz, $gx$/img/loi_cam_on_cha_so.jpg$gx$, $gx$Lời Cảm Ơn Cha Sở$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Chúng con xin chân thành cảm ơn Cha Sở Phanxicô Xaviê Trịnh Quốc Đạt
đã yêu thương, quan tâm và tạo điều kiện cho Huynh trưởng - Dự
trưởng Giáo xứ Hoà Giang có chuyến hành hương về Tắc Sậy - nơi Chân
phước Phanxicô Xaviê Trương Bửu Diệp.
</p>
<p class="u-mb-15">
Một chuyến đi khép lại, nhưng những lời kinh, những phút giây lắng
đọng và hồng ân nhận được vẫn còn ở lại.
</p>
<p class="u-mb-15">
Chúng con xin cảm ơn Cha. Nguyện xin Chúa luôn gìn giữ Cha trong
bình an và ân sủng, để Cha tiếp tục đồng hành cùng chúng con trên
hành trình đức tin và phục vụ.
</p>
</div>$gx$, $gx$Lời Cảm Ơn Cha Sở - Giáo Xứ Hòa Giang$gx$, null, 790, 800, $gx$loi-cam-on-cha-so-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-bon-mang-khu-1-2026$gx$, $gx$THÁNH LỄ BỔN MẠNG KHU 1 - ĐỨC MARIA NỮ VƯƠNG$gx$, null, $gx$“Tôi đây là nữ tỳ của Chúa.” (Lc 1,26-38). Trong niềm vui mừng kính Đức Maria Nữ Vương, cộng đoàn Khu 1 hân hoan dâng lên Mẹ những lời kinh...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-21T12:00:48+07:00$gx$::timestamptz, $gx$/img/bon_mang_khu_1.jpg$gx$, $gx$Thánh Lễ Bổn Mạng Khu 1 - Đức Maria Nữ Vương$gx$, $gx$<div class="article-content">
<p class="u-mb-20 u-fw-600 u-italic">
“Tôi đây là nữ tỳ của Chúa.” (Lc 1,26-38)
</p>
<p class="u-mb-15">
Trong niềm vui mừng kính Đức Maria Nữ Vương, cộng đoàn Khu 1 hân
hoan dâng lên Mẹ những lời kinh, tâm tình tạ ơn và cả những ước
nguyện đơn sơ nơi bàn tiệc Thánh Thể.
</p>
<p class="u-mb-15">
Xin Mẹ dạy chúng con biết noi gương Mẹ, sống khiêm nhường, quảng đại
và can đảm thưa lời “Xin Vâng” trước mọi điều Chúa gửi trao.
</p>
<p style="
font-weight: 600;
font-style: italic;
margin-top: 20px;
color: #2980b9;
">
💙 Bên Mẹ - Khu 1 cùng bước đi trong bình an, hiệp nhất và tình yêu
của Chúa.
</p>
</div>$gx$, $gx$Thánh Lễ Bổn Mạng Khu 1 - Đức Maria Nữ Vương - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thanh-le-bon-mang-khu-1-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-ruoc-le-lan-dau-2026$gx$, $gx$THÁNH LỄ RƯỚC LỄ LẦN ĐẦU - MỪNG KÍNH ĐỨC MẸ HỒN XÁC LÊN TRỜI$gx$, null, $gx$Trong niềm vui mừng kính Đức Maria Hồn Xác Lên Trời, 16 em thiếu nhi Giáo xứ Hòa Giang hân hoan bước đến bàn tiệc Thánh Thể...$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-15T12:00:47+07:00$gx$::timestamptz, $gx$/img/thanh_le_ruoc_le_lan_dau_2026.jpg$gx$, $gx$Thánh Lễ Rước Lễ Lần Đầu - Mừng Kính Đức Mẹ Hồn Xác Lên Trời$gx$, $gx$<div class="article-content">
<p class="u-mb-15">
Trong niềm vui mừng kính Đức Maria Hồn Xác Lên Trời, 16 em thiếu nhi
Giáo xứ Hòa Giang hân hoan bước đến bàn tiệc Thánh Thể, lần đầu tiên
đón Chúa Giêsu vào tâm hồn.
</p>
<p class="u-mb-15">
Từ giây phút ấy, một hành trình mới bắt đầu — hành trình có Chúa ở
cùng, có Mẹ Maria đồng hành và có tình yêu của gia đình, cộng đoàn
nâng đỡ.
</p>
<p class="u-mb-15">
Nguyện xin Chúa Giêsu Thánh Thể luôn ở lại trong tâm hồn 16 em, trở
nên nguồn bình an, niềm vui và sức mạnh để các em biết sống yêu
thương, quảng đại và lớn lên mỗi ngày trong đức tin.
</p>
<p class="u-mb-15">
Xin Mẹ Maria, Mẹ của những con bé nhỏ, luôn dang rộng vòng tay chở
che, dẫn bước các em trên hành trình theo Chúa. 🕊️
</p>
<p class="u-mt-20 u-fw-600 u-italic">
16 tâm hồn - 16 lời thưa “xin vâng” - cùng bước vào một hành trình
mới với Chúa. 🤍
</p>
</div>$gx$, $gx$Thánh Lễ Rước Lễ Lần Đầu - Mừng Kính Đức Mẹ Hồn Xác Lên Trời - Giáo Xứ Hòa Giang$gx$, null, 763, 789, $gx$thanh-le-ruoc-le-lan-dau-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$don-long-tap-nghi-thuc-2026$gx$, $gx$DỌN LÒNG - TẬP NGHI THỨC$gx$, null, $gx$Một buổi tối cùng nhau dọn lòng, tập nghi thức và chuẩn bị thật sốt sắng, để sẵn sàng đón Chúa vào lòng trong ngày mai.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-14T12:00:46+07:00$gx$::timestamptz, $gx$/img/tap_nghi_thuc_2026.jpg$gx$, $gx$Dọn Lòng - Tập Nghi Thức 2026$gx$, $gx$<div class="article-content">
<p class="u-mb-20 u-fw-600 u-italic">
"Một buổi tối cùng nhau dọn lòng, tập nghi thức và chuẩn bị thật sốt
sắng, để sẵn sàng đón Chúa vào lòng trong ngày mai."
</p>
<!-- Khung thông tin sự kiện -->
<div class="callout-success">
<p class="u-my-5">📅 <strong>Ngày:</strong> 14/08/2026</p>
<p class="u-my-5">⏰ <strong>Thời gian:</strong> 19g55</p>
<p class="u-my-5">
📍 <strong>Địa điểm:</strong> Giáo xứ Hòa Giang
</p>
</div>
<p class="u-mb-15">
Hòa chung tâm tình sốt sắng hướng về ngày lễ trọng đại, các em thiếu
nhi và cộng đoàn đã có buổi tối cùng nhau dọn lòng, tập dượt các
nghi thức thật cẩn thận và chu đáo.
</p>
<p class="u-mb-15">
Kính mời cộng đoàn tiếp tục hiệp lời cầu nguyện cho các em, để qua
những giây phút chuẩn bị tâm hồn này, các em biết mở rộng cõi lòng
đón nhận ơn thánh Chúa trong ngày hồng phúc sắp tới.
</p>
</div>$gx$, $gx$Thông Báo: Dọn Lòng - Tập Nghi Thức - Giáo Xứ Hòa Giang$gx$, null, 757, 762, $gx$don-long-tap-nghi-thuc-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$ruoc-le-lan-dau-2026$gx$, $gx$Thánh Lễ Rước Lễ Lần Đầu$gx$, $gx$THÁNH LỄ RƯỚC LỄ LẦN ĐẦU$gx$, $gx$Một ngày hồng phúc khi các em nhỏ lần đầu tiên được đón Chúa Giêsu Thánh Thể vào tâm hồn. Kính mời cộng đoàn cùng hiệp thông cầu nguyện và chung vui trong ngày đặc biệt này.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-15T12:00:45+07:00$gx$::timestamptz, $gx$/img/ruoc_le_lan_dau_2026.jpg$gx$, $gx$Thánh Lễ Rước Lễ Lần Đầu - Giáo Xứ Hòa Giang$gx$, $gx$<div class="article-content">
<p class="u-mb-20 u-fw-600 u-italic">
"Một ngày hồng phúc đang đến gần - ngày các em lần đầu tiên được đón
Chúa Giêsu Thánh Thể vào tâm hồn."
</p>
<!-- Khung thông tin sự kiện -->
<div class="callout-success">
<p class="u-my-5">📅 <strong>Ngày:</strong> 15/08/2026</p>
<p class="u-my-5">⏰ <strong>Giờ:</strong> 04g45</p>
<p class="u-my-5">
📍 <strong>Địa điểm:</strong> Giáo xứ Hòa Giang
</p>
</div>
<p class="u-mb-15">
Kính mời cộng đoàn cùng hiệp thông cầu nguyện và chung vui với các
em trong ngày đặc biệt này.
</p>
<p class="u-mb-15">
Hẹn gặp nhau trong buổi sớm hồng ân, nơi Chúa đến và ở lại trong tâm
hồn các em.
</p>
</div>$gx$, $gx$Thông Báo: Thánh Lễ Rước Lễ Lần Đầu - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$ruoc-le-lan-dau-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$kham-benh-cap-thuoc-mien-phi-2026$gx$, $gx$Khám Bệnh - Cấp Phát Thuốc Miễn Phí Dành Cho Bà Con$gx$, $gx$KHÁM BỆNH - CẤP PHÁT THUỐC MIỄN PHÍ$gx$, $gx$Giáo xứ Hòa Giang chào đón đoàn y, bác sĩ và nhân viên y tế đến thăm khám, tư vấn sức khỏe và cấp phát thuốc miễn phí cho người có hoàn cảnh khó khăn.$gx$, (select id from public.categories where slug = $gx$bac-ai$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-08-01T12:00:44+07:00$gx$::timestamptz, $gx$/img/cap_thuoc_mien_phi.jpg$gx$, $gx$Khám bệnh cấp phát thuốc miễn phí Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12 u-italic">
<b>"Anh em hãy chữa lành các bệnh nhân." (Lc 10,9)</b>
</p>
<p class="u-mb-12">
Sáng ngày 01 tháng 08 năm 2026, Giáo xứ Hòa Giang hân hoan chào đón
đoàn y, bác sĩ và nhân viên y tế đến thăm khám, tư vấn sức khỏe và
cấp phát thuốc miễn phí dành cho quý cụ cao niên, người neo đơn, các
gia đình có hoàn cảnh khó khăn trong giáo xứ và bà con lương dân.
</p>
<p class="u-mb-12">
Hoạt động mang ý nghĩa bác ái và nhân văn sâu sắc, thể hiện tinh
thần yêu thương, phục vụ theo gương Chúa Giêsu, góp phần chăm sóc
sức khỏe cộng đồng và lan tỏa sự quan tâm đến những người đang cần
được nâng đỡ.
</p>
<p class="u-mb-12">
Giáo xứ xin trân trọng tri ân đoàn y, bác sĩ, quý nhân viên y tế,
quý ân nhân và các tình nguyện viên đã quảng đại dành thời gian,
chuyên môn và tâm huyết để phục vụ bà con. Nguyện xin Thiên Chúa
tuôn đổ muôn ơn lành, ban sức khỏe, bình an và luôn đồng hành với
quý vị trong sứ mạng cao đẹp của mình.
</p>
</div>$gx$, $gx$Khám Bệnh - Cấp Phát Thuốc Miễn Phí - Giáo Xứ Hòa Giang$gx$, null, 750, 756, $gx$kham-benh-cap-thuoc-mien-phi-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$on-dai-xa-portiuncula-2026$gx$, $gx$ƠN ĐẠI XÁ PORTIUNCULA [Trưa 01/08 - Đêm 02/08]$gx$, null, $gx$Ơn Đại Xá Portiuncula là Ơn mà Thánh Phanxicô thành Assisi đã xin Chúa Giêsu ban cho các tín hữu. Cùng tìm hiểu nguồn gốc và các điều kiện để lãnh nhận ơn đại xá.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-31T12:00:43+07:00$gx$::timestamptz, $gx$/img/on_dai_xa.jpg$gx$, $gx$Ơn Đại Xá Portiuncula Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
Ơn Đại Xá Portiuncula là Ơn mà Thánh Phanxicô thành Assisi đã xin
Chúa Giêsu ban cho các tín hữu.
</p>
<p class="u-mb-12">
PORTIUNCULA nghĩa là “Thửa Đất Nhỏ”. Đây là thửa đất gần Assisi mà
năm 1210 các đan sĩ Biển Đức đã nhượng lại để Thánh Phanxicô và các
anh em dùng làm nơi tu trì. Ở đó có một nhà nguyện nhỏ đổ nát. Thánh
Phanxicô đã cùng các anh em xây dựng lại. Một Đại Thánh Đường uy
nghi được xây dựng lên khoảng giữa những năm 1569-1679 và mang tước
hiệu “Đức Bà Các Thiên Thần”.
</p>
<p class="u-mb-12">
Ban đầu, từ năm 1216, ơn đại xá Portiuncula chỉ được ban cho những
ai viếng nhà nguyện Portiuncula. Về sau, Ơn này được mở rộng đến các
Nhà Thờ thuộc Dòng Anh Em Hèn Mọn (Dòng Phanxicô), và cuối cùng,
được mở rộng đến các Nhà Thờ trên toàn thế giới.
</p>
<p class="u-mb-8">
<b>Ta có thể lãnh nhận Ơn Đại Xá thông qua:</b>
</p>
<ol class="u-mb-12 u-pl-20">
<li>Viếng Nhà Thờ Giáo xứ</li>
<li>Đọc 1 Kinh Lạy Cha + 1 Kinh Tin Kính</li>
</ol>
<p class="u-mb-8 u-italic">
*Cùng với các điều kiện thông thường:
</p>
<ul class="u-mb-12 u-pl-20">
<li>Xưng tội: giục lòng thống hối.</li>
<li>Rước Mình Thánh Chúa.</li>
<li>
Cầu nguyện theo ý Đức Giáo Hoàng: Cầu cho Hội Thánh. Xin cho Hội
Thánh lãnh nhận từ Chúa Thánh Thần, ân sủng và sức mạnh để tự canh
tân dưới Ánh Sáng Tin Mừng.
</li>
</ul>
</div>$gx$, $gx$Ơn Đại Xá Portiuncula - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$on-dai-xa-portiuncula-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$ket-thuc-trai-he-2026$gx$, $gx$Khép Lại Trại Hè "Mầm Xanh Tin Yêu" 2026$gx$, $gx$KHÉP LẠI TRẠI HÈ "MẦM XANH TIN YÊU" 2026$gx$, $gx$Khép lại Trại hè "Mầm Xanh Tin Yêu", điều còn đọng lại không chỉ là những khoảnh khắc đẹp mà còn là biết bao tình thương và sự hy sinh âm thầm.$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-27T12:00:42+07:00$gx$::timestamptz, $gx$/img/ket_thuc_trai_he_2026.jpg$gx$, $gx$Tổng kết trại hè Mầm Xanh Tin Yêu 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12 u-italic">
<b>"Mọi ơn lành hoàn hảo đều từ trên cao, từ Cha ánh sáng mà xuống."
(Gc 1,17)</b>
</p>
<p class="u-mb-12">
Khép lại Trại hè "Mầm Xanh Tin Yêu", điều còn đọng lại không chỉ là
những khoảnh khắc đẹp, mà còn là biết bao tình thương, sự hy sinh và
những tấm lòng đã âm thầm góp sức để làm nên một mùa hè tràn đầy
hồng ân.
</p>
<p class="u-mb-12">
Trước hết, Xứ Đoàn Phêrô Đoàn Công Quý xin dâng lời tạ ơn Thiên
Chúa, vì Ngài đã luôn đồng hành, gìn giữ và chúc lành cho từng ngày
trại.
</p>
<p class="u-mb-12">
Xứ Đoàn xin bày tỏ lòng tri ân sâu sắc đến Cha Sở, quý Thầy, quý Sơ,
quý Ân nhân, quý Ban Hành Giáo, quý hội đoàn, quý Phụ huynh, quý
Huynh trưởng, các Anh Chị Cộng tác viên, các cô chú cùng toàn thể
các em trại sinh. Xin cảm ơn tất cả vì đã dành thời gian, công sức,
những lời cầu nguyện, sự quảng đại và tinh thần phục vụ để cùng nhau
làm nên một Trại hè "Mầm Xanh Tin Yêu" đầy ý nghĩa.
</p>
<p class="u-mb-12">
Mỗi người một công việc, mỗi người một cách trao ban, có những hy
sinh được mọi người nhìn thấy, cũng có những hy sinh lặng lẽ chỉ
mình Thiên Chúa biết. Chính những điều nhỏ bé ấy đã kết nối thành
một hành trình trọn vẹn, nơi tình yêu được sẻ chia, đức tin được
nuôi dưỡng và những hạt mầm hy vọng được gieo vào tâm hồn các em.
</p>
<p class="u-mb-12">
Nếu sau những ngày trại, mỗi người biết yêu thương nhiều hơn, biết
sống quảng đại hơn và biết đến gần Chúa hơn, thì đó chính là hoa
trái đẹp nhất của "Mầm Xanh Tin Yêu".
</p>
<p class="u-mb-12">
Nguyện xin Thiên Chúa tiếp tục tuôn đổ muôn hồng ân trên tất cả quý
vị cùng gia đình, để những hạt mầm được gieo hôm nay sẽ lớn lên và
sinh nhiều hoa trái trong đời sống đức tin.
</p>
<p>
<b>Xin chân thành tri ân!</b>
</p>
</div>$gx$, $gx$Tổng Kết Trại Hè "Mầm Xanh Tin Yêu" 2026 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$ket-thuc-trai-he-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$com-chieu-va-lua-trai-2026$gx$, $gx$Cơm Chiều Và Lửa Trại$gx$, $gx$CƠM CHIỀU VÀ LỬA TRẠI$gx$, $gx$Bữa cơm chiều ấm áp và đêm lửa trại bùng cháy ngọn lửa hiệp nhất, nối kết tình huynh đệ trong ngày hội trại hè 2026.$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-27T12:00:41+07:00$gx$::timestamptz, $gx$/img/com_chieu_va_lua_trai_2026.jpg$gx$, $gx$Cơm Chiều Và Lửa Trại Trại Hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>CƠM CHIỀU VÀ LỬA TRẠI</b>
</p>
<p>
Sau một ngày dài năng động với các hoạt động thử thách, bữa cơm
chiều quây quần mang lại sự ấm áp. Đặc biệt, đêm lửa trại bùng cháy
với những tiếng hát, điệu nhảy và phút giây lắng đọng bên ngọn lửa
thiêng đã thắt chặt thêm tình hiệp nhất và để lại những kỷ niệm khó
phai trong lòng mỗi trại sinh.
</p>
</div>$gx$, $gx$Cơm Chiều Và Lửa Trại - Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, 691, 749, $gx$com-chieu-va-lua-trai-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tro-choi-lon-2026$gx$, $gx$Trò Chơi Lớn$gx$, $gx$TRÒ CHƠI LỚN$gx$, $gx$Hành trình vượt thử thách đầy gay cấn, sôi nổi và gắn kết trong chương trình Trò Chơi Lớn của trại hè 2026.$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-26T12:00:40+07:00$gx$::timestamptz, $gx$/img/tro_choi_lon.jpg$gx$, $gx$Trò Chơi Lớn Trại Hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>TRÒ CHƠI LỚN</b>
</p>
<p>
Chương trình Trò Chơi Lớn diễn ra vô cùng sôi nổi và hào hứng. Các
đội chơi đã cùng nhau vượt qua các thử thách đòi hỏi sự khéo léo,
tinh thần đồng đội và trí tuệ, tạo nên những dấu ấn khó quên trong
hành trình trại hè.
</p>
</div>$gx$, $gx$Trò Chơi Lớn - Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, 631, 690, $gx$tro-choi-lon-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$cham-bang-trai-2026$gx$, $gx$Chấm Bảng Trại Và Cơm Trưa$gx$, $gx$CHẤM BẢNG TRẠI VÀ CƠM TRƯA$gx$, $gx$Hoạt động chấm điểm bảng trại và quây quần bên bữa cơm trưa ấm cúng trong ngày hội trại hè 2026.$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-26T12:00:39+07:00$gx$::timestamptz, $gx$/img/cham_ban_trai_2026.jpg$gx$, $gx$Chấm Bảng Trại Và Cơm Trưa Trại Hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>CHẤM BẢNG TRẠI VÀ CƠM TRƯA</b>
</p>
<p>
Các đội thi khẩn trương hoàn thiện bảng trại để Ban giám khảo chấm
điểm, tiếp nối là những giây phút quây quần, ấm cúng bên bữa cơm
trưa đầy ắp tiếng cười và sự gắn kết trong hành trình trại hè.
</p>
</div>$gx$, $gx$Chấm Bảng Trại Và Cơm Trưa - Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, 582, 630, $gx$cham-bang-trai-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tro-choi-sh-do-vui-tk-2026$gx$, $gx$Trò Chơi Sinh Hoạt & Đố Vui Kinh Thánh$gx$, $gx$TRÒ CHƠI SINH HOẠT & ĐỐ VUI KINH THÁNH 📖$gx$, $gx$Những tiếng cười giòn tan, những màn tranh tài sôi nổi và những câu hỏi Kinh Thánh ý nghĩa đã làm nên một bầu khí tràn đầy niềm vui.$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-26T12:00:38+07:00$gx$::timestamptz, $gx$/img/tro_choi_sh_do_vui_tk_2026.jpg$gx$, $gx$Trò Chơi Sinh Hoạt & Đố Vui Kinh Thánh Trại Hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>🎉 TRÒ CHƠI SINH HOẠT &amp; ĐỐ VUI KINH THÁNH 📖</b>
</p>
<p class="u-mb-12">
Những tiếng cười giòn tan, những màn tranh tài sôi nổi và những câu
hỏi Kinh Thánh ý nghĩa đã làm nên một bầu khí tràn đầy niềm vui.
</p>
<p>
📸 Còn rất nhiều khoảnh khắc đáng nhớ đang chờ được bật mí trong các
bài đăng tiếp theo. Hãy cùng đón xem nhé! 💚
</p>
</div>$gx$, $gx$Trò Chơi Sinh Hoạt & Đố Vui Kinh Thánh - Giáo Xứ Hòa Giang$gx$, null, 525, 581, $gx$tro-choi-sh-do-vui-tk-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-chao-co-chuan-bi-nhap-trai-2026$gx$, $gx$Thánh Lễ - Ăn Sáng - Nghi Thức Chào Cờ Trại Hè 2026$gx$, $gx$THÁNH LỄ - ĂN SÁNG - NGHI THỨC CHÀO CỜ$gx$, $gx$Một ngày trại hè bắt đầu bằng Thánh lễ sốt sắng, bữa sáng ấm áp và nghi thức Chào cờ đầy trang nghiêm mở đầu hành trình "Mầm Xanh Tin Yêu".$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-25T12:00:37+07:00$gx$::timestamptz, $gx$/img/thanh_le_chao_co_chuan_bi_nhap_trai_2026.jpg$gx$, $gx$Thánh Lễ - Ăn Sáng - Nghi Thức Chào Cờ Trại Hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>🌱 Một ngày trại hè bắt đầu bằng Thánh lễ sốt sắng, bữa sáng ấm
áp và nghi thức Chào cờ đầy trang nghiêm. Những khoảnh khắc tưởng
chừng giản dị ấy lại mở đầu cho biết bao kỷ niệm đẹp của hành
trình "Mầm Xanh Tin Yêu".</b>
</p>
<p>
Và đây chỉ là những hình ảnh đầu tiên... 📷 Những câu chuyện, những
nụ cười và những khoảnh khắc đáng nhớ nhất của trại hè sẽ còn được
bật mí dần trong các bài đăng tiếp theo. Hãy cùng chờ đón nhé! 💚✨
</p>
</div>$gx$, $gx$Thánh Lễ - Ăn Sáng - Nghi Thức Chào Cờ - Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, 444, 524, $gx$thanh-le-chao-co-chuan-bi-nhap-trai-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$mung-bon-mang-2026$gx$, $gx$Tĩnh Tâm Chuẩn Bị Mừng Bổn Mạng Hội Đồng Mục Vụ Giáo Xứ Hòa Giang$gx$, $gx$TĨNH TÂM CHUẨN BỊ MỪNG BỔN MẠNG HỘI ĐỒNG MỤC VỤ GIÁO XỨ HÒA GIANG$gx$, $gx$Quý thành viên Hội đồng Mục vụ Giáo xứ Hòa Giang đã cùng quy tụ tham dự giờ tĩnh tâm để chuẩn bị tâm hồn mừng kính hai Thánh Bổn mạng.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-24T12:00:36+07:00$gx$::timestamptz, $gx$/img/mung_bon_mang_2026.jpg$gx$, $gx$Tĩnh tâm chuẩn bị mừng bổn mạng HĐMV Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
Trong bầu khí trang nghiêm và sốt sắng, quý thành viên Hội đồng Mục
vụ Giáo xứ Hòa Giang đã cùng quy tụ tham dự giờ tĩnh tâm để chuẩn bị
tâm hồn mừng kính hai Thánh Bổn mạng Thánh Phêrô Đoàn Công Quý và
Thánh Emmanuel Lê Văn Phụng.
</p>
<p class="u-mb-12">
Xin Chúa, qua lời chuyển cầu của hai Thánh Bổn mạng, luôn gìn giữ và
ban nhiều hồng ân trên quý thành viên Hội đồng Mục vụ, để mỗi người
luôn sống hiệp nhất, nhiệt thành và trung tín trong sứ vụ phục vụ
Giáo Hội và cộng đoàn.
</p>
<p class="u-italic">
"Lạy Chúa, xin dạy chúng con biết phục vụ trong yêu thương, biết dẫn
dắt bằng khiêm nhường và trở nên những người quản gia trung tín của
Chúa."
</p>
</div>$gx$, $gx$Tĩnh Tâm Chuẩn Bị Mừng Bổn Mạng HĐMV - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$mung-bon-mang-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$ki-niem-trai-he-2026$gx$, $gx$Mùa Hè Này, Chúng Mình Đã Cùng Nhau Viết Nên Những Ký Ức Đẹp Nhất!$gx$, $gx$MÙA HÈ NÀY, CHÚNG MÌNH ĐÃ CÙNG NHAU VIẾT NÊN NHỮNG KÝ ỨC ĐẸP NHẤT!$gx$, $gx$"Nhá hàng" trước vài khoảnh khắc của Trại hè 2026. Album đầy đủ đang trên đường đến!$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-23T12:00:35+07:00$gx$::timestamptz, $gx$/img/ki_niem_trai_he_2026.jpg$gx$, $gx$Ký ức Trại hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>Mùa hè này, chúng mình đã cùng nhau viết nên những ký ức đẹp
nhất. 🌱✨</b>
</p>
<p class="u-italic">
"Nhá hàng" trước vài khoảnh khắc của Trại hè 2026. Album đầy đủ đang
trên đường đến!
</p>
</div>$gx$, $gx$Ký Ức Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, 439, 443, $gx$ki-niem-trai-he-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh-le-rltt-2026$gx$, $gx$Thánh Lễ Rước Lễ Trọng Thể Dành Cho Các Em Thiếu Nhi 2026$gx$, $gx$THÁNH LỄ RƯỚC LỄ TRỌNG THỂ$gx$, $gx$Trong bầu khí trang nghiêm và sốt sắng, Thánh lễ Rước Lễ Trọng Thể đã diễn ra, ghi dấu một cột mốc ý nghĩa trong hành trình đức tin của các em thiếu nhi.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-19T12:00:34+07:00$gx$::timestamptz, $gx$/img/thanh_le_rltt_2026.jpg$gx$, $gx$Thánh Lễ Rước Lễ Trọng Thể Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>"Ai ăn thịt và uống máu Tôi thì ở lại trong Tôi, và Tôi ở lại
trong người ấy." (Ga 6,56)</b>
</p>
<p class="u-mb-12">
Trong bầu khí trang nghiêm và sốt sắng, Thánh lễ Rước Lễ Trọng Thể
đã diễn ra, ghi dấu một cột mốc ý nghĩa trong hành trình đức tin của
các em thiếu nhi.
</p>
<p class="u-mb-12">
Mở đầu Thánh lễ là đoàn rước Thánh giá và đèn hầu. Trước mặt Thiên
Chúa và cộng đoàn, các em long trọng tuyên xưng đức tin và tuyên
hứa, quyết tâm sống xứng đáng là người Kitô hữu. Qua lời huấn dụ của
Cha sở Phanxicô Xaviê và bài giảng từ Tin Mừng, các em được mời gọi
luôn gắn bó với Chúa Giêsu Thánh Thể.
</p>
<p class="u-mb-12">
Trong giây phút linh thiêng, các em sốt sắng đón nhận Mình và Máu
Thánh Chúa Kitô, kín múc nguồn ân sủng cho hành trình đức tin. Thánh
lễ khép lại với những bức ảnh tập thể, lưu giữ niềm vui của một ngày
hồng phúc.
</p>
<p class="u-mb-12">
Xin chân thành cảm ơn Hội đồng Mục vụ Giáo xứ, quý Thầy Cô - Anh Chị
Giáo lý viên, quý Huynh trưởng - Dự trưởng, Ca đoàn và toàn thể Cộng
đoàn dân Chúa đã tận tình chuẩn bị và hiệp thông tham dự Thánh lễ.
</p>
<p>
Nguyện xin Chúa Giêsu Thánh Thể luôn đồng hành và chúc lành cho các
em trên hành trình sống đức tin.
</p>
</div>$gx$, $gx$Thánh Lễ Rước Lễ Trọng Thể 2026 - Giáo Xứ Hòa Giang$gx$, null, 375, 438, $gx$thanh-le-rltt-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$chia-tay-cac-thay-2026$gx$, $gx$Tri Ân Quý Thầy Tiền Chủng Viện Têrêsa Sau 1 Tháng Đồng Hành$gx$, $gx$TRI ÂN QUÝ THẦY TIỀN CHỦNG VIỆN TÊRÊSA SAU 1 THÁNG ĐỒNG HÀNH$gx$, $gx$Khép lại một tháng đồng hành cùng Giáo xứ, xin chân thành cảm ơn Thầy và hai chú đã tận tâm dạy đàn, tập hát, đồng hành cùng thiếu nhi và chuẩn bị Trại hè.$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-18T12:00:33+07:00$gx$::timestamptz, $gx$/img/chia_tay_cac_thay_2026.jpg$gx$, $gx$Tri Ân Quý Thầy Tiền Chủng Viện Têrêsa Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>"Mọi sự đều có thời của nó..." (Gv 3,1)</b>
</p>
<p class="u-mb-12">
Khép lại một tháng đồng hành cùng Giáo xứ, xin chân thành cảm ơn
Thầy và hai chú Tiền Chủng viện Têrêsa đã tận tâm dạy đàn, tập hát,
đồng hành cùng thiếu nhi, chuẩn bị Trại hè và âm thầm phục vụ Giáo
xứ bằng tất cả tình yêu và nhiệt huyết.
</p>
<p class="u-mb-12">
Các em thiếu nhi cũng xin gửi lời xin lỗi đến Thầy và hai chú vì
những thiếu sót, sự nghịch ngợm hay những điều vô tình làm Thầy và
hai chú vất vả hơn trong thời gian qua.
</p>
<p class="u-mb-12">
Nguyện xin Thiên Chúa luôn gìn giữ, ban nhiều hồng ân, sức khỏe và
bình an cho Thầy và hai chú trên hành trình đáp lại tiếng Chúa gọi.
</p>
<p>
<b>Xin chân thành cảm ơn và hẹn gặp lại! 🤍</b>
</p>
</div>$gx$, $gx$Tri Ân Quý Thầy Tiền Chủng Viện Têrêsa - Giáo Xứ Hòa Giang$gx$, null, 359, 374, $gx$chia-tay-cac-thay-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$phut-hoi-tam-2026$gx$, $gx$Phút Hồi Tâm - Lớp Bao Đồng$gx$, $gx$PHÚT HỒI TÂM - LỚP BAO ĐỒNG$gx$, $gx$Trong bầu khí thinh lặng và linh thiêng, các em thiếu nhi đã có những giây phút lắng đọng để nhìn lại bản thân, suy ngẫm về tình yêu và sự hy sinh của ba mẹ.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-17T12:00:32+07:00$gx$::timestamptz, $gx$/img/phut_hoi_tam_2026.jpg$gx$, $gx$Phút Hồi Tâm Lớp Bao Đồng Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>"Hãy thảo kính cha mẹ." (Xh 20,12)</b>
</p>
<p class="u-mb-12">
Trong bầu khí thinh lặng và linh thiêng, các em thiếu nhi đã có
những giây phút lắng đọng để nhìn lại bản thân, suy ngẫm về tình yêu
và sự hy sinh của ba mẹ.
</p>
<p>
Nguyện xin Chúa giúp các em biết sống hiếu thảo, yêu mến Chúa Giêsu
Thánh Thể và chuẩn bị tâm hồn thật sốt sắng cho Thánh lễ Rước lễ
Trọng thể vào Chúa Nhật, ngày 19/7 sắp tới.
</p>
</div>$gx$, $gx$Phút Hồi Tâm - Lớp Bao Đồng - Giáo Xứ Hòa Giang$gx$, null, 325, 358, $gx$phut-hoi-tam-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tuyen-hua-bao-dong-2026$gx$, $gx$Thánh Lễ Rước Lễ Trọng Thể Dành Cho Các Em Thiếu Nhi 2026$gx$, $gx$THÁNH LỄ RƯỚC LỄ TRỌNG THỂ & TUYÊN HỨA DÀNH CHO CÁC EM THIẾU NHI 2026$gx$, $gx$Kính mời quý cộng đoàn hiệp ý cầu nguyện và tham dự Thánh Lễ Rước Lễ Trọng Thể cho các em thiếu nhi vào lúc 07g30, Chúa Nhật 19/07/2026.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-16T12:00:31+07:00$gx$::timestamptz, $gx$/img/tuyen_hua_bao_dong_2026.jpg$gx$, $gx$Thánh Lễ Rước Lễ Trọng Thể & Tuyên Hứa - Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<b>Kính mời quý cộng đoàn hiệp ý cầu nguyện và tham dự Thánh Lễ Rước
Lễ Trọng Thể và Tuyên Hứa dành cho các em thiếu nhi vào lúc 07g30,
Chúa Nhật 19/07/2026.</b>
<p style="margin-top: 15px; color: #555">
Đây là cột mốc hồng ân quan trọng trong đời sống đức tin của các em
thiếu nhi trong giáo xứ, đánh dấu bước trưởng thành khi các em được
lãnh nhận Thánh Thể Chúa và tuyên hứa dấn thân phục vụ trong xứ
đoàn. Sự hiện diện và lời cầu nguyện của quý cộng đoàn sẽ là nguồn
động viên lớn lao cho các em và gia đình.
</p>
</div>$gx$, $gx$Thánh Lễ Rước Lễ Trọng Thể & Tuyên Hứa - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$tuyen-hua-bao-dong-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$chien-binh-2026$gx$, $gx$Xin Giới Thiệu Những Chiến Binh Của "Mầm Xanh Tin Yêu"!$gx$, $gx$XIN GIỚI THIỆU NHỮNG CHIẾN BINH CỦA "MẦM XANH TIN YÊU"!$gx$, $gx$Mỗi đội một màu sắc, một cá tính, nhưng cùng chung một mục tiêu: Chơi hết mình - Gắn kết hết sức - Lưu giữ thật nhiều kỷ niệm!$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-13T12:00:30+07:00$gx$::timestamptz, $gx$/img/chien_binh_2026.jpg$gx$, $gx$Những chiến binh Trại Hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>📣 Xin giới thiệu những chiến binh của "Mầm Xanh Tin Yêu"! 🌱</b>
</p>
<p>
Mỗi đội một màu sắc, một cá tính, nhưng cùng chung một mục tiêu:<br/>
<b>Chơi hết mình - Gắn kết hết sức - Lưu giữ thật nhiều kỷ niệm!
💚⛺💚</b>
</p>
</div>$gx$, $gx$Những Chiến Binh Của "Mầm Xanh Tin Yêu" - Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, 319, 324, $gx$chien-binh-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$san-khau-san-sang-2026$gx$, $gx$Sân Khấu Đã Sẵn Sàng - Hẹn Gặp Nhau Tại "Mầm Xanh Tin Yêu"!$gx$, $gx$SÂN KHẤU ĐÃ SẴN SÀNG - HẸN GẶP NHAU TẠI "MẦM XANH TIN YÊU"!$gx$, $gx$Sân khấu, trò chơi và tất cả mọi người đã sẵn sàng cho ngày hội lớn 23.07.2026. Cùng đếm ngược cho Trại Hè 2026!$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-12T12:00:29+07:00$gx$::timestamptz, $gx$/img/san_khau_san_sang_2026.jpg$gx$, $gx$Sân khấu đã sẵn sàng Trại Hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>
🎪 Sân khấu đã sẵn sàng.<br/>
🎲 Trò chơi đã sẵn sàng.<br/>
💚 Những người chờ các bạn cũng đã sẵn sàng.
</b>
</p>
<p>
<b>23.07.2026 - Hẹn gặp nhau tại "Mầm Xanh Tin Yêu"! 🌱⛺</b>
</p>
</div>$gx$, $gx$Sân Khấu Đã Sẵn Sàng - Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$san-khau-san-sang-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$khong-khi-trai-he-2026$gx$, $gx$Không Khí Trại Hè 2026 - "Mầm Xanh Tin Yêu" Đang Nóng Dần Lên!$gx$, $gx$KHÔNG KHÍ TRẠI HÈ 2026 - "MẦM XANH TIN YÊU" ĐANG NÓNG DẦN LÊN!$gx$, $gx$Quý thầy cùng các anh chị Huynh trưởng đang miệt mài, tất bật "test game", từng hoạt động và từng điều bất ngờ cho mùa hè "Mầm Xanh Tin Yêu".$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-11T12:00:28+07:00$gx$::timestamptz, $gx$/img/khong_khi_trai_he_2026.jpg$gx$, $gx$Không khí Trại hè 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20 u-lh-16">
<p class="u-mb-12">
<b>🔥 Không khí Trại hè 2026 đang nóng dần lên! Quý thầy cùng các
anh chị Huynh trưởng đang miệt mài, tất bật "test game", từng hoạt
động và từng điều bất ngờ với tất cả tình yêu và sự nhiệt huyết,
để mang đến cho các bạn một mùa hè "Mầm Xanh Tin Yêu" thật ý
nghĩa, vui nhộn và ngập tràn tiếng cười.</b>
</p>
<p>
✨ Chỉ còn ít ngày nữa thôi, cánh cửa trại hè sẽ chính thức mở ra.
Các bạn đã sẵn sàng cùng nhau viết nên những kỷ niệm thật đẹp và
khám phá những điều thú vị đang chờ phía trước chưa? Hãy cùng đếm
ngược và hẹn gặp nhau tại Trại hè 2026 - "Mầm Xanh Tin Yêu" nhé!
💚🌱
</p>
</div>$gx$, $gx$Không Khí Trại Hè 2026 - Giáo Xứ Hòa Giang$gx$, null, 257, 318, $gx$khong-khi-trai-he-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bo-nhiem-lmuc-2026$gx$, $gx$Giáo Phận Long Xuyên - Bổ Nhiệm và Thuyên Chuyển Linh Mục tháng 07/2026$gx$, $gx$GIÁO PHẬN LONG XUYÊN - BỔ NHIỆM VÀ THUYÊN CHUYỂN LINH MỤC THÁNG 07/2026$gx$, $gx$Thông tin về quyết định bổ nhiệm và thuyên chuyển quý cha trong Giáo phận Long Xuyên tháng 07/2026.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-07-01T12:00:27+07:00$gx$::timestamptz, $gx$/img/bo_nhiem_lmuc_2026.jpg$gx$, $gx$Giáo Phận Long Xuyên - Bổ Nhiệm và Thuyên Chuyển Linh Mục tháng 07/2026$gx$, $gx$<div class="u-mb-20">
<b>
Văn phòng Tòa Giám Mục xin trân trọng thông báo quyết định về việc
thuyên chuyển và bổ nhiệm quý cha trong Giáo phận.
</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Kính xin cộng đoàn hiệp ý tạ ơn Thiên Chúa và cầu nguyện cho quý cha
trong sứ vụ mới, luôn tràn đầy ơn Chúa Thánh Thần để hăng say phục
vụ và đồng hành cùng đoàn chiên được trao phó.
</p>
</div>$gx$, $gx$Giáo Phận Long Xuyên - Bổ Nhiệm và Thuyên Chuyển Linh Mục tháng 07/2026 - Giáo Xứ Hòa Giang$gx$, null, 248, 256, $gx$bo-nhiem-lmuc-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$9-nam-hong-an-lmuc$gx$, $gx$Thánh Lễ Tạ Ơn - 09 Năm Hồng Ân Linh Mục$gx$, $gx$THÁNH LỄ TẠ ƠN - 09 NĂM HỒNG ÂN LINH MỤC$gx$, $gx$Cộng đoàn Giáo xứ Hòa Giang hiệp dâng Thánh lễ mừng 09 năm Hồng ân Linh mục của Cha sở Phanxicô Xaviê và Cha giáo Giuse.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-06-30T12:00:26+07:00$gx$::timestamptz, $gx$/img/9_nam_hong_an_lmuc.jpg$gx$, $gx$Thánh Lễ Tạ Ơn - 09 Năm Hồng Ân Linh Mục$gx$, $gx$<div class="u-mb-20">
<b>
"Tôi có là gì cũng là nhờ ơn Thiên Chúa." (1Cr 15,10)<br/>
Trong bầu khí hân hoan và tâm tình tạ ơn, cộng đoàn Giáo xứ Hòa
Giang đã hiệp dâng Thánh lễ mừng 09 năm Hồng ân Linh mục của Cha sở
Phanxicô Xaviê Trịnh Quốc Đạt và Cha giáo Giuse Lưu Thanh Thảo, với
sự hiện diện của Cha Phó Giáo xứ Kiên Lương cùng đông đảo cộng đoàn
dân Chúa.
</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Mở đầu Thánh lễ, đại diện cộng đoàn đã gửi lời chúc mừng đến hai Cha
nhân dịp kỷ niệm 09 năm Hồng ân Linh mục, bày tỏ lòng biết ơn đối
với những năm tháng tận hiến trong sứ vụ linh mục.
</p>
<p class="u-mb-15">
Xuyên suốt Thánh lễ, những giai điệu thánh ca do Ca đoàn Cecilia
dâng lên đã góp phần làm cho bầu khí phụng vụ thêm trang nghiêm và
sốt sắng. Xin chân thành cảm ơn Ca đoàn Cecilia đã quảng đại phục vụ
bằng tiếng hát và lòng nhiệt thành.
</p>
<p class="u-mb-15">
Giáo xứ Hòa Giang cũng xin chân thành tri ân Ban Hành giáo, quý ban
ngành, đoàn thể cùng tất cả những người đã âm thầm chuẩn bị và phục
vụ để Thánh lễ được diễn ra trang nghiêm, sốt sắng và tốt đẹp.
</p>
<p class="u-mb-15">
Nguyện xin Thiên Chúa tiếp tục tuôn đổ muôn hồng ân trên quý Cha, để
quý Cha luôn mạnh khỏe, bình an và nhiệt thành trên hành trình phụng
sự Thiên Chúa và phục vụ Dân Người.
</p>
</div>$gx$, $gx$Thánh Lễ Tạ Ơn - 09 Năm Hồng Ân Linh Mục - Giáo Xứ Hòa Giang$gx$, null, 228, 247, $gx$9-nam-hong-an-lmuc.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bon-mang-gk-2a$gx$, $gx$Mừng Bổn Mạng Giáo Khu 2A - Thánh Phê-rô$gx$, $gx$MỪNG BỔN MẠNG GIÁO KHU 2A - THÁNH PHÊ-RÔ$gx$, $gx$Trong bầu khí trang nghiêm và sốt sắng, Giáo khu 2A - Giáo xứ Hòa Giang đã hân hoan cử hành Thánh lễ mừng kính Thánh quan thầy Phê-rô.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-06-29T12:00:25+07:00$gx$::timestamptz, $gx$/img/bon_mang_gk_2a.jpg$gx$, $gx$Mừng Bổn Mạng Giáo Khu 2A - Thánh Phê-rô$gx$, $gx$<div class="u-mb-20">
<b>
Trong bầu khí trang nghiêm và sốt sắng, vào lúc 5g00 sáng ngày 29/6,
Giáo khu 2A - Giáo xứ Hòa Giang đã hân hoan cử hành Thánh lễ mừng
kính Thánh quan thầy Phê-rô.
</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Đông đảo cộng đoàn cùng quy tụ hiệp dâng Thánh lễ, tạ ơn Thiên Chúa
và cầu nguyện cho mọi gia đình trong Giáo khu. Nguyện xin Thánh
Phê-rô luôn chuyển cầu để mỗi người thêm vững vàng trong đức tin,
nhiệt thành phục vụ và cùng nhau xây dựng cộng đoàn hiệp nhất, yêu
thương.
</p>
<p class="u-mb-15">
Xin Thiên Chúa, qua lời chuyển cầu của Thánh Phê-rô, tuôn đổ muôn
hồng ân trên Giáo khu 2A và toàn thể Giáo xứ Hòa Giang.
</p>
</div>$gx$, $gx$Mừng Bổn Mạng Giáo Khu 2A - Thánh Phê-rô - Giáo Xứ Hòa Giang$gx$, null, 220, 227, $gx$bon-mang-gk-2a.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$mam-xanh-tin-yeu$gx$, $gx$Trại Hè "Mầm Xanh Tình Yêu" 2026$gx$, $gx$TRẠI HÈ "MẦM XANH TÌNH YÊU" 2026$gx$, $gx$Các trại sinh đã sẵn sàng vui chơi, chinh phục thử thách tại Đức Mẹ Núi Trầu và lớn lên trong Đức Tin chưa?$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-06-27T12:00:24+07:00$gx$::timestamptz, $gx$/img/mam_xanh_tin_yeu.jpg$gx$, $gx$Trại Hè Mầm Xanh Tình Yêu$gx$, $gx$<div class="u-mb-20">
<b> Alo! Alo! Các trại sinh đã sẵn sàng chưa! 💚 </b>
</div>
<div class="article-content">
<p class="u-mb-15">
⛺ Sẵn sàng vui chơi.<br/>
🌱 Sẵn sàng chinh phục thử thách tại Đức Mẹ Núi Trầu.<br/>
🙏 Sẵn sàng lớn lên trong Đức Tin.
</p>
<p class="u-mb-15 u-fw-600">
✨ Hẹn gặp nhau tại Trại hè "Mầm Xanh Tình Yêu" 2026!
</p>
</div>$gx$, $gx$Trại Hè "Mầm Xanh Tình Yêu" 2026 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$mam-xanh-tin-yeu.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thanh_le_ta_on_lmuc$gx$, $gx$Thánh Lễ Tạ Ân Hồng Ân Linh Mục$gx$, $gx$THÁNH LỄ TẠ ÂN HỒNG ÂN LINH MỤC$gx$, $gx$Cộng đoàn Giáo xứ Hòa Giang hân hoan mừng Kỷ niệm 09 năm Hồng ân Linh mục của Cha sở Phanxicô Xaviê Trịnh Quốc Đạt.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-06-25T12:00:23+07:00$gx$::timestamptz, $gx$/img/thanh_le_ta_on_lmuc.jpg$gx$, $gx$Thánh Lễ Tạ Ân Hồng Ân Linh Mục$gx$, $gx$<div class="u-mb-20">
<b>
"Tôi có là gì cũng là nhờ ơn Thiên Chúa." (1 Cr 15,10)<br/>
Trong tâm tình tạ ơn Thiên Chúa, cộng đoàn Giáo xứ Hòa Giang hân
hoan mừng Kỷ niệm 09 năm Hồng ân Linh mục của Cha sở Phanxicô Xaviê
Trịnh Quốc Đạt (30.06.2017 - 30.06.2026).
</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Chín năm dâng hiến là chín năm Cha quảng đại đáp lại tiếng gọi của
Chúa, không ngừng phục vụ Dân Chúa bằng tình yêu của người mục tử,
qua lời giảng dạy, các bí tích và sự đồng hành với cộng đoàn.
</p>
<p class="u-mb-15">
<strong>Kính mời quý cộng đoàn hiệp dâng Thánh Lễ Tạ Ơn và cầu nguyện cho
Cha:</strong><br/>
- <strong>Thời gian:</strong> 04 giờ 45 phút sáng, Thứ Ba, ngày
30.06.2026.<br/>
- <strong>Địa điểm:</strong> Giáo xứ Hòa Giang.
</p>
<p class="u-mb-15 u-italic">
09 năm hồng ân - 09 năm dâng hiến - Một đời phục vụ trong tình yêu
Thiên Chúa.
</p>
</div>$gx$, $gx$Thánh Lễ Tạ Ân Hồng Ân Linh Mục - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$thanh_le_ta_on_lmuc.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$lan-chuoi-man-coi$gx$, $gx$Lần Chuỗi Mân Côi Và Sinh Hoạt Vòng Tròn$gx$, $gx$LẦN CHUỖI MÂN CÔI VÀ SINH HOẠT VÒNG TRÒN$gx$, $gx$Các bạn thiếu nhi sốt sắng lần chuỗi Mân Côi dâng kính Đức Mẹ và tham gia sinh hoạt vòng tròn, vui chơi gắn kết đầy ý nghĩa.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-06-24T12:00:22+07:00$gx$::timestamptz, $gx$/img/lan_chuoi_man_coi.jpg$gx$, $gx$Lần Chuỗi Mân Côi Và Sinh Hoạt Vòng Tròn$gx$, $gx$<div class="u-mb-20">
<b>
Giữa niềm vui và sự hiệp thông, các bạn thiếu nhi cùng nhau sốt sắng
lần chuỗi Mân Côi, dâng lên Đức Mẹ những lời kinh đơn sơ và chân
thành.
</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Sau đó, dưới sự hướng dẫn của quý thầy cùng các anh chị Huynh Trưởng
- Dự Trưởng, các bạn tham gia sinh hoạt vòng tròn, chơi các trò chơi
vui nhộn và cùng nhau múa hát sôi động, tạo nên bầu không khí vui
tươi, gắn kết và đầy ý nghĩa.
</p>
</div>$gx$, $gx$Lần Chuỗi Mân Côi Và Sinh Hoạt Vòng Tròn - Giáo Xứ Hòa Giang$gx$, null, 201, 219, $gx$lan-chuoi-man-coi.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$them-suc-2026$gx$, $gx$Thánh Lễ Ban Bí Tích Thêm Sức$gx$, $gx$THÁNH LỄ BAN BÍ TÍCH THÊM SỨC$gx$, $gx$Thánh Lễ Ban Bí Tích Thêm Sức do Đức Cha Giuse Trần Văn Toản chủ sự vào lúc 09h30 ngày 14/06/2026.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-06-11T12:00:21+07:00$gx$::timestamptz, $gx$/img/them_suc_2026.jpg$gx$, $gx$Thánh Lễ Ban Bí Tích Thêm Sức$gx$, $gx$<div class="u-mb-20">
<b>
Giáo Phận Long Xuyên - Giáo Xứ Hòa Giang trân trọng thông báo Thánh
Lễ Ban Bí Tích Thêm Sức do Đức Cha Giuse Trần Văn Toản (Giám Mục
Giáo Phận Long Xuyên) chủ sự.
</b>
</div>
<div class="article-content">
<p class="u-mb-15">
<strong>Thời gian cử hành:</strong> Lúc 09h30, ngày 14/06/2026.
</p>
<p class="u-mb-15">
Kính mời cộng đoàn hiệp thông tham dự Thánh lễ để cầu nguyện đặc
biệt cho các em thiếu nhi lãnh nhận ơn Chúa Thánh Thần trong ngày
hồng phúc này.
</p>
</div>$gx$, $gx$Thánh Lễ Ban Bí Tích Thêm Sức - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$them-suc-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$chuong-trinh-kinh-ly-2026$gx$, $gx$Chương Trình Kinh Lý Mục Vụ & Thánh Lễ Ban Bí Tích Thêm Sức$gx$, $gx$CHƯƠNG TRÌNH KINH LÝ MỤC VỤ & THÁNH LỄ BAN BÍ TÍCH THÊM SỨC$gx$, $gx$Giáo xứ Hòa Giang hân hoan chào đón chương trình Kinh Lý Mục Vụ và Thánh Lễ Ban Bí Tích Thêm Sức do Giáo phận Long Xuyên cử hành.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-06-08T12:00:20+07:00$gx$::timestamptz, $gx$/img/chuong_trinh_kinh_ly_2026.jpg$gx$, $gx$Thánh Lễ Ban Bí Tích Thêm Sức$gx$, $gx$<div class="u-mb-20">
<b>
Hôm nay, Giáo xứ Hòa Giang hân hoan chào đón chương trình Kinh Lý
Mục Vụ và Thánh Lễ Ban Bí Tích Thêm Sức do Giáo phận Long Xuyên cử
hành cho các em thiếu nhi trong giáo xứ.
</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Nguyện xin ơn Chúa Thánh Thần xuống trên các em đón nhận Bí Tích
Thêm Sức hôm nay, để các em luôn vững vàng trong đức tin, can đảm
làm chứng nhân cho Tin Mừng và tích cực dấn thân xây dựng cộng đoàn
giáo xứ ngày càng phát triển hiệp nhất trong tình yêu Chúa.
</p>
</div>$gx$, $gx$Chương Trình Kinh Lý Mục Vụ & Thánh Lễ Ban Bí Tích Thêm Sức - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$chuong-trinh-kinh-ly-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tong-ket-nam-hoc$gx$, $gx$Thánh Lễ Tổng Kết Năm Học Giáo Lý 2025-2026$gx$, null, $gx$Cộng đoàn giáo xứ long trọng cử hành Thánh lễ tổng kết năm học giáo lý 2025-2026, tạ ơn Chúa vì một năm học nhiều hồng ân.$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-05-31T12:00:19+07:00$gx$::timestamptz, $gx$/img/tong_ket_2025_2026.jpg$gx$, $gx$Thánh Lễ Tổng Kết Năm Học Giáo Lý 2025-2026$gx$, $gx$<div class="u-mb-20">
<b>Hôm nay, cộng đoàn giáo xứ long trọng cử hành Thánh lễ Tổng kết Năm
học Giáo lý 2025-2026. Đây là thời gian hồng ân để dâng lời tạ ơn
Thiên Chúa vì qua một năm học vừa qua, Ngài đã gìn giữ, hướng dẫn và
ban nhiều ơn lành xuống trên quý Cha, quý sơ, quý thầy cô Giáo lý
viên cùng toàn thể các em học sinh giáo lý.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Thánh lễ tổng kết là dịp để nhìn lại chặng đường học tập, trau dồi
nhân đức và kiến thức đức tin của các em, đồng thời khép lại một năm
học trọn vẹn, chuẩn bị bước vào kỳ nghỉ hè bổ ích.
</p>
<p class="u-mb-15">
Nguyện xin Chúa tiếp tục tuôn đổ hồng ân xuống trên quý phụ huynh,
các thầy cô giáo lý viên và các em học sinh, để ngọn lửa đức tin
luôn bừng cháy trong tâm hồn mỗi người.
</p>
</div>$gx$, $gx$Thánh Lễ Tổng Kết Năm Học Giáo Lý 2025-2026 - Giáo Xứ Hòa Giang$gx$, null, 175, 200, $gx$tong-ket-nam-hoc.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$be-mac-dang-hoa$gx$, $gx$Bế Mạc Tháng Hoa$gx$, $gx$BẾ MẠC THÁNG HOA$gx$, $gx$Cộng đoàn giáo xứ long trọng cử hành thánh lễ và nghi thức bế mạc tháng kính Đức Mẹ, dâng lên Mẹ những tâm tình thành kính.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-05-31T12:00:18+07:00$gx$::timestamptz, $gx$/img/be_mac_dang_hoa_2026.jpg$gx$, $gx$Bế Mạc Tháng Hoa$gx$, $gx$<div class="u-mb-20">
<b>Hôm nay, cộng đoàn giáo xứ long trọng cử hành nghi thức bế mạc
tháng kính Đức Mẹ (Tháng Hoa). Khép lại một tháng tràn ngập những
đóa hoa tươi thắm cùng lời ca tiếng hát dâng kính Mẹ Maria.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Nguyện xin Đức Mẹ hằng che chở, đồng thời ban muôn ơn lành xuống
trên các gia đình trong giáo xứ, để mỗi người biết noi gương Mẹ sống
đẹp lòng Thiên Chúa trong mọi phút giây của cuộc sống hằng ngày.
</p>
</div>$gx$, $gx$Bế Mạc Tháng Hoa - Giáo Xứ Hòa Giang$gx$, null, 140, 174, $gx$be-mac-dang-hoa.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$rao-bao-truyen-chuc$gx$, $gx$Rao Báo Truyền Chức Phó Tế & Linh Mục - Giáo Phận Long Xuyên 06/2026$gx$, $gx$RAO BÁO TRUYỀN CHỨC PHÓ TẾ & LINH MỤC - GIÁO PHẬN LONG XUYÊN 06/2026$gx$, $gx$Xin cộng đoàn tiếp tục cầu nguyện cho quý Thầy, đặc biệt là Thầy Phê-rô Nguyễn Chí Thanh từng phục vụ tại Giáo xứ chúng ta.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-05-28T12:00:17+07:00$gx$::timestamptz, $gx$/img/truyen_truc_pho_te_2026.jpg$gx$, $gx$Rao Báo Truyền Chức Phó Tế & Linh Mục - Giáo Phận Long Xuyên 06/2026$gx$, $gx$<div class="article-content">
<div class="u-mb-20">
<p style="
text-align: center;
font-weight: bold;
margin-bottom: 15px;
font-size: 1.2rem;
color: #1a2b4c;
">
RAO BÁO TRUYỀN CHỨC PHÓ TẾ &amp; LINH MỤC - GIÁO PHẬN LONG XUYÊN
06/2026
</p>
<p class="u-mb-0">
Xin cộng đoàn tiếp tục hiệp ý cầu nguyện cho quý Thầy cách đặc
biệt, và nhất là <b>Thầy Phê-rô Nguyễn Chí Thanh</b> (đã từng phục
vụ tại Giáo Xứ chúng ta) trong dịp lãnh nhận sứ vụ thánh sắp tới.
</p>
</div>
<p class="u-mb-15">
Nguyện xin Thiên Chúa ban nhiều hồng ân, sức khỏe và sự khôn ngoan
của Chúa Thánh Thần xuống trên quý Thầy, để các Thầy luôn chu toàn
sứ mạng mà Chúa và Giáo hội đã tin tưởng trao phó.
</p>
</div>$gx$, $gx$Rao Báo Truyền Chức Phó Tế & Linh Mục - Giáo Phận Long Xuyên 06/2026 - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$rao-bao-truyen-chuc.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$hanh-huong-duc-me$gx$, $gx$Hành Hương Đức Mẹ Núi Trầu$gx$, $gx$HÀNH HƯƠNG ĐỨC MẸ NÚI TRẦU$gx$, $gx$Cộng đoàn giáo xứ tham gia chuyến hành hương kính Đức Mẹ tại trung tâm Núi Trầu, sốt sắng dâng lời kinh nguyện và phó thác gia đình.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-05-01T12:00:16+07:00$gx$::timestamptz, $gx$/img/hanh_huong_2026.jpg$gx$, $gx$Hành Hương Đức Mẹ Núi Trầu$gx$, $gx$<div class="u-mb-20">
<b>Trong tâm tình yêu mến và phó thác, cộng đoàn Giáo xứ Hòa Giang đã
cùng nhau hành hương kính viếng Đức Mẹ tại Trung tâm Núi Trầu, dâng
lên Mẹ những lời kinh nguyện sốt sắng và phó dâng gia đình cho sự
chở che của Mẹ.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Chuyến hành hương là dịp để mỗi người trong cộng đoàn lắng đọng tâm
hồn, cùng nhau ôn lại những ơn lành Đức Mẹ đã ban, đồng thời tăng
thêm lòng sùng kính và sự gắn bó với Mẹ Maria trong đời sống đức tin
hằng ngày.
</p>
<p class="u-mb-15">
Nguyện xin Đức Mẹ Núi Trầu hằng cầu bầu cùng Chúa, gìn giữ và ban
muôn ơn lành xuống trên từng gia đình trong giáo xứ, để mọi người
luôn vững bước trên hành trình theo Chúa.
</p>
</div>$gx$, $gx$Hành Hương Đức Mẹ Núi Trầu - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$hanh-huong-duc-me.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$cn4-phuc-sinh$gx$, $gx$Chúa Nhật Tuần IV Phục Sinh - Ngày cầu cho ơn thiên triệu$gx$, $gx$CHÚA NHẬT TUẦN IV PHỤC SINH - NGÀY CẦU CHO ƠN THIÊN TRIỆU$gx$, $gx$Cộng đoàn giáo xứ hiệp ý cầu nguyện cho ơn thiên triệu, mừng kính Chúa Giê-su - Mục Tử Nhân Lành luôn dẫn dắt và quan phòng đoàn chiên.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-04-26T12:00:15+07:00$gx$::timestamptz, $gx$/img/cn4_phuc_sinh_2026.jpg$gx$, $gx$Chúa Nhật Tuần IV Phục Sinh - Ngày cầu cho ơn thiên triệu$gx$, $gx$<div class="u-mb-20">
<b>Hôm nay, cùng với toàn thể Giáo hội, cộng đoàn giáo xứ long trọng
cử hành Chúa Nhật Tuần IV Phục Sinh - Ngày cầu cho ơn thiên triệu.
Đây là dịp đặc biệt để chúng ta hướng về hình ảnh Chúa Giê-su - Mục
Tử Nhân Lành và dâng lời cầu nguyện cho các linh mục, tu sĩ cũng như
xin Chúa ban thêm nhiều ơn gọi thánh hiến cho Giáo hội và giáo
xứ.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Nguyện xin Chúa Chiên Lành hằng chúc lành, soi sáng và đồng hành với
những ai đang bước đi trên con đường dâng hiến, để mỗi người luôn
trung thành với sứ mạng mà Chúa đã trao phó.
</p>
</div>$gx$, $gx$Chúa Nhật Tuần IV Phục Sinh - Ngày cầu cho ơn thiên triệu - Giáo Xứ Hòa Giang$gx$, null, 133, 139, $gx$cn4-phuc-sinh.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$vong-phuc-sinh-2026$gx$, $gx$Thứ Bảy Tuần Thánh - Vọng Phục Sinh$gx$, $gx$THỨ BẢY TUẦN THÁNH - VỌNG PHỤC SINH$gx$, $gx$Cộng đoàn giáo xứ long trọng cử hành Đêm Canh Thức Vượt Qua - Vọng Phục Sinh, mừng Chúa Giê-su Kitô đã khải hoàn chiến thắng tử thần.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-04-05T12:00:14+07:00$gx$::timestamptz, $gx$/img/vong_phuc_sinh_2026.jpg$gx$, $gx$Thứ Bảy Tuần Thánh - Vọng Phục Sinh$gx$, $gx$<div class="u-mb-20">
<b>Đêm nay, trong bầu khí linh thiêng và tràn ngập ánh sáng ơn thánh,
cộng đoàn giáo xứ long trọng cử hành Đêm Canh Thức Vượt Qua - Vọng
Phục Sinh, đỉnh cao của Tam Nhật Thánh và toàn bộ năm phụng vụ.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Phụng vụ đêm nay bao gồm các phần trọng thể: Nghi thức làm phép lửa
và nến Phục Sinh, Công bố Tin Mừng Phục Sinh (Exsultet), Phụng vụ
Lời Chúa lịch sử cứu độ, Phụng vụ Phép Thanh Tuyền và Phụng vụ Thánh
Thể. Ánh sáng từ ngọn nến Phục Sinh bừng cháy giữa đêm tối tượng
trưng cho Đức Kitô đã chiến thắng tử thần, đem lại nguồn sáng và sự
sống vĩnh cửu cho nhân loại.
</p>
<p class="u-mb-15">
Nguyện xin niềm vui và ơn bình an của Chúa Giê-su Phục Sinh luôn
tràn ngập trong tâm hồn mỗi người, mỗi gia đình trong cộng đoàn giáo
xứ chúng ta. Alleluia!
</p>
</div>$gx$, $gx$Thứ Bảy Tuần Thánh - Vọng Phục Sinh - Giáo Xứ Hòa Giang$gx$, null, 108, 132, $gx$vong-phuc-sinh-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thu-sau-tuan-thanh$gx$, $gx$Thứ Sáu Tuần Thánh - Tưởng Niệm Cuộc Thương Khó Của Chúa Giê-su$gx$, $gx$THỨ SÁU TUẦN THÁNH - TƯỞNG NIỆM CUỘC THƯƠNG KHÓ CỦA CHÚA GIÊ-SU$gx$, $gx$Cùng cộng đoàn hiệp thông tưởng niệm cuộc thương khó và cái chết trên thập giá của Chúa Giê-su Kitô trong ngày Thứ Sáu Tuần Thánh.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-04-03T12:00:13+07:00$gx$::timestamptz, $gx$/img/thu_sau_tuan_thanh_2026.jpg$gx$, $gx$Thứ Sáu Tuần Thánh - Tưởng Niệm Cuộc Thương Khó Của Chúa Giê-su$gx$, $gx$<div class="u-mb-20">
<b>Hôm nay, trong bầu khí trang nghiêm và số sắng của Tam Nhật Thánh,
cộng đoàn giáo xứ cùng nhau hiệp thông cử hành các nghi thức tưởng
niệm cuộc thương khó và cái chết khổ nạn trên thập giá của Chúa
Giê-su Kitô.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Đây là ngày duy nhất trong năm không có Thánh lễ tạ ơn, thay vào đó
là Phụng vụ Lời Chúa, Kính thờ Thánh Giá và Nghi thức Rước Thánh
Thể. Qua đó, mỗi người Kitô hữu được mời gọi sống lại mầu nhiệm Thập
Giá, nhìn ngắm tình yêu hy sinh vô biên mà Thiên Chúa đã dành cho
nhân loại.
</p>
<p class="u-mb-15">
Nguyện xin ơn thánh của Chúa qua mầu nhiệm Thập Giá thanh luyện tâm
hồn mỗi người chúng ta, biết cùng chịu đau khổ với Ngài để được bước
vào niềm vui phục hồi trong ngày đại lễ Phục Sinh sắp đến.
</p>
</div>$gx$, $gx$Thứ Sáu Tuần Thánh - Tưởng Niệm Cuộc Thương Khó Của Chúa Giê-su - Giáo Xứ Hòa Giang$gx$, null, 96, 107, $gx$thu-sau-tuan-thanh.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$cao-pho-duc-hong-y$gx$, $gx$Cáo Phó: Đức Cố Hồng Y Gioan Baotixita Phạm Minh Mẫn Về Nhà Cha$gx$, null, $gx$Trong niềm tin vào Chúa Kitô Phục Sinh, Tổng Giáo phận Sài Gòn - TP.HCM trân trọng kính báo Đức Cố Hồng Y đã an nghỉ trong Chúa.$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, $gx$Hội Đồng Giám Mục Việt Nam$gx$, 'published', $gx$2026-03-23T12:00:12+07:00$gx$::timestamptz, $gx$/img/cao_pho_duc_hong_y.jpg$gx$, $gx$Cáo Phó Đức Cố Hồng Y Gioan Baotixita Phạm Minh Mẫn$gx$, $gx$<div class="article-content">
<p class="u-mb-15 u-center u-fw-bold">
✝ CÁO PHÓ ✝<br/>
TRONG NIỀM TIN VÀ HY VỌNG VÀO CHÚA KITÔ PHỤC SINH
</p>
<p class="u-mb-15 u-center u-fw-bold">
TỔNG GIÁO PHẬN SÀI GÒN - TP.HCM<br/>
TRÂN TRỌNG KÍNH BÁO:
</p>
<div style="
background: #fdfaf6;
border-left: 4px solid #c0392b;
padding: 15px;
margin: 20px 0;
border-radius: 0 8px 8px 0;
">
<p style="
text-align: center;
font-weight: bold;
color: #c0392b;
margin-bottom: 5px;
">
ĐỨC CỐ HỒNG Y
</p>
<p style="
text-align: center;
font-weight: bold;
font-size: 1.2rem;
color: #1a2b4c;
margin-bottom: 5px;
">
GIOAN BAOTIXITA PHẠM MINH MẪN
</p>
<p class="u-mb-0 u-center u-fw-600">
NGUYÊN TỔNG GIÁM MỤC TỔNG GIÁO PHẬN SÀI GÒN - TP. HCM
</p>
</div>
<p class="u-mb-15">
Đã về Nhà Cha lúc
<strong>17g22, Chúa nhật, ngày 22 tháng 3 năm 2026</strong> tại
Trung tâm Mục vụ Tổng giáo phận, hoàn tất hành trình đức tin
<strong>92 năm</strong>, với
<strong>61 năm Linh mục, 33 năm Giám mục và 23 năm Hồng y</strong>.
</p>
<p class="u-mb-10">
<strong>✝ Nghi thức tẩn liệm:</strong> Được cử hành vào lúc 15g00,
thứ Hai, ngày 23 tháng 3 năm 2026.
</p>
<p class="u-mb-15">
<strong>✝ Thánh lễ An táng:</strong> Sẽ được cử hành vào lúc 8g30,
thứ Sáu, ngày 27 tháng 3 năm 2026, tại Trung tâm Mục vụ Tổng giáo
phận.
</p>
<p class="u-mb-15">
Kính xin Đức Hồng y Phêrô, quý Đức Cha cùng các thành phần Dân Chúa
hiệp thông cầu nguyện cho Đức cố Hồng y Gioan Baotixita.
</p>
<p class="u-mb-20 u-mt-25 u-right">
Linh mục Inhaxiô Hồ Văn Xuân<br/>
<strong>Tổng Đại Diện</strong>
</p>
<div style="
background: #eef2f7;
padding: 10px 15px;
border-radius: 6px;
text-align: center;
font-weight: 600;
color: #c0392b;
">
* Xin miễn vòng hoa
</div>
</div>$gx$, $gx$Cáo Phó: Đức Cố Hồng Y Gioan Baotixita Phạm Minh Mẫn - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$cao-pho-duc-hong-y.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$tuan-thanh-2026$gx$, $gx$Chương Trình Phụng Vụ Tuần Thánh Và Đại Lễ Phục Sinh - Giáo Xứ Hòa Giang 2026$gx$, $gx$Chương Trình Phụng Vụ Tuần Thánh Và Đại Lễ Phục Sinh 2026 - Giáo Xứ Hoa Giang$gx$, $gx$Cập nhật lịch trình chi tiết các cử hành phụng vụ trong Tuần Thánh và Đại Lễ Phục Sinh của cộng đoàn giáo xứ.$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-03-23T12:00:11+07:00$gx$::timestamptz, $gx$/img/tuan_thanh_2026.jpg$gx$, $gx$Chương Trình Phụng Vụ Tuần Thánh$gx$, $gx$<div class="article-content">
<p class="u-mb-20">
<b>Kính gửi cộng đoàn Dân Chúa Giáo Xứ Hoa Giang,</b>
</p>
<p class="u-mb-15">
Hòa chung tâm tình cùng Giáo hội toàn cầu bước vào mùa hồng ân
thiêng liêng, Ban Mục vụ Phụng vụ xin gửi đến cộng đoàn chi tiết
lịch trình các cử hành phụng vụ trong
<strong>Tuần Thánh và Đại Lễ Phục Sinh năm 2026</strong>:
</p>
<h3 class="article-section-heading">
1. Lễ Lá (Chúa Nhật)
</h3>
<ul class="schedule-list u-mb-15 u-pl-20">
<li class="u-mb-8">
Kỷ niệm Chúa Giêsu khổ nạn vào thành Giêrusalem.
</li>
<li class="u-mb-8">
Nghi thức làm phép lá, rước lá và Thánh lễ trọng thể.
</li>
</ul>
<h3 class="article-section-heading">
2. Tam Nhật Thánh
</h3>
<ul class="schedule-list u-mb-15 u-pl-20">
<li class="u-mb-8">
<strong>Thứ Năm Thánh (Lễ Tiệc Ly):</strong> Tưởng niệm Chúa thiết
lập Bí tích Thánh Thể và chức linh mục, nghi thức rửa chân.
</li>
<li class="u-mb-8">
<strong>Thứ Sáu Thánh (Tưởng niệm Cuộc Thương Khó):</strong> Đi
đàng Thánh Giá, tưởng niệm cuộc khổ nạn và nghi thức kính bái
Thánh Giá.
</li>
<li class="u-mb-8">
<strong>Thứ Bảy Thánh (Đêm Vọng Phục Sinh):</strong> Canh thức
Vọng Phục Sinh, làm phép lửa, nến sáng và công bố Tin Mừng Phục
Sinh.
</li>
</ul>
<h3 class="article-section-heading">
3. Chúa Nhật Phục Sinh (Đại Lễ)
</h3>
<ul class="schedule-list u-mb-15 u-pl-20">
<li class="u-mb-8">
Cử hành các Thánh lễ mừng Chúa Phục Sinh, hiệp thông và chia sẻ
niềm vui ơn cứu độ.
</li>
</ul>
<div class="notice-box">
<strong>Thông báo chung:</strong> Kính mời toàn thể quý ông bà anh
chị em và các bạn trẻ trong giáo xứ sắp xếp thời gian tham dự các
giờ kinh, thánh lễ trong Tuần Thánh thật sốt sắng để lãnh nhận các
ơn ích thiêng liêng.
</div>
</div>$gx$, $gx$Chương Trình Phụng Vụ Tuần Thánh Và Đại Lễ Phục Sinh 2026 - Giáo Xứ Hoa Giang$gx$, null, 1, 6, $gx$tuan-thanh-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$le_tro_2026$gx$, $gx$LỄ TRO - MỞ ĐẦU MÙA CHAY THÁNH$gx$, null, $gx$Hôm nay, cộng đoàn giáo xứ bước vào Ngày Lễ Tro, chính thức mở đầu Mùa Chay Thánh...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-20T12:00:10+07:00$gx$::timestamptz, $gx$/img/le_tro_2026.jpg$gx$, $gx$Lễ Tro Mở Đầu Mùa Chay Thánh Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20">
<b>Hôm nay, cộng đoàn giáo xứ bước vào Ngày Lễ Tro, chính thức mở đầu
Mùa Chay Thánh. Đây là thời gian đặc biệt để mỗi người quay về với
Chúa qua việc cầu nguyện, ăn chay và làm việc bác ái.</b>
</div>$gx$, $gx$Lễ Tro - Mở Đầu Mùa Chay Thánh - Giáo Xứ Hòa Giang$gx$, null, 88, 94, $gx$le_tro_2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$loc-xuan-2026$gx$, $gx$KẾT QUẢ LỘC XUÂN MAY MẮN - GIÁO XỨ HÒA GIANG$gx$, null, $gx$Thời gian lãnh thưởng trong vòng 7 ngày, kể từ ngày quay số (Quá thời gian 7 ngày, vé sẽ không còn giá trị để lãnh thưởng).$gx$, (select id from public.categories where slug = $gx$thong-bao$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-18T12:00:09+07:00$gx$::timestamptz, $gx$/img/loc_xuan_2026.jpg$gx$, $gx$Kết Quả Lộc Xuân May Mắn Giáo Xứ Hòa Giang$gx$, $gx$<div class="article-content">
<div class="prize-box">
<h3 class="article-subheading">
📜 BẢNG KẾT QUẢ CHI TIẾT
</h3>
<p>
Quý cộng đoàn vui lòng đối chiếu vé số đã tham gia với bảng kết
quả dưới đây để xác định các giải thưởng trúng số.
</p>
<p class="u-mt-10 u-italic">
[Chèn danh sách kết quả trúng thưởng tại đây...]
</p>
</div>
<p>
📢 <strong>Thời gian lãnh thưởng:</strong> Trong vòng 7 ngày, kể từ
ngày quay số (Quá thời hạn 7 ngày, vé sẽ không còn giá trị để lãnh
thưởng).
</p>
</div>$gx$, $gx$Kết Quả Lộc Xuân May Mắn - Giáo Xứ Hòa Giang$gx$, null, null, null, $gx$loc-xuan-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$hoi-cho-xuan-2026$gx$, $gx$HỘI CHỢ XUÂN - GIÁO XỨ HÒA GIANG 2026$gx$, $gx$Hội Chợ Xuân 2026 - Giáo Xứ Hòa Giang$gx$, $gx$Không khí rộn ràng, vui tươi ngập tràn trong sự kiện Hội Chợ Xuân 2026 tại Giáo xứ Hòa Giang, gắn kết tình thân ái đầu năm.$gx$, (select id from public.categories where slug = $gx$sinh-hoat$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-17T12:00:08+07:00$gx$::timestamptz, $gx$/img/hoi_cho_xuan_2026.jpg$gx$, $gx$Hội Chợ Xuân 2026 Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20">
<b>Không khí rộn ràng, vui tươi ngập tràn trong sự kiện Hội Chợ Xuân
2026 tại Giáo xứ Hòa Giang. Đây là dịp sinh hoạt cộng đồng vô cùng ý
nghĩa, nơi mọi người cùng nhau chia sẻ niềm vui đầu năm mới.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Sự kiện quy tụ đông đảo các giáo dân và các bạn trẻ tham gia với
nhiều gian hàng vui chơi, ẩm thực đặc sắc mang đậm hương vị ngày Tết
cổ truyền. Hội chợ không chỉ mang lại những tiếng cười sảng khoái mà
còn thắt chặt hơn nữa tình đoàn kết, yêu thương trong gia đình giáo
xứ.
</p>
</div>$gx$, $gx$Hội Chợ Xuân 2026 - Giáo Xứ Hòa Giang$gx$, null, 80, 88, $gx$hoi-cho-xuan-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$thieu-nhi-chuc-tet$gx$, $gx$THIẾU NHI CHÚC TẾT CHA TUYÊN ÚY VÀ NHẬN LÌ XÌ ĐẦU NĂM$gx$, null, $gx$Không khí ngày đầu năm mới thêm phần ấm áp và rộn ràng khi các em thiếu nhi trong xứ đoàn tề tựu để dâng lời chúc Tết ý nghĩa lên Cha Tuyên Úy và nhận những bao lì xì đầu năm...$gx$, (select id from public.categories where slug = $gx$thieu-nhi$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-15T12:00:07+07:00$gx$::timestamptz, $gx$/img/li_xi_tet_2026.jpg$gx$, $gx$Thiếu nhi chúc Tết Cha Tuyên Úy Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20">
<b>Không khí ngày đầu năm mới thêm phần ấm áp và rộn ràng khi các em
thiếu nhi trong xứ đoàn tề tựu để dâng lời chúc Tết ý nghĩa lên Cha
Tuyên Úy, đồng thời đón nhận những bao lì xì đầy hồng ân và yêu
thương khởi đầu năm mới.</b>
</div>$gx$, $gx$Thiếu Nhi Chúc Tết Cha Tuyên Úy - Giáo Xứ Hòa Giang$gx$, null, 59, 79, $gx$thieu-nhi-chuc-tet.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$chia-se-qua-tet$gx$, $gx$Chia Sẻ Quà Tết Đến Các Gia Đình & Đội Thiện Nguyện$gx$, null, $gx$Chị Đoàn Triều Mến và gia đình đến Giáo Xứ Hòa Giang để cùng chia sẻ những phần quà Tết cho các gia đình những người lớn tuổi và các thành viên trong đội thiện nguyện...$gx$, (select id from public.categories where slug = $gx$thien-nguyen$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-13T12:00:06+07:00$gx$::timestamptz, $gx$/img/chia_se_qua_tet.jpg$gx$, $gx$Chia Sẻ Quà Tết Đến Các Gia Đình & Đội Thiện Nguyện$gx$, $gx$<div class="u-mb-20">
<b>Hôm nay, chị Đoàn Triều Mến và gia đình đến Giáo Xứ Hòa Giang để
cùng chia sẻ những phần quà Tết cho các gia đình những người lớn
tuổi và các thành viên trong đội thiện nguyện.</b>
</div>$gx$, $gx$Chia Sẻ Quà Tết Đến Các Gia Đình & Đội Thiện Nguyện - Giáo Xứ Hòa Giang$gx$, null, 51, 58, $gx$chia-se-qua-tet.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$ban-hoa-tet$gx$, $gx$Hoa Cúng Tết Giáo Xứ Hòa Giang - Phục Vụ Gia Đình & Đất Thánh$gx$, $gx$HOA CHƯNG TẾT GIÁO XỨ HÒA GIANG - BÁN HOA PHỤC VỤ TRƯNG GIA ĐÌNH VÀ ĐẤT THÁNH$gx$, $gx$Hoa Tết đã về đến sân nhà thờ! Kính mời Quý Cộng Đoàn đến xem, lựa chọn hoặc đặt giao tận nhà để ủng hộ Xứ Đoàn...$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-09T12:00:05+07:00$gx$::timestamptz, $gx$/img/ban_hoa_ngay_tet.jpg$gx$, $gx$Bán hoa Tết Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20">
<b>Như thông lệ hằng năm, các em Thiếu nhi và Huynh trưởng Xứ Đoàn
Phê-rô Đoàn Công Quý phát động chương trình bán hoa Tết để phục vụ
quý cộng đoàn trưng tại gia đình cũng như kính viếng Đất Thánh trong
dịp đầu xuân.</b>
</div>
<div class="article-content">
<div class="prize-box">
<h3 class="article-subheading">
🌸 THÔNG TIN ĐẶT HOA TẾT
</h3>
<ul class="u-pl-0 u-list-none">
<li class="u-mb-8">
📍 <strong>Địa điểm xem &amp; chọn hoa:</strong> Sân nhà thờ Giáo xứ
Hòa Giang.
</li>
<li class="u-mb-8">
🚚 <strong>Dịch vụ:</strong> Có hỗ trợ giao hoa đến tận nhà cho
quý giáo dân.
</li>
<li class="u-mb-8">
🌻 <strong>Mục đích:</strong> Phục vụ nhu cầu trang trí Tết và
gây quỹ hoạt động cho Xứ Đoàn.
</li>
</ul>
</div>
<p class="u-mb-15">
Sáng nay, các chậu hoa tươi đẹp đã về đến sân nhà thờ. Xin kính mời
Quý Cộng Đoàn đến xem, chọn lựa những chậu hoa thật ưng ý hoặc liên
hệ đặt hàng để được hỗ trợ giao tận nhà.
</p>
<p class="u-mb-15">
Xứ Đoàn rất mong nhận được sự quan tâm, ủng hộ và đồng hành của Quý
Cộng Đoàn!
</p>
</div>$gx$, $gx$Chương Trình Bán Hoa Tết - Giáo Xứ Hòa Giang$gx$, null, 42, 50, $gx$ban-hoa-tet.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$lich-phung-vu-tet-2026$gx$, $gx$Lịch Phụng Vụ & Chương Trình Vui Xuân Bính Ngọ 2026$gx$, $gx$LỊCH PHỤNG VỤ MỪNG XUÂN BÍNH NGỌ 2026 - GIÁO XỨ HÒA GIANG$gx$, $gx$Thông báo chi tiết lịch Lễ Tất Niên, Giao Thừa, các Thánh Lễ Tân Niên và chương trình Hội Chợ Xuân...$gx$, (select id from public.categories where slug = $gx$phung-vu$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-07T12:00:04+07:00$gx$::timestamptz, $gx$/img/lich_phuc_vu.jpg$gx$, $gx$Lịch Phụng Vụ Tết Bính Ngọ 2026$gx$, $gx$<div class="u-mb-20">
<b>Ban Hành Giáo xin thông báo đến toàn thể quý cộng đoàn Lịch Phụng
Vụ và các hoạt động vui xuân Tết Bính Ngọ 2026 tại Giáo xứ Hòa Giang
như sau:</b>
</div>
<div class="article-content">
<div class="prize-box">
<h3 class="article-subheading">
⛪ CHƯƠNG TRÌNH PHỤNG VỤ CHI TIẾT
</h3>
<ul class="u-pl-0 u-list-none">
<li class="u-mb-8">
📌 <strong>24 Tết (Thứ Tư, 11/02/2026):</strong> 16h00 Xét mình
- Xức dầu bệnh nhân.
</li>
<li class="u-mb-8">
📌 <strong>29 Tết (Thứ Hai, 16/02/2026):</strong> 17h30 Lễ Tất
Niên | 24h00 Lễ Giao Thừa.
</li>
<li class="u-mb-8">
📌 <strong>Mồng 1 Tết (Thứ Ba, 17/02/2026):</strong> 05h00 Lễ
Tân Niên (Cầu bình an cho Năm Mới).
</li>
<li class="u-mb-8">
📌 <strong>Mồng 2 Tết (Thứ Tư, 18/02/2026):</strong> Lễ Kính Mới
Tổ Tiên (05h00 tại Nhà Thờ, 16h30 tại Đất Thánh).
</li>
<li class="u-mb-8">
📌 <strong>Mồng 3 Tết (Thứ Năm, 19/02/2026):</strong> 04h45 Lễ
Thánh Hóa Công Ăn Việc Làm.
</li>
<li class="u-mb-8">
📌 <strong>Mồng 4 Tết (Thứ Sáu, 20/02/2026):</strong> LỄ TRO -
Giữ chay và kiêng thịt (04h45 &amp; 16h30).
</li>
</ul>
</div>
<h3 style="
margin-top: 30px;
margin-bottom: 12px;
color: var(--navy-blue);
font-size: 1.15rem;
">
🎪 CHƯƠNG TRÌNH VUI XUÂN TẠI GIÁO XỨ
</h3>
<p class="u-mb-15">
Bên cạnh các Giờ Lễ Phụng Vụ, Xứ Đoàn Phê-rô Đoàn Công Quý tổ chức
các hoạt động vui chơi đón xuân cho thiếu nhi và cộng đoàn:
</p>
<!-- 2 Ảnh sự kiện đi kèm -->
<div class="grid-2" style="
display: grid;
grid-template-columns: 1fr 1fr;
gap: 15px;
margin: 20px 0;
">
<div>
<img alt="Hội Chợ Xuân Mồng 1 Tết" class="article-photo" src="/img/mong1_tet_2026.jpg"/>
<p style="
text-align: center;
font-size: 0.9rem;
font-weight: bold;
margin-top: 5px;
">
Hội Chợ Xuân (19h00 Mồng 1 Tết)
</p>
</div>
<div>
<img alt="Quay Lộc May Mắn Mồng 2 Tết" class="article-photo" src="/img/mong2_tet_2626.jpg"/>
<p style="
text-align: center;
font-size: 0.9rem;
font-weight: bold;
margin-top: 5px;
">
Quay Số Lộc Xuân (19h00 Mồng 2 Tết)
</p>
</div>
</div>
<p class="u-mt-15">
Kính mời quý cộng đoàn tham dự đông đủ và đúng giờ để dâng lên Chúa
những lời tạ ơn đầu xuân trọn vẹn nhất.
</p>
</div>$gx$, $gx$Lịch Phụng Vụ Mừng Xuân Bính Ngọ 2026 - Giáo Xứ Hòa Giang$gx$, null, 42, 50, $gx$lich-phung-vu-tet-2026.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$phat-qua-tu-thien$gx$, $gx$Kết Nối Yêu Thương: Trao 250 Phần Quà Cho Bà Con Lương Giáo$gx$, $gx$GIÁO XỨ HÒA GIANG KẾT NỐI YÊU THƯƠNG: TRAO 250 PHẦN QUÀ TỪ THIỆN$gx$, $gx$Giáo xứ Hòa Giang kết hợp cùng đoàn từ thiện của Cha Giuse...$gx$, (select id from public.categories where slug = $gx$bac-ai$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-02-01T12:00:03+07:00$gx$::timestamptz, $gx$/img/phat_qua_tu_thien.jpg$gx$, $gx$Phát quà từ thiện tại Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20">
<b>Với tinh thần sẻ chia và lan tỏa tình yêu thương, Giáo xứ Hòa Giang
đã kết hợp cùng đoàn từ thiện của Cha Giuse Trần Đình Long tổ chức
chương trình trao quà ý nghĩa cho bà con trong khu vực.</b>
</div>
<div class="article-content">
<div class="prize-box">
<h3 class="article-subheading">
🎁 THÔNG TIN CHƯƠNG TRÌNH BÁC ÁI
</h3>
<ul class="u-pl-0 u-list-none">
<li class="u-mb-8">
🤝 <strong>Đơn vị đồng hành:</strong> Đoàn từ thiện Cha Giuse
Trần Đình Long.
</li>
<li class="u-mb-8">
📦 <strong>Số lượng:</strong> 250 phần quà thiết thực.
</li>
<li class="u-mb-8">
❤️ <strong>Đối tượng nhận quà:</strong> Bà con lương dân và giáo
dân có hoàn cảnh khó khăn thuộc khu vực Giáo xứ.
</li>
</ul>
</div>
<p class="u-mb-15">
Những phần quà tuy khiêm tốn nhưng chứa đựng tình cảm sâu sắc, góp
phần động viên tinh thần và hỗ trợ bà con vươn lên trong cuộc sống.
Xin chân thành cảm ơn Cha Giuse, quý ân nhân trong đoàn từ thiện và
tất cả những ai đã chung tay góp công, góp sức cho chuyến bác ái
này.
</p>
</div>$gx$, $gx$Chương Trình Trao Quà Từ Thiện - Giáo Xứ Hòa Giang$gx$, null, 24, 41, $gx$phat-qua-tu-thien.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$bon-mang-giao-xu$gx$, $gx$Thánh Lễ Mừng Kính Thánh Phao-lô Tông Đồ Trở Lại - Bổn Mạng Giáo Xứ$gx$, $gx$THÁNH LỄ MỪNG KÍNH THÁNH PHAOLÔ TÔNG ĐỒ TRỞ LẠI - BỔN MẠNG GIÁO XỨ HÒA GIANG$gx$, $gx$Thánh lễ do Cha Nguyên Tổng Đại Diện Luy Gonzaga Huỳnh Phước Lâm chủ sự cử hành vào lúc 09h30 ngày 25/01/2026...$gx$, (select id from public.categories where slug = $gx$bon-mang$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-01-20T12:00:02+07:00$gx$::timestamptz, $gx$/img/bon_mang_gx.jpg$gx$, $gx$Thánh Lễ Bổn Mạng Giáo Xứ Hòa Giang$gx$, $gx$<div class="u-mb-20">
<b>Trong không khí hân hoan của toàn thể cộng đoàn, Giáo xứ Hòa Giang
trọng thể tổ chức Thánh Lễ Mừng Kính Thánh Phao-lô Tông Đồ Trở Lại -
Quan thầy Bổn mạng của Giáo xứ.</b>
</div>
<div class="article-content">
<div class="prize-box">
<h3 class="article-subheading">
⛪ THÔNG TIN THÁNH LỄ
</h3>
<ul class="u-pl-0 u-list-none">
<li class="u-mb-8">
👤 <strong>Chủ sự:</strong> Cha Nguyên Tổng Đại Diện Giáo Phận
Long Xuyên <em>Luy Gonzaga Huỳnh Phước Lâm</em>.
</li>
<li class="u-mb-8">
⏰ <strong>Thời gian:</strong> 09h30 | Ngày 25 tháng 01 năm
2026.
</li>
<li class="u-mb-8">
📍 <strong>Địa điểm:</strong> Thánh đường Giáo Xứ Hòa Giang.
</li>
</ul>
</div>
<p class="u-mb-15">
Kính mời toàn thể quý cộng đoàn, quý đồng hương và quý khách sắp xếp
thời gian đến tham dự đông đủ, cùng dâng lời tạ ơn Thiên Chúa và
nguyện xin Thánh Quan Thầy nâng đỡ, gìn giữ Giáo xứ chúng ta luôn
vững tin và hiệp nhất.
</p>
</div>$gx$, $gx$Thánh Lễ Mừng Kính Thánh Phao-lô Tông Đồ Trở Lại - Giáo Xứ Hòa Giang$gx$, null, 3, 23, $gx$bon-mang-giao-xu.html$gx$) on conflict (slug) do nothing;
insert into public.posts (slug, title, heading, excerpt, category_id, author_name, source_name, status, published_at, cover_image_url, cover_image_alt, content_html, seo_title, seo_description, gallery_start, gallery_end, legacy_path) values ($gx$ve-so-loc-xuan-2026$gx$, $gx$Bán Vé Xổ Số Lộc Xuân Yêu Thương 2026$gx$, $gx$BÁN VÉ XỔ SỐ LỘC XUÂN YÊU THƯƠNG - MỪNG XUÂN BÍNH NGỌ 2026$gx$, $gx$Chương trình xổ số gây quỹ đầu xuân của Xứ Đoàn Phê-rô Đoàn Công Quý với nhiều giải thưởng hấp dẫn...$gx$, (select id from public.categories where slug = $gx$xu-doan$gx$), $gx$Ban Truyền Thông$gx$, null, 'published', $gx$2026-01-16T12:00:01+07:00$gx$::timestamptz, $gx$/img/ve_so.webp$gx$, $gx$Vé số Lộc Xuân 2026$gx$, $gx$<div class="u-mb-20">
<b>🎈 Xin kính mời quý ông bà cô bác anh chị em thương ủng hộ các em
thiếu nhi qua chương trình xổ số gây quỹ đầu xuân.</b>
</div>
<div class="article-content">
<p class="u-mb-15">
Mỗi tấm vé số <strong>10.000 đồng</strong> được trao đến tay quý vị
là một niềm vui xuân dành cho các em thiếu nhi, là sự đồng hành và
khích lệ để các em lớn lên trong đức tin và tinh thần phục vụ.
</p>
<div class="prize-box u-my-20">
<h3 class="article-subheading">
🎟️ CƠ CẤU GIẢI THƯỞNG
</h3>
<ul class="u-pl-0 u-list-none">
<li class="u-mb-8">
🛵 <strong>01 Giải Đặc Biệt:</strong> Xe Tay Ga Honda Vision
</li>
<li class="u-mb-8">
🧺 <strong>01 Giải Nhất:</strong> Máy Sấy Quần Áo
</li>
<li class="u-mb-8">
🚪 <strong>01 Giải Nhì:</strong> Tủ Đựng Quần Áo
</li>
<li class="u-mb-8">
🍲 <strong>01 Giải Ba:</strong> Nồi Áp Suất
</li>
<li class="u-mb-8">
🍺 <strong>05 Giải Khuyến Khích:</strong> Mỗi Giải 01 Thùng Bia
Bivina
</li>
</ul>
</div>
<h3 class="article-section-heading">
Thời gian mở thưởng
</h3>
<p class="u-mb-15">
Vào lúc
<strong>18h30 tối ngày 17 &amp; 18 tháng 02 năm 2026</strong> (nhằm ngày
Mồng 01 và Mồng 02 Tết Bính Ngọ):
</p>
<ul class="schedule-list u-mb-15 u-pl-20">
<li class="u-mb-8">
<strong>Tối Mồng 01 Tết:</strong> Hội chợ và quay số lô tô.
</li>
<li class="u-mb-8">
<strong>Tối Mồng 02 Tết:</strong> Văn Nghệ + Quay Số Trúng Thưởng
Các Giải.
</li>
</ul>
<div class="notice-box">
📣 <strong>*Lưu ý:</strong> Kết quả trúng thưởng sẽ được đăng trên
trang Facebook
<em>Giáo Xứ Hòa Giang - Xứ Đoàn Phê-rô Đoàn Công Quý</em>. Thời gian
lãnh thưởng trong vòng <strong>7 ngày</strong> kể từ ngày quay số
(Quá thời gian 7 ngày, vé sẽ không còn giá trị để lãnh thưởng).
</div>
</div>$gx$, $gx$BÁN VÉ XỔ SỐ LỘC XUÂN YÊU THƯƠNG - MỪNG XUÂN BÍNH NGỌ 2026 - Giáo Xứ Hòa Giang$gx$, null, 1, 6, $gx$ve-so-loc-xuan-2026.html$gx$) on conflict (slug) do nothing;
commit;

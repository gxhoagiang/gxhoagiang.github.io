-- Danh mục chuẩn (gộp 13 cách viết cũ thành 9 danh mục)
insert into public.categories (slug, name, sort_order) values
  ('thong-bao',    'Thông Báo',    10),
  ('phung-vu',     'Phụng Vụ',     20),
  ('tin-giao-xu',  'Tin Giáo Xứ',  30),
  ('xu-doan',      'Xứ Đoàn',      40),
  ('thieu-nhi',    'Thiếu Nhi',    50),
  ('sinh-hoat',    'Sinh Hoạt',    60),
  ('bac-ai',       'Bác Ái',       70),
  ('thien-nguyen', 'Thiện Nguyện', 80),
  ('bon-mang',     'Bổn Mạng',     90)
on conflict (slug) do nothing;

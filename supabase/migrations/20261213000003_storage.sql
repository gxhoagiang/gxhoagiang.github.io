-- =====================================================================
-- Supabase Storage: bucket ảnh 'media' (công khai để đọc ảnh; ghi chỉ cho người có quyền).
-- Chạy trên dự án Supabase (cần schema storage).
-- =====================================================================
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('media', 'media', true, 5242880, array['image/jpeg', 'image/png', 'image/webp', 'image/gif'])
on conflict (id) do update
  set public = excluded.public, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

-- Đường dẫn bắt buộc dạng  <năm>/<tháng>/<tên-file>  (do trình quản trị sinh ra)
create policy media_objects_read on storage.objects for select to authenticated
  using (bucket_id = 'media' and (select public.is_staff()));

create policy media_objects_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'media' and (select public.can_edit())
              and name ~ '^[0-9]{4}/[0-9]{2}/[A-Za-z0-9._-]+$');

create policy media_objects_update on storage.objects for update to authenticated
  using (bucket_id = 'media' and (select public.can_edit()))
  with check (bucket_id = 'media' and (select public.can_edit()));

create policy media_objects_delete on storage.objects for delete to authenticated
  using (bucket_id = 'media' and ((select public.can_manage())
         or ((select public.can_edit()) and owner = (select auth.uid()))));

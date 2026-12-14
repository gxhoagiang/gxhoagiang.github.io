-- =====================================================================
-- Phân quyền: GRANT theo nguyên tắc tối thiểu + Row Level Security.
-- Vai trò: super_admin > admin > editor > viewer.
-- RLS là hàng rào bảo mật DUY NHẤT đáng tin; việc ẩn nút ở giao diện chỉ để tiện dùng.
-- =====================================================================

-- Gỡ mọi quyền mặc định, sau đó cấp lại từng thứ cần thiết.
revoke all on all tables in schema public from anon, authenticated;
revoke all on all functions in schema public from public, anon, authenticated;

alter table public.profiles   enable row level security;
alter table public.categories enable row level security;
alter table public.posts      enable row level security;
alter table public.media      enable row level security;
alter table public.audit_log  enable row level security;

-- ---------- Hàm dùng trong policy ----------
grant execute on function public.app_current_role(), public.is_staff(), public.can_edit(),
                          public.can_manage(), public.is_super_admin(), public.reserved_slugs() to anon, authenticated;

-- ---------- categories ----------
grant select on public.categories to anon, authenticated;
grant insert, update, delete on public.categories to authenticated;
create policy categories_read   on public.categories for select to anon, authenticated using (true);
create policy categories_insert on public.categories for insert to authenticated with check ((select public.can_manage()));
create policy categories_update on public.categories for update to authenticated
  using ((select public.can_manage())) with check ((select public.can_manage()));
create policy categories_delete on public.categories for delete to authenticated using ((select public.can_manage()));

-- ---------- posts ----------
-- Khách (anon) chỉ đọc được một số CỘT của bài đã xuất bản.
grant select (id, slug, title, heading, excerpt, content_html, cover_image_url, cover_image_alt, category_id, author_name, source_name,
              status, published_at, updated_at, seo_title, seo_description, gallery_start, gallery_end, legacy_path)
  on public.posts to anon;
grant select, insert, update, delete on public.posts to authenticated;

create policy posts_public_read on public.posts for select to anon, authenticated
  using (status in ('published', 'scheduled') and published_at <= now());
create policy posts_staff_read on public.posts for select to authenticated
  using ((select public.is_staff()));
create policy posts_insert on public.posts for insert to authenticated
  with check ((select public.can_edit()));
create policy posts_update on public.posts for update to authenticated
  using ((select public.can_edit())) with check ((select public.can_edit()));
-- Admin xóa tất cả; Editor chỉ xóa bản nháp do chính mình tạo.
create policy posts_delete on public.posts for delete to authenticated
  using ((select public.can_manage())
         or ((select public.can_edit()) and created_by = (select auth.uid()) and status = 'draft'));

-- ---------- profiles ----------
grant select on public.profiles to authenticated;
grant update (full_name) on public.profiles to authenticated;      -- KHÔNG cấp quyền sửa role / is_active
create policy profiles_read on public.profiles for select to authenticated
  using (id = (select auth.uid()) or (select public.can_manage()));
create policy profiles_update_self on public.profiles for update to authenticated
  using (id = (select auth.uid())) with check (id = (select auth.uid()));
-- Không có policy insert/delete => người dùng không thể tự tạo/xóa hồ sơ.

-- ---------- media ----------
grant select, insert, update, delete on public.media to authenticated;
create policy media_read on public.media for select to authenticated using ((select public.is_staff()));
create policy media_insert on public.media for insert to authenticated
  with check ((select public.can_edit()) and uploaded_by = (select auth.uid()));
create policy media_update on public.media for update to authenticated
  using ((select public.can_edit())) with check ((select public.can_edit()));
create policy media_delete on public.media for delete to authenticated
  using ((select public.can_manage()) or ((select public.can_edit()) and uploaded_by = (select auth.uid())));

-- ---------- audit_log ----------
grant select on public.audit_log to authenticated;
create policy audit_read on public.audit_log for select to authenticated using ((select public.can_manage()));

-- ---------- RPC quản trị tài khoản ----------
-- Đây là CÁCH DUY NHẤT để đổi role / khóa tài khoản.
create function public.admin_set_user(target uuid, new_role public.app_role default null, new_active boolean default null)
returns public.profiles language plpgsql security definer set search_path = '' as $$
declare
  caller public.app_role := (select public.app_current_role());
  t public.profiles;
begin
  if caller is null or caller not in ('admin', 'super_admin') then
    raise exception 'Không đủ quyền' using errcode = '42501';
  end if;
  if target = (select auth.uid()) then
    raise exception 'Không thể tự đổi quyền hoặc tự khóa tài khoản của chính mình' using errcode = '42501';
  end if;
  select * into t from public.profiles where id = target for update;
  if not found then raise exception 'Không tìm thấy tài khoản' using errcode = 'P0002'; end if;

  if caller = 'admin' then
    -- Admin chỉ quản lý Editor/Viewer; không được cấp hoặc đụng tới Admin/Super Admin.
    if t.role in ('admin', 'super_admin') then
      raise exception 'Admin không được thay đổi tài khoản Admin/Super Admin' using errcode = '42501';
    end if;
    if new_role in ('admin', 'super_admin') then
      raise exception 'Chỉ Super Admin mới được cấp quyền Admin/Super Admin' using errcode = '42501';
    end if;
  end if;

  -- Luôn giữ lại ít nhất một Super Admin đang hoạt động.
  if t.role = 'super_admin' and t.is_active
     and ((new_role is not null and new_role <> 'super_admin') or new_active is false)
     and not exists (select 1 from public.profiles where role = 'super_admin' and is_active and id <> target) then
    raise exception 'Phải còn ít nhất một Super Admin đang hoạt động' using errcode = '23514';
  end if;

  update public.profiles set role = coalesce(new_role, role), is_active = coalesce(new_active, is_active)
   where id = target returning * into t;
  return t;
end $$;
revoke all on function public.admin_set_user(uuid, public.app_role, boolean) from public, anon;
grant execute on function public.admin_set_user(uuid, public.app_role, boolean) to authenticated;

-- Tạo Super Admin đầu tiên: CHỈ chạy được trong SQL Editor (vai trò postgres), không gọi được qua API.
create function public.bootstrap_super_admin(user_email text)
returns void language plpgsql security definer set search_path = '' as $$
begin
  update public.profiles set role = 'super_admin', is_active = true where lower(email) = lower(user_email);
  if not found then
    raise exception 'Chưa có tài khoản Auth với email %, hãy mời/tạo tài khoản trước', user_email;
  end if;
end $$;
revoke all on function public.bootstrap_super_admin(text) from public, anon, authenticated;

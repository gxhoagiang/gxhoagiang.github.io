-- =====================================================================
-- Giáo Xứ Hòa Giang — CMS schema (PostgreSQL / Supabase)
-- 1) kiểu dữ liệu  2) bảng  3) hàm hỗ trợ  4) trigger
-- Phân quyền (GRANT + RLS) nằm ở migration 20261213000002_rls.sql
-- =====================================================================

create schema if not exists extensions;
create extension if not exists unaccent with schema extensions;

-- ---------- 1. Kiểu dữ liệu ----------
create type public.app_role as enum ('super_admin', 'admin', 'editor', 'viewer');
create type public.post_status as enum ('draft', 'published', 'scheduled', 'hidden');

-- ---------- 2. Bảng ----------
-- Hồ sơ người dùng quản trị. Dòng được tạo TỰ ĐỘNG khi có tài khoản Auth mới
-- (mặc định: viewer + chưa kích hoạt => chưa xem được gì). Chỉ RPC admin_set_user mới đổi được role/is_active.
create table public.profiles (
  id          uuid primary key references auth.users (id) on delete cascade,
  email       text not null,
  full_name   text not null default '',
  role        public.app_role not null default 'viewer',
  is_active   boolean not null default false,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

create table public.categories (
  id          smallint generated always as identity primary key,
  slug        text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  name        text not null check (char_length(name) between 1 and 60),
  description text,
  sort_order  integer not null default 0,
  created_at  timestamptz not null default now()
);

create table public.posts (
  id               uuid primary key default gen_random_uuid(),
  slug             text not null unique
                   check (char_length(slug) between 3 and 120 and slug ~ '^[a-z0-9]+([_-][a-z0-9]+)*$'),
  title            text not null check (char_length(btrim(title)) between 3 and 250),
  heading          text check (heading is null or char_length(heading) <= 250),   -- <h1> trong bài (nếu khác title)
  excerpt          text not null default '' check (char_length(excerpt) <= 400),
  content_html     text not null default '' check (char_length(content_html) <= 500000),
  cover_image_url  text check (cover_image_url is null or cover_image_url ~ '^(https://|/[^/]|http://(localhost|127\.0\.0\.1)[:/])'),
  cover_image_alt  text not null default '' check (char_length(cover_image_alt) <= 250),
  category_id      smallint references public.categories (id) on update cascade on delete set null,
  author_name      text not null default 'Ban Truyền Thông',
  source_name      text check (source_name is null or char_length(source_name) <= 150),   -- 'Nguồn: ...' dưới tiêu đề
  status           public.post_status not null default 'draft',
  published_at     timestamptz,
  seo_title        text check (seo_title is null or char_length(seo_title) <= 120),
  seo_description  text check (seo_description is null or char_length(seo_description) <= 200),
  -- Chỉ dùng cho bài cũ: dải ảnh trong thư mục thu_vien/ (xem js/script.js)
  gallery_start    integer check (gallery_start is null or gallery_start > 0),
  gallery_end      integer check (gallery_end is null or gallery_end >= coalesce(gallery_start, 0)),
  legacy_path      text unique,           -- đường dẫn trang HTML cũ, ví dụ 'chien-binh-2026.html'
  search_text      text not null default '',
  created_by       uuid references public.profiles (id) on delete set null,
  updated_by       uuid references public.profiles (id) on delete set null,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  constraint posts_gallery_pair check ((gallery_start is null) = (gallery_end is null))
);
create index posts_status_published_idx on public.posts (status, published_at desc);
create index posts_category_idx on public.posts (category_id);
create index posts_search_idx on public.posts using gin (to_tsvector('simple', search_text));

create table public.media (
  id           uuid primary key default gen_random_uuid(),
  bucket       text not null default 'media',
  path         text not null,
  public_url   text not null check (public_url ~ '^(https://|http://(localhost|127\.0\.0\.1)[:/])'),   -- http chỉ cho Supabase chạy cục bộ
  filename     text not null check (char_length(filename) between 1 and 200),
  mime_type    text not null check (mime_type in ('image/jpeg', 'image/png', 'image/webp', 'image/gif')),
  size_bytes   integer not null check (size_bytes > 0 and size_bytes <= 5242880),
  width        integer check (width > 0),
  height       integer check (height > 0),
  alt          text not null default '' check (char_length(alt) <= 250),
  caption      text not null default '' check (char_length(caption) <= 400),
  folder       text not null default 'chung' check (folder ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  uploaded_by  uuid references public.profiles (id) on delete set null,
  created_at   timestamptz not null default now(),
  unique (bucket, path)
);
create index media_folder_idx on public.media (folder, created_at desc);

create table public.audit_log (
  id          bigint generated always as identity primary key,
  at          timestamptz not null default now(),
  actor       uuid,
  actor_email text,
  action      text not null,
  table_name  text not null,
  row_id      text,
  old_data    jsonb,
  new_data    jsonb
);
create index audit_log_at_idx on public.audit_log (at desc);

-- ---------- 3. Hàm hỗ trợ phân quyền ----------
-- SECURITY DEFINER để đọc profiles mà không bị chính RLS của profiles chặn; search_path rỗng để chống chiếm quyền.
create function public.app_current_role()
returns public.app_role language sql stable security definer set search_path = '' as $$
  select p.role from public.profiles p where p.id = (select auth.uid()) and p.is_active
$$;

create function public.is_staff() returns boolean language sql stable security definer set search_path = '' as $$
  select (select public.app_current_role()) is not null
$$;
create function public.can_edit() returns boolean language sql stable security definer set search_path = '' as $$
  select coalesce((select public.app_current_role()) in ('editor', 'admin', 'super_admin'), false)
$$;
create function public.can_manage() returns boolean language sql stable security definer set search_path = '' as $$
  select coalesce((select public.app_current_role()) in ('admin', 'super_admin'), false)
$$;
create function public.is_super_admin() returns boolean language sql stable security definer set search_path = '' as $$
  select coalesce((select public.app_current_role()) = 'super_admin', false)
$$;

create function public.reserved_slugs() returns text[] language sql immutable set search_path = '' as $$
  select array['index','404','tin-tuc','thu-vien','lich-cong-giao','to-chuc','to-chuc1','dong-gop','doan-sinh',
               'truong-xu-doan','thu-quy','ban-sinh-hoat','ban-truyen-thong','admin','css','js','img','data',
               'components','favicon','thu_vien','supabase','tools','tests','sitemap','robots','google815227d00e95f80d']
$$;

-- ---------- 4. Trigger ----------
create function public.tg_set_updated_at() returns trigger language plpgsql set search_path = '' as $$
begin
  new.updated_at := now();
  return new;
end $$;

-- Tạo hồ sơ khi có tài khoản Auth mới: mặc định viewer, CHƯA kích hoạt.
create function public.tg_handle_new_user() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, email, full_name, role, is_active)
  values (new.id, coalesce(new.email, ''), coalesce(new.raw_user_meta_data ->> 'full_name', ''), 'viewer', false)
  on conflict (id) do nothing;
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.tg_handle_new_user();

-- Giữ email hồ sơ đồng bộ với Auth.
create function public.tg_sync_user_email() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if new.email is distinct from old.email then
    update public.profiles set email = coalesce(new.email, ''), updated_at = now() where id = new.id;
  end if;
  return new;
end $$;
create trigger on_auth_user_email_changed after update of email on auth.users
  for each row execute function public.tg_sync_user_email();

create trigger profiles_touch before update on public.profiles
  for each row execute function public.tg_set_updated_at();

-- Quy tắc nghiệp vụ của bài viết (thực thi ở DB, không dựa vào frontend).
create function public.tg_posts_before_write() returns trigger language plpgsql set search_path = '' as $$
declare uid uuid := (select auth.uid());
begin
  if new.slug = any (public.reserved_slugs()) then
    raise exception 'Slug "%" trùng với trang hệ thống, vui lòng chọn slug khác', new.slug using errcode = '23514';
  end if;

  if tg_op = 'INSERT' then
    new.created_by := coalesce(uid, new.created_by);
    new.created_at := now();
  else
    new.created_by := old.created_by;      -- không cho đổi người tạo
    new.created_at := old.created_at;
    -- URL ổn định: sau khi đã từng xuất bản, chỉ admin trở lên mới được đổi slug
    if new.slug <> old.slug and old.published_at is not null and not (select public.can_manage()) then
      raise exception 'Chỉ Admin mới được đổi slug của bài đã xuất bản (URL phải ổn định)' using errcode = '42501';
    end if;
    if new.legacy_path is distinct from old.legacy_path and uid is not null then
      raise exception 'Không được sửa legacy_path' using errcode = '42501';
    end if;
  end if;

  new.updated_at := now();
  new.updated_by := coalesce(uid, new.updated_by);

  if new.status in ('published', 'scheduled') and new.published_at is null then
    new.published_at := now();
  end if;
  -- Hẹn giờ nhưng thời điểm đã qua => coi như đã xuất bản
  if new.status = 'scheduled' and new.published_at <= now() then
    new.status := 'published';
  end if;

  new.search_text := lower(extensions.unaccent(coalesce(new.title, '') || ' ' || coalesce(new.excerpt, '')));
  return new;
end $$;
create trigger posts_before_write before insert or update on public.posts
  for each row execute function public.tg_posts_before_write();

-- ---------- 5. Nhật ký kiểm toán (chỉ trigger được ghi) ----------
create function public.tg_audit() returns trigger language plpgsql security definer set search_path = '' as $$
declare
  uid uuid := (select auth.uid());
  who text;
begin
  select p.email into who from public.profiles p where p.id = uid;
  insert into public.audit_log (actor, actor_email, action, table_name, row_id, old_data, new_data)
  values (
    uid, who, tg_op, tg_table_name,
    coalesce(to_jsonb(new) ->> 'id', to_jsonb(old) ->> 'id'),
    case when tg_op in ('UPDATE', 'DELETE') then to_jsonb(old) - 'content_html' - 'search_text' end,
    case when tg_op in ('INSERT', 'UPDATE') then to_jsonb(new) - 'content_html' - 'search_text' end
  );
  return coalesce(new, old);
end $$;

create trigger posts_audit after insert or update or delete on public.posts
  for each row execute function public.tg_audit();
create trigger categories_audit after insert or update or delete on public.categories
  for each row execute function public.tg_audit();
create trigger media_audit after insert or update or delete on public.media
  for each row execute function public.tg_audit();
create trigger profiles_audit after update or delete on public.profiles
  for each row execute function public.tg_audit();

-- Chạy đoạn SQL này trong Supabase -> SQL Editor -> New query -> Run
-- QUAN TRỌNG: Đổi tất cả 4 chỗ 'YOUR_ADMIN_EMAIL@gmail.com' bên dưới thành email Admin thật của bạn!

create extension if not exists pgcrypto;

create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 200),
  url text not null check (url ~* '^https?://'),
  subject text not null default 'Khác',
  description text default '',
  pinned boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Tự động cập nhật updated_at mỗi khi sửa bài
create or replace function public.handle_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists set_posts_updated_at on public.posts;
create trigger set_posts_updated_at
  before update on public.posts
  for each row execute function public.handle_updated_at();

-- Bật bảo mật hàng (Row Level Security)
alter table public.posts enable row level security;

-- 1) Mọi người (kể cả không đăng nhập) đều xem được bài đăng
drop policy if exists "Public can read posts" on public.posts;
create policy "Public can read posts"
  on public.posts
  for select
  to anon, authenticated
  using (true);

-- 2) Chỉ duy nhất email Admin được phép thêm bài
drop policy if exists "Admin can insert posts" on public.posts;
create policy "Admin can insert posts"
  on public.posts
  for insert
  to authenticated
  with check (lower(coalesce(auth.jwt() ->> 'email', '')) = lower('YOUR_ADMIN_EMAIL@gmail.com'));

-- 3) Chỉ duy nhất email Admin được phép sửa bài
drop policy if exists "Admin can update posts" on public.posts;
create policy "Admin can update posts"
  on public.posts
  for update
  to authenticated
  using (lower(coalesce(auth.jwt() ->> 'email', '')) = lower('YOUR_ADMIN_EMAIL@gmail.com'))
  with check (lower(coalesce(auth.jwt() ->> 'email', '')) = lower('YOUR_ADMIN_EMAIL@gmail.com'));

-- 4) Chỉ duy nhất email Admin được phép xóa bài
drop policy if exists "Admin can delete posts" on public.posts;
create policy "Admin can delete posts"
  on public.posts
  for delete
  to authenticated
  using (lower(coalesce(auth.jwt() ->> 'email', '')) = lower('YOUR_ADMIN_EMAIL@gmail.com'));

-- Dữ liệu mẫu ban đầu (bạn có thể sửa hoặc xóa trực tiếp trên web sau khi đăng nhập Admin)
insert into public.posts (title, url, subject, description, pinned)
values
  ('Quizizz: Ôn tập Toán - Hằng đẳng thức đáng nhớ', 'https://quizizz.com', 'Toán', '20 câu trắc nghiệm ôn nhanh kiến thức trọng tâm trước khi kiểm tra 15 phút.', true),
  ('Từ vựng Tiếng Anh Unit 4 - Luyện tập nhanh', 'https://quizizz.com', 'Tiếng Anh', 'Mỗi bạn làm ít nhất 1 lần để nhớ từ mới trước buổi học tiếp theo.', false);

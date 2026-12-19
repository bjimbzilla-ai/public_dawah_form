-- 1) বিদ্যমান রিপোর্ট টেবিলে অতিরিক্ত placeholder-গুলোর ডাটা রাখার কলাম
alter table public.dawah_reports
add column if not exists custom_data jsonb not null default '{}'::jsonb;

-- 2) অ্যাডমিন অনুমোদিত ইউজার তালিকা
create table if not exists public.dawah_form_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.dawah_form_admins enable row level security;

-- অ্যাডমিন যাচাইয়ের নিরাপদ ফাংশন
create or replace function public.is_dawah_admin()
returns boolean
language sql
security definer
stable
set search_path = public
as $$
  select exists (
    select 1 from public.dawah_form_admins
    where user_id = auth.uid()
  );
$$;
grant execute on function public.is_dawah_admin() to authenticated;

-- 3) ফরমের টেবিল/কলাম/সারি কনফিগারেশন
create table if not exists public.dawah_form_config (
  id text primary key,
  config jsonb not null default '{"sections":[]}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.dawah_form_config enable row level security;

drop policy if exists "public can read dawah form config" on public.dawah_form_config;
create policy "public can read dawah form config"
on public.dawah_form_config for select to anon, authenticated
using (true);

drop policy if exists "admins manage dawah form config" on public.dawah_form_config;
create policy "admins manage dawah form config"
on public.dawah_form_config for all to authenticated
using (public.is_dawah_admin())
with check (public.is_dawah_admin());

insert into public.dawah_form_config(id,config)
values ('main','{"sections":[]}'::jsonb)
on conflict (id) do nothing;

grant select on public.dawah_form_config to anon, authenticated;
grant insert,update,delete on public.dawah_form_config to authenticated;

-- 4) আগের রিপোর্ট জমা নীতির পাশাপাশি custom_data সহ insert চালু থাকবে
grant insert on public.dawah_reports to anon;

-- Rulează tot acest script în Supabase: SQL Editor -> New query -> Run.
create table if not exists public.dental_systems (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null default 'Altele',
  description text not null default '',
  implant_path text,
  tibase_path text,
  created_at timestamptz not null default now()
);

alter table public.dental_systems enable row level security;

drop policy if exists "Anyone can read dental systems" on public.dental_systems;
create policy "Anyone can read dental systems" on public.dental_systems
  for select using (true);

drop policy if exists "Authenticated users can add dental systems" on public.dental_systems;
create policy "Authenticated users can add dental systems" on public.dental_systems
  for insert to authenticated with check (true);

drop policy if exists "Authenticated users can update dental systems" on public.dental_systems;
create policy "Authenticated users can update dental systems" on public.dental_systems
  for update to authenticated using (true) with check (true);

drop policy if exists "Authenticated users can delete dental systems" on public.dental_systems;
create policy "Authenticated users can delete dental systems" on public.dental_systems
  for delete to authenticated using (true);

-- Creează bucket public pentru afișarea fotografiilor.
insert into storage.buckets (id, name, public)
values ('dental-images', 'dental-images', true)
on conflict (id) do update set public = true;

drop policy if exists "Anyone can view dental images" on storage.objects;
create policy "Anyone can view dental images" on storage.objects
  for select using (bucket_id = 'dental-images');

drop policy if exists "Authenticated users can upload dental images" on storage.objects;
create policy "Authenticated users can upload dental images" on storage.objects
  for insert to authenticated with check (bucket_id = 'dental-images');

drop policy if exists "Authenticated users can update dental images" on storage.objects;
create policy "Authenticated users can update dental images" on storage.objects
  for update to authenticated using (bucket_id = 'dental-images') with check (bucket_id = 'dental-images');

drop policy if exists "Authenticated users can delete dental images" on storage.objects;
create policy "Authenticated users can delete dental images" on storage.objects
  for delete to authenticated using (bucket_id = 'dental-images');

-- Skema Supabase Baru (Bersih dari awal)
-- Aplikasi Pembagian Pembersihan Rak Senin - Minggu

create table if not exists public.rak_schedules (
  id text primary key,
  day text not null check (day in ('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu')),
  rack_code text not null,
  rack_name text not null,
  pj_name text not null,
  pj_phone text default '',
  supervisor_name text not null,
  supervisor_phone text not null,
  notes text default '',
  updated_at timestamptz default now()
);

create table if not exists public.rak_reports (
  id text primary key,
  schedule_id text not null references public.rak_schedules(id) on delete cascade,
  report_date date not null,
  day text not null,
  rack_code text not null,
  rack_name text not null,
  pj_name text not null,
  supervisor_name text not null,
  supervisor_phone text not null,
  photo_url text not null,
  notes text default '',
  status text default 'Terkirim',
  created_at timestamptz default now()
);

create table if not exists public.rak_swaps (
  id text primary key,
  schedule_id text not null,
  day text not null,
  rack_code text not null,
  old_pj text not null,
  new_pj text not null,
  new_pj_phone text default '',
  reason text not null,
  created_at timestamptz default now()
);

alter table public.rak_schedules enable row level security;
alter table public.rak_reports enable row level security;
alter table public.rak_swaps enable row level security;

drop policy if exists "public_all_schedules" on public.rak_schedules;
create policy "public_all_schedules" on public.rak_schedules for all using (true) with check (true);

drop policy if exists "public_all_reports" on public.rak_reports;
create policy "public_all_reports" on public.rak_reports for all using (true) with check (true);

drop policy if exists "public_all_swaps" on public.rak_swaps;
create policy "public_all_swaps" on public.rak_swaps for all using (true) with check (true);

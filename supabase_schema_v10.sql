-- Skema Supabase v9 (Filter PJ Department, Tugas Otomatis Mingguan dengan Jobdesk Sama, Username+Password, Mobile-First)
-- Jalankan di Supabase SQL Editor

create table if not exists public.rak_profiles (
  id text primary key,
  email text unique not null,
  full_name text not null,
  role text not null check (role in ('admin', 'member')),
  department_pj text default '',
  password_hash text not null,
  active boolean default true,
  created_by text default 'admin',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists public.rak_assignments (
  id text primary key,
  template_id text not null default '',
  day text not null check (day in ('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu')),
  rack_code text not null,
  rack_name text not null,
  member_email text not null,
  member_name text not null,
  pj_department text not null default '',
  notes text default '',
  repeat_weekly boolean default true,
  active_week_key text not null default '',
  status text default 'Menunggu Konfirmasi',
  accepted_at timestamptz,
  updated_at timestamptz default now()
);

create table if not exists public.rak_submissions (
  id text primary key,
  assignment_id text not null references public.rak_assignments(id) on delete cascade,
  template_id text not null default '',
  week_key text not null default '',
  report_date date not null,
  day text not null,
  rack_code text not null,
  rack_name text not null,
  member_email text not null,
  member_name text not null,
  pj_department text not null default '',
  before_photo_url text not null,
  after_photo_url text not null,
  notes text default '',
  review_status text default 'Masuk ke Admin',
  created_at timestamptz default now()
);

create table if not exists public.rak_swaps (
  id text primary key,
  assignment_id text not null,
  week_key text not null default '',
  day text not null,
  rack_code text not null,
  old_member_email text not null,
  new_member_email text not null,
  reason text not null,
  created_at timestamptz default now()
);

alter table public.rak_profiles enable row level security;
alter table public.rak_assignments enable row level security;
alter table public.rak_submissions enable row level security;
alter table public.rak_swaps enable row level security;

drop policy if exists "v10_profiles_all" on public.rak_profiles;
create policy "v10_profiles_all" on public.rak_profiles for all using (true) with check (true);

drop policy if exists "v10_assignments_all" on public.rak_assignments;
create policy "v10_assignments_all" on public.rak_assignments for all using (true) with check (true);

drop policy if exists "v10_submissions_all" on public.rak_submissions;
create policy "v10_submissions_all" on public.rak_submissions for all using (true) with check (true);

drop policy if exists "v10_swaps_all" on public.rak_swaps;
create policy "v10_swaps_all" on public.rak_swaps for all using (true) with check (true);

-- Migrasi jika upgrade dari v8:
alter table public.rak_assignments add column if not exists template_id text not null default '';
alter table public.rak_submissions add column if not exists template_id text not null default '';

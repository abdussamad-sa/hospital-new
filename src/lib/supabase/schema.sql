-- Run this SQL in Supabase SQL Editor.
-- Create staff users manually in Supabase Auth. Never expose a service-role key in the browser.

create extension if not exists pgcrypto;

create table if not exists public.appointments (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  email text,
  department text not null,
  doctor text,
  date date not null,
  time text,
  message text,
  status text not null default 'Pending' check (status in ('Pending','Confirmed','Cancelled')),
  created_at timestamptz not null default now()
);

create table if not exists public.enquiries (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  email text,
  message text not null,
  status text not null default 'New',
  created_at timestamptz not null default now()
);

alter table public.appointments enable row level security;
alter table public.enquiries enable row level security;

-- Public visitors can submit appointment requests only.
drop policy if exists "Anyone can request appointment" on public.appointments;
create policy "Anyone can request appointment"
on public.appointments for insert to anon, authenticated
with check (
  char_length(name) between 2 and 100
  and char_length(phone) between 7 and 20
  and char_length(department) between 2 and 100
);

-- Only signed-in staff can view and manage appointments.
drop policy if exists "Staff can read appointments" on public.appointments;
create policy "Staff can read appointments"
on public.appointments for select to authenticated using (true);
drop policy if exists "Staff can update appointments" on public.appointments;
create policy "Staff can update appointments"
on public.appointments for update to authenticated using (true) with check (true);

-- Enquiries: public inserts, authenticated staff reads.
drop policy if exists "Anyone can submit enquiry" on public.enquiries;
create policy "Anyone can submit enquiry"
on public.enquiries for insert to anon, authenticated
with check (char_length(name) between 2 and 100 and char_length(phone) between 7 and 20);
drop policy if exists "Staff can read enquiries" on public.enquiries;
create policy "Staff can read enquiries"
on public.enquiries for select to authenticated using (true);

-- IMPORTANT: for a real hospital, restrict staff access by role/claim and
-- add server-side validation, CAPTCHA/rate limiting, audit logs and retention rules.

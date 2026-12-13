-- DFC Calendar: database setup for anonymous public access.
-- Run this entire script in Supabase Dashboard -> SQL Editor.
-- WARNING: Anyone on the internet can add, edit, and permanently delete events.

create extension if not exists pgcrypto;

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 120),
  date date not null,
  time time without time zone,
  notes text not null default '',
  color text not null default 'blue'
    check (color in ('blue','red','orange','green','purple','gray')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.events enable row level security;

grant usage on schema public to anon;
grant select, insert, update, delete on table public.events to anon;

drop policy if exists "Public can read calendar events" on public.events;
create policy "Public can read calendar events"
on public.events for select to anon
using (true);

drop policy if exists "Public can add calendar events" on public.events;
create policy "Public can add calendar events"
on public.events for insert to anon
with check (true);

drop policy if exists "Public can edit calendar events" on public.events;
create policy "Public can edit calendar events"
on public.events for update to anon
using (true)
with check (true);

drop policy if exists "Public can delete calendar events" on public.events;
create policy "Public can delete calendar events"
on public.events for delete to anon
using (true);

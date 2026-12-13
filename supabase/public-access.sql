-- DFC Calendar: allow unauthenticated visitors to manage every event.
-- Run this in Supabase Dashboard -> SQL Editor for project wfdztznhzfxwfjrqqmqq.
-- WARNING: this intentionally gives the public (anon role) unrestricted
-- read, insert, update, and delete access to public.events.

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

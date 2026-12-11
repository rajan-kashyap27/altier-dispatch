-- Run this once in Supabase > SQL Editor.
create table if not exists public.dispatches (
  id uuid primary key default gen_random_uuid(),
  dispatch_date date not null,
  vehicle_model text,
  vehicle_no text not null,
  motor text,
  battery_type text,
  battery_model text,
  battery_serial text,
  charger text,
  charger_serial text,
  wheel_type text,
  tyres text,
  controller text,
  mirror_lights text,
  other_parts text,
  quantity integer not null default 1,
  customer text,
  destination text,
  invoice text,
  remarks text,
  created_at timestamptz not null default now()
);

alter table public.dispatches enable row level security;

-- Public can view, add, and edit records, matching the requested public-edit setup.
create policy "Public can view dispatches"
on public.dispatches for select to anon, authenticated using (true);

create policy "Public can add dispatches"
on public.dispatches for insert to anon, authenticated with check (true);

create policy "Public can edit dispatches"
on public.dispatches for update to anon, authenticated using (true) with check (true);

-- Intentionally no DELETE policy: records cannot be deleted through this website.
grant select, insert, update on public.dispatches to anon, authenticated;

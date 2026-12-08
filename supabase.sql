-- Run this once in Supabase → SQL Editor → New query → Run

create table if not exists public.gifts (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name       text not null check (char_length(name) <= 120),
  amount     numeric(14,2) not null check (amount >= 0),
  remarks    text not null default '' check (char_length(remarks) <= 300),
  ts         bigint not null default (extract(epoch from now()) * 1000)::bigint,
  created_at timestamptz not null default now()
);

create index if not exists gifts_user_idx on public.gifts (user_id);

-- Row Level Security: every person can only see and change their OWN rows.
alter table public.gifts enable row level security;

create policy "gifts_select_own" on public.gifts for select to authenticated using (user_id = auth.uid());
create policy "gifts_insert_own" on public.gifts for insert to authenticated with check (user_id = auth.uid());
create policy "gifts_update_own" on public.gifts for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "gifts_delete_own" on public.gifts for delete to authenticated using (user_id = auth.uid());

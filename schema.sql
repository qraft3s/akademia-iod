-- Akademia IOD: schemat Supabase
-- Uruchom w Supabase: SQL Editor -> New query -> Run.
create table if not exists public.user_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  item_type text not null check (item_type in ('lesson','test')),
  item_id text not null,
  completed boolean not null default true,
  score integer null check (score is null or (score between 0 and 100)),
  updated_at timestamptz not null default now(),
  primary key (user_id, item_type, item_id)
);
alter table public.user_progress enable row level security;
drop policy if exists "Users can read own progress" on public.user_progress;
create policy "Users can read own progress" on public.user_progress
for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert own progress" on public.user_progress;
create policy "Users can insert own progress" on public.user_progress
for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update own progress" on public.user_progress;
create policy "Users can update own progress" on public.user_progress
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

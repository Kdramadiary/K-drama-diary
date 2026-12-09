-- K-Drama Diary cloud sync
-- Run this in Supabase SQL Editor after creating the Supabase project.
-- One private JSON document per signed-in user. Never store TMDB credentials here.
create table if not exists public.diary_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.diary_data enable row level security;

drop policy if exists "Users can read their own diary" on public.diary_data;
create policy "Users can read their own diary"
  on public.diary_data for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own diary" on public.diary_data;
create policy "Users can create their own diary"
  on public.diary_data for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own diary" on public.diary_data;
create policy "Users can update their own diary"
  on public.diary_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own diary" on public.diary_data;
create policy "Users can delete their own diary"
  on public.diary_data for delete
  to authenticated
  using (auth.uid() = user_id);

grant select, insert, update, delete on public.diary_data to authenticated;

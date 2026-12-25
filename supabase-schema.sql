-- SOLANA PUZZLE HUNTER: initial Supabase schema
create table if not exists public.player_stats (
 user_id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null default 'Hunter' check (char_length(display_name) between 1 and 20),
 score integer not null default 0 check (score >= 0 and score <= 500),
 levels_solved integer not null default 0 check (levels_solved between 0 and 5),
 hints_used integer not null default 0 check (hints_used between 0 and 5),
 updated_at timestamptz not null default now()
);
alter table public.player_stats enable row level security;
drop policy if exists "Leaderboard is readable by everyone" on public.player_stats;
create policy "Leaderboard is readable by everyone" on public.player_stats for select using (true);
drop policy if exists "Players can insert their own stats" on public.player_stats;
create policy "Players can insert their own stats" on public.player_stats for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Players can update their own stats" on public.player_stats;
create policy "Players can update their own stats" on public.player_stats for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select on public.player_stats to anon, authenticated;
grant insert, update on public.player_stats to authenticated;

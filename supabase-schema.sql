-- SOLANA PUZZLE HUNTER: secure server-validated leaderboard
create table if not exists public.player_stats (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Hunter' check (char_length(display_name) between 1 and 20),
  score integer not null default 0 check (score between 0 and 500),
  levels_solved integer not null default 0 check (levels_solved between 0 and 5),
  hints_used integer not null default 0 check (hints_used between 0 and 5),
  updated_at timestamptz not null default now()
);
create table if not exists public.player_level_completions (
  user_id uuid not null references auth.users(id) on delete cascade,
  level_number integer not null check (level_number between 1 and 5),
  completed_at timestamptz not null default now(),
  primary key (user_id, level_number)
);
alter table public.player_stats enable row level security;
alter table public.player_level_completions enable row level security;
drop policy if exists "Leaderboard is readable by everyone" on public.player_stats;
create policy "Leaderboard is readable by everyone" on public.player_stats for select using (true);
drop policy if exists "Players can insert their own stats" on public.player_stats;
drop policy if exists "Players can update their own stats" on public.player_stats;
revoke insert, update, delete on public.player_stats from anon, authenticated;
revoke all on public.player_level_completions from anon, authenticated;
grant select on public.player_stats to anon, authenticated;

create or replace function public.submit_puzzle_answer(
  p_level integer,
  p_answer text,
  p_display_name text default 'Hunter'
) returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_uid uuid := auth.uid();
  v_expected text[];
  v_name text := left(trim(coalesce(p_display_name, 'Hunter')), 20);
  v_inserted integer;
  v_score integer;
  v_levels integer;
begin
  if v_uid is null then raise exception 'Sign in required'; end if;
  if p_level < 1 or p_level > 5 then raise exception 'Invalid level'; end if;
  if length(v_name) < 1 then v_name := 'Hunter'; end if;
  v_expected := array['32','blocks','sol','public key','hash'];
  if lower(trim(coalesce(p_answer,''))) <> v_expected[p_level] then
    raise exception 'Incorrect answer';
  end if;
  insert into public.player_level_completions(user_id, level_number)
  values (v_uid, p_level)
  on conflict (user_id, level_number) do nothing;
  get diagnostics v_inserted = row_count;
  insert into public.player_stats(user_id, display_name, score, levels_solved, updated_at)
  values (v_uid, v_name, case when v_inserted = 1 then 100 else 0 end, v_inserted, now())
  on conflict (user_id) do update set
    display_name = excluded.display_name,
    score = public.player_stats.score + (case when v_inserted = 1 then 100 else 0 end),
    levels_solved = (select count(*) from public.player_level_completions where user_id = v_uid),
    updated_at = now();
  select score, levels_solved into v_score, v_levels
  from public.player_stats where user_id = v_uid;
  return jsonb_build_object('score', v_score, 'levels_solved', v_levels, 'newly_completed', v_inserted = 1);
end;
$$;

create or replace function public.update_player_name(p_display_name text)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare v_uid uuid := auth.uid(); v_name text := left(trim(coalesce(p_display_name,'Hunter')),20);
begin
  if v_uid is null then raise exception 'Sign in required'; end if;
  if length(v_name) < 1 then raise exception 'Name cannot be empty'; end if;
  insert into public.player_stats(user_id, display_name) values (v_uid, v_name)
  on conflict (user_id) do update set display_name = excluded.display_name, updated_at = now();
end;
$$;

revoke all on function public.submit_puzzle_answer(integer,text,text) from public;
revoke all on function public.update_player_name(text) from public;
grant execute on function public.submit_puzzle_answer(integer,text,text) to authenticated;
grant execute on function public.update_player_name(text) to authenticated;

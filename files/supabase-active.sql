-- ============================================================
--  Dig Pro — In-progress game sync (resume on another device)
--  Run once in Supabase → SQL Editor. Safe to re-run.
--
--  Stores the user's CURRENT unfinished game so signing in on another
--  device shows it and lets them continue. One row per user; it's
--  deleted automatically when the game is finished or discarded.
-- ============================================================

create table if not exists active_games (
  owner uuid primary key references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz default now()
);

alter table active_games enable row level security;

drop policy if exists ag_owner on active_games;
create policy ag_owner on active_games for all
  using (owner = auth.uid()) with check (owner = auth.uid());

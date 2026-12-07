-- EN: Secret Santa: one row per organiser, holding the whole state as JSON
--     (participants, exclusions, scrambled draw history, sent ticks).
--     Run once in Supabase > SQL Editor.
-- FR : Secret Santa : une ligne par organisatrice, avec tout l'état en JSON
--      (participants, exclusions, historique brouillé des tirages, envois cochés).
--      À exécuter une fois dans Supabase > SQL Editor.

create table if not exists public.santa_state (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.santa_state enable row level security;

-- EN: Each account can only read and write its own row.
-- FR : Chaque compte ne lit et n'écrit que sa propre ligne.
drop policy if exists "read own row" on public.santa_state;
create policy "read own row" on public.santa_state
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "insert own row" on public.santa_state;
create policy "insert own row" on public.santa_state
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "update own row" on public.santa_state;
create policy "update own row" on public.santa_state
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Planning Poker by Veradis: run once in Supabase > SQL Editor

create table if not exists public.rooms (
  id         text primary key,
  revealed   boolean not null default false,
  round_id   text not null default 'r0',
  updated_at timestamptz not null default now()
);

create table if not exists public.players (
  room       text not null,
  id         text not null,
  name       text not null check (char_length(name) between 1 and 24),
  joined_at  bigint not null,
  vote       text check (vote in ('1','2','3','5','8','13','21','34','?')),
  vote_round text,
  primary key (room, id)
);

-- No sign-in: anyone with a room link can play. Only names and story points are stored.
alter table public.rooms   enable row level security;
alter table public.players enable row level security;

create policy "rooms open" on public.rooms   for all to anon using (true) with check (true);
create policy "players open" on public.players for all to anon using (true) with check (true);

-- Live updates
alter publication supabase_realtime add table public.rooms, public.players;

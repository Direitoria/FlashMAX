-- ══════════════════════════════════════════
--  FlashMAX — Schema Supabase
--  Cole isso no SQL Editor do seu projeto
-- ══════════════════════════════════════════

-- 1. PASTAS
create table if not exists folders (
  id          text primary key,
  user_id     uuid references auth.users not null,
  name        text not null,
  emoji       text default '📁',
  created_at  timestamptz default now()
);

-- 2. DECKS
create table if not exists decks (
  id          text primary key,
  user_id     uuid references auth.users not null,
  folder_id   text references folders(id) on delete cascade,
  name        text not null,
  created_at  timestamptz default now()
);

-- 3. CARDS
create table if not exists cards (
  id           text primary key,
  user_id      uuid references auth.users not null,
  deck_id      text references decks(id) on delete cascade,
  folder_id    text references folders(id) on delete cascade,
  front        text not null,
  back         text not null,
  ease         float default 2.5,
  interval     int default 1,
  reps         int default 0,
  total_right  int default 0,
  total_wrong  int default 0,
  last_review  timestamptz,
  next_review  timestamptz,
  created_at   timestamptz default now()
);

-- ══════════════════════════════════════════
--  ROW LEVEL SECURITY — cada usuário vê
--  APENAS os próprios dados
-- ══════════════════════════════════════════

alter table folders enable row level security;
alter table decks   enable row level security;
alter table cards   enable row level security;

-- Pastas
create policy "folders_own" on folders for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Decks
create policy "decks_own" on decks for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Cards
create policy "cards_own" on cards for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- ══════════════════════════════════════════
--  ÍNDICES (performance)
-- ══════════════════════════════════════════
create index if not exists idx_folders_user  on folders(user_id);
create index if not exists idx_decks_folder  on decks(folder_id);
create index if not exists idx_cards_deck    on cards(deck_id);
create index if not exists idx_cards_review  on cards(user_id, next_review);

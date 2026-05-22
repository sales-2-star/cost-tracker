-- ============================================================
-- 大地興 TATI 成本紀錄系統 — Supabase 資料表建立
-- 在 Supabase > SQL Editor 貼上執行一次即可
-- ============================================================

create table if not exists cost_records (
  id           uuid primary key default gen_random_uuid(),
  customer     text,
  equipment    text,
  line         text,
  category     text,
  date         text,
  source       text,
  source_way   text,
  tags         text[],
  note         text,
  items        jsonb,
  created_at   timestamptz default now(),
  updated_at   timestamptz default now()
);

-- 自動更新 updated_at
create or replace function update_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger trg_updated_at
before update on cost_records
for each row execute function update_updated_at();

-- 開放匿名讀寫（內部使用，無需登入）
alter table cost_records enable row level security;

create policy "allow_all" on cost_records
  for all
  using (true)
  with check (true);

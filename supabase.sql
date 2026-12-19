create table records(
  id uuid primary key default gen_random_uuid(),
  coll text not null,
  data jsonb not null default '{}',
  created_at timestamptz default now()
);
alter table records enable row level security;
create policy "equipe connectee" on records for all to authenticated using (true) with check (true);
alter publication supabase_realtime add table records;

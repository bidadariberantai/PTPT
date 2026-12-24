create table public.ptpt (
  id uuid primary key,
  data jsonb not null check (pg_column_size(data) < 100000),
  created_at timestamptz default now()
);
alter table public.ptpt enable row level security;
grant insert on public.ptpt to anon;
create policy "boleh simpan" on public.ptpt for insert to anon with check (true);

-- data hanya bisa dibaca kalau tahu id-nya (dari link)
create function public.get_ptpt(pid uuid) returns jsonb
language sql security definer set search_path = '' as
$$ select data from public.ptpt where id = pid $$;
grant execute on function public.get_ptpt(uuid) to anon;

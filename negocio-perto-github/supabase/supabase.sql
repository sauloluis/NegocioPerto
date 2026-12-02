create table public.shops (id text primary key, menu jsonb not null);
create table public.owners (email text not null, shop_id text not null);
alter table public.shops enable row level security;
alter table public.owners enable row level security;
alter publication supabase_realtime add table public.shops;

create policy "todos leem" on public.shops for select using (true);
create policy "dono grava" on public.shops for insert to authenticated
  with check (exists (select 1 from public.owners o where o.shop_id = id and o.email = auth.jwt()->>'email'));
create policy "dono atualiza" on public.shops for update to authenticated
  using (exists (select 1 from public.owners o where o.shop_id = id and o.email = auth.jwt()->>'email'))
  with check (exists (select 1 from public.owners o where o.shop_id = id and o.email = auth.jwt()->>'email'));

-- Troque pelos e-mails reais dos donos (os mesmos criados em Authentication > Users)
insert into public.owners (email, shop_id) values
 ('dono-padaria-mais-que-pao@email.com','s1'),('dono-comercial-coelho@email.com','s2'),
 ('dono-isabella@email.com','s3'),('dono-maninho@email.com','s4'),
 ('dono-cloves@email.com','s5'),('dono-grillos@email.com','s6');

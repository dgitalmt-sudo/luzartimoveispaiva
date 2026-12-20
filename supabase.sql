-- ============================================================
--  LUZART PAIVA IMOBILIÁRIA — Banco de dados (Supabase)
--  Cole tudo no Supabase > SQL Editor > New query > Run
-- ============================================================

-- 1) Tabela de imóveis -------------------------------------------------
create table if not exists public.imoveis (
  id          text primary key,
  title       text not null,
  city        text,
  district    text,
  address     text,
  type        text,
  purpose     text,
  price       numeric,
  area        numeric,
  bed         int default 0,
  bath        int default 0,
  garage      int default 0,
  suite       int default 0,
  "desc"      text,
  photos      jsonb default '[]'::jsonb,
  created_at  timestamptz default now()
);

-- 2) Segurança (RLS): qualquer visitante LÊ; só logado ESCREVE --------
alter table public.imoveis enable row level security;

drop policy if exists "imoveis_public_read" on public.imoveis;
create policy "imoveis_public_read"
  on public.imoveis for select
  using (true);

drop policy if exists "imoveis_auth_write" on public.imoveis;
create policy "imoveis_auth_write"
  on public.imoveis for all
  to authenticated
  using (true)
  with check (true);

-- 3) Storage: bucket público "imoveis" para as fotos ------------------
insert into storage.buckets (id, name, public)
values ('imoveis', 'imoveis', true)
on conflict (id) do nothing;

drop policy if exists "fotos_public_read" on storage.objects;
create policy "fotos_public_read"
  on storage.objects for select
  using (bucket_id = 'imoveis');

drop policy if exists "fotos_auth_upload" on storage.objects;
create policy "fotos_auth_upload"
  on storage.objects for insert
  to authenticated
  with check (bucket_id = 'imoveis');

drop policy if exists "fotos_auth_update" on storage.objects;
create policy "fotos_auth_update"
  on storage.objects for update
  to authenticated
  using (bucket_id = 'imoveis');

drop policy if exists "fotos_auth_delete" on storage.objects;
create policy "fotos_auth_delete"
  on storage.objects for delete
  to authenticated
  using (bucket_id = 'imoveis');

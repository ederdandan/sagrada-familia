-- Migração 09/12/2026: momentos personalizados (idempotente).
-- Categorias de canto criadas pelo ministério (ex.: Entrada da Bíblia,
-- Entrada da Vela), fora dos 12 momentos fixos da missa.
create table if not exists public.momentos_personalizados (
  id            uuid primary key default gen_random_uuid(),
  slug          text not null unique,
  nome          text not null unique,
  apos_momento  text not null default 'entrada',
  ordem         integer not null default 0,
  criado_em     timestamptz not null default now()
);
alter table public.momentos_personalizados enable row level security;
drop policy if exists "leitura publica" on public.momentos_personalizados;
create policy "leitura publica" on public.momentos_personalizados for select to anon, authenticated using (true);
drop policy if exists "editores escrevem" on public.momentos_personalizados;
create policy "editores escrevem" on public.momentos_personalizados for all to authenticated using (public.e_editor()) with check (public.e_editor());
-- categorias iniciais pedidas pelo ministério
insert into public.momentos_personalizados (slug, nome, apos_momento, ordem) values
  ('entrada-da-biblia', 'Entrada da Bíblia', 'entrada', 0),
  ('entrada-da-vela', 'Entrada da Vela', 'entrada', 1)
on conflict (slug) do nothing;

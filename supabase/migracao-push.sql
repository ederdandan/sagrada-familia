-- Lembretes push das missas (Web Push via Edge Function `lembrete-missa`).
-- Rodar no SQL Editor do Supabase, depois de schema.sql.
-- Também refletido em supabase/schema.sql (idempotente).

-- Inscrições push dos aparelhos (uma linha por aparelho/navegador).
create table if not exists public.push_subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  endpoint text not null unique,
  p256dh text not null,
  auth text not null,
  criado_em timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);
alter table public.push_subscriptions enable row level security;
drop policy if exists "push_subscriptions_insert_proprio" on public.push_subscriptions;
create policy "push_subscriptions_insert_proprio" on public.push_subscriptions
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "push_subscriptions_select_proprio" on public.push_subscriptions;
create policy "push_subscriptions_select_proprio" on public.push_subscriptions
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "push_subscriptions_delete_proprio" on public.push_subscriptions;
create policy "push_subscriptions_delete_proprio" on public.push_subscriptions
  for delete to authenticated using (auth.uid() = user_id);
drop policy if exists "push_subscriptions_update_proprio" on public.push_subscriptions;
create policy "push_subscriptions_update_proprio" on public.push_subscriptions
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Configuração interna do app (ex.: par de chaves VAPID).
-- RLS ligado SEM políticas: só a service_role (Edge Function) lê e escreve.
create table if not exists public.app_config (
  chave text primary key,
  valor text not null,
  atualizado_em timestamptz not null default now()
);
alter table public.app_config enable row level security;

-- Controle de envios (evita mandar o mesmo lembrete duas vezes).
-- RLS ligado SEM políticas: só a service_role (Edge Function) usa.
create table if not exists public.push_envios (
  missa_id uuid not null references public.missas (id) on delete cascade,
  tipo text not null,
  enviado_em timestamptz not null default now(),
  primary key (missa_id, tipo)
);
alter table public.push_envios enable row level security;

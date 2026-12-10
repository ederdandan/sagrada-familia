-- =====================================================================
-- Ministério de Música Sagrada Família — banco no Supabase (plano gratuito)
-- Cole tudo no SQL Editor do Supabase e clique em "Run". Pode rodar de novo
-- sem perder dados (os comandos são idempotentes).
--
-- Regras de acesso (RLS):
--   • Qualquer pessoa (sem login) LÊ missas, repertórios e músicas.
--   • Só perfis 'editor' ou 'admin' CRIAM, EDITAM e EXCLUEM.
--   • Novos logins Google entram como 'pendente'.
--   • A PRIMEIRA pessoa a entrar vira 'admin' automaticamente
--     (entre você mesmo logo após configurar o login Google).
--   • Só 'admin' muda o papel dos outros.
-- =====================================================================

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------- tabelas
create table if not exists public.perfis (
  id          uuid primary key references auth.users (id) on delete cascade,
  email       text,
  nome        text,
  avatar_url  text,
  papel       text not null default 'pendente' check (papel in ('pendente', 'editor', 'admin')),
  criado_em   timestamptz not null default now()
);

create table if not exists public.musicas (
  id             uuid primary key default gen_random_uuid(),
  titulo         text not null check (char_length(titulo) between 1 and 200),
  autor          text,
  tom            text check (tom is null or char_length(tom) <= 8),
  conteudo       text not null default '' check (char_length(conteudo) <= 40000),
  youtube_url    text,
  fonte          text,
  fonte_url      text,
  -- origem da música: 'manual' (digitada na mão), 'pdf' (importada por PDF/OCR),
  -- 'web' (trazida da web). Toda música nova vai para o acervo e pode ser
  -- reutilizada em qualquer missa futura.
  origem         text check (origem is null or origem in ('manual', 'pdf', 'web')),
  criado_por     uuid references auth.users (id) on delete set null default auth.uid(),
  atualizado_em  timestamptz not null default now()
);
-- Campos adicionados em 09/12/2026 (repertório de dezembro): link para ouvir no
-- YouTube e referência de onde a cifra foi conferida. Idempotente.
alter table public.musicas add column if not exists youtube_url text;
alter table public.musicas add column if not exists fonte text;
alter table public.musicas add column if not exists fonte_url text;
alter table public.musicas add column if not exists origem text;

create table if not exists public.missas (
  id             uuid primary key default gen_random_uuid(),
  data           date not null,
  horario        text,
  titulo         text,
  cor            text check (cor is null or cor in ('verde', 'roxo', 'branco', 'vermelho', 'rosa')),
  observacoes    text,
  criado_por     uuid references auth.users (id) on delete set null default auth.uid(),
  atualizado_em  timestamptz not null default now()
);
create index if not exists missas_data_idx on public.missas (data);
create index if not exists missas_data_horario_idx on public.missas (data, horario);
create index if not exists musicas_titulo_idx on public.musicas (titulo);

create table if not exists public.missa_itens (
  id             uuid primary key default gen_random_uuid(),
  missa_id       uuid not null references public.missas (id) on delete cascade,
  momento        text not null, -- validado pelo trigger t_validar_momento (12 fixos + slugs de momentos_personalizados)
  posicao        int not null default 0,
  musica_id      uuid references public.musicas (id) on delete set null,
  tom            text check (tom is null or char_length(tom) <= 8),
  capo           int not null default 0 check (capo between 0 and 12),
  observacao     text,
  oficial        boolean not null default false, -- true = a escolhida do momento; false = opcional
  atualizado_em  timestamptz not null default now()
);
create index if not exists missa_itens_missa_idx on public.missa_itens (missa_id, posicao);
create index if not exists missa_itens_musica_idx on public.missa_itens (musica_id);
create index if not exists missa_itens_momento_idx on public.missa_itens (momento);
-- Para bancos criados antes da coluna existir:
alter table public.missa_itens add column if not exists oficial boolean not null default false;
-- Ordem por missa (10/12/2026): depois de qual momento um canto de momento
-- personalizado aparece naquela missa; NULL = segue o padrão da categoria.
alter table public.missa_itens add column if not exists apos_momento text;

-- Backfill da oficial (só momentos sem nenhuma oficial ainda; seguro
-- rodar de novo): a primeira música de cada momento vira a oficial.
update public.missa_itens i
  set oficial = true
  where i.musica_id is not null
    and i.id in (
      select distinct on (missa_id, momento) id
        from public.missa_itens
        where musica_id is not null
        order by missa_id, momento, posicao
    )
    and not exists (
      select 1 from public.missa_itens x
        where x.missa_id = i.missa_id and x.momento = i.momento and x.oficial
    );

-- ---------------------------------------------------------------- momentos personalizados
-- Categorias de canto criadas pelo ministério (ex.: Entrada da Bíblia,
-- Entrada da Vela), que não estão nos 12 momentos fixos da missa.
-- O slug vira o `momento` em missa_itens; apos_momento diz depois de qual
-- momento fixo ele aparece na lista da missa.
create table if not exists public.momentos_personalizados (
  id            uuid primary key default gen_random_uuid(),
  slug          text not null unique,
  nome          text not null unique,
  apos_momento  text not null default 'entrada',
  ordem         integer not null default 0,
  criado_em     timestamptz not null default now()
);
insert into public.momentos_personalizados (slug, nome, apos_momento, ordem) values
  ('entrada-da-biblia', 'Entrada da Bíblia', 'entrada', 0),
  ('entrada-da-vela', 'Entrada da Vela', 'entrada', 1)
on conflict (slug) do nothing;

-- Validação do momento: 12 fixos OU slug cadastrado em momentos_personalizados.
-- (CHECK não aceita subconsulta, por isso é trigger; ver migracao-momento-livre.sql)
create or replace function public.validar_momento() returns trigger
language plpgsql as $$
begin
  if new.momento in ('ambientacao', 'entrada', 'ato-penitencial', 'gloria', 'salmo',
    'aclamacao', 'oferendas', 'santo', 'cordeiro', 'comunhao', 'pos-comunhao', 'final') then
    return new;
  end if;
  if exists (select 1 from public.momentos_personalizados where slug = new.momento) then
    return new;
  end if;
  raise exception 'Momento desconhecido: %', new.momento;
end $$;
drop trigger if exists t_validar_momento on public.missa_itens;
create trigger t_validar_momento before insert or update on public.missa_itens
  for each row execute function public.validar_momento();

-- ---------------------------------------------------------------- funções de papel
create or replace function public.e_editor() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.perfis where id = auth.uid() and papel in ('editor', 'admin'));
$$;

create or replace function public.e_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.perfis where id = auth.uid() and papel = 'admin');
$$;

-- novo login Google → perfil 'pendente' (o primeiro de todos vira 'admin')
create or replace function public.novo_usuario() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.perfis (id, email, nome, avatar_url, papel)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data ->> 'full_name', new.raw_user_meta_data ->> 'name', split_part(new.email, '@', 1)),
    new.raw_user_meta_data ->> 'avatar_url',
    case when exists (select 1 from public.perfis where papel = 'admin') then 'pendente' else 'admin' end
  )
  on conflict (id) do nothing;
  return new;
end $$;

drop trigger if exists ao_criar_usuario on auth.users;
create trigger ao_criar_usuario after insert on auth.users
  for each row execute function public.novo_usuario();

-- data de atualização automática
create or replace function public.tocar_atualizado() returns trigger language plpgsql as $$
begin new.atualizado_em := now(); return new; end $$;
drop trigger if exists t_musicas_atualizado on public.musicas;
create trigger t_musicas_atualizado before update on public.musicas for each row execute function public.tocar_atualizado();
drop trigger if exists t_missas_atualizado on public.missas;
create trigger t_missas_atualizado before update on public.missas for each row execute function public.tocar_atualizado();
drop trigger if exists t_itens_atualizado on public.missa_itens;
create trigger t_itens_atualizado before update on public.missa_itens for each row execute function public.tocar_atualizado();

-- impede que alguém se promova sozinho ou rebaixe o último admin
create or replace function public.proteger_papel() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then return new; end if; -- SQL Editor / painel do Supabase
  if new.papel is distinct from old.papel then
    if not public.e_admin() then raise exception 'Somente administradores mudam papéis'; end if;
    if old.id = auth.uid() then raise exception 'Você não pode mudar o próprio papel'; end if;
  end if;
  return new;
end $$;
drop trigger if exists t_proteger_papel on public.perfis;
create trigger t_proteger_papel before update on public.perfis for each row execute function public.proteger_papel();

-- ---------------------------------------------------------------- RLS
alter table public.perfis      enable row level security;
alter table public.musicas     enable row level security;
alter table public.missas      enable row level security;
alter table public.missa_itens enable row level security;
alter table public.momentos_personalizados enable row level security;

-- leitura pública
drop policy if exists "leitura publica" on public.musicas;
create policy "leitura publica" on public.musicas for select to anon, authenticated using (true);
drop policy if exists "leitura publica" on public.missas;
create policy "leitura publica" on public.missas for select to anon, authenticated using (true);
drop policy if exists "leitura publica" on public.missa_itens;
create policy "leitura publica" on public.missa_itens for select to anon, authenticated using (true);
drop policy if exists "leitura publica" on public.momentos_personalizados;
create policy "leitura publica" on public.momentos_personalizados for select to anon, authenticated using (true);

-- escrita só para músicos aprovados
drop policy if exists "editores escrevem" on public.musicas;
create policy "editores escrevem" on public.musicas for all to authenticated using (public.e_editor()) with check (public.e_editor());
drop policy if exists "editores escrevem" on public.missas;
create policy "editores escrevem" on public.missas for all to authenticated using (public.e_editor()) with check (public.e_editor());
drop policy if exists "editores escrevem" on public.missa_itens;
create policy "editores escrevem" on public.missa_itens for all to authenticated using (public.e_editor()) with check (public.e_editor());
drop policy if exists "editores escrevem" on public.momentos_personalizados;
create policy "editores escrevem" on public.momentos_personalizados for all to authenticated using (public.e_editor()) with check (public.e_editor());

-- perfis: cada um vê o seu; admin vê e altera todos
drop policy if exists "ver proprio perfil" on public.perfis;
create policy "ver proprio perfil" on public.perfis for select to authenticated using (id = auth.uid() or public.e_admin());
drop policy if exists "admin altera perfis" on public.perfis;
create policy "admin altera perfis" on public.perfis for update to authenticated using (public.e_admin()) with check (public.e_admin());

-- ---------------------------------------------------------------- Realtime
-- Mudanças de tom/repertório aparecem na hora para quem está com a missa aberta.
-- (O Modo Palco usa canais "broadcast", que não precisam de tabela.)
do $$ begin
  alter publication supabase_realtime add table public.missa_itens;
exception when duplicate_object then null; end $$;

-- ---------------------------------------------------------------- histórico de 12 meses (opcional)
-- O app já mostra só os últimos 12 meses. Para também apagar missas antigas do banco,
-- ative a extensão pg_cron (Database > Extensions) e rode:
--
-- select cron.schedule('limpar-missas-antigas', '0 4 1 * *',
--   $$ delete from public.missas where data < current_date - interval '12 months' $$);
--
-- As músicas do acervo nunca são apagadas por essa rotina.

-- ---------------------------------------------------------------- utilitários manuais
-- Tornar alguém administrador manualmente (troque o e-mail):
-- update public.perfis set papel = 'admin' where email = 'seu-email@gmail.com';

-- ---------------------------------------------------------------- lembretes push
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

-- Configuração interna (ex.: par de chaves VAPID). RLS ligado SEM políticas:
-- só a service_role (Edge Function) lê e escreve.
create table if not exists public.app_config (
  chave text primary key,
  valor text not null,
  atualizado_em timestamptz not null default now()
);
alter table public.app_config enable row level security;

-- Controle de envios (evita o mesmo lembrete duas vezes). RLS ligado SEM
-- políticas: só a service_role (Edge Function) usa.
create table if not exists public.push_envios (
  missa_id uuid not null references public.missas (id) on delete cascade,
  tipo text not null,
  enviado_em timestamptz not null default now(),
  primary key (missa_id, tipo)
);
alter table public.push_envios enable row level security;

-- Música oficial explícita por momento (antes, a oficial era sempre a
-- primeira da lista). A partir daqui, uma missa pode ter TODAS as músicas
-- como opcionais: o músico entra no dia e marca com a estrela as que a
-- banda vai tocar. Rodar no SQL Editor ANTES de importar o repertório
-- de 2027 — as importações não informam a coluna e o padrão false
-- (opcional) vale para todas as músicas novas.
-- Também refletido em supabase/schema.sql (idempotente).

alter table public.missa_itens
  add column if not exists oficial boolean not null default false;

-- Backfill: nas missas que já existem, a primeira música de cada momento
-- continua oficial. Só toca em momentos que ainda não têm nenhuma oficial
-- (seguro rodar de novo: nunca desmarca uma oficial escolhida depois).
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

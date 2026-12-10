-- Salmo responsorial 2027-11-28 — 1º Domingo do Advento (roxa) — 1 música
-- Gerado de repertorio-salmos/2027-11/2027-11-28.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=28&mes=11&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
-- Reutiliza a música que já existe no acervo (mesmo salmo e mesmo refrão): 'Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma'
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('66a86028-3a6e-56d6-b36b-3568263bbe8d', '352bf4aa-363d-5062-913c-b9933bf43891', 'salmo', 0, '6c638243-b688-5f01-afa3-23392056ec27', 'Am', 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '352bf4aa-363d-5062-913c-b9933bf43891' and momento = 'salmo'; -- deve dar 1

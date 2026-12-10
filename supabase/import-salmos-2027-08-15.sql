-- Salmo responsorial 2027-08-15 — Assunção de Nossa Senhora (branco) — 1 música
-- Gerado de repertorio-salmos/2027-08/2027-08-15.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=15&mes=8&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f53213ea-875d-5d9d-a5c4-ce2b00bb7870', 'Salmo 44(45) — À vossa direita se encontra a rainha, com veste esplendente de ouro de Ofir.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 44(45),10bc.11.12ab.16 (R. 10b)

[Refrão]
À vossa direita se encontra a rainha, com veste esplendente de ouro de Ofir.

[Estrofe 1]
— As filhas de reis vêm ao vosso encontro, e à vossa direita se encontra a rainha com veste esplendente de ouro de Ofir.

[Refrão]

[Estrofe 2]
— Escutai, minha filha, olhai, ouvi isto: “Esquecei vosso povo e a casa paterna! Que o Rei se encante com vossa beleza! Prestai-lhe homenagem: é vosso Senhor!

[Refrão]

[Estrofe 3]
— Entre cantos de festa e com grande alegria, ingressam, então, no palácio real”', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=15&mes=8&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05326321-d7bb-5fac-8b6b-2b2251c5d36a', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'salmo', 0, 'f53213ea-875d-5d9d-a5c4-ce2b00bb7870', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'e4ace613-6a4b-570c-978b-41de3fe259b4' and momento = 'salmo'; -- deve dar 1

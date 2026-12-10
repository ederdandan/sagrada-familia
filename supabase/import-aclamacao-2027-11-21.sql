-- Aclamação ao Evangelho 2027-11-21 — Nosso Senhor Jesus Cristo, Rei do Universo (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-11/2027-11-21.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/21-11-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5a01bac6-3057-5baf-978c-2506f560cf78', 'Aclamação — É bendito aquele que vem vindo, que vem vindo em nome', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mc 11,9.10

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
É bendito aquele que vem vindo, que vem vindo em nome do Senhor, e o Reino que vem, seja bendito, ao que vem e a seu Reino, o louvor!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/21-11-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('56325b7d-de0a-5588-93f1-04c6b7841400', '7af1508f-ac22-5914-b5be-c72cdf0b8933', 'aclamacao', 0, '5a01bac6-3057-5baf-978c-2506f560cf78', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7af1508f-ac22-5914-b5be-c72cdf0b8933' and momento = 'aclamacao'; -- deve dar 1

-- Aclamação ao Evangelho 2027-03-28 — Domingo da Páscoa na Ressurreição do Senhor (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-03/2027-03-28.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/28-03-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c6b137c4-ab84-59ad-9b43-bf1f81c64d7a', 'Aclamação — O nosso cordeiro pascal, Jesus Cristo, já foi imolado', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: 1Cor 5,7s

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
O nosso cordeiro pascal, Jesus Cristo, já foi imolado. Celebremos, assim, esta festa na sinceridade e verdade', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/28-03-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c3732be9-7316-5e25-a173-fa4dcdcc1b03', 'a62c699f-59e3-55b0-bdf2-74e91a2b3929', 'aclamacao', 0, 'c6b137c4-ab84-59ad-9b43-bf1f81c64d7a', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'a62c699f-59e3-55b0-bdf2-74e91a2b3929' and momento = 'aclamacao'; -- deve dar 1

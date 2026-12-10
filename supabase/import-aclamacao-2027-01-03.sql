-- Aclamação ao Evangelho 2027-01-03 — Epifania do Senhor (Branco) — 1 música
-- Gerado de repertorio-aclamacao/2027-01/2027-01-03.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/03-01-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('86b93a02-5d65-5224-91ca-8347f6cfb21e', 'Aclamação — Vimos sua estrela no Oriente e viemos adorar o Senhor', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: cf. Mt 2,2

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Vimos sua estrela no Oriente e viemos adorar o Senhor.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/03-01-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9b0d164e-2778-5f25-bc95-4d7ff1974e31', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'aclamacao', 0, '86b93a02-5d65-5224-91ca-8347f6cfb21e', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'db0e9c5b-f94b-5147-9be4-7bb672c45900' and momento = 'aclamacao'; -- deve dar 1

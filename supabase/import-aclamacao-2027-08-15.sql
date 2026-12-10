-- Aclamação ao Evangelho 2027-08-15 — Assunção de Nossa Senhora (branco) — 1 música
-- Gerado de repertorio-aclamacao/2027-08/2027-08-15.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/15-08-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('96afe700-4c42-591c-a5b9-93d76308bc38', 'Aclamação — Maria é elevada ao céu, alegram-se os coros dos anjos', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: não informada na fonte

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Maria é elevada ao céu, alegram-se os coros dos anjos.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/15-08-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('afeb4e7b-8d22-5a59-b939-43576e8a280e', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'aclamacao', 0, '96afe700-4c42-591c-a5b9-93d76308bc38', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'e4ace613-6a4b-570c-978b-41de3fe259b4' and momento = 'aclamacao'; -- deve dar 1

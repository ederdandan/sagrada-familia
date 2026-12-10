-- Aclamação ao Evangelho 2027-04-04 — 2º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-04/2027-04-04.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/04-04-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('acc54ffd-58b4-5090-a76a-e21785c1acdb', 'Aclamação — Acreditaste, Tomé, porque me viste. Felizes', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 20,29

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Acreditaste, Tomé, porque me viste. Felizes os que creram sem ter visto!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/04-04-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('864a111d-f509-589a-83ef-81506a5ce707', '14c62bb3-664e-5829-9e90-7e0fe1fc7435', 'aclamacao', 0, 'acc54ffd-58b4-5090-a76a-e21785c1acdb', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '14c62bb3-664e-5829-9e90-7e0fe1fc7435' and momento = 'aclamacao'; -- deve dar 1

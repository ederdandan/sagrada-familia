-- Aclamação ao Evangelho 2027-01-10 — Batismo do Senhor (Branco) — 1 música
-- Gerado de repertorio-aclamacao/2027-01/2027-01-10.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/10-01-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2d9450c5-b992-568f-a76e-b49d802d63e1', 'Aclamação — Abriram-se os céus e fez-se ouvir a voz do Pai: Eis', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mc 9,6

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Abriram-se os céus e fez-se ouvir a voz do Pai: Eis meu filho muito amado; escutai-o, todos vós!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/10-01-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5dbad9b0-baf6-5f98-a5c2-34d4f12d8d61', '15b5b03b-94ff-5534-af6c-0acb62202d4e', 'aclamacao', 0, '2d9450c5-b992-568f-a76e-b49d802d63e1', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '15b5b03b-94ff-5534-af6c-0acb62202d4e' and momento = 'aclamacao'; -- deve dar 1

-- Aclamação ao Evangelho 2027-07-11 — 15º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-07/2027-07-11.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/11-07-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('810f976a-c6a5-5bf3-88b0-575762c3ef8f', 'Aclamação — Que o Pai do Senhor Jesus Cristo nos dê do saber', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Ef 1,17-18

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Que o Pai do Senhor Jesus Cristo nos dê do saber o Espírito; conheçamos, assim, a esperança à qual nos chamou como herança.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/11-07-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('85dce45a-0b68-5f2e-bc80-ee1ecff8771b', 'e17a8c83-a22f-5fa2-801f-df5c305c4fa1', 'aclamacao', 0, '810f976a-c6a5-5bf3-88b0-575762c3ef8f', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'e17a8c83-a22f-5fa2-801f-df5c305c4fa1' and momento = 'aclamacao'; -- deve dar 1

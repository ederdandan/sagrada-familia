-- Aclamação ao Evangelho 2027-09-19 — 25º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-09/2027-09-19.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/19-09-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('48984409-b64c-52d8-bde5-c4c3a3347028', 'Aclamação — Pelo Evangelho o Pai nos chamou, a fim de alcançarmos', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: 2Ts 2,14

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Pelo Evangelho o Pai nos chamou, a fim de alcançarmos a glória de Nosso Senhor Jesus Cristo.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/19-09-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7dd6f15b-0bdd-516d-b302-5c728412ea1b', '7c1197e6-8fe9-5a27-a39f-3ba126c262cf', 'aclamacao', 0, '48984409-b64c-52d8-bde5-c4c3a3347028', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7c1197e6-8fe9-5a27-a39f-3ba126c262cf' and momento = 'aclamacao'; -- deve dar 1

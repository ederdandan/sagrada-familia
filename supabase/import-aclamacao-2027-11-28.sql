-- Aclamação ao Evangelho 2027-11-28 — 1º Domingo do Advento (roxa) — 1 música
-- Gerado de repertorio-aclamacao/2027-11/2027-11-28.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/28-11-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('38906725-7945-57ff-9244-fb82bfd98027', 'Aclamação — Mostrai-nos, ó Senhor, vossa bondade', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Sl 84,8

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Mostrai-nos, ó Senhor, vossa bondade, e a vossa salvação nos concedei!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/28-11-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('97a9ace6-8b4a-51d5-824c-d5170359932d', '352bf4aa-363d-5062-913c-b9933bf43891', 'aclamacao', 0, '38906725-7945-57ff-9244-fb82bfd98027', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '352bf4aa-363d-5062-913c-b9933bf43891' and momento = 'aclamacao'; -- deve dar 1

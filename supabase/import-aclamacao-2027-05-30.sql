-- Aclamação ao Evangelho 2027-05-30 — 9º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-05/2027-05-30.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/30-05-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9a372a37-77c4-5736-9045-3b7bd48662fd', 'Aclamação — Vossa Palavra é a verdade; santificai-nos na verdade', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Cf. Jo 17,17B.a

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Vossa Palavra é a verdade; santificai-nos na verdade.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/30-05-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aba76498-47bf-527d-bf41-adcc9b7c663a', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'aclamacao', 0, '9a372a37-77c4-5736-9045-3b7bd48662fd', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '930b629b-a633-5ba1-9ae8-2d24fc3bb999' and momento = 'aclamacao'; -- deve dar 1

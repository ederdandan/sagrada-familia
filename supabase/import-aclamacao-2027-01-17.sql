-- Aclamação ao Evangelho 2027-01-17 — 2º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-01/2027-01-17.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/17-01-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fcb526c5-e925-5c6a-afca-18838a82a6b9', 'Aclamação — Encontramos o Messias, Jesus Cristo, de graça', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 1,41.17b

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Encontramos o Messias, Jesus Cristo, de graça e verdade ele é pleno; de sua imensa riqueza graças, sem fim, recebemos.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/17-01-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6911331e-d69e-5428-a8d2-153c34699778', 'afaad74c-f837-55b6-b6b8-1338ee063290', 'aclamacao', 0, 'fcb526c5-e925-5c6a-afca-18838a82a6b9', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'afaad74c-f837-55b6-b6b8-1338ee063290' and momento = 'aclamacao'; -- deve dar 1

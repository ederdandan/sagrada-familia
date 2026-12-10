-- Aclamação ao Evangelho 2027-06-13 — 11º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-06/2027-06-13.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/13-06-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('053a3751-b6f3-5953-a988-4a342e5b09e1', 'Aclamação — Semente é de Deus a Palavra, o Cristo é o semeador', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Lc 8,11

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Semente é de Deus a Palavra, o Cristo é o semeador; todo aquele que o encontra, vida eterna encontrou.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/13-06-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1e41a8c7-09df-50d0-8250-2b96fb9c26b1', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'aclamacao', 0, '053a3751-b6f3-5953-a988-4a342e5b09e1', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '37965d2d-75b3-5be2-b0a6-856a1a444bc0' and momento = 'aclamacao'; -- deve dar 1

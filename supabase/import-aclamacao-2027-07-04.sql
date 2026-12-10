-- Aclamação ao Evangelho 2027-07-04 — Santos Pedro e Paulo Apóstolos (vermelha) — 1 música
-- Gerado de repertorio-aclamacao/2027-07/2027-07-04.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/04-07-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f8fe452f-9d74-5324-b603-260c0f1faaae', 'Aclamação — Tu és Pedro e sobre esta pedra eu irei construir', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 16,18

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Tu és Pedro e sobre esta pedra eu irei construir a minha Igreja; e as portas do inferno não irão derrotá-la.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/04-07-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f30dd82f-fb6d-5162-81f1-3bcc05778747', 'c9d05f4a-96c2-502c-87af-8d5d9a3e35dd', 'aclamacao', 0, 'f8fe452f-9d74-5324-b603-260c0f1faaae', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c9d05f4a-96c2-502c-87af-8d5d9a3e35dd' and momento = 'aclamacao'; -- deve dar 1

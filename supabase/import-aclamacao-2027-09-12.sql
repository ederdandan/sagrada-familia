-- Aclamação ao Evangelho 2027-09-12 — 24º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-09/2027-09-12.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/12-09-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bdec6518-ed26-5a34-b176-fac9c6eb8954', 'Aclamação — Eu de nada me glorio, a não ser da cruz de Cristo', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Gl 6,14

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Eu de nada me glorio, a não ser da cruz de Cristo; vejo o mundo em cruz pregado e para o mundo em cruz me avisto.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/12-09-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('428fbd84-c311-56b9-9712-4e3b7904b775', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'aclamacao', 0, 'bdec6518-ed26-5a34-b176-fac9c6eb8954', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d' and momento = 'aclamacao'; -- deve dar 1

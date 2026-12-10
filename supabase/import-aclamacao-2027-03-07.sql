-- Aclamação ao Evangelho 2027-03-07 — 4º Domingo da Quaresma (rosa) — 1 música
-- Gerado de repertorio-aclamacao/2027-03/2027-03-07.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/07-03-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ac189740-300d-5a9b-ba16-d9ca7881d086', 'Aclamação — Tanto Deus amou o mundo, que lhe deu seu Filho único (4º Domingo da Quaresma)', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 3,16

[Refrão]
Louvor e honra a vós, Senhor Jesus.

[Versículo]
Tanto Deus amou o mundo, que lhe deu seu Filho único; todo aquele que crer nele, há de ter a vida eterna.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/07-03-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('61e76d2e-6b07-58fd-9839-545c242d5c23', 'cbb0b853-d6ba-5a13-89c9-b11746279dfb', 'aclamacao', 0, 'ac189740-300d-5a9b-ba16-d9ca7881d086', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'cbb0b853-d6ba-5a13-89c9-b11746279dfb' and momento = 'aclamacao'; -- deve dar 1

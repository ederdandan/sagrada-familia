-- Aclamação ao Evangelho 2027-02-28 — 3º Domingo da Quaresma (roxo) — 1 música
-- Gerado de repertorio-aclamacao/2027-02/2027-02-28.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/28-02-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('aa949ce0-47a2-5b67-aee0-337e84781792', 'Aclamação — Tanto Deus amou o mundo, que lhe deu seu Filho único (3º Domingo da Quaresma)', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 3,16

[Refrão]
Glória e louvor a vós, ó Cristo.

[Versículo]
Tanto Deus amou o mundo, que lhe deu seu Filho único; todo aquele que crer nele há de ter a vida eterna.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/28-02-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('687f679a-263e-54fb-911d-3e1737817568', '4f282944-76fd-5b62-a999-3224005c13bd', 'aclamacao', 0, 'aa949ce0-47a2-5b67-aee0-337e84781792', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '4f282944-76fd-5b62-a999-3224005c13bd' and momento = 'aclamacao'; -- deve dar 1

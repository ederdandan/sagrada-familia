-- Aclamação ao Evangelho 2027-07-25 — 17º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-07/2027-07-25.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/25-07-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('155e832f-c42d-5283-8172-c5d0ab560923', 'Aclamação — Um grande profeta surgiu, surgiu e entre nós', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Lc 7,16

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Um grande profeta surgiu, surgiu e entre nós se mostrou, é Deus que seu povo visita, seu povo, meu Deus visitou.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/25-07-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d4eaa045-6126-5944-b4be-00e6859f5205', '49087ed4-653a-576e-9aef-93bec6bc5f14', 'aclamacao', 0, '155e832f-c42d-5283-8172-c5d0ab560923', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '49087ed4-653a-576e-9aef-93bec6bc5f14' and momento = 'aclamacao'; -- deve dar 1

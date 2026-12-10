-- Aclamação ao Evangelho 2027-06-06 — 10º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-06/2027-06-06.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/06-06-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ae8f11bd-19dd-559c-8c1c-fcee8fa14cae', 'Aclamação — O príncipe deste mundo agora será expulso; e eu', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 12,31b-32

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
O príncipe deste mundo agora será expulso; e eu, da terra levantado, atrairei todos a mim mesmo.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/06-06-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7d80e444-1ded-563d-8f13-6d3e1e065732', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'aclamacao', 0, 'ae8f11bd-19dd-559c-8c1c-fcee8fa14cae', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ddfb7b0e-dad8-538d-88c4-bae1939f1847' and momento = 'aclamacao'; -- deve dar 1

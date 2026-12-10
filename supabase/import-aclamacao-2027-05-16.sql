-- Aclamação ao Evangelho 2027-05-16 — Domingo de Pentecostes (vermelha) — 1 música
-- Gerado de repertorio-aclamacao/2027-05/2027-05-16.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/16-05-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5305d6c6-a074-5bae-84e5-0663ef512c27', 'Aclamação — Vinde, Espírito Divino, e enchei com vossos dons', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: não informada na fonte

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Vinde, Espírito Divino, e enchei com vossos dons os corações dos fiéis, e acendei neles o amor, como um fogo abrasador!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/16-05-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('69583127-b76d-5d09-9152-c58cbd00d3f6', '91e2a58b-fd14-5f74-b967-f42a133b3c70', 'aclamacao', 0, '5305d6c6-a074-5bae-84e5-0663ef512c27', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '91e2a58b-fd14-5f74-b967-f42a133b3c70' and momento = 'aclamacao'; -- deve dar 1

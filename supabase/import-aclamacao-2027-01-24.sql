-- Aclamação ao Evangelho 2027-01-24 — 3º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-01/2027-01-24.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/24-01-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d1e8c286-27c4-59d7-aff3-621dd3176b95', 'Aclamação — O Reino do Céu está perto! Convertei-vos, irmãos, é', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mc 1,15

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
O Reino do Céu está perto! Convertei-vos, irmãos, é preciso! Crede todos no Evangelho!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/24-01-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4a62aa23-4c8a-577b-9871-965f2a0e469d', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'aclamacao', 0, 'd1e8c286-27c4-59d7-aff3-621dd3176b95', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '20a0ca9f-63c3-5e48-8082-8e59c2e14c38' and momento = 'aclamacao'; -- deve dar 1

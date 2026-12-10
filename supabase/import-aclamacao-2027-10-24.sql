-- Aclamação ao Evangelho 2027-10-24 — 30º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-10/2027-10-24.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/24-10-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f34cfa72-f608-5719-9996-9683352a8110', 'Aclamação — Jesus Cristo, Salvador, destruiu o mal e a morte; fez', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Cf. 2Tm 1,10

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Jesus Cristo, Salvador, destruiu o mal e a morte; fez brilhar, pelo Evangelho, a luz e a vida imperecíveis.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/24-10-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0298a2c0-27bf-59e1-bc52-cd450ea544ee', '1d84ec40-2318-51f4-92db-2c6155306c19', 'aclamacao', 0, 'f34cfa72-f608-5719-9996-9683352a8110', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1d84ec40-2318-51f4-92db-2c6155306c19' and momento = 'aclamacao'; -- deve dar 1

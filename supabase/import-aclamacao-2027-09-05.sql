-- Aclamação ao Evangelho 2027-09-05 — 23º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-09/2027-09-05.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/05-09-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('15cc74db-dfae-5e99-b047-db3bb9bb3b9d', 'Aclamação — Jesus Cristo pregava o Evangelho, a Boa-Nova do Reino', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 4,23

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Jesus Cristo pregava o Evangelho, a Boa-Nova do Reino e curava seu povo doente de todos os males, sua gente!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/05-09-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0f7be37a-8a98-5fb3-9faf-220807b0793e', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'aclamacao', 0, '15cc74db-dfae-5e99-b047-db3bb9bb3b9d', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e' and momento = 'aclamacao'; -- deve dar 1

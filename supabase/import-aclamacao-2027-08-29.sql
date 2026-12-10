-- Aclamação ao Evangelho 2027-08-29 — 22º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-08/2027-08-29.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/29-08-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('79fc406b-7435-5f83-9e2d-bdf2e139c93f', 'Aclamação — Deus, nosso Pai, nesse seu imenso amor, foi quem', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Tg 1,18

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Deus, nosso Pai, nesse seu imenso amor, foi quem gerou-nos com a palavra da verdade, nós, as primícias do seu gesto criador.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/29-08-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('543ac213-bc81-5e14-8160-9b36dcf8e46a', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'aclamacao', 0, '79fc406b-7435-5f83-9e2d-bdf2e139c93f', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c' and momento = 'aclamacao'; -- deve dar 1

-- Aclamação ao Evangelho 2027-08-22 — 21º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-08/2027-08-22.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/22-08-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5bf359b4-fff3-5d75-b123-3c5359c9243f', 'Aclamação — Ó Senhor, vossas palavras são espírito e vida', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 6,63c.68c

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Ó Senhor, vossas palavras são espírito e vida; as palavras que dizeis, bem que são de eterna vida.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/22-08-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bd18a3ce-96e2-5267-bc60-a9132cc32a7c', 'ae2809b4-c2b7-5822-b857-3eff61b48e32', 'aclamacao', 0, '5bf359b4-fff3-5d75-b123-3c5359c9243f', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ae2809b4-c2b7-5822-b857-3eff61b48e32' and momento = 'aclamacao'; -- deve dar 1

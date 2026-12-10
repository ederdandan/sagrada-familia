-- Aclamação ao Evangelho 2027-10-10 — 28º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-10/2027-10-10.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/10-10-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8afa4065-245b-58b3-a8ef-093cf689aadb', 'Aclamação — Felizes os pobres em espírito, porque deles é o Reino', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 5,3

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Felizes os pobres em espírito, porque deles é o Reino dos Céus.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/10-10-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('efe8e363-388a-55a0-9194-0610a6bfdd8f', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'aclamacao', 0, '8afa4065-245b-58b3-a8ef-093cf689aadb', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '3f9465d1-a345-53c5-9729-9643d74f68d7' and momento = 'aclamacao'; -- deve dar 1

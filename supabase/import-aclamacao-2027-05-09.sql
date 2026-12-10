-- Aclamação ao Evangelho 2027-05-09 — Ascensão do Senhor (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-05/2027-05-09.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/09-05-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('13568116-98e2-5f29-85ea-4184d0922f11', 'Aclamação — Ide ao mundo, ensinai aos povos todos; convosco', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 28,19a.20b

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Ide ao mundo, ensinai aos povos todos; convosco estarei, todos os dias, até o fim dos tempos, diz Jesus.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/09-05-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9b9e16c-ceee-5fa8-be0a-a250c6f9161c', 'fe1c335f-345a-51c1-8e8c-cee47b9df0ec', 'aclamacao', 0, '13568116-98e2-5f29-85ea-4184d0922f11', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'fe1c335f-345a-51c1-8e8c-cee47b9df0ec' and momento = 'aclamacao'; -- deve dar 1

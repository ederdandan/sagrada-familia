-- Aclamação ao Evangelho 2027-03-14 — 5º Domingo da Quaresma (roxa) — 1 música
-- Gerado de repertorio-aclamacao/2027-03/2027-03-14.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/14-03-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7b4d72ac-3293-5901-8bca-ba73a3ecfe90', 'Aclamação — Se alguém me quer servir, que venha atrás de mim', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 12,26

[Refrão]
Glória a vós, ó Cristo, verbo de Deus.

[Versículo]
Se alguém me quer servir, que venha atrás de mim; e onde eu estiver, ali estará meu servo.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/14-03-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('afce69ba-292b-5fea-acb6-02c50381047c', '6bef3327-3a88-5745-9fa8-4a0d09ade655', 'aclamacao', 0, '7b4d72ac-3293-5901-8bca-ba73a3ecfe90', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6bef3327-3a88-5745-9fa8-4a0d09ade655' and momento = 'aclamacao'; -- deve dar 1

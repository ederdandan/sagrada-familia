-- Aclamação ao Evangelho 2027-02-21 — 2º Domingo da Quaresma (roxo) — 1 música
-- Gerado de repertorio-aclamacao/2027-02/2027-02-21.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/21-02-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fa039b7a-33d3-5d0c-89c9-8a853a10a1e7', 'Aclamação — Numa nuvem resplendente fez-se ouvir a voz do Pai: Eis', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Lc 9,35

[Refrão]
Louvor a vós, ó Cristo, rei da eterna glória.

[Versículo]
Numa nuvem resplendente fez-se ouvir a voz do Pai: Eis meu Filho muito amado, escutai-o, todos vós.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/21-02-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7d96c24f-ac5d-5931-a5f0-80100b195896', 'dd073090-e508-5474-942c-2d1eb21b093c', 'aclamacao', 0, 'fa039b7a-33d3-5d0c-89c9-8a853a10a1e7', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'dd073090-e508-5474-942c-2d1eb21b093c' and momento = 'aclamacao'; -- deve dar 1

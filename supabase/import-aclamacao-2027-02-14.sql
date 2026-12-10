-- Aclamação ao Evangelho 2027-02-14 — 1º Domingo da Quaresma (roxo) — 1 música
-- Gerado de repertorio-aclamacao/2027-02/2027-02-14.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/14-02-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d5800a13-0483-509e-9ea1-dda990779df6', 'Aclamação — O homem não vive somente de pão, mas de toda a palavra', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 4,4b

[Refrão]
Louvor e glória a ti, Senhor, Cristo, palavra de Deus.

[Versículo]
O homem não vive somente de pão, mas de toda a palavra da boca de Deus', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/14-02-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b5d0334-31a1-5bc2-8c7d-a04110a5b909', 'b0cbe52f-d2e5-5827-8298-3fde659f343a', 'aclamacao', 0, 'd5800a13-0483-509e-9ea1-dda990779df6', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'b0cbe52f-d2e5-5827-8298-3fde659f343a' and momento = 'aclamacao'; -- deve dar 1

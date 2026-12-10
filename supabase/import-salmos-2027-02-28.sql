-- Salmo responsorial 2027-02-28 — 3º Domingo da Quaresma (roxo) — 1 música
-- Gerado de repertorio-salmos/2027-02/2027-02-28.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=28&mes=2&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c6c864bf-2479-54b6-809c-39a8fa4326f8', 'Salmo 18 — Senhor, tens palavras de vida eterna.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 18

[Refrão]
Senhor, tens palavras de vida eterna.

[Estrofe 1]
— A lei do Senhor Deus é perfeita, conforto para a alma! O testemunho do Senhor é fiel, sabedoria dos humildes.

[Refrão]

[Estrofe 2]
— Os preceitos do Senhor são precisos, alegria ao coração. O mandamento do Senhor é brilhante, para os olhos é uma luz.

[Refrão]

[Estrofe 3]
— É puro o temor do Senhor, imutável para sempre. Os julgamentos do Senhor são corretos e justos igualmente.

[Refrão]

[Estrofe 4]
— Mais desejáveis do que o ouro são eles, do que o ouro refinado. Suas palavras são mais doces que o mel, que o mel que sai dos favos.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=28&mes=2&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5513d671-add7-59bf-875e-8cf6432aced5', '4f282944-76fd-5b62-a999-3224005c13bd', 'salmo', 0, 'c6c864bf-2479-54b6-809c-39a8fa4326f8', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '4f282944-76fd-5b62-a999-3224005c13bd' and momento = 'salmo'; -- deve dar 1

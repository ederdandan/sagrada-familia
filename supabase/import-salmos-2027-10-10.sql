-- Salmo responsorial 2027-10-10 — 28º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-10/2027-10-10.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=10&mes=10&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7ee97f11-2249-5cbb-b791-a0bd9986ad60', 'Salmo 89 — Saciai-nos, ó Senhor, com vosso amor, e exultaremos de alegria!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 89

[Refrão]
Saciai-nos, ó Senhor, com vosso amor, e exultaremos de alegria!

[Estrofe 1]
— Ensinai-nos a contar os nossos dias, e dai ao nosso coração sabedoria! Senhor, voltai-vos! Até quando tardareis? Tende piedade e compaixão de vossos servos!

[Refrão]

[Estrofe 2]
— Saciai-nos de manhã com vosso amor, e exultaremos de alegria todo o dia! Alegrai-nos pelos dias que sofremos, pelos anos que passamos na desgraça!

[Refrão]

[Estrofe 3]
— Manifestai a vossa obra a vossos servos, e a seus filhos revelai a vossa glória! Que a bondade do Senhor e nosso Deus repouse sobre nós e nos conduza! Tornai fecundo, ó Senhor, nosso trabalho', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=10&mes=10&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('02a07f9d-2488-5a69-a0c3-78ff56ee029d', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'salmo', 0, '7ee97f11-2249-5cbb-b791-a0bd9986ad60', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '3f9465d1-a345-53c5-9729-9643d74f68d7' and momento = 'salmo'; -- deve dar 1

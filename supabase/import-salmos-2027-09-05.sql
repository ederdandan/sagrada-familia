-- Salmo responsorial 2027-09-05 — 23º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-09/2027-09-05.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=5&mes=9&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3d242492-b6d5-5496-9fda-c4ed92d1455a', 'Salmo 145 — Bendize, ó minha alma, ao Senhor. Bendirei ao Senhor toda a vida!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 145

[Refrão]
Bendize, ó minha alma, ao Senhor. Bendirei ao Senhor toda a vida!

[Estrofe 1]
— O Senhor é fiel para sempre, faz justiça aos que são oprimidos; ele dá alimento aos famintos, é o Senhor quem liberta os cativos.

[Refrão]

[Estrofe 2]
— O Senhor abre os olhos aos cegos, o Senhor faz erguer-se o caído; o Senhor ama aquele que é justo. É o Senhor quem protege o estrangeiro.

[Refrão]

[Estrofe 3]
— Ele ampara a viúva e o órfão, mas confunde os caminhos dos maus. O Senhor reinará para sempre! Ó Sião, o teu Deus reinará para sempre e por todos os séculos', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=5&mes=9&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('73b8ebd8-8a7a-5daa-878f-4164b8c6b0b5', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'salmo', 0, '3d242492-b6d5-5496-9fda-c4ed92d1455a', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e' and momento = 'salmo'; -- deve dar 1

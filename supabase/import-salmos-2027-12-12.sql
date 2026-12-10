-- Salmo responsorial 2027-12-12 — 3º Domingo do Advento (rosa) — 1 música
-- Gerado de repertorio-salmos/2027-12/2027-12-12.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=12&mes=12&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c5551518-8c8d-5f20-a375-89d0d1e85490', 'Cântico de Isaías (Is 12) — Exultai cantando alegres, habitantes de Sião, porque é grande em vosso meio o Deus Santo de Israel!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Is 12,2-3.4bcd.5-6 (R. 6)

[Refrão]
Exultai cantando alegres, habitantes de Sião, porque é grande em vosso meio o Deus Santo de Israel!

[Estrofe 1]
— Eis o Deus, meu Salvador, eu confio e nada temo; o Senhor é minha força, meu louvor e salvação. Com alegria bebereis no manancial da salvação, e direis naquele dia: “Dai louvores ao Senhor.

[Refrão]

[Estrofe 2]
— Invocai seu santo nome, anunciai suas maravilhas, entre os povos proclamai que seu nome é o mais sublime.

[Refrão]

[Estrofe 3]
— Louvai cantando ao nosso Deus, que fez prodígios e portentos, publicai em toda a terra suas grandes maravilhas! Exultai cantando alegres, habitantes de Sião, porque é grande em vosso meio o Deus Santo de Israel!”', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=12&mes=12&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('17e60218-24d5-560e-bf3c-f0d51ac2e7df', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'salmo', 0, 'c5551518-8c8d-5f20-a375-89d0d1e85490', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '2bf959bf-ec57-548f-9d63-5d81058b5f41' and momento = 'salmo'; -- deve dar 1

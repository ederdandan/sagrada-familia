-- Salmo responsorial 2027-11-07 — Todos os Santos (branca) — 1 música
-- Gerado de repertorio-salmos/2027-11/2027-11-07.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=7&mes=11&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2a00f6b6-0a14-554b-a04b-32b69dbb9588', 'Salmo 23(24) — É assim a geração dos que procuram o Senhor!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 23(24)

[Refrão]
É assim a geração dos que procuram o Senhor!

[Estrofe 1]
— Ao Senhor pertence a terra e o que ela encerra, o mundo inteiro com os seres que o povoam; porque ele a tornou firme sobre os mares, e sobre as águas a mantém inabalável.

[Refrão]

[Estrofe 2]
— “Quem subirá até o monte do Senhor, quem ficará em sua santa habitação?” “Quem tem mãos puras e inocente coração, quem não dirige sua mente para o crime.

[Refrão]

[Estrofe 3]
— Sobre este desce a bênção do Senhor e a recompensa de seu Deus e Salvador”. “É assim a geração dos que o procuram, e do Deus de Israel buscam a face”.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=7&mes=11&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1b9169f3-e013-5785-a4af-fc77d45625e7', '6594f353-b3eb-53f3-86d7-708bde26e05f', 'salmo', 0, '2a00f6b6-0a14-554b-a04b-32b69dbb9588', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6594f353-b3eb-53f3-86d7-708bde26e05f' and momento = 'salmo'; -- deve dar 1

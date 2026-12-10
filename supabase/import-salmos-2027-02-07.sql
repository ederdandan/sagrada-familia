-- Salmo responsorial 2027-02-07 — 5º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-02/2027-02-07.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=7&mes=2&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('83f19b9a-7eac-5bb4-ad9c-69aea9d2a3f2', 'Salmo 146 — Louvai a Deus, porque ele é bom e conforta os corações.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 146

[Refrão]
Louvai a Deus, porque ele é bom e conforta os corações.

[Estrofe 1]
— Louvai o Senhor Deus, porque ele é bom, cantai ao nosso Deus, porque é suave: ele é digno de louvor, ele o merece! O Senhor reconstruiu Jerusalém, e os dispersos de Israel juntou de novo.

[Refrão]

[Estrofe 2]
— Ele conforta os corações despedaçados, ele enfaixa suas feridas e as cura; fixa o número de todas as estrelas e chama a cada uma por seu nome.

[Refrão]

[Estrofe 3]
— É grande e onipotente o nosso Deus, seu saber não tem medida nem limites. O Senhor Deus é o amparo dos humildes, mas dobra até o chão os que são ímpios', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=7&mes=2&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e9255b98-72a3-556d-9e57-770871725bcd', '63e70e1b-65e5-5d2d-b489-b9b660ee6d1d', 'salmo', 0, '83f19b9a-7eac-5bb4-ad9c-69aea9d2a3f2', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '63e70e1b-65e5-5d2d-b489-b9b660ee6d1d' and momento = 'salmo'; -- deve dar 1

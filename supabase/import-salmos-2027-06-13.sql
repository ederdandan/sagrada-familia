-- Salmo responsorial 2027-06-13 — 11º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-06/2027-06-13.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=13&mes=6&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2bb148aa-28e3-5dcf-a071-f49eed2d7348', 'Salmo 91 — Como é bom agradecermos ao Senhor.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 91

[Refrão]
Como é bom agradecermos ao Senhor.

[Estrofe 1]
— Como é bom agradecermos ao Senhor e cantar salmos de louvor ao Deus Altíssimo! Anunciar pela manhã vossa bondade, e o vosso amor fiel, a noite inteira.

[Refrão]

[Estrofe 2]
— O justo crescerá como a palmeira, florirá igual ao cedro que há no Líbano; na casa do Senhor estão plantados, nos átrios de meu Deus florescerão.

[Refrão]

[Estrofe 3]
— Mesmo no tempo da velhice darão frutos, cheios de seiva e de folhas verdejantes; e dirão: “É justo mesmo o Senhor Deus: meu Rochedo, não existe nele o mal!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=13&mes=6&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f20a0a9f-98c6-5388-8378-3458d41eb80d', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'salmo', 0, '2bb148aa-28e3-5dcf-a071-f49eed2d7348', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '37965d2d-75b3-5be2-b0a6-856a1a444bc0' and momento = 'salmo'; -- deve dar 1

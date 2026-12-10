-- Salmo responsorial 2026-12-20 — 4º Domingo do Advento (roxo) — 1 música
-- Gerado de repertorio-salmos/2026-12/2026-12-20.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=20&mes=12&ano=2026).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b0b9b2f3-647a-55c9-81d9-f7ec62b86e11', 'Salmo 88(89) — Ó Senhor, eu cantarei eternamente o vosso amor!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 88(89)

[Refrão]
Ó Senhor, eu cantarei eternamente o vosso amor!

[Estrofe 1]
– Ó Senhor, eu cantarei eternamente o vosso amor, de geração em geração eu cantarei vossa verdade! Porque dissestes: “O amor é garantido para sempre!” E a vossa lealdade é tão firme como os céus.

[Refrão]

[Estrofe 2]
– “Eu firmei uma aliança com meu servo, meu eleito, e eu fiz um juramento a Davi, meu servidor. Para sempre, no teu trono, firmarei tua linhagem, de geração em geração garantirei o teu reinado!

[Refrão]

[Estrofe 3]
– Ele, então, me invocará: ‘Ó Senhor, vós sois meu Pai, sois meu Deus, sois meu rochedo onde encontro a salvação!’ Guardarei eternamente para ele a minha graça e com ele firmarei minha aliança indissolúvel.”', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=20&mes=12&ano=2026', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7b73f4ac-bb4c-55d4-9445-ccf1d55a1175', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'salmo', 0, 'b0b9b2f3-647a-55c9-81d9-f7ec62b86e11', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '49e7f520-0a99-5b6a-b515-ca85703f6483' and momento = 'salmo'; -- deve dar 1

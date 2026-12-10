-- Salmo responsorial 2027-09-19 — 25º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-09/2027-09-19.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=19&mes=9&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2e11ff33-dce8-5133-98c2-7cd86b432274', 'Salmo 53 — É o Senhor quem sustenta minha vida!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 53

[Refrão]
É o Senhor quem sustenta minha vida!

[Estrofe 1]
— Por vosso nome, salvai-me, Senhor; e dai-me a vossa justiça! Ó meu Deus, atendei minha prece e escutai as palavras que eu digo!

[Refrão]

[Estrofe 2]
— Pois contra mim orgulhosos se insurgem, e violentos perseguem-me a vida: não há lugar para Deus aos seus olhos. Quem me protege e me ampara é meu Deus; é o Senhor quem sustenta minha vida!

[Refrão]

[Estrofe 3]
— Quero ofertar-vos o meu sacrifício, de coração e com muita alegria; quero louvar, ó Senhor, vosso nome, quero cantar vosso nome que é bom', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=19&mes=9&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('206e0ec0-de22-5adc-be8b-98526e16ffa7', '7c1197e6-8fe9-5a27-a39f-3ba126c262cf', 'salmo', 0, '2e11ff33-dce8-5133-98c2-7cd86b432274', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7c1197e6-8fe9-5a27-a39f-3ba126c262cf' and momento = 'salmo'; -- deve dar 1

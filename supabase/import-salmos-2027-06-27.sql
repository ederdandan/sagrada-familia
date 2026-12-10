-- Salmo responsorial 2027-06-27 — 13º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-06/2027-06-27.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=27&mes=6&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('56eae30b-4c08-59d5-bcb8-cf658d0bec38', 'Salmo 29(30) — Eu vos exalto, ó Senhor, pois me livrastes e preservastes minha vida da morte!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 29(30),2.4.5-6.11.12a.13b (R. 2a.4b)

[Refrão]
Eu vos exalto, ó Senhor, pois me livrastes e preservastes minha vida da morte!

[Estrofe 1]
— Eu vos exalto, ó Senhor, pois me livrastes e não deixastes rir de mim meus inimigos! Vós tirastes minha alma dos abismos e me salvastes quando estava já morrendo!

[Refrão]

[Estrofe 2]
— Cantai salmos ao Senhor, povo fiel, dai-lhe graças e invocai seu santo nome! Pois sua ira dura apenas um momento, mas sua bondade permanece a vida inteira; se à tarde vem o pranto visitar-nos, de manhã vem saudar-nos a alegria.

[Refrão]

[Estrofe 3]
— Escutai-me, Senhor Deus, tende piedade! Sede, Senhor, o meu abrigo protetor! Transformastes o meu pranto em uma festa, Senhor meu Deus, eternamente hei de louvar-vos!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=27&mes=6&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('056c6509-8e80-5050-a50d-ce93c2327d59', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'salmo', 0, '56eae30b-4c08-59d5-bcb8-cf658d0bec38', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c52aadad-5ee8-596a-9426-b43e32f820f5' and momento = 'salmo'; -- deve dar 1

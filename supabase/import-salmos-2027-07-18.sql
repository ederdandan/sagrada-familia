-- Salmo responsorial 2027-07-18 — 16º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-07/2027-07-18.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=18&mes=7&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('24c4a00f-c03a-5c57-8ffc-2c43972d9db6', 'Salmo 22 — O Senhor é o pastor que me conduz: felicidade e todo bem hão de seguir-me!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 22

[Refrão]
O Senhor é o pastor que me conduz: felicidade e todo bem hão de seguir-me!

[Estrofe 1]
— O Senhor é o pastor que me conduz; não me falta coisa alguma. Pelos prados e campinas verdejantes ele me leva a descansar. Para as águas repousantes me encaminha, e restaura as minhas forças.

[Refrão]

[Estrofe 2]
— Ele me guia no caminho mais seguro, pela honra do seu nome. Mesmo que eu passe pelo vale tenebroso, nenhum mal eu temerei; estais comigo com bastão e com cajado; eles me dão a segurança!

[Refrão]

[Estrofe 3]
— Preparais à minha frente uma mesa, bem à vista do inimigo, e com óleo vós ungis minha cabeça; o meu cálice transborda.

[Refrão]

[Estrofe 4]
— Felicidade e todo bem hão de seguir-me por toda a minha vida; e na casa do Senhor habitarei pelos tempos infinitos', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=18&mes=7&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5d6119e4-f626-5efa-befd-658291d945f7', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'salmo', 0, '24c4a00f-c03a-5c57-8ffc-2c43972d9db6', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '207555ed-8b2a-5cfd-ab61-629c17fa694c' and momento = 'salmo'; -- deve dar 1

-- Salmo responsorial 2027-04-18 — 4º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-salmos/2027-04/2027-04-18.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=18&mes=4&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dae7025b-25be-566a-b1a7-ab20d8cd4366', 'Salmo 117 — A pedra que os pedreiros rejeitaram, tornou-se agora a pedra angular.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 117

[Refrão]
A pedra que os pedreiros rejeitaram, tornou-se agora a pedra angular.

[Estrofe 1]
— Dai graças ao Senhor, porque ele é bom! “Eterna é a sua misericórdia!” É melhor buscar refúgio no Senhor, do que pôr no ser humano a esperança; é melhor buscar refúgio no Senhor, do que contar com os poderosos deste mundo!

[Refrão]

[Estrofe 2]
— Dou-vos graças, ó Senhor, porque me ouvistes e vos tornastes para mim o Salvador! A pedra que os pedreiros rejeitaram, tornou-se agora a pedra angular. Pelo Senhor é que foi feito tudo isso: que maravilhas ele fez a nossos olhos!

[Refrão]

[Estrofe 3]
— Bendito seja, em nome do Senhor, aquele que em seus átrios vai entrando! Vós sois meu Deus, eu vos bendigo e agradeço! Vós sois meu Deus, eu vos exalto com louvores! Dai graças ao Senhor, porque ele é bom! “Eterna é a sua misericórdia!”', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=18&mes=4&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('66f9a408-ef53-54ef-a9dc-2b9f8cadd5f3', '054f458c-fcc3-53fb-9708-ae8d53a6b7c8', 'salmo', 0, 'dae7025b-25be-566a-b1a7-ab20d8cd4366', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '054f458c-fcc3-53fb-9708-ae8d53a6b7c8' and momento = 'salmo'; -- deve dar 1

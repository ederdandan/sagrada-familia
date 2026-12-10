-- Salmo responsorial 2027-03-28 — Domingo da Páscoa na Ressurreição do Senhor (branca) — 1 música
-- Gerado de repertorio-salmos/2027-03/2027-03-28.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=28&mes=3&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d8715840-99d7-5346-b0fb-6fef10e7e6d3', 'Salmo 117(118) — Este é o dia que o Senhor fez para nós: alegremo-nos e nele exultemos!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 117(118)

[Refrão]
Este é o dia que o Senhor fez para nós: alegremo-nos e nele exultemos!

[Estrofe 1]
— Dai graças ao Senhor, porque ele é bom! “Eterna é a sua misericórdia!” A casa de Israel agora o diga: “Eterna é a sua misericórdia!”

[Refrão]

[Estrofe 2]
— A mão direita do Senhor fez maravilhas, a mão direita do Senhor me levantou. Não morrerei, mas, ao contrário, viverei para cantar as grandes obras do Senhor!

[Refrão]

[Estrofe 3]
— A pedra que os pedreiros rejeitaram tornou-se agora a pedra angular. Pelo Senhor é que foi feito tudo isso: que maravilhas ele fez a nossos olhos!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=28&mes=3&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cc857481-36ab-5ad0-b52d-d34798eb7ff6', 'a62c699f-59e3-55b0-bdf2-74e91a2b3929', 'salmo', 0, 'd8715840-99d7-5346-b0fb-6fef10e7e6d3', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'a62c699f-59e3-55b0-bdf2-74e91a2b3929' and momento = 'salmo'; -- deve dar 1

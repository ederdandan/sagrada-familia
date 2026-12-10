-- Salmo responsorial 2027-04-04 — 2º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-salmos/2027-04/2027-04-04.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=4&mes=4&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c14acab1-63d6-590b-bbb5-ee507428f1f3', 'Salmo 117 — Dai graças ao Senhor, porque ele é bom; “eterna é a sua misericórdia!”', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 117

[Refrão]
Dai graças ao Senhor, porque ele é bom; “eterna é a sua misericórdia!”

[Estrofe 1]
— A casa de Israel agora o diga: “Eterna é a sua misericórdia!” A casa de Aarão agora o diga: “Eterna é a sua misericórdia!” Os que temem o Senhor agora o digam: “Eterna é a sua misericórdia!”

[Refrão]

[Estrofe 2]
— A mão direita do Senhor fez maravilhas, a mão direita do Senhor me levantou, a mão direita do Senhor fez maravilhas! Não morrerei, mas, ao contrário, viverei para cantar as grandes obras do Senhor! O Senhor severamente me provou, mas não me abandonou às mãos da morte.

[Refrão]

[Estrofe 3]
— A pedra que os pedreiros rejeitaram tornou-se agora a pedra angular. Pelo Senhor é que foi feito tudo isso: que maravilhas ele fez a nossos olhos! Este é o dia que o Senhor fez para nós, alegremo-nos e nele exultemos!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=4&mes=4&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4f50f0ce-9a97-5cf9-ab75-43e81d474d3e', '14c62bb3-664e-5829-9e90-7e0fe1fc7435', 'salmo', 0, 'c14acab1-63d6-590b-bbb5-ee507428f1f3', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '14c62bb3-664e-5829-9e90-7e0fe1fc7435' and momento = 'salmo'; -- deve dar 1

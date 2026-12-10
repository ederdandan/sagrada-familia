-- Salmo responsorial 2027-12-19 — 4º Domingo do Advento (roxa) — 1 música
-- Gerado de repertorio-salmos/2027-12/2027-12-19.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=19&mes=12&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ade77dfc-9f27-5229-ae05-c2489d23e014', 'Salmo 79 — Iluminai a vossa face sobre nós, convertei-nos para que sejamos salvos!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 79

[Refrão]
Iluminai a vossa face sobre nós, convertei-nos para que sejamos salvos!

[Estrofe 1]
— Ó Pastor de Israel, prestai ouvidos. Vós que sobre os querubins vos assentais, aparecei cheio de glória e esplendor! Despertai vosso poder, ó nosso Deus e vinde logo nos trazer a salvação!

[Refrão]

[Estrofe 2]
— Voltai-vos para nós, Deus do universo! Olhai dos altos céus e observai. Visitai a vossa vinha e protegei-a! Foi a vossa mão direita que a plantou; protegei-a e ao rebento que firmastes!

[Refrão]

[Estrofe 3]
— Pousai a mão por sobre o vosso Protegido, o filho do homem que escolhestes para vós! E nunca mais vos deixaremos, Senhor Deus! Dai-nos vida e louvaremos vosso nome!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=19&mes=12&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('405d62dc-1367-55cd-a204-b38a069e176d', 'a2ac5068-14ea-5560-b758-9d58eb0504bf', 'salmo', 0, 'ade77dfc-9f27-5229-ae05-c2489d23e014', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'a2ac5068-14ea-5560-b758-9d58eb0504bf' and momento = 'salmo'; -- deve dar 1

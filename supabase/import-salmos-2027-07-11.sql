-- Salmo responsorial 2027-07-11 — 15º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-07/2027-07-11.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=11&mes=7&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('26d21421-9d3f-525f-b3fa-d385b3f791e0', 'Salmo 84 — Mostrai-nos, ó Senhor, vossa bondade, e a vossa salvação nos concedei!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 84

[Refrão]
Mostrai-nos, ó Senhor, vossa bondade, e a vossa salvação nos concedei!

[Estrofe 1]
— Quero ouvir o que o Senhor irá falar: é a paz que ele vai anunciar. Está perto a salvação dos que o temem, e a glória habitará em nossa terra.

[Refrão]

[Estrofe 2]
— A verdade e o amor se encontrarão, a justiça e a paz se abraçarão; da terra brotará a fidelidade, e a justiça olhará dos altos céus.

[Refrão]

[Estrofe 3]
— O Senhor nos dará tudo o que é bom, e a nossa terra nos dará suas colheitas; a justiça andará na sua frente e a salvação há de seguir os passos seus', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=11&mes=7&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('07984c39-37c8-5879-af67-f84a1603779f', 'e17a8c83-a22f-5fa2-801f-df5c305c4fa1', 'salmo', 0, '26d21421-9d3f-525f-b3fa-d385b3f791e0', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'e17a8c83-a22f-5fa2-801f-df5c305c4fa1' and momento = 'salmo'; -- deve dar 1

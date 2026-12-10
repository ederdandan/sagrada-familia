-- Salmo responsorial 2027-04-11 — 3º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-salmos/2027-04/2027-04-11.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=11&mes=4&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3a3cefc6-8d43-50a4-aaec-1df4e2dadb19', 'Salmo 4 — Sobre nós fazei brilhar o esplendor de vossa face!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 4

[Refrão]
Sobre nós fazei brilhar o esplendor de vossa face!

[Estrofe 1]
— Quando eu chamo, respondei-me, ó meu Deus, minha justiça! Vós, que soubestes aliviar-me nos momentos de aflição, atendei-me por piedade e escutai minha oração!

[Refrão]

[Estrofe 2]
— Compreendei que nosso Deus faz maravilhas por seu servo, e que o Senhor me ouvirá quando lhe faço a minha prece!

[Refrão]

[Estrofe 3]
— Muitos há que se perguntam: “Quem nos dá felicidade?” Sobre nós fazei brilhar o esplendor de vossa face!

[Refrão]

[Estrofe 4]
— Eu tranquilo vou deitar-me e na paz logo adormeço, pois só vós, ó Senhor Deus, dais segurança à minha vida!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=11&mes=4&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('23c6243c-b90f-5510-b579-e2a2061d1b3a', 'c8740fc0-825b-5a53-b4db-290ee82f63f5', 'salmo', 0, '3a3cefc6-8d43-50a4-aaec-1df4e2dadb19', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c8740fc0-825b-5a53-b4db-290ee82f63f5' and momento = 'salmo'; -- deve dar 1

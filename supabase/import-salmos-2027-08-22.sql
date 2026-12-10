-- Salmo responsorial 2027-08-22 — 21º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-08/2027-08-22.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=22&mes=8&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cdf86ec7-4618-574f-92dc-52abeb063d52', 'Salmo 33(34) — Provai e vede quão suave é o Senhor! (21º Domingo do Tempo Comum)', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 33(34) (R. 9a)

[Refrão]
Provai e vede quão suave é o Senhor!

[Estrofe 1]
— Bendirei o Senhor Deus em todo o tempo, seu louvor estará sempre em minha boca. Minha alma se gloria no Senhor; que ouçam os humildes e se alegrem!

[Refrão]

[Estrofe 2]
— O Senhor pousa seus olhos sobre os justos, e seu ouvido está atento ao seu chamado; mas ele volta a sua face contra os maus, para da terra apagar sua lembrança.

[Refrão]

[Estrofe 3]
— Clamam os justos, e o Senhor bondoso escuta e de todas as angústias os liberta. Do coração atribulado ele está perto e conforta os de espírito abatido.

[Refrão]

[Estrofe 4]
— Muitos males se abatem sobre os justos, mas o Senhor de todos eles os liberta. Mesmo os seus ossos ele os guarda e os protege, e nenhum deles haverá de se quebrar.

[Refrão]

[Estrofe 5]
— A malícia do iníquo leva à morte, e quem odeia o justo é castigado. Mas o Senhor liberta a vida dos seus servos, e castigado não será quem nele espera.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=22&mes=8&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c0cd9b0f-f010-5aa3-a4eb-065dd94d2b00', 'ae2809b4-c2b7-5822-b857-3eff61b48e32', 'salmo', 0, 'cdf86ec7-4618-574f-92dc-52abeb063d52', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ae2809b4-c2b7-5822-b857-3eff61b48e32' and momento = 'salmo'; -- deve dar 1

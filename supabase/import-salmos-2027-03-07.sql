-- Salmo responsorial 2027-03-07 — 4º Domingo da Quaresma (rosa) — 1 música
-- Gerado de repertorio-salmos/2027-03/2027-03-07.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=7&mes=3&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('92a0134d-7bf3-5b05-8723-9ac0e1cd895e', 'Salmo 136 — Que se prenda a minha língua ao céu da boca, se de ti, Jerusalém, eu me esquecer!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 136

[Refrão]
Que se prenda a minha língua ao céu da boca, se de ti, Jerusalém, eu me esquecer!

[Estrofe 1]
— Junto aos rios da Babilônia nos sentávamos chorando, com saudades de Sião. Nos salgueiros por ali penduramos nossas harpas.

[Refrão]

[Estrofe 2]
— Pois foi lá que os opressores nos pediram nossos cânticos; nossos guardas exigiam alegria na tristeza: “Cantai hoje para nós algum canto de Sião!”

[Refrão]

[Estrofe 3]
— Como havemos de cantar os cantares do Senhor numa terra estrangeira? Se de ti, Jerusalém, algum dia eu me esquecer, que resseque a minha mão!

[Refrão]

[Estrofe 4]
— Que se cole a minha língua e se prenda ao céu da boca, se de ti não me lembrar! Se não for Jerusalém minha grande alegria!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=7&mes=3&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1b4ef9d-74cc-5a01-8250-bf9a7b4e6afc', 'cbb0b853-d6ba-5a13-89c9-b11746279dfb', 'salmo', 0, '92a0134d-7bf3-5b05-8723-9ac0e1cd895e', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'cbb0b853-d6ba-5a13-89c9-b11746279dfb' and momento = 'salmo'; -- deve dar 1

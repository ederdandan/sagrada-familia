-- Semana de exemplo 2026-12-14 — São João da Cruz (branco) — 8 músicas
-- Gerado de repertorio-semana-exemplo/json/2026-12-14.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('946d64c7-3115-57c4-b69f-fed471accaf2', '2026-12-14', '19:00', 'São João da Cruz', 'branco', '1ª Leitura: Nm 24,2-7.15-17 · Salmo: Sl 24(25) — refrão: Fazei-me conhecer a vossa estrada, ó Senhor! · Evangelho: Mt 21,23-27') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'Céus, deixai cair o orvalho', 'Ruzye (Cantando Antífonas)', 'C', 'Tom: C

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!

  F                                G
1. Os céus proclamam a glória do Senhor,
       F                       G
E o firmamento, a obra de suas mãos;

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!

  F                               G
2. O dia ao dia transmite esta mensagem,
F                              G
A noite à noite publica esta notícia.

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!', 'https://www.youtube.com/watch?v=0Ry646bweMQ', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1173-ceus-deixai-cair-o-orvalho-advento', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('79d9473b-ab74-5f4e-8926-cc8c372ee15d', '946d64c7-3115-57c4-b69f-fed471accaf2', 'entrada', 0, '5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'Senhor, Tende Piedade de Nós', 'Irmã Míria T. Kolling', 'C', 'Tom: C
Intro: C  Am  Dm  G7  C

C           Am           Dm
Senhor, que viestes para salvar
       G7            C   G7
Os corações arrependidos:
     C        Am      Dm      G7
Tende piedade de nós!
     C        Am      Dm   G7   C   A7
Tende piedade de nós!

D           Bm             Em
Cristo, que viestes chamar os
       A7           D    A7
Pecadores humilhados:
     D        Bm      Em      A7
Tende piedade de nós!
     D        Bm      Em   A7   D   A7
Tende piedade de nós!

D           Bm               Em
Senhor, que intercedeis por nós
        A7                D    A7
Junto a Deus, Pai que perdoa:
     D        Bm      Em      A7
Tende piedade de nós!
     D        Bm      Em   A7   D
Tende piedade de nós!', 'https://www.youtube.com/watch?v=4U7QM8eclUU', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/senhor-tende-piedade-faixa-12-irma.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f90db041-c6bb-53c4-8b1a-567d50c4db82', '946d64c7-3115-57c4-b69f-fed471accaf2', 'ato-penitencial', 1, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('626f4000-536b-5ad0-8350-ac68b2475656', 'Escuta, Senhor, a Voz do Povo Teu', 'Frei Telles Ramon / Fr. Wanderson Luiz Freitas', 'Em', 'Tom: Em
[Intro] Em  C  G  D/F#  F  Em  Bm  Em

[Refrão]
  Em        C     D7          G       Am       D7        B7   E7
Escuta, Senhor, a voz do povo teu / E dá-nos a tua salvação!
      Am      B7          Em           Am      B7          Em
Que Cristo Jesus nos prometeu! / Que Cristo Jesus nos prometeu!

[Estrofe 1]
D7                  G      D7               G
Como outrora nossos pais / conduziste à boa terra
Am                   Em    B7                    Em
vem, conduz a tua Igreja / que caminha e em ti espera
C                   F#7      B7                Em
Tua esperança nós vivemos, / pois não é uma quimera

[Refrão]

[Estrofe 2]
D7               G      D7              G
Se nos falta tua luz, / na penumbra andaremos
Am                   Em      B7                    Em
Nossas vidas transformadas / por tua Páscoa nós queremos
C                    F#7   B7               Em
e a morte, o mal e a dor / para sempre venceremos

[Refrão]

[Estrofe 3]
D7              G       D7                G
À verdade que liberta / vem conduz, ó Justiceiro
Am            Em     B7            Em
O abismo do pecado / é o nosso cativeiro
C                  F#7     B7             Em
Mas em tua Palavra temos / o refúgio verdadeiro

[Refrão]

[Estrofe 4]
D7                     G      D7                  G
Eis que estamos nesses dias / de provarmos teu perdão
Am                Em      B7                Em
Nossas culpas tu apagas / e nos tiras da prisão
C                 F#7     B7             Em
Teu amor nós cantaremos / em eterna gratidão

[Refrão]

( Am  Em  Bm  Em )', 'https://www.youtube.com/watch?v=aZAxR6y6t20', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/escuta-senhor-a-voz-do-povo-teu/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('da3df566-3254-5ffa-959d-cf7140917069', '946d64c7-3115-57c4-b69f-fed471accaf2', 'oferendas', 2, '626f4000-536b-5ad0-8350-ac68b2475656', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'Santo, Senhor, Deus do Universo', 'José Acácio Santana', 'C', 'Tom: C

C        G7    C             G7            C
Santo, Santo, Santo, Senhor, Deus do universo!
       G                          Am    D
Céus e a terra cantam seu imenso amor.
     C     G   C   F   G  C          F   G   C
Hosana, Hosana, Hosana nas alturas!

C        G7     C             G7       C
E bendito seja Cristo Salvador,
       G                     C   Am   D
que em seu nome veio ser o redentor.
     C     G   C   F   G  C          F   G   C
Hosana, Hosana, Hosana nas alturas!', 'https://www.youtube.com/watch?v=YwYrRI1upoY', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/11/santo-senhor-deus-do-universo-coral.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('34ddd116-da8d-5d60-8ca5-1396923b0493', '946d64c7-3115-57c4-b69f-fed471accaf2', 'santo', 3, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9235f466-66c8-5d61-8dc7-5318913dfbc1', 'Cordeiro de Deus', 'Marcelo Oliveira — letra: Missal Romano', 'G', 'Tom: G
Intro: G  D

G        Bm7                C
Cordeiro de Deus que tirais o pecado do mundo
          Am7       D        G    D
Tende piedade, piedade de nós

G        Bm7                C
Cordeiro de Deus que tirais o pecado do mundo
          Am7       D        G    D
Tende piedade, piedade de nós

G        Bm7               C
Cordeiro de Deus que tirais o pecado do mundo
            Am7      D    G
Dai-nos a paz, a vossa paz', 'https://www.youtube.com/watch?v=_TGGrAo7DPI', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/cordeiro-de-deus/missa/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9f012fb-beea-5b4a-b25c-cfe3c4f9482f', '946d64c7-3115-57c4-b69f-fed471accaf2', 'cordeiro', 4, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'Vinde a Mim', 'Grupo Chamas', 'D', 'Tom: D
[Intro] G  A  D  G  A  D
        G  A  D  D/F#  G  A7(4)

D            Bm
Vinde a mim, vinde a mim
D/F#                 G
Eu estarei sempre convosco
A7(4)            Bm
Não vos abandonarei
D/F#                 G
Eu estarei sempre convosco
A7(4)            D    G  A
Não vos abandonarei

    D
Vós todos que estais cansados
      Em7
Atribulados, sobrecarregados
          C            G
Deixai de lado o vosso fardo
A7(4)        A      D     G  A
Vinde descansar em mim

  D
Tomai sobre vós o meu jugo
       Em7
E aprendei do meu coração
           C         G
Porque sou manso e humilde
A7(4)       A     D   G   A
E descanso vos darei

D
Vinde vós todos a mim
    Em7
E vivei em conversão
    C            G     A7(4)      A   D   G  A
Afastai de vós o medo, eu vos iluminarei', '', 'Cifra Club', 'https://www.cifraclub.com.br/grupo-chamas/vinde-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a83856de-e2c8-511b-94e1-98ba82bfb942', '946d64c7-3115-57c4-b69f-fed471accaf2', 'comunhao', 5, '7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6a74511c-b14f-5283-978e-49f820d68835', 'Te Amarei, Senhor', 'Pe. Zezinho', 'G', 'Tom: G

[Intro] G

   G                  C              G
Me chamaste para caminhar na vida contigo
  G                    Em         A7       D   D7
Decidi para sempre seguir-te, não voltar atrás
   G                     C                   G    Em
Me puseste uma brasa no peito, uma flecha na alma
     Am         D                      G
É difícil agora viver sem lembrar-me de ti

    D                     G       Em
Te amarei Senhor, Te amarei, Senhor
         Am
Eu só encontro a paz e a
     D                G
Alegria bem perto de ti

    G                    C                        G
Eu pensei muitas vezes calar e não dar nem resposta
    G                    Em         A7       D   D7
Eu pensei na fuga esconder-me, ir longe de ti
         G                   C                G   Em
Mas tua força venceu e ao final eu fiquei seduzido
      Am              D                      G
E é difícil agora viver sem saudade de ti

     D                   G      Em
Te amarei Senhor, Te amarei Senhor
         Am
Eu só encontro a paz e a
   D                  G
Alegria bem perto de ti

   G                   C                  G
Ó Jesus não me deixe jamais caminhar solitário
       G                 Em         A7     D   D7
Pois conheces a minha fraqueza e o meu coração
      G                 C               G    Em
Vem ensina-me a viver a vida na tua presença
   Am                   D                  G
No amor dos irmãos, na alegria, na paz, na união

      D                   G      Em
Te amarei Senhor, Te amarei Senhor
           Am
   Eu só encontro a paz e a
   D                  G
Alegria bem perto de ti', 'https://www.youtube.com/watch?v=R5qCVNHXqiQ', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/te-amarei-senhor/?instrument=guitar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('606ef177-48fb-58a0-b2ad-3fe5680c6a18', '946d64c7-3115-57c4-b69f-fed471accaf2', 'pos-comunhao', 6, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7b7a6d4-b664-5351-8e4e-3181f782ec13', 'Ó Mãe do Redentor', 'Pe. José Weber', 'D', 'Tom: D
[Intro] G  Bm  A9  D

D              G         D         Bm
Ó Mãe do Redentor, do céu, ó porta,
Em             Bm        A
Ao povo que caiu, socorre e exorta,
Bm7            D         F#m
Pois busca levantar-se, Virgem pura,
Em             Bm        A
Nascendo o Criador da criatura:
G              A         G         Bm        Em
Tem piedade de nós e ouve, suave,
G              Em        A7        D
O anjo te saudando com seu Ave!', 'https://www.youtube.com/watch?v=sOrGvvEhbeM', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/05-jan-2025-epifania-01847602.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8fbcc8e9-83ed-5c08-90fa-7e58776b53b5', '946d64c7-3115-57c4-b69f-fed471accaf2', 'final', 7, 'f7b7a6d4-b664-5351-8e4e-3181f782ec13', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '946d64c7-3115-57c4-b69f-fed471accaf2'; -- deve dar 8

-- Repertório 2028-02-27 — 8º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/fevereiro/2028-02-27.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('d5f1744a-5dff-5f4e-b6f0-cb27e88023e5', '2028-02-27', '19:00', '8º Domingo do Tempo Comum', 'verde', '1ª Leitura: Eclo 27,5-8 · Salmo: Sl 91(92) — refrão: Como é bom agradecermos ao Senhor. · 2ª Leitura: 1 Cor 15,54-58 · Evangelho: Lc 6,39-45') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c198f8a8-44b1-5b85-8fb2-99c20f367204', 'Tua Palavra', 'Pe. Zezinho, SCJ', 'F', 'Tom: F

   Dm       A   Dm
Eu vim para escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm       A   Dm
Eu gosto de escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm         A      Dm
Eu quero entender melhor
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm          A     Dm
O mundo ainda vai viver
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.', 'https://www.youtube.com/watch?v=orXD8NT0SUE', 'Cifra Club', 'https://www.cifraclub.com.br/liturgia-em-cancao/tua-palavra-senhor-eu-vim-para-escutar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('50c51cad-fde2-54c6-afc9-b6258a83498a', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'entrada', 0, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6af70d53-bb67-5abf-a74b-9e64f7505f53', 'Vida e Bíblia', 'Fr. Luiz Turra', 'F#', 'Tom: F#

[Intro] F#  F#5+  F6  F#5+
        F#  F#5+  F6  F#5+
      F#   F#5+  F6  F#5+
Como fonte ao sedento
         F#    D#m     C#
Junto a nós a Bíblia está
      G#m  E/G#  C#7
Ao alcance no momento
      G#m   C#7(9-)  F E9/F#
Na Palavra, Deus se dá

[Refrão]
          B        C#/B
Quando a vida e a Bíblia
     Bbm7 D#m
Se encontram
   C#    G#m    F# F#7/E
O povo começa andar
    B/D#    C#/F#  F# G°
Em rumos de liberdade
     G#m       C#7      F#
Que fazem a história mudar

     F#     F#5+     F6  F#5+
Como luz em meio às trevas
     F#   D#m     C#
A Palavra vem clarear
       G#m    E/G#  C#7
Nossa mente, nossa vida
      G#m   C#7(9-) F E9/F#
Toda a gente a caminhar

[Refrão]
          B        C#/B
Quando a vida e a Bíblia
     Bbm7 D#m
Se encontram
   C#    G#m    F# F#7/E
O povo começa andar
    B/D#    C#/F#  F# G°
Em rumos de liberdade
     G#m       C#7      F#
Que fazem a história mudar

          F#   F#5+   F6  F#5+
Para os grupos que se unem
       F#   D#m     C#
E com fé querem vencer
       G#m   E/G#  C#7
Deus orienta na Palavra
      G#m  C#7(9-) F  E9/F#
Como devem proceder

[Refrão]
          B        C#/B
Quando a vida e a Bíblia
     Bbm7 D#m
Se encontram
   C#    G#m    F# F#7/E
O povo começa andar
    B/D#    C#/F#  F# G°
Em rumos de liberdade
     G#m       C#7      F#5+ B/F# D/F# F#
Que fazem a história mudar', '', 'Cifra Club', 'https://www.cifraclub.com.br/coro-edipaul/vida-e-biblia/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4bf93e77-d32c-53cc-b1ee-2182cd2717ab', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'entrada', 1, '6af70d53-bb67-5abf-a74b-9e64f7505f53', 'F#', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'Reunidos Aqui', 'Católica Jovem', 'E', 'Tom: E

E
Reunidos aqui
A
Só pra louvar ao Senhor!
B7 E B7
Novamente aqui, em união!
E E7
Algo bom vai acontecer!
A
Algo bom Deus tem para nós!
B7
Reunidos aqui
E A E
Só pra louvar ao Senhor!
B7 E
Reunidos aqui (reunidos aqui)
A
Só pra louvar ao Senhor!
(Só pra louvar ao Senhor)
B7
Novamente aqui (novamente aqui)
E B7
Em união!
E E7
Algo bom vai acontecer!
A
Algo bom Deus tem para nós!
B7
Reunidos aqui (reunidos aqui)
E
Só pra louvar ao Senhor!
A E A E
(Só pra louvar ao Senhor)', 'https://www.youtube.com/watch?v=rjGUnw7Nruk', 'Cifra Club', 'https://www.cifraclub.com.br/catolica-jovem/reunidos-aqui/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0c34d6ae-0966-5244-b09e-6f6a4e48bb79', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'entrada', 2, '5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('14ad6e78-ac38-5df5-890d-a2bd08b76727', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'Glória a Deus nas Alturas', 'Pe. Lindomar Lopes Silva', 'G', 'Tom: G

G             D/F#    Em     Bm C
Glória a Deus nas alturas
                         Bm  C
e paz na terra aos homens por Ele amados
                                       D7
(bis)

Em         Bm
Senhor Deus, Rei dos céus,
          Em             Bm
Deus Pai todo-poderoso:
             Em         Bm
nós Vos louvamos,
             Em         Bm
nós Vos bendizemos,
             Em         Bm
nós Vos adoramos,
             Em         Bm
nós Vos glorificamos,
             Em         Bm
nós Vos damos graças,
             Em         C
por vossa imensa glória.
                    D
Glória a Deus nas alturas
e paz na terra aos homens por Ele amados

Em         Bm
Senhor Jesus Cristo, Filho Unigênito,
Em         Bm
Senhor Deus, Cordeiro de Deus, Filho de Deus Pai:
Em         Bm
Vós que tirais o pecado do mundo,
Em         Bm
tende piedade de nós;
Em         Bm
Vós que tirais o pecado do mundo,
Em         Bm
acolhei a nossa súplica;
Em         Bm
Vós que estais sentado à direita do Pai,
Em         C
tende piedade de nós.
                    D
Glória a Deus nas alturas
e paz na terra aos homens por Ele amados

Em         Bm
Só Vós sois o Santo,
Em         Bm
só Vós, o Senhor,
Em         Bm
só Vós, o Altíssimo, Jesus Cristo,
Em         C
com o Espírito Santo,
                    D
na glória de Deus Pai.

G
Amém.', 'https://www.youtube.com/watch?v=ToKDUSKmwY8', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2026/09/gloria-pe-lindomar-lopes-silva.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7d516c3d-a2f6-574b-b97f-4cf4b8d11917', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'Muitos Grãos de Trigo', 'José Acácio Santana', 'C', 'Tom: C
Intro: C  G  C

[Primeira Parte]
 C       G7       C C7 F     G     C
Muitos grãos de trigo se tornaram pão
 Am           Dm     G          C
Hoje são teu Corpo, ceia e comunhão
 Am              Dm   G7           C
Muitos grãos de trigo se tornaram pão

[Refrão]
 C      C7           F
Toma, Senhor, nossa vida em ação
 G               C         G
Para mudá-la em fruto e missão!
 C       C7          F
Toma, senhor, nossa vida em ação
 G      G7          C
Para mudá-la em missão

[Segunda Parte]
 C      G7       C C7 F     G     C
Muitos cachos de uva se tornaram vinho
 Am           Dm      G          C
Hoje são teu Sangue, força no caminho
 Am              Dm  G7           C
Muitos cachos de uva se tornaram vinho

[Refrão]

[Terceira Parte]
 C      G7     C C7  F      G   C
Muitas são as vidas feitas vocação
 Am        Dm   G          C
Hoje oferecidas em consagração
 Am           Dm    G7         C
Muitas são as vidas feitas vocação

[Refrão]', 'https://www.youtube.com/watch?v=RD6UG3Mlg64', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/muitos-graos-de-trigo/principal.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c154deb5-44de-58e0-80cb-8d3fd608c894', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'oferendas', 5, '3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'As Sementes que Me Deste', 'José Acácio Santana', 'D', 'Tom: D

[Intro] D  Em  A7  D

[Estrofe 1]
     D             Bm              Em   A7      D
As sementes que me deste e que não eram pra guardar
       D             Bm           Em     A7      D D7
Pus no chão da minha vida, quis fazer frutificar

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D
Trago os frutos que colhi e em Tua mesa quero pôr

( D  Em  A7  D )

[Estrofe 2]
      D            Bm          Em     A7     D
Pelos campos deste mundo quero sempre semear
     D             Bm            Em    A7      D D7
Os talentos que me deste para eu mesmo cultivar

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D
Trago os frutos que colhi e em Tua mesa quero pôr

( D  Em  A7  D )

[Estrofe 3]
       D               Bm            Em    A7       D
Quanto mais eu for plantando, mais terei para colher
       D             Bm             Em     A      D D7
Quanto mais eu for colhendo, mais terei a oferecer

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D   D2
Trago os frutos que colhi e em Tua mesa quero pôr', 'https://www.youtube.com/watch?v=9bVZUpdbNr4', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/as-sementes-que-me-deste/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8c689796-923e-53bf-99dc-7bda3ccd27ad', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'oferendas', 6, '58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7582d07-d637-5c9e-9f57-cfbaadc77db1', 'Bendito Sejas, Senhor Deus', 'Maria de Fátima Oliveira / Giovani Rodrigues', 'Em', 'Tom: Em

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Primeira Parte]
   Em                     B7                              Em
Ó Senhor, neste altar colocamos, com ofertas de pão e de vinho
                       Am              F#7      B7       Em
Alegria, esperança e angústia, que são parte do nosso caminho

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Segunda Parte]
   Em                  B7                         Em
Mesmo quando forçado a partir e deixar sua terra natal
                    Am          F#7       B7      Em
Este povo caminha contigo, com vigor combatendo o mal!

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Terceira Parte]
    Em                     B7                                  Em
Se os estranhos nos vêm perguntar: "povo errante, pra onde tu vais?"
                           Am              F#7       B7      Em
Nós dizemos: "com Deus caminhamos, para o amor, a verdade e a paz!"

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Quarta Parte]
    Em                    B7                              Em
És um Deus peregrino na história, Deus fiel, que caminha à frente
                            Am           F#7         B7     Em
Do teu povo, que luta, à procura do seu chão, com coragem valente

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!', 'https://www.youtube.com/watch?v=WJY495OrqPY', 'Cifra Club', 'https://www.cifraclub.com.br/maria-de-fatima-oliveira-e-giovani-rodrigues/bendito-sejas-senhor-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('86126c4c-ac14-50b1-8a88-791a2ddc327b', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'oferendas', 7, 'f7582d07-d637-5c9e-9f57-cfbaadc77db1', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c8ee0b07-f1b5-5fab-a53e-1e67098c6af1', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9e6b09df-fb64-5f04-af69-4a5e176918ea', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'Eu Sou a Videira', 'Marcelo Oliveira', 'D', 'Tom: D

[Intro] D9  F#m  G  A4  A

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 1]
Bm        A
Arrancastes do Egito esta videira,
   G           D
E expulsastes as nações para plantá-la;
Bm        A
Diante dela preparastes o terreno,
   G        A4      A
Lançou raízes e encheu a terra inteira.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 2]
Bm        A
Os montes recobriu com sua sombra,
   G           D
E os cedros do Senhor com os seus ramos;
Bm        A
Até o mar se estenderam seus sarmentos,
   G        A4      A
Até o rio os seus rebentos se espalharam.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 3]
Bm        A
Foi a vossa mão direita que a plantou;
   G           D
Protegei-a e ao rebento que firmastes!
Bm        A
E aqueles que a cortaram e a queimaram,
   G        A4      A
Vão perecer ante o furor de vossa face.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 4]
Bm        A
Pousai a mão por sobre o vosso protegido,
   G           D
O filho do homem que escolhestes para vós!
Bm        A
E nunca mais vos deixaremos, Senhor Deus!
   G        A4      A
Dai-nos vida, e louvaremos vosso nome!

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!', 'https://www.youtube.com/watch?v=9kTyK2YwqiM', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/eu-sou-a-videira-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6cafec2-3a39-57cc-b75b-2ad8bace6c81', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'comunhao', 10, 'fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('93ad5aa9-5678-5efb-b64f-141342b484c0', 'O Pão da Vida, a Comunhão', 'Pe. José Weber', 'D', 'Tom: D

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 1]
           F#           Bm
LÁ NO DESERTO A MULTIDÃO
         B7             Em
COM FOME SEGUE O BOM PASTOR,
         Bm             F#
COM SEDE BUSCA A NOVA PALAVRA:
          G        F#7     Bm  D
JESUS TEM PENA E REPARTE O PÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 2]
             F#           Bm
NA PÁSCOA NOVA DA NOVA LEI,
        B7            Em
QUANDO AMOU-NOS ATÉ O FIM,
         Bm                      F#
PARTIU O PÃO, DISSE: “ISTO É MEU CORPO
          G      F#7    Bm  D
POR VÓS DOADO: TOMAI, COMEI!”

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 3]
            F#             Bm
SE NESTE PÃO, NESTA COMUNHÃO,
           B7                Em
JESUS, POR NÓS, DÁ A PRÓPRIA VIDA,
         Bm              F#
VAMOS TAMBÉM REPARTIR OS DONS,
       G        F#7     Bm
DOAR A VIDA POR NOSSO IRMÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 4]
               F#             Bm
ONDE HOUVER FOME REPARTE O PÃO
       B7                Em
E TUAS TREVAS HÃO DE SER LUZ;
        Bm              F#
ENCONTRARÁS CRISTO NO IRMÃO,
         G        F#7   Bm
SERÁS BENDITO DO ETERNO PAI.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 5]
            F#                Bm
NÃO É FELIZ QUEM NÃO SABE DAR.
          B7                  Em
QUEM NÃO APRENDE A LIÇÃO DO ALTAR
           Bm          F#
DE ABRIR A MÃO E O CORAÇÃO,
       G        F#7     Bm  D
PARA DOAR-SE NO PRÓPRIO ALTAR.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 6]
            F#                 Bm
ABRI, SENHOR, ESTAS MINHAS MÃOS,
          B7               Em
QUE, PARA TUDO GUARDAR, SE FECHAR!
          Bm            F#
ABRI MINH''ALMA, MEU CORAÇÃO,
       G        F#7    Bm   D
PARA DOAR-ME NO ETERNO DOM!

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO', 'https://www.youtube.com/watch?v=sq91NWbCivU', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/509-o-pao-da-vida-a-comunhao-18-domingo-ano-a-e-b-corpus-christi', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f023dad3-9ee6-5713-901e-6200ed666291', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'comunhao', 11, '93ad5aa9-5678-5efb-b64f-141342b484c0', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d8fbff59-ca44-597d-a772-834157d75969', 'Vós Sois o Caminho, a Verdade e a Vida', 'Pe. Arcanjo Vigne', 'C', 'Tom: C

[Intro] Am  Em  F  C
        Dm  C/G  G7  C4  C

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Primeira Parte]
     Am         Em
Nós somos caminheiros
     F               C
Que marcham para os céus
   F         C         Dm           G
Jesus é o caminho que nos conduz a Deus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Segunda Parte]
    Am          Em
Da noite da mentira
      F            C
Das trevas para a luz
     F          C        Dm          G
Busquemos a verdade, verdade é só Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Terceira Parte]
   Am        Em
Pecar é não ter vida
   F             C
Pecar é não ter luz
     F            C
Tem vida só quem segue
    Dm          G
Os passos de Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Quarta Parte]
   Am             Em
Jesus, verdade e vida
    F           C
Caminho que conduz
   F            C
As Igreja peregrina
     Dm            G
Que marcha para a luz

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Final] F  G7  C', 'https://www.youtube.com/watch?v=qxXb6sMiF3Q', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vos-sois-caminho/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e74f4769-c463-59e8-bb23-58a07251c69d', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'comunhao', 12, 'd8fbff59-ca44-597d-a772-834157d75969', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7a8a698d-7f26-55af-b69f-1aa0da7756bd', 'Bom É Louvar o Senhor', 'Pe. Ney Brasil', 'C', 'Tom: C

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 1]
  Am                   Em             F                     C
1. Como tuas obras me alegram, Senhor, os teus prodígios suscitam louvor
 F       G          C        Am          Dm         D          G
Tua presença eu contemplo no céu, olho a terra: também nela estás

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 2]
  Am                 Em           F                  C
2. Tu engrandeces o homem mortal: da natureza ele é rei e senhor
F            G          C          Am         Dm             D
De honra o coroaste, de glória e poder, pouco menos que aos anjos do
G
Céu

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 3]
  Am                    Em           F                C
3. Narram os céus o que fez tua mão, todo universo teu nome bendiz
F      G        C        Am           Dm         D      G
A criação é um canto de amor, e esse canto é também meu louvor

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder', 'https://www.youtube.com/watch?v=l0ZbWYQQvFA', 'Cifra Club', 'https://www.cifraclub.com.br/pe-ney-brasil/bom--louvar-o-senhor-nosso-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('21764366-ad0f-59a6-9251-75f6693a69d7', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'pos-comunhao', 13, '7a8a698d-7f26-55af-b69f-1aa0da7756bd', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7065b260-2d19-53da-a3f5-cfad05450dc2', 'Te louvo, meu Senhor', 'J. Thomaz Filho e Fr. Fabreti', 'F', 'Tom: F

F                      Am               Bb                    C
1. Te louvo, meu Senhor, pois olhastes para mim
F                    Am                G7                       C
Caídos e humilhados têm sempre o teu favor
A                         Dm            Gm                   C
Se eu não tinha nada, bastou-me dizer sim
Am               Dm                Bb                         C
És meu socorro, meu Deus, meu Salvador

F                   F7           Bb     Bbm                    F                     G7                  C
Teu amor sempre faz maravilhas, a quem se faz menor, estende tua mão
F                     F7           Bb   Bbm                F                               G C F
És a luz dos teus filhos e filhas, vigor de quem não fecha o coração

F                        Am             Bb                    C
2. Te louvo, meu Senhor, o teu nome é sem igual
F                          Am            G7                      C
Fizeste grandes coisas em mim que nada sou
A                      Dm            Gm                  C
O teu nome é santo, supera todo o mal
Am                            Dm            Bb                       C
E onde houver bondade, tua mão já transbordou

[Refrão: Teu amor sempre faz maravilhas...]

F                       Am                Bb                   C
3. Te louvo, meu Senhor, pois assim é teu poder
F                        Am         G7                       C
Dispersa os prepotentes, acolhe quem sofreu
A                   Dm               Gm                        C
Fere os poderosos, mas nutre e faz crescer
Am                    Dm          Bb               C
Quem se reconhece pequeno filho teu

[Refrão: Teu amor sempre faz maravilhas...]

F                     Am                  Bb              C
4. Te louvo, meu Senhor, que promessa é pra cumprir
F                  Am         G7                       C
Famintos conheceram a graça dos teus bens
A              Dm               Gm                 C
Ricos lá se foram sem nada conseguir
Am               Dm            Bb                C
Com misericórdia teu povo tu manténs

[Refrão: Teu amor sempre faz maravilhas...]', 'https://www.youtube.com/watch?v=czONWGi1LSw', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/te-louvo-meu-senhor.html/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aeb6aa95-cf93-5c61-921c-b9d4145893c9', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'pos-comunhao', 14, '7065b260-2d19-53da-a3f5-cfad05450dc2', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('831fb9f0-8307-587f-b0c2-b6c54f487398', 'Graças, Pai', 'Pe. Fábio de Melo', 'E', 'Tom: E

E                         B/Eb              Bm/D
Graças Pai, hoje venho te dar e prostra-me aos Teus pés
               C#          B/Eb    C#/F F#m9
Somente para agradecer-te, somente para dar-te graças,
                   E                     B/Eb B9
pois não encontro outras palavras em meu ser.

E                           B/Eb                    Bm/D
Graças Pai, sei que te fiz chorar por ser um mal-agradecido
                    C#       B/Eb C#/F     F#m9
Por não haver te obedecido, mesmo assim me tens amado
             F#m/E                        Bm/D              B9   Esus4
Não me tens abandonado, permaneces ao meu lado, venho agradecer.

 A9                    C#4/7       C#/F
Graças Pai por amar-me numa cruz,
         F#m    F#m/E                Bm7 D D/E
com amor incomparável em teu filho Jesus.
  A9                    C#4/7          C#/F          F#m   F#m/E
Graças Pai por teu amor e tua bondade, tua força e amizade
                Bm7          D7+      D/E A/B A/C# B/Eb E
Por ser um Pai leal, sempre leal.

E                             B/Eb
Graças Pai pelos pequenos e belos detalhes
               Bm/D                          C#
Por cada coisa que me deste, por cada coisa que me negaste
B/Eb     C#/F   F#m9                        F#m/E
Mais que isso, graças Pai, por ti mesmo e pelo que és
                Bm/D     B9          Esus4
Por ti mesmo e como és, venho agradecer!

A9                    C#4/7       C#/F
Graças Pai por amar-me numa cruz,
         F#m    F#m/E                Bm7 D D/E
com amor incomparável em teu filho Jesus.
  A9                    C#4/7          C#/F          F#m   F#m/E
Graças Pai por teu amor e tua bondade, tua força e amizade
                Bm7          D7+      D/E A/B A/C# B/Eb E
Por ser um Pai leal, sempre leal.

A9                       C#4/7    C#/F
Graças Pai pelas dores e alegrias
                   F#m9       F#m/E           Bm7          D7+ D/E
Por estar sempre ao meu lado, por teu grande amor, Meu Senhor.

A9     C#4/7 F#m9 F#m/E   Bm7  D7+ D/E
Graças Pai...Graças Pai...
A9 A/G   D/F# E   A9 A/G   D/F# E
Graças...Graças...Graças...Graças', 'https://www.youtube.com/watch?v=iTivp_CiiY8', 'Palco Católico', 'https://www.palcocatolico.com.br/letra/pe-fabio-de-melo-gracas-pai.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9dd7e52-f4db-51b0-814a-5cdfbe1eb8cb', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'pos-comunhao', 15, '831fb9f0-8307-587f-b0c2-b6c54f487398', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'Um Novo Caminho', 'Adair Bertoni', 'A', 'Tom: A

E              A         E         A
Hoje o mundo oferece caminhos demais
E              A         C#m
Você chora, você ri.
C              D         E         A         E
Nem sempre é feliz, é feliz
E              A         E         A
O mundo não te satisfaz
E              A         C#m       C         D         E         A         E
Pois sua alma é grande demais. Só Deus pode enchê-la. Pode enchê-la.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalah tirurirurirurirurah

[Estrofe 2]
E              A         E         A
Pois Ele quer transformar sua vida
E              A         C#m       C         D         E         A         E
Alegria e paz encontrarás, quando nele se apoiar. Se apoiar.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah', 'https://www.youtube.com/watch?v=cCAByGND4Pg', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1593-um-novo-caminho', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a6eca793-b881-5396-9ed8-219b6eb06810', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'final', 16, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('72946055-a0b5-53da-accc-580e987746c6', 'É Missão de Todos Nós', 'Zé Vicente', 'E', 'Tom: E

E                      A  B7            E
O Deus que me criou, me quis, me consagrou para anunciar o seu amor!
E                      A  B7            E
O Deus que me criou, me quis, me consagrou para anunciar o seu amor!

[Estrofe 1]
 B7               E
Eu sou como a chuva em terra seca
 B7               E   E7
Eu sou como a chuva em terra seca
     A         E    B7               E E7
Pra saciar, fazer brotar eu vivo pra amar e pra servir!
     A         E    B7               E E7
Pra saciar, fazer brotar eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 2]
 B7                  E
Eu sou como a flor por sobre o muro
 B7                  E   E7
Eu sou como a flor por sobre o muro
     A         E    B7              E   E7
Eu tenho mel, sabor do céu, eu vivo pra amar e pra servir!
     A         E    B7              E
Eu tenho mel, sabor do céu, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 3]
 B7                 E
Eu sou como estrela em noite escura
 B7                 E  E7
Eu sou como estrela em noite escura
     A        E     B7               E E7
Eu levo a luz, sigo a Jesus, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 4]
 B7            E
Eu sou como abelha na colméia
 B7            E   E7
Eu sou como abelha na colméia
    A          E     B7              E   E7
Eu vou voar, vou trabalhar, eu vivo pra amar e pra servir!
    A          E     B7              E
Eu vou voar, vou trabalhar, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 5]
  B7              E
Eu sou, sou profeta da verdade
  B7              E    E7
Eu sou, sou profeta da verdade
       A         E      B7              E   E7
Canto a justiça e a liberdade, eu vivo pra amar e pra servir!
      A         E      B7               E
Canto a justiça e a liberdade, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!', 'https://www.youtube.com/watch?v=NUDdJH03-CY', 'Cifra Club', 'https://www.cifraclub.com.br/ze-vicente/e-missao-de-todos-nos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2ad93fa2-4d0b-531b-b025-aaa6ef84dda2', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'final', 17, '72946055-a0b5-53da-accc-580e987746c6', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('74a750bf-e7fd-521e-b997-617227224169', 'Maria Imaculada', 'Lindemberg Alves', 'Am', 'Tom: Am

Intro: Am  Am/G  F  E
       Am  Am/G  F  E

Am                Dm
Maria Imaculada Senhora da Conceição
      Dm      Am
Tu és agraciada porque
        E            Am   A7
Trouxeste a salvação
      Dm      Am
Tu és agraciada porque
        E            Am
Trouxeste a salvação

Dm             Am         E
Ó Maria tu recebeste a visita de
              Am A7  Dm
Um anjo do céu, Imaculada
            Am           E7
Foste escolhida pra Mãe do
              Am A7
Filho de Deus
     Dm            Am
Imaculada foste escolhida pra
     E7               Am
Mãe do filho de Deus', 'https://www.youtube.com/watch?v=BXOMIy4QiBw', 'E-Chords', 'https://www.e-chords.com/keyboards/lindemberg-alves/imaculada-conceicao', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('82b728ad-a420-57c7-a4e1-36a811858b09', 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5', 'final', 18, '74a750bf-e7fd-521e-b997-617227224169', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd5f1744a-5dff-5f4e-b6f0-cb27e88023e5'; -- deve dar 19

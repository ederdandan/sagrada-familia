-- Repertório 2029-09-23 — 25º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/setembro/2029-09-23.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('5b2a4234-4b2e-57f2-a65e-3bf683506e07', '2029-09-23', '19:00', '25º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 55,6-9 · Salmo: Sl 144(145) — refrão: O Senhor está perto da pessoa que o invoca! · 2ª Leitura: Fl 1,20-24.27 · Evangelho: Mt 20,1-16') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bf673894-80d4-5e25-9363-19ec5b35b634', 'Servir É Reinar', 'Gen Verde', 'Dm', 'Tom: Dm

[Intro] Dm  Bb  F  C

[Primeira Parte]
  Dm           Bb  F           C
Sabemos que Tu és Mestre e Senhor
   Dm             Bb
Baixado à terra estás
      F              C
Nos mostras que o amor
     Dm             Bb
É vestir-se com avental
   F        C
Saber ajoelhar-se
   Dm            Bb  C     Dm  C
Ensina-nos que amar é servir

[Refrão]
  F            C
Faz que aprendamos
   Gm      Dm
Senhor, de Ti
        Bb          Gm7     A4  A
Que o maior é o que sabe servir
         Dm         Bb    F       C
Que se abaixa e que sabe se inclinar
        Bb         C       Dm  Bb  F  C
Porque grande é somente o amor

[Segunda Parte]
     Dm       Bb
Nós vemos-Te agora
   F           C
Mestre e Senhor
      Dm           Bb
Que lava-nos os pés
     F              C
Que somos Tuas criaturas
     Dm           Bb
E vestido com avental
             F      C
Que é o Teu manto real
  Dm           Bb  C     Dm  C
Ensinas que servir é reinar

[Refrão]
  F            C
Faz que aprendamos
   Gm      Dm
Senhor, de Ti
        Bb          Gm7     A4  A
Que o maior é o que sabe servir
         Dm         Bb    F       C
Que se abaixa e que sabe se inclinar
        Bb         C       Dm  Bb  F  C
Porque grande é somente o amor', 'https://www.youtube.com/watch?v=NVcF9BR2WbY', 'Cifra Club', 'https://www.cifraclub.com.br/gen-verde/servir-e-reinar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0730c471-8e46-5da9-8ab3-b0aaf9f5aa8e', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'entrada', 0, 'bf673894-80d4-5e25-9363-19ec5b35b634', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'A Barca (Pescador de Homens)', 'Cesáreo Gabarain', 'C', 'Tom: C

 C   F/G         G/B     Am   Gm6      Bb/C   F7M    Dm7
 Tu,      te abeiraste da praia,      não buscaste   nem sábios
 G  F/G
nem ricos
 G/B  C    F/G   G/B  Am
Somente queres que eu te siga
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G       G/B     Am Gm6   Bb/C   F7M      Dm7         G
Tu,      sabes bem que em meu barco,       eu não tenho espadas nem
F/G
ouro
 G/B  C   F/G  G/B  Am
Somente redes e o meu trabalho
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G       G/B     Am     Gm6    Bb/C  F7M     Dm7         G
Tu,      minhas mãos solicitas, meu cansaço que a outros descanse, amor
  F/G
 que
G/B   C    F/G  G/B   Am
Almejas, seguir  te amando
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G      G/B     Am   Gm6    Bb/C   F7M    Dm7         G  F/G
Tu,      pescador de outros lagos, Ância eterna de almas que esperam
    G/B   C   F/G G/B   Am
Bondoso amigo que assim  me chamas
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar', 'https://www.youtube.com/watch?v=ez7-GTH8Ajk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/a-barca/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15a7f380-3cab-5144-8519-239bc5a65af4', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'entrada', 1, '574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('80df4431-8ec6-5594-b938-e14cccddad64', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'entrada', 2, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d598bb06-9fb4-5f7e-959a-cd06908017db', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3fefcaa4-0bda-5ab9-8479-b78d1a24e954', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e0461062-8c1d-5b64-a344-d764355a4744', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'oferendas', 5, '3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('37b4b9a8-dc4c-5a4a-825a-c37478b9408b', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'oferendas', 6, '58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dbb465b2-19c0-5888-8491-5b6a064a84d1', 'Nossa Oferta', 'Comunidade Católica Shalom', 'A', 'Tom: A

[Intro] A  E/G#  D  D7M(9)
        F#m  E  D  D7M(9)

   A             A7M(9)
É teu tudo o que somos
         D        D7M(9)
Todo o nosso coração
      A/C#                          D  D7M(9)
Nossa vida, pão e vinho neste altar
   A            A(9)
O trigo que trazemos
      D                 D/C#
Do labor de nossas mãos
       F#m             E    E/C#      D
Nossa oferta em novo pão transformará
A/C#        Bm7  F#m                  E
Se transformará      em Teu Corpo e Sangue
   A/C#           D         F#m  E
Para ti o nosso pobre coração
     A/C#        D              F#4  F#
Livremente ofertamos em Tuas mãos
       D         Bm7             C#m  F#m
Nossa vida entregamos, neste altar
         D        A/C#  Dm6
Hoje e sempre um novo sim
( A  D  D7M(9) )

     A            A7M(9)
Da videira vem o fruto
        D          D7M(9)
Por bondade tu nos dás
     F#m            E                D
Odres novos, vinho novo transformará
A/C#        Bm7  F#m                  E
Se transformará      em Teu Corpo e Sangue
Bm     C#m  F#m            E   F#m  E/G#
Purificará      a nossa oferta
A/C#          D          F#m  E
Para ti o nosso pobre coração
     A/C#        D              F#4  F#
Livremente ofertamos em Tuas mãos
       D         Bm7             C#m  F#m
Nossa vida entregamos, neste altar
         D        A/C#    E  E/G#
Hoje e sempre um novo sim
   A/C#           D         F#m  E
Para ti o nosso pobre coração
     A/C#        D              F#4  F#
Livremente ofertamos em Tuas mãos
       D         Bm7             C#m  F#m
Nossa vida entregamos, neste altar
         D        A/C#  Dm6
Hoje e sempre um novo sim

[Final] A  D', 'https://www.youtube.com/watch?v=vXYw7juDkb4', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/nossa-oferta/principal.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3413cccd-c8bb-5565-810f-2eb5c8b3fbf9', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'oferendas', 7, 'dbb465b2-19c0-5888-8491-5b6a064a84d1', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('35f15e05-f6a8-5cbe-ba4c-116ad4ba69ff', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f593692f-f7a0-51cd-9f28-2d0567d7b399', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('18c6ba47-09c9-5dbe-abbc-d66f9cf22650', 'Vinde a Mim Todos Vós', 'Marcus Vinícius Lima', 'E', 'Tom: E

[Estrofe 1]
E             C#m
1. Eu te louvo, ó Pai, Senhor do Céu, da terra
A        E/G#     F#m     B
Porque escondeste os mistérios do teu Reino
C#m       G#m      A       E/G#
Aos sábios e entendidos, mas não aos pequeninos,
F#m       C#m      E/B     B     A     E
Pois assim foi do teu agrado, ó Pai.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!

[Estrofe 2]
E             C#m
2. Não devemos semear em terreno pedregoso
A        E/G#     F#m     B
Nem em meio a espinhos, mas em terra boa.
C#m       G#m      A       E/G#
Quem ouve a palavra e a compreende,
F#m       C#m      E/B     B     A     E
Este sim fruto irá produzir.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!

[Estrofe 3]
E             C#m
3. Como uma semente de mostarda
A        E/G#     F#m     B
Como fermento, assim é o teu Reino
C#m       G#m      A       E/G#
Que cresce e fermenta, gera nova vida.
F#m       C#m      E/B     B     A     E
Que ao seu Reino nós queiramos pertencer.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!

[Estrofe 4]
E             C#m
4. O Reino dos Céus é como um tesouro
A        E/G#     F#m     B
Que um homem encontra no campo escondido.
C#m       G#m      A       E/G#
Cheio de alegria, vai e vende tudo.
F#m       C#m      E/B     B     A     E
Compra aquele campo e encontra o seu tesouro.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!', 'https://www.youtube.com/watch?v=E1vX-9RV2sU', 'Som e Liturgia', 'https://www.someliturgia.com.br/marcus-lima/vinde-a-mim-todos-vos/1046/cifra', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9521a4d3-fa89-5ec6-b427-c601293ba13a', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'comunhao', 10, '18c6ba47-09c9-5dbe-abbc-d66f9cf22650', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9998937d-2fac-5192-ad8f-81c85a569aa5', 'Eu Vim Para Que Todos Tenham Vida', 'Pe. José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9
        F#m7(5-)  B7  Em

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Primeira Parte]
        Em        C
Reconstrói a tua vida
         Am7            F#m7(5-)
Em comunhão com teu Senhor
        B7
Reconstrói a tua vida
         Em
Em comunhão com teu irmão
        E7         Am7
Onde está o teu irmão
      D7           G
Eu estou presente nele

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Segunda Parte]
       Em            C
Eu passei fazendo o bem
      Am7          F#m7(5-)
Eu curei todos os males
     B7
Hoje és minha presença
         Em
Junto a todo sofredor
      E7            Am7
Onde sofre o teu irmão
      D7           G
Eu estou sofrendo nele

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Terceira Parte]
       Em          C
Entreguei a minha vida
       Am7         F#m7(5-)
Pela salvação de todos
        B7
Reconstrói, protege a vida
        Em
De indefesos e inocentes
      E7            Am7
Onde morre o teu irmão
      D7           G
Eu estou morrendo nele

[Refrão Final]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em   B7  Em
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=Cku2pdusoSE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-vim-para-que-todos-tenham-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ef584dd5-f414-5726-8906-6406540f4432', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'comunhao', 11, '9998937d-2fac-5192-ad8f-81c85a569aa5', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'Pão da Vida', 'Eliana Ribeiro', 'D', 'Tom: D

[Intro] D  G/D  Gm/D

D       A/D     G/D
Na comunhão, Jesus
         D
Se dá no pão
      G/D     D/F#         C/G  G/A  A/C#
O cordeiro imolado e refeição
D         A/D
Nosso alimento
    G/D        D
De amor e salvação
    G/D          D/F#         C/G  G/A  A/C#
Em torno deste altar somos irmãos

         D            G/D      A/D   D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C# D            G/D      A/D   D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A    A7  D
Dom de Deus, nosso redentor

[Solo] D  G/D  Gm/D

D        A/D
Toma e come
     G/D       D
Isto é o meu corpo
          G         D/F#         C/G  G/A  A/C#
Que do trigo se faz pão, é refeição
D          A/D
Na Eucaristia
   G/D              D
O Vinho de torna Sangue
      A/D G/D  D/F#      C/G  G/A
Verdadeira bebida, nossa alegria

  A/C#   D             G/D    A/D    D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D          G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C#    D          G/D    A/D    D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A   A7   D
Dom de Deus, nosso redentor

[Final] D  G/D  Gm/D', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('80df83be-82fc-5fd0-b26d-0ec7c308fed7', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'comunhao', 12, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'Em Teu Altar', 'Walmir Alencar / Rodrigo Pires', 'E', 'Tom: E

 E9               G#m       E/G#        A             C#m B
Diante de Tua presença me encontro, Senhor, Deus infinito
E                   G#m    E/G#        A
O Teu olhar me acompanha e sabes quem sou
E                   G#m       E/G#     A            C#m B
Ao enxergar Tua grandeza e minha pequenez, eu reconheço
E                     G#m             A9
Que minha história é nada sem o Teu amor

          G#m        C#m
Por isso venho Te buscar
             F#m                       B4      B
Porque eu preciso, meu Deus, em Teus braços estar
G#m             C#m        F#m7                 C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m      A    B/D#    E
Me abandonarei em Ti, Senhor
G#m            A
Em Ti repousarei
   B/D#  A/C#      E
A Tua ternura me acolhe
     G#m               A
Um refúgio seguro encontrei
  G#m      A          B/D#   E
O meu coração venho a Ti render
 G#m                  A
Toma meu ser, meu querer
   B/D#     A/C#       E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  E/G#
Em Teu altar, Senhor

[Solo]
A B/D# E B C#m A D A/C# A9

          G#m         C#m
Por isso venho Te buscar
              F#m                      B4      B
Porque eu preciso, meu Deus, em Teus braços estar
   G#m           C#m         F#m7                C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m     A     B/D#    E
Me abandonarei em Ti, Senhor
G#m           A
Em Ti repousarei
   B/D#   A/C#     E
A Tua ternura me acolhe
     G#m                A
Um refúgio seguro encontrei
G#m        A          B/D#   E
O meu coração venho a Ti render
G#m                   A
Toma meu ser, meu querer
   B/D#    A/C#        E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m B  E
Em Teu altar Senhor

[Solo]
A B/D# E B C#m A9', 'https://www.youtube.com/watch?v=5YH0VlUB_c8', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1083-em-teu-altar-walmir-alencar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9c16f0af-ffbd-5db3-aaea-1fa05577e1f8', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'pos-comunhao', 13, '6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('667fb53a-e646-5fbb-bdb7-6f6b8c6f1121', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'pos-comunhao', 14, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d69bc9cf-9a2b-5ffd-b113-d9992200e85f', 'Bendize, Ó Minha Alma, ao Senhor', 'Cantando a Santa Missa', 'C', 'Tom: C

C      F      G      C
Bendize, ó minha alma ao Senhor; bendirei ao Senhor toda a vida
C      F
O Senhor é fiel para sempre
C      G
Faz justiça aos que são oprimidos
C      C7     F
Ele dá alimento aos famintos
G      C
É o Senhor quem liberta os cativos
C      F
O Senhor abre os olhos dos cegos
C      G
O Senhor faz erguer-se o caído
C      C7     F
O Senhor ama aquele que é justo
G      C
É o Senhor quem protege os estrangeiros
C      F
Ele ampara a viúva e o órfão
C      G
Mas confunde os caminhos dos maus
C      C7     F
O Senhor reinará para sempre!
C      C7     F
Ó Sião, o teu Deus reinará
G      C
Para sempre e por todos os séculos!', '', 'Uke Cifras', 'https://ukecifras.com.br/cantando-a-santa-missa/bendize-o-minha-alma-ao-senhor-bendirei-ao-senhor-toda-a-vida', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('685dde4f-3f82-5d0b-9dd2-502ce082d123', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'pos-comunhao', 15, 'd69bc9cf-9a2b-5ffd-b113-d9992200e85f', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('50a84740-7bf8-55e8-87df-86847a174a48', 'Ide, Anunciai', 'Eliana Ribeiro', 'Dm', 'Tom: Dm

Intr: Dm  Bb9  C  Am (2x)

Dm                      Bb9              C9          G
Eu te escolhi antes que fosse formado no seio de tua mãe
Dm               Bb9            C9           G
Olhei por tua infância  te recobri com meu amor
Dm                 Bb9              C9                   G
Olhei por tua juventude  para que o mal não pudesse te tocar
Bb9      C9            Bb9                   C9
Te formei  te consagrei  chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide  anunciai  o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Dm
pelo poder do meu santo espírito       Ide  anunciai!

Passagem: Dm  Bb9  C  Am

Dm                 Bb9          C9             G
Não olhei o teu passado  nem os erros que cometeste
Dm                      Bb9             C9                  G
Não te escolhi pelo que és  mas te escolhi porque em ti eu sou
Dm              Bb9              C9         G
Eu vou te purificar  cada vez que eu te enviar  pois
Bb9      C9            Bb9                   C9
Te formei  te consagrei  chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide  anunciai  o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Dm    Bb9
pelo poder do meu santo espírito       Ide  anunciai!

   C9          Am
OOOOOOOOOOOOooooooooooooooo
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Bb9
pelo poder do meu santo espírito       Ide  anunciai!
  Dm          F       C          Dm     Bb9    G              Dm
  (Ide  Anunciai)     Ide  Anunciai   OOOOOooooo   Ide  Anunciai', 'https://www.youtube.com/watch?v=QB5RcU9d1Dw', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/ide-anunciai/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f3743b70-491c-5c58-ac9f-1c9dbeb4e1e4', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'final', 16, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'Sal da Terra', 'Pe. Zezinho', 'C', 'Tom: C

[Solo] C  G  C  G  C
       F  C  G  C
       F  C  G  C

C
Vós sois o sal da terra
Vós sois a luz do mundo
                                                G
Ninguém mais quer o sal quando ele perde o seu sabor
     C                                      G
Ninguém acende a luz para escondê-la logo após
   C       C7      F             G          C
O sal e a luz sou eu, eu sou do povo do Senhor
   C       C7      F             G          C
O sal e a luz sou eu, eu sou do povo do Senhor

 C
Vós sois o sal da terra
Vós sois a luz do mundo
                                              G
Eu quero que esta vida tenha muito mais sabor
     C                                      G
Eu quero que meu povo tenha muito mais amor

 C
Vós sois o sal da terra
Vós sois a luz do mundo
                                         G
Há muito prato insípido num mundo sem sabor
     C                                      G
Há muita escuridão cegando o mundo sem amor

 C
Vós sois o sal da terra
Vós sois a luz do mundo
                                         G
Da vida sem tempero muita gente sofre a dor
   C                                      G
Existe escuridão porque ninguém acende o amor', 'https://www.youtube.com/watch?v=O5b1d0mHy7E', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/sal-da-terra/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('488a7254-5681-5c9b-9a31-73cf94083711', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'final', 17, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4a03b145-5286-5256-99a1-9292fd98f3ef', '5b2a4234-4b2e-57f2-a65e-3bf683506e07', 'final', 18, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '5b2a4234-4b2e-57f2-a65e-3bf683506e07'; -- deve dar 19

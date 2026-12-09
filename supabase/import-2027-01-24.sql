-- Repertório 2027-01-24 — 3º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/janeiro/2027-01-24.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('20a0ca9f-63c3-5e48-8082-8e59c2e14c38', '2027-01-24', '19:00', '3º Domingo do Tempo Comum', 'verde', '1ª Leitura: Jn 3,1-5.10 · Salmo: Sl 24 — refrão: Mostrai-me, ó Senhor, vossos caminhos, vossa verdade me oriente e me conduza! · 2ª Leitura: 1Cor 7,29-31 · Evangelho: Mc 1,14-20') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a4cc820c-3485-5a48-bc70-fac44052f68b', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'entrada', 0, '574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('62edd01a-e964-546d-bf8a-423616f6bac6', 'Vinde Após Mim', 'Paulo Cesar Brito', 'F', 'Tom: F

            F                          Gm
Vinde após mim, disse Jesus,a certo homem
            Bb              Gm            F
vinde após mim, e eu te farei, um pescador
           F                 Dm                Gm
transformarei, tudo o que fazes e o que te prende
         C               Bb              F
Eu tirarei, e te envolverei, com meu amor

             Bb                                     Am
Vinde após mim, e tudo que orares, crendo em meu nome
              Bb                          Am
meu Pai promete, pela palavra, te responder
             Bb                         Am  Dm
vinde após mim, disse Jesus, a este homem
Bb                        C             F
e ele O seguiu, e se tornou, um pescador

             F                    Dm                 Gm
O mundo é o mar,os peixes são homens, sem rumo sem vida
              Bb                   Gm                   F
a rede é a mensagem, que fala da Paz que existe em Jesus
             F               Dm               Gm
Enquanto no mar, o peixe apanhado, acaba morrendo
            C                  Bb               F
na rede de Deus, o homem que vem, começa a viver!

       Bb                             Am
Hoje Jesus quer te fazer como este homem
              Bb                          Am
Quer o teu braço lançando a rede em alto mar
           Bb                                 Am Dm
Lá onde estão os grandes cardumes ainda sem rumo
              Bb                  C                   F
O mestre te quer lançando a mensagem pescando pra Deus', 'https://www.youtube.com/watch?v=-mGg64rVGjQ', 'Cifra Club', 'https://www.cifraclub.com.br/paulo-cesar-brito/vinde-apos-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0c810a35-0dd1-57b1-a5e0-db982e1bb0f0', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'entrada', 1, '62edd01a-e964-546d-bf8a-423616f6bac6', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('372ae541-30ff-5d91-be90-dda5241cd784', 'Convertei-vos e Crede no Evangelho', 'Fr. Luiz Turra', 'D', 'Tom: D

    D           Bm             A            D        G  A D
“Convertei-vos e crede no Evangelho”, eis o tempo favorável!
        F#m           Bm         Em          G             A7
   “Tirarei de vós um coração de pedra. E porei em vós um coração
    D
De carne.”
        F#m           Bm         Em          G             A7
   “Dar-vos-ei o meu espírito de vida Mudarei a escravidão em
    D
Liberdade.”
        F#m           Bm         Em          G             A7
   “Retornai de coração arrependido Porque Deus é compassivo e
    D
Indulgente”', 'https://www.youtube.com/watch?v=HoNai8K4jGE', 'Cifra Club', 'https://www.cifraclub.com.br/fr-luiz-turra/convertei-vos-e-crede-no-evangelho/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5237cd54-6db8-5d1b-a2a4-63691df4c89b', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'entrada', 2, '372ae541-30ff-5d91-be90-dda5241cd784', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('375d8725-b3a6-528c-acc7-b934961060a6', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f6a6cf76-4ef1-5dd6-b73f-7ddf213b9a4f', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('abe4e075-24ee-5860-8702-80deb68ae155', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'santo', 5, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d87732df-141c-5f48-966a-a62ca4bd577f', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'cordeiro', 6, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6c3c7ea8-9b4a-5506-9302-b4d6d87c7d73', 'Ofertório', 'Maria do Rosário', 'Em', 'Tom: Em

[Primeira Parte]
Em                D    Em                        D
Venho, Senhor, oferecer   com esse vinho e esse pão
 C                       Em  Am        B7         Em.     C B7 Em
  Tudo que existe em meu ser   tudo que há em meu coração
                     D    Em                 Bm
Vejo agora em Teu altar     essa oferta de amor
  C                     Em   Am      B7           Em  A  B7
  Quero também Te consagrar    toda minha vida Senhor

[Refrão]
  E           G#m          C#m
E quando este pão for levantado
  F#m         A           B
E junto com o vinho consagrado
    E            E7      A          Am
Também as minhas mãos a Ti levantarei
  Em         B7           Em A B7
Entoarei louvores ao meu rei
  E           G#m          C#m
E quando este pão for levantado
  F#m         A           B
E junto com o vinho consagrado
    E            E7      A          Am
Também as minhas mãos a Ti levantarei
  Em         B7           Em C B7 Em
Entoarei louvores ao meu rei', 'https://www.youtube.com/watch?v=s2sLrx9JX78', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/venho-senhor-oferecer/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ece428a5-0f1a-52f4-ae9c-5b8a2c9dd1fc', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'oferendas', 7, '6c3c7ea8-9b4a-5506-9302-b4d6d87c7d73', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3047805f-afb7-544e-9b1d-caabc1a549db', 'Minha Oferta', 'Elisabete do Prado', 'F', 'Tom: F

 F        Bb       C       F           Dm           Bb         C    F
No Teu altar, eu também farei, com o vinho e com o pão, minha oferta
    F            Bb          C           F
Ofereço a minha vida, trago aqui meu coração
        Dm            Bb               C      F
O que penso, o que sinto, meu louvor e gratidão
 F            Bb          C           F
Ofereço meus amigos para que saibam ouvir
    Dm            Bb               C      F
A Palavra, a boa nova para amar e mais servir
      F            Bb          C           F
Os meus pais eu ofereço, neste altar com muito amor
       Dm            Bb               C      F
A família que me destes, com ternura, ó meu Senhor', 'https://www.youtube.com/watch?v=xc4kY4ud97k', 'Cifra Club', 'https://www.cifraclub.com.br/paulus/minha-oferta/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d1543411-e41f-5a63-b5ec-9da991bdad4c', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'oferendas', 8, '3047805f-afb7-544e-9b1d-caabc1a549db', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('97dfcaeb-2fae-5ef5-b43e-e4f668be0064', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'oferendas', 9, 'dbb465b2-19c0-5888-8491-5b6a064a84d1', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('721c5295-9188-5648-b56e-a90a97b50d64', 'Convertei-vos e Crede no Evangelho', 'Pe. José Weber', 'C', 'Tom: C

[Refrão]
C     Am        F     G      C     Am
CONVERTEI-VOS E CREDE NO EVANGELHO!
      F         G7           C
CONVERTEI-VOS E CREDE NO EVANGELHO!

[Estrofe 1]
   C            Am             G
MOSTRAI-ME, Ó SENHOR, VOSSOS CAMINHOS,
    Em          F             Dm
E FAZEI-ME CONHECER A VOSSA ESTRADA!
         F          G            Dm
VOSSA VERDADE ME ORIENTE E ME CONDUZA,
       Dm             G          C
PORQUE SOIS O DEUS DA MINHA SALVAÇÃO!

[Refrão]
C     Am        F     G      C     Am
CONVERTEI-VOS E CREDE NO EVANGELHO!
      F         G7           C
CONVERTEI-VOS E CREDE NO EVANGELHO!

[Estrofe 2]
          C                Am         G
DE MIM LEMBRAI-VOS, PORQUE SOIS MISERICÓRDIA
          Em         F          Dm
E SOIS BONDADE SEM LIMITES, Ó SENHOR!
     F               G              Dm
RECORDAI, SENHOR MEU DEUS, VOSSA TERNURA
    Dm          G            C
E A VOSSA COMPAIXÃO QUE SÃO ETERNAS!

[Refrão]
C     Am        F     G      C     Am
CONVERTEI-VOS E CREDE NO EVANGELHO!
      F         G7           C
CONVERTEI-VOS E CREDE NO EVANGELHO!

[Estrofe 3]
           C            Am          G
VERDADE E AMOR SÃO OS CAMINHOS DO SENHOR
          Em            F              Dm
PARA QUEM GUARDA SUA ALIANÇA E SEUS PRECEITOS.
    F               G            Dm
Ó SENHOR, POR VOSSO NOME E VOSSA HONRA,
    Dm           G             C
PERDOAI OS MEUS PECADOS QUE SÃO TANTOS!

[Refrão]
C     Am        F     G      C     Am
CONVERTEI-VOS E CREDE NO EVANGELHO!
      F         G7           C
CONVERTEI-VOS E CREDE NO EVANGELHO!

[Estrofe 4]
   C            Am            G
VOLTAI-VOS PARA MIM, TENDE PIEDADE,
           Em             F           Dm
PORQUE SOU POBRE, ESTOU SOZINHO E INFELIZ!
       F           G            Dm
CONSIDERAI MINHA MISÉRIA E SOFRIMENTO
       Dm           G              C
E CONCEDEI VOSSO PERDÃO AOS MEUS PECADOS!

[Refrão]
C     Am        F     G      C     Am
CONVERTEI-VOS E CREDE NO EVANGELHO!
      F         G7           C
CONVERTEI-VOS E CREDE NO EVANGELHO!', 'https://www.youtube.com/watch?v=jitLmxKUfC8', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/2097-convertei-vos-e-crede-no-evangelho-jose-weber', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5af9a69a-b232-5745-adcb-ecf5a0d89b4a', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'comunhao', 10, '721c5295-9188-5648-b56e-a90a97b50d64', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dc63bc07-3766-5cd1-a89b-164ec52593d9', 'Vinde a Mim', 'Rosane do Nascimento', 'G', 'Tom: G

        G       Bm
Vinde a Mim vós todos que estais
  C           D       C      Am     D
Aflitos sob o fardo e Eu vos aliviarei
          C          Bm
Tomai meu jugo sobre vós
      Am           D
E recebei minha doutrina
       C      Am        D        D7  G
Porque Eu sou manso e humilde de coração
  C            Bm                   C
E achareis o repouso para as vossas almas
           Am      D    C        D    G
Porque meu jugo é suave leve é o peso meu
D     G    D     G
Sou Jesus, sou Jesus', '', 'Cifra Club', 'https://www.cifraclub.com.br/rosane-do-nascimento/vinde-a-mim-sagrado-coracao-conf-mateus-1128-30/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('37fef5b4-4d4d-511e-8987-0311853edfc6', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'comunhao', 11, 'dc63bc07-3766-5cd1-a89b-164ec52593d9', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1bc8e1a2-5e86-5bbc-9029-795887c76dd5', 'Partilha', 'Pe. Zezinho', 'C', 'Tom: C

[Primeira Parte]
 C                                E     D      G
Sei daquele que tem fome, sei de quem jamais reparte
                                                 C
Sei de quem não participa, mas eu vim pra fazer parte
                            C/E         Dm
Desta mesa da família onde todos são irmãos
      Dm    G      C    Am      G       Dm      G     C
Onde todos são os filhos do Senhor neste vinho e neste pão

[Refrão]
             G                          C          G
Por isso eu canto, meu Senhor, com alegria as maravilhas desta
              C
Santa Eucaristia
             G                          C          G
Por isso eu canto, meu Senhor, com alegria as maravilhas desta
              C
Santa Eucaristia

[Segunda Parte]
 C                                E        D      G
Sei daquele que não ama ou só pensa em seus direitos
                                              C
Sei daquele que reclama eu também não sou perfeito
                              C/E         E
Nesta mesa da família onde todos são irmãos
         Dm     G      C      Am G          Dm      G     C
Nele eu sinto que sou filho do Senhor, neste vinho e neste pão

[Refrão]
             G                          C          G
Por isso eu canto, meu Senhor, com alegria as maravilhas desta
              C
Santa Eucaristia
             G                          C          G
Por isso eu canto, meu Senhor, com alegria as maravilhas desta
              C
Santa Eucaristia

[Terceira Parte]
 C                                     E      D     G
Sei das dores desta vida, sei também das alegrias
                                             C
Sei quem é que me confia nesta Santa Eucaristia
                             C/E         E
A beber o mesmo vinho, a partir o mesmo pão
       Dm    G    C       Am      G         Dm    G   C
Nesta Santa Comunhão de quem já tem um fraterno coração

[Refrão]
             G                          C          G
Por isso eu canto, meu Senhor, com alegria as maravilhas desta
              C
Santa Eucaristia
             G                          C          G
Por isso eu canto, meu Senhor, com alegria as maravilhas desta
              C
Santa Eucaristia', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/partilha/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('17bc5999-708c-5c68-bd90-7ab51854bd7d', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'comunhao', 12, '1bc8e1a2-5e86-5bbc-9029-795887c76dd5', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('afcd77a9-6f06-5779-abd5-dcb4f127b5e3', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'pos-comunhao', 13, '831fb9f0-8307-587f-b0c2-b6c54f487398', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('206a4993-08f1-5b0c-a46a-bba5850e3636', 'Senhor, Meu Deus, Obrigado, Senhor!', 'CNBB', 'Am', 'Tom: Am

[Intro] Am  C  F  Am  G  F  G4  G

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          G
Porque tudo é teu!
        Em             Am
É teu o pão que apresentamos
F     C       Dm   G      Am  G       C
É tua dor que suportamos: Obrigado, Senhor!

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          G
Porque tudo é teu!
        Em            Am
É teu o vinho que trazemos
F     C    Dm    G      Am  G       C
É tua vida que vivemos: Obrigado, Senhor!

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          G
Porque tudo é teu!
       Em          Am
Na tua cruz crucificados
F       C       Dm   G      Am  G       C
Seremos teus ressuscitados: Obrigado, Senhor!

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          C
Porque tudo é teu!', 'https://www.youtube.com/watch?v=5rUZxoYNjN0', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/senhor-meu-deus-obrigado-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bfe7a9c7-9351-5c1c-88fd-88e83fa8561c', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'pos-comunhao', 14, '206a4993-08f1-5b0c-a46a-bba5850e3636', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('08b344bd-40d5-5635-a76c-76206992128d', 'Oração da Noite', 'Pe. Zezinho', 'F', 'Tom: F

F                          A7      Bb   C          F
Mais outro dia findou, eu venho te ver para conversar
                             A7         Bb  C              F
Mais outra noite chegou, eu venho agradecer antes de repousar
               Gm7          C            F
Andei o dia inteiro procurando o meu irmão
                   Gm7          C               F
Eu quis ser instrumento do teu amor, do teu perdão
                             A7              Bb
Muito obrigado, Senhor pelo amor que eu ensinei
       C              F
Pelo amor que eu recebi
                             A7          Bb          C           F
Muito obrigado, Senhor pela dor que suavizei por sorrisos que sorri
                         A7  Bb  C  F
Sou peregrino do amor e venho agradcer o dia que vivi
                           A7             Bb         C           F
Houve tristeza, Senhor mas eu não quis sofrer, pois caminhei em ti', 'https://www.youtube.com/watch?v=7TjK0KHK2PY', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/oracao-da-noite/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('68c9a9c8-a7cc-56a2-af42-8c3e486540d0', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'pos-comunhao', 15, '08b344bd-40d5-5635-a76c-76206992128d', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3fab8684-e99c-59bb-88a4-d00f11a20e93', 'Ide Por Todo o Mundo', 'Músicas Católicas', 'C', 'Tom: C

   C                 Em        Am          G
1. Ide por todo o universo meu Reino anunciar
C                Em           Am          F
Dizei a todos os povos que eu vim pra salvar
F                  G                 C
Quero que todos conheçam a luz da verdade
Dm                   G7             C
Possam trilhar os caminhos da felicidade
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G         C
Estarei convosco e serei vossa luz na missão

    C                 Em        Am            G
2. Vós sois os meus mensageiros e meus missionários
C               Em        Am        F
Ide salvar o meu povo de tantos calvários
F               G                  C
Minha verdade liberta e a vida promove
Dm              G7                   C
Meu Evangelho ilumina e as trevas remove
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G       C
Estarei convosco e serei vossa luz na missão

      C             Em        Am         G
3. Eu anunciei o meu Reino na cruz e no templo
C                 Em        Am          F
Dei minha vida por todos, deixei meu exemplo
F                    G                C    Am
Quem por amor der a vida, será meu amigo
Dm              G7               C
E na riqueza do Pai terá parte comigo
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G       C
Estarei convosco e serei vossa luz na missão', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/ide-por-todo-o-mundo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6431ba38-4b33-5116-8d16-c77c8d091c23', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'final', 16, '3fab8684-e99c-59bb-88a4-d00f11a20e93', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('162e12e5-f4c2-5844-a8d9-b607c8e77801', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'final', 17, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0eaf7665-593a-5f93-9320-d609234f63bd', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'final', 18, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '20a0ca9f-63c3-5e48-8082-8e59c2e14c38'; -- deve dar 19

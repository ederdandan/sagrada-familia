-- Repertório 2027-05-30 — 9º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/maio/2027-05-30.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('930b629b-a633-5ba1-9ae8-2d24fc3bb999', '2027-05-30', '19:00', '9º Domingo do Tempo Comum', 'verde', '1ª Leitura: Dt 5,12-15 · Salmo: Sl 80(81) — refrão: Exultai no Senhor, nossa força. · 2ª Leitura: 2Cor 4,6-11 · Evangelho: Mc 2,23-3,6') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('73a2a330-64ea-5bf5-8b4a-f15a71b9f93b', 'Cantai ao Senhor Deus um Canto Novo!', 'Delphim Porto / Pe. José Weber', 'A', 'Tom: A

[Intro] A/E  E  A4  A

[Refrão]
E  A             E       C#m   D9 D  F#m/C#
Cantai ao Senhor Deus um canto novo!
   B4     B      B7/D#          E9  E
Cantai ao Senhor Deus ó terra inteira!
G#m/D# C#4  C#    Fº             F#m9 F#m
Diante dele vão a glória e a majestade
D/F#    A            E4    E7     A
E o seu templo que beleza e esplendor!

[Estrofe 1]
A                F#m             E  A
Cantai ao Senhor Deus que fez os céus!
         A         D      E    F#m
Dia após dia anunciai sua salvação
A                F#m               E A
Manifestai a sua glória entre as nações
           A           D     E       F#m
E entre os povos do universo seus prodígios!

[Refrão]
E  A             E       C#m   D9 D  F#m/C#
Cantai ao Senhor Deus um canto novo!
   B4     B      B7/D#          E9 E
Cantai ao Senhor Deus ó terra inteira!
G#m/D# C#4  C#    Fº              F#m9  F#m
Diante dele vão a glória e a majestade
D/F#    A            E4    E7     A
E o seu templo que beleza e esplendor!

[Estrofe 2]
A               F#m            E A
Ó família das nações, dai ao Senhor
    A              D      E     F#m
Ó nações, dai ao Senhor poder e glória
A                 F#m         E A
Adorai-o no esplendor da santidade
        A             D     E    F#m
Terra inteira, estremecei diante dele!

[Refrão]
E  A             E       C#m   D9 D  F#m/C#
Cantai ao Senhor Deus um canto novo!
   B4     B      B7/D#          E9  E
Cantai ao Senhor Deus ó terra inteira!
G#m/D# C#4  C#    Fº              F#m9  F#m
Diante dele vão a glória e a majestade
D/F#    A            E4    E7     A
E o seu templo que beleza e esplendor!

[Estrofe 3]
A            F#m           E A
O céu se rejubile exulte a terra
          A           D       E    F#m
Aplauda o mar com que vive em suas águas
A                  F#m        E A
Os campos com seus frutos rejubilem
   A            D      E    F#m
E exultem as florestas e as matas!

[Refrão]
E  A             E       C#m   D9 D  F#m/C#
Cantai ao Senhor Deus um canto novo!
   B4     B      B7/D#          E9  E
Cantai ao Senhor Deus ó terra inteira!
G#m/D# C#4  C#    Fº              F#m9  F#m
Diante dele vão a glória e a majestade
D/F#    A            E4    E7     A
E o seu templo que beleza e esplendor!

[Refrão]
E  A             E       C#m   D9 D  F#m/C#
Cantai ao Senhor Deus um canto novo!
   B4     B      B7/D#          E9  E
Cantai ao Senhor Deus ó terra inteira!
G#m/D# C#4  C#    Fº              F#m9  F#m
Diante dele vão a glória e a majestade
D/F#    A            E4    E7     A
E o seu templo que beleza e esplendor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/entrada-do-3-domingo-do-tempo-comum-cantai-ao-senhor-deus-um-canto-novo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e3de0f27-3a9a-5cce-b0c5-28b639ae2dde', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'entrada', 0, '73a2a330-64ea-5bf5-8b4a-f15a71b9f93b', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c33287b8-0f4c-58d0-bc0b-8cb83adf08bb', 'Reunidos Aqui', 'Padre Marcelo Rossi', 'G', 'Tom: G

[Intro] G  C  D7

            G       G7              C
Reunidos aqui só pra louvar ao Senhor
             D7       G   D
Novamente aqui, em união
      G
Algo bom vai acontecer
      G7               C
Algo bom Deus tem pra nós
            D7                    G  C  G
Reunidos aqui só pra louvar o Senhor', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-marcelo-rossi/reunidos-aqui/principal.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d9b90961-df66-5f1f-96e9-3b79a48206f9', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'entrada', 1, 'c33287b8-0f4c-58d0-bc0b-8cb83adf08bb', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8ec0ac27-1723-5608-bc34-180aac4859d2', 'O Povo de Deus', 'Pe. Zezinho', 'Bb', 'Tom: Bb

[Estrofe 1]
          Bb                 F7             Cm    F7           Bb     F7
O povo de Deus no deserto andava mas à sua frente alguém caminhava
          Bb                F7                Cm   F7            Bb
O povo de Deus era rico em nada só tinha esperança e o pó da estrada
Bb7                 Eb          F7               Bb
... Também sou teu povo senhor e estou nessa estrada
Gm                Cm   F7          Bb
... Somente a tua graça me basta e mais nada. (2x)

[Estrofe 2]
          Bb                 F7             Cm    F7           Bb     F7
O Povo de Deus também vacilava, às vezes custava a crer no amor.
          Bb                F7                Cm   F7            Bb
O Povo de Deus, chorando rezava, pedia perdão e recomeçava
Bb7                 Eb          F7               Bb
... Também sou teu povo senhor e estou nessa estrada
Gm                Cm   F7          Bb
... Perdoa se às vezes não creio em mais nada. (2x)

[Estrofe 3]
          Bb                 F7             Cm    F7           Bb     F7
O Povo de Deus também teve fome e Tu lhe mandaste o pão lá do céu.
          Bb                F7                Cm   F7            Bb
O Povo de Deus, cantando deu graças, provou teu amor, teu amor que não passa.
Bb7                 Eb          F7               Bb
... Também sou teu povo senhor e estou nessa estrada
Gm                Cm   F7          Bb
... Tu és alimento na longa jornada. (2x)

[Estrofe 4]
          Bb                 F7             Cm    F7           Bb     F7
O Povo de Deus ao longe avistou a terra querida que amor preparou.
          Bb                F7                Cm   F7            Bb
O Povo de Deus, corria e cantava e nos seus louvores, seu poder proclamava
Bb7                 Eb          F7               Bb
... Também sou teu povo senhor e estou nessa estrada
Gm                Cm   F7          Bb
... cada dia mais perto da terra esperada. (2x)', 'https://www.youtube.com/watch?v=b5nmo8A3D0Y', 'Música Católica', 'https://www.musicacatolica.com.br/padrezezinho/cifra/padre-zezinho-o-povo-de-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1aef46e7-b11f-51c2-ab6d-addea7479c6d', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'entrada', 2, '8ec0ac27-1723-5608-bc34-180aac4859d2', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b857f246-ffb3-59ef-9ebf-1152d04705b9', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e2316c36-a4cb-5648-929d-7eaf9408a839', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('64a41b7a-0321-5174-84bf-46c3f1649dce', 'Tudo o Que Tenho', 'Banda Em Nome do Pai', 'E', 'Tom: E

[Intro] E  B4/D#  C#m  E/B  A9

[Estrofe 1]
E                A9                  E
Sei que está pra acontecer um milagre
A9                B/A                 E
Pois o pão que eu levo se transformará
B/D#         C#m      C#m/B       B/A       A9
Em teu corpo que sofreu tanto por mim
E                A9                  E
Sei que o vinho que eu levo ao altar
A9                B/A              E
Em breve será o teu sangue
B/D#         C#m      C#m/B       B/A       A9     B
Que foi derramado pelos pecados meus

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Estrofe 2]
E                A9                    E
Sei que a minha vida não me pertence
A9                B/A              E
Pois fui criado e redimido
B/D#         C#m      C#m/B       B/A       A9
Por este Cristo que hoje já se donou
E                A9                  E
Sei que eu não mereço nem presenciar
A9                B/A              E
A este sacrifício de tão grande amor
B/D#         C#m      C#m/B       B/A       A9     B
E então por isso me prostrarei aos teus pés

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Final] E  A  E  A', 'https://www.youtube.com/watch?v=Ha7snTzHmkc', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/05/tudo-o-que-tenho.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0e44d967-7988-5ab9-b70a-39d500e4f77a', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'oferendas', 5, '64a41b7a-0321-5174-84bf-46c3f1649dce', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('436f702e-1bab-5c79-b9a0-5d6159f289b9', 'Minha Vida Tem Sentido', 'Pe. Zezinho', 'D', 'Tom: D

[Intro] D  A  D  A

       D    A     D
Minha vida tem sentido
Bm      Em         A7      D  A7
  Cada vez que eu venho aqui
      D      A    D    Bm
E te faço o meu pedido
          Em    A7     D A7
De não me esquecer de ti

[Estrofe 1]
      D             A7
Meu amor é como este pão
          D   Bm               Em
Que era trigo    que alguém plantou
A7            D  A7
   Depois colheu
           D       A7
E depois tornou-se salvação
            D    Bm     Em      A
E deu mais vida     e alimentou
        D A7
O povo meu

[Refrão]
        D           A7
Eu te ofereço este pão
       Em       A7   D
Eu te ofereço o meu amor
       D            A7
Eu te ofereço este pão
          Em   A7   D   A7
Eu te ofereço o meu amor

       D    A     D
Minha vida tem sentido
Bm      Em         A7      D  A
  Cada vez que eu venho aqui
      D      A  D    Bm
E te faço o meu pedido
          Em    A7     D A
De não me esquecer de ti

[Estrofe 2]
      D              A7
Meu amor é como este vinho
          D   Bm
Que era fruto    que alguém plantou
A7            D
   Depois colheu
   D                    A7
E depois encheu-se de carinho
            D    Bm       Em  A7         D A
E deu mais vida     e saciou     o povo meu

[Refrão]
          D           A7
Eu te ofereço vinho e pão
         Em     A7    D  A
Eu te ofereço o meu amor
        D             A7
Eu te ofereço vinho e pão
         Em     A7    D
Eu te ofereço o meu amor', 'https://www.youtube.com/watch?v=NOMhKrB81I0', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/minha-vida-tem-sentido/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8bbaa832-8c1e-593a-9249-f67e4c5cbcf9', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'oferendas', 6, '436f702e-1bab-5c79-b9a0-5d6159f289b9', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a7a3dbb2-0fb4-5c13-b821-24f93955579e', 'Pão e Vinho', 'Carlos Eduardo da Silva / Thiago Tomé', 'A', 'Tom: A

[Intro] D9  C#m7  Bm7

[Primeira Parte]
       A9              E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
        C#m7         D9            C#m7
Como sinal que Tu recolhes nossa oferta
            Bm7      Bm7/A   E
Tudo o que somos deixamos aqui
       A9              E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
        C#m7         D9            C#m7
Como sinal que Tu recolhes nossa oferta
            Bm7              E
Tudo o que somos deixamos aqui

[Refrão]
A/C#         D9           A/C#
     É um milagre que se dá
           D9       F°      F#m7
O pão e o vinho em corpo e sangue
         Bm        E
Vão se transformar
A/C#           D9            A/C#
     Não há limites para o amor
             D9               F#m7
Vem transformar também minha vida
       Bm7    E                    A4  A9
Oh Senhor, é Teu esse milagre de amor

[Segunda Parte]
       D9              A             Bm7
Pão e vinho Te apresentamos nesse altar
        F#m7         G9            F#m7
Como sinal que Tu recolhes nossa oferta
            Em7              A
Tudo o que somos deixamos aqui
       D9              A             Bm7
Pão e vinho Te apresentamos nesse altar
        F#m7         G9            F#m7
Como sinal que Tu recolhes nossa oferta
            Em7              A
Tudo o que somos deixamos aqui

[Refrão]
D/F#         G9           F#m7
     É um milagre que se dá
           G9               Bm7
O pão e o vinho em corpo e sangue
         Em7       A
Vão se transformar
D/F#           G9            F#m7
     Não há limites para o amor
             G9               Bm7
Vem transformar também minha vida
       Em7    A                    D9  Bm7  Em7
Oh Senhor, é Teu esse milagre de amor

[Final]
   A                    D9  Bm7  Em7
É Teu esse milagre de amor
   A                    D9
É Teu esse milagre de amor', 'https://www.youtube.com/watch?v=m_piMLNVbVE', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-amor-e-adoracao/pao-e-vinho/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('560ca2dd-9adb-57cf-b67c-436b7aefb856', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'oferendas', 7, 'a7a3dbb2-0fb4-5c13-b821-24f93955579e', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6d47c82-6ab3-5404-a64a-64401b590bad', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('633c25ec-9c0f-55f5-95b7-1491b26fe99f', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a96213e7-cb69-5e9b-998e-e51f961739df', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'comunhao', 10, 'dc63bc07-3766-5cd1-a89b-164ec52593d9', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4d728d6c-9ebb-500b-a564-55a890d1e895', 'Eu Sou o Pão da Vida', 'Agnus Dei', 'G', 'Tom: G

[Primeira Parte]
G               Bm          C                  D
Eu sou o pão da vida, o que vem a mim não terá fome
      G      Bm           C
O que crê em mim não terá sede
G       Bm    Em  E7      A7         D7
Ninguém vem a mim se meu Pai não o atrair

[Refrão]
        G     D   Em   G7
Eu o ressus...citarei
        C     A7  D    D7
Eu o ressus...citarei
        G     G7   C   Cm   G  D7   G
Eu o ressus...citarei no   di__a final

[Segunda Parte]
G               Bm          C                    D
Eu sou o pão da vida que se prova e não se sente fome
      G        Bm         C      G   Bm    Em  E7  A7         D7
O que sempre beber do meu sangue viverá em mim e terá a vida eterna

[Refrão]
        G     D   Em   G7
Eu o ressus...citarei
        C     A7  D    D7
Eu o ressus...citarei
        G     G7   C   Cm   G  D7   G
Eu o ressus...citarei no   di__a final

[Terceira Parte]
G              Bm        C                  D
O pão que eu darei é meu corpo, vida para o mundo
      G        Bm           C     G   Bm    Em E7  A7         D7
O que sempre comer de minha carne viverá em mim como eu vivo no Pai

[Refrão]
        G     D   Em   G7
Eu o ressus...citarei
        C     A7  D    D7
Eu o ressus...citarei
        G     G7   C   Cm   G  D7   G
Eu o ressus...citarei no   di__a final

[Quarta Parte]
G                   Bm          C                 D
Sim, meu Senhor, eu creio que vieste ao mundo para redimi-lo
       G    Bm       C    G       Bm   Em         C           D7
Que tu és o Filho de Deus e que estás aqui alimentando nossas vidas

[Refrão]
        G     D   Em   G7
Eu o ressus...citarei
        C     A7  D    D7
Eu o ressus...citarei
        G     G7   C   Cm   G  D7   G
Eu o ressus...citarei no   di__a final', 'https://www.youtube.com/watch?v=kQtuFaRCa1Y', 'Cifra Club', 'https://www.cifraclub.com.br/agnus-dei/eu-sou-pao-da-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f3f36328-8deb-513d-a670-8ec5c2a5ec06', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'comunhao', 11, '4d728d6c-9ebb-500b-a564-55a890d1e895', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a14be5f2-fdc2-5ffd-b472-2f1603c32b4e', 'Eu Não Sou Digno', 'Pe. Zezinho', 'G', 'Tom: G

G                Am7                     D7
Eu não sou digno, ó meu Senhor.
                   Gº  G                   Am7                    D7
Eu não sou digno de que Tu entres, ó meu Senhor.
        Gº     G                Dm7    G7                      C     C#º
Na minha casa, porque és tão Santo e eu pecador.
                     G       Em   Am    D7   G
Eu nem me atrevo até pedir este favor
G                  Am7                    D7
Eu não sou digna, ó meu Senhor.
                   Gº  G                    Am7                   D7
Eu não sou digna de que tu entres, ó meu Senhor.
         Gº    G                  Dm7 G7            C     C#º
Na minha casa. Meu coração é tão pecador
                       G       Em   Am    D7   G
que nem me atrevo a te pedir este favor
                  D7             G                        D              Am7   D7(9)    G
Mas se disseres uma palavra, a minha casa se transfor.....ma........rá
             D7             G      E7        Am             D7      G
Uma palavra é suficiente, suavemente ela nos salvará.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Música Católica', 'https://www.musicacatolica.com.br/padrezezinho/cifra/padre-zezinho-eu-nao-sou-digno/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3c5df8cd-b73e-5b21-8d7e-6feaa01c0fd5', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'comunhao', 12, 'a14be5f2-fdc2-5ffd-b472-2f1603c32b4e', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b7137c9a-b70b-5dfb-be96-852a038c538d', 'Eu Vim para que Todos Tenham Vida', 'Reginaldo Veloso / Pe. José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9  F#m7(5-)  B7  Em

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente

[Estrofe 1]
      Em         C           Am7            F#m7(5-)
Reconstrói a tua vida em comunhão com teu Senhor
      B7                     Em
Reconstrói a tua vida em comunhão com teu irmão
       E7         Am7       D7           G
Onde está o teu irmão, eu estou presente nele

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente

[Estrofe 2]
      Em            C         Am7          F#m7(5-)
Eu passei fazendo o bem, eu curei todos os males
     B7                        Em
Hoje és minha presença junto a todo sofredor
     E7            Am7       D7           G
Onde sofre o teu irmão, eu estou sofrendo nele

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente

[Estrofe 3]
     Em           C         Am7         F#m7(5-)
Entreguei a minha vida pela salvação de todos
      B7                          Em
Reconstrói, protege a vida de indefesos e inocentes
     E7            Am7       D7           G
Onde morre o teu irmão, eu estou morrendo nele

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente

[Estrofe 4]
       Em           C           Am7        F#m7(5-)
Vim buscar e vim salvar o que estava já perdido
       B7                          Em
Busca, salva e reconduze a quem perdeu toda a esperança
     E7           Am7          D7           G
Onde salvas teu irmão, tu me estás salvando nele

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente

[Estrofe 5]
     Em               C           Am7         F#m7(5-)
Este pão, meu corpo e vida para a salvação do mundo
     B7                     Em
É presença e alimento nesta santa comunhão
       E7         Am7       D7             G
Onde está o teu irmão, eu estou também com ele

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente

[Estrofe 6]
     Em       C           Am7           F#m7(5-)
Salvará a sua vida quem a perde, quem a doa
       B7                     Em
Eu não deixo perecer nenhum daqueles que são meus
     E7           Am7        D7             G
Onde salvas teu irmão, tu me estás salvando nele

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente

[Estrofe 7]
   Em          C           Am7          F#m7(5-)
Da ovelha desgarrada eu me fiz o Bom Pastor
     B7                           Em
Reconduz, acolhe e guia a quem de mim se extraviou
      E7           Am7         D7              G
Onde acolhes teu irmão, tu me acolhes, também, nele

[Refrão]
   Em                        Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente
                             Am7
Eu vim para que todos tenham vida
    B7                     Em
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=giow4eYjHtg', 'Cifra Club', 'https://www.cifraclub.com/cnbb/eu-vim-para-que-todos-tenham-vida/completa/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('58309328-afee-58b1-93e1-3cfbf457fd32', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'pos-comunhao', 13, 'b7137c9a-b70b-5dfb-be96-852a038c538d', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9dc9eb4a-9ca6-58fe-9dfe-7da52c5e4166', 'Amar como Jesus Amou', 'Pe. Zezinho', 'D', 'Tom: D

[Estrofe 1]
    D                  A7
Um dia uma criança me parou
                              D
Olhou-me nos meus olhos a sorrir
                      A7
Caneta e papel na sua mão
                         D
Tarefa escolar para cumprir
  D7                         G
E perguntou no meio de um sorriso
           A7                D
O que é preciso para ser feliz?

[Refrão]
  D7               G
Amar como Jesus amou
   A7                  D
Sonhar como Jesus sonhou
   Bm                  A7
Pensar como Jesus pensou
                    D
Viver como Jesus viveu
   D7                   G
Sentir o que Jesus sentia
    A7               F#m
Sorrir como Jesus sorria
 Bm                    Em
E ao chegar ao fim do dia
                   A7             D
Eu sei que dormiria muito mais feliz
   D7                  G
Sentir o que Jesus sentia
     A7               F#m
Sorrir como Jesus sorria
  Bm                    Em
E ao chegar ao fim do dia
                 A7               D
Eu sei que dormiria muito mais feliz

[Estrofe 2]
   D                             A7
Ouvindo o que eu falei ela me olhou
                                  D
E disse que era lindo o que eu falei
                               A7
Pediu que eu repetisse, por favor
                              D
Mas não dissesse tudo de uma vez
   D7                         G
E perguntou de novo num sorriso
            A7                D
O que é preciso para ser feliz?

[Refrão]
  D7               G
Amar como Jesus amou
   A7                 D
Sonhar como Jesus sonhou
   Bm                 A7
Pensar como Jesus pensou
                      D
Viver como Jesus viveu
    D7                   G
Sentir o que Jesus sentia
     A7                F#m
Sorrir como Jesus sorria
  Bm                    Em
E ao chegar ao fim do dia
                  A7                 D
Eu sei que dormiria muito mais feliz
    D7                   G
Sentir o que Jesus sentia
     A7                F#m
Sorrir como Jesus sorria
  Bm                    Em
E ao chegar ao fim do dia
                  A7               D
Eu sei que dormiria muito mais feliz

[Estrofe 3]
     D                         A7
Depois que eu terminei de repetir
                             D
Seus olhos não saíram do papel
                                A7
Toquei no seu rostinho e a sorrir
                                D
Pedi que ao transmitir fosse fiel
  D7                         G
E ela deu-me um beijo demorado
            A7                D
E ao meu lado foi dizendo assim

[Refrão]
  D7               G
Amar como Jesus amou
     A7                 D
Sonhar como Jesus sonhou
 Bm                    A7
Pensar como Jesus pensou
                      D
Viver como Jesus viveu
     D7                  G
Sentir o que Jesus sentia
     A7               F#m
Sorrir como Jesus sorria
 Bm                    Em
E ao chegar ao fim do dia
                  A7                D
Eu sei que dormiria muito mais feliz
     D7                  G
Sentir o que Jesus sentia
     A7               F#m
Sorrir como Jesus sorria
 Bm                     Em
E ao chegar ao fim do dia
                  A7                 D
Eu sei que dormiria muito mais feliz
                  A7                 D
Eu sei que dormiria muito mais feliz', 'https://www.youtube.com/watch?v=zqMeUnpV-9w', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/amar-como-jesus-amou/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d2ec3c99-621e-5f92-84e7-c79eba304890', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'pos-comunhao', 14, '9dc9eb4a-9ca6-58fe-9dfe-7da52c5e4166', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5d4d2156-23da-5f9b-be3d-651696e521fc', 'Oração de São Francisco', 'Padre Marcelo Rossi', 'Am', 'Tom: Am

[Parte falada]
Senhor, fazei-me um instrumento de Vossa paz.
Onde houver ódio, que eu leve o amor.
Onde houver ofensa, que eu leve o perdão.
Onde houver discórdia, que eu leve a união.
Onde houver dúvida, que eu leve a fé.
Onde houver erro, que eu leve a verdade.
Onde houver desespero, que eu leve a esperança.
Onde houver tristeza, que eu leve a alegria.
E onde houver trevas, que eu leve a luz.

[Parte cantada]
Am       E     C       G      Am
Onde há dúvida, que eu leve a fé.
Am      E    C        G       Am
Onde há ódio, que eu leve o amor.
Am      E      C       G         Am
Onde há ofensa, que eu leve o perdão.
Am      E         C       G        Am
Onde há discórdia, que eu leve a união.
Am          E    C       G         Am
Onde houver erro, que eu leve a verdade.
Am            E       C       G           Am
Onde houver desespero, que eu leve a esperança.
Am           E     C       G       Am
Onde houver trevas, que eu leve a luz.
Am           E     C       G        Am     E  F  G
Onde houver tristeza, que eu leve a alegria, a, a, a...
Am               F             G              Am G/B
Senhor, fazei de mim um instrumento de Vossa paz.
C                D            F        E     Am
Senhor, fazei de mim um instrumento de Vossa paz (bis).
Am     E  C   G              Am
Ó mestre, que eu não busque tanto
          E   C  G         Am
Ser consolado,   mas consolar.
             E   C  G            Am
Ser compreendido,   mas compreender.
      E   C  G     Am
Ser amado, mas amar.
         E    C  G         Am
Porque é dando  que se recebe.
       E    C G         Am
É esquecendo que se encontra.
         E  C           G           Am
E é perdoando que se encontra o perdão.
        E   C             G                   Am    E  F  G
E é morrendo que se ressuscita para a Vida Eterna, a, a, a...
Am               F             G              Am G/B
Senhor, fazei de mim um instrumento de Vossa paz.
C                D             F       E7     Am
Senhor, fazei de mim um instrumento de Vossa paz (bis).', '', 'Música Católica', 'https://www.musicacatolica.com.br/padremarcelorossi/cifra/padre-marcelo-rossi-oracao-de-sao-francisco/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba051b55-7323-58cd-8ee7-1a6286320ebb', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'pos-comunhao', 15, '5d4d2156-23da-5f9b-be3d-651696e521fc', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('79b25a4e-84f6-52d8-967b-9e3bb9f3de79', 'Sal da Terra', 'Pe. Zezinho', 'C', 'Tom: C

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('99c37b26-f73c-5b49-a3a6-da2142aecf6a', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'final', 16, '79b25a4e-84f6-52d8-967b-9e3bb9f3de79', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ebe2802c-e9e9-5476-9bc2-050e37a875fb', 'Ide e Anunciai a Meus Irmãos', 'Caminho Neocatecumenal', 'Am', 'Tom: Am

Am
Ide e anunciai a meus irmãos,
         G             Am
Que se dirijam à galiléia.
         E
Que ali me verão,
                Am
Que ali me verão.
                 Dm            Am
Os discípulos foram à galiléia,
                         Dm             Am
Ao monte onde jesus lhes havia indicado.
               E           Am
Quando o viram, o adoraram,
    F            E
E jesus lhes disse:
  C                    G
Foi-me dado todo poder
 C
No céu e na terra
  C                          G
Ide pois, e fazei discípulos
                 C
A todas a nações,
 Am                             E
Batizando-as em nome do pai, do filho
                   Am
E do espírito santo,
 F
Ensinando-lhes a pôr em prática,
                          E Am
Tudo o que eu vos ordenei.

Am
Ide e anunciai a meus irmãos,
          G            Am
Que se dirijam à galiléia.
Am
Eis que eu estou convosco!
                      G
Eis que eu estou convosco!
          Am
Todos os dias
E
Até o fim do mundo,
               Am
Até o fim do mundo.

Am
Ide e anunciai a meus irmãos...
Am
Eis que eu estou convosco!.', '', 'Cifra Club', 'https://www.cifraclub.com.br/caminho-neocatecumenal/ide-e-anunciai-a-meus-irmaos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fe2b5438-5b37-5304-8f91-73680ac0b293', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'final', 17, 'ebe2802c-e9e9-5476-9bc2-050e37a875fb', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('52120a6b-3f9d-57db-b904-a6cfbb7fbfdb', 'Vamos em Paz', 'Marcelo J. Oliveira', 'E', 'Tom: E

 E        A           G#m          C#m
Vamos em paz e que o Senhor nos acompanhe
         A         G#m        C#m
Ele nos deu a sua graça e seu amor
                   F#m        B7                  C#m
Que Ele volva para nós o seu olhar e guie a nossa vida
             F#m      B7              C#m
Nossas boas obras bendigam e louvem a Deus

[Refrão]
           F#m  B7                    C#m
Vou testemunhar aquilo que eu experimentei
            F#m         B7              C#m
A graça e o amor que o Senhor em mim derramou
           A    B7         C#m
Quero anunciar que a sua presença é real
       F#m  B7      C#m  A
E proclamar que Ele vive', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-j-oliveira/vamos-em-paz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('291f6632-c598-5f57-aa7e-2ff7dc77ad10', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'final', 18, '52120a6b-3f9d-57db-b904-a6cfbb7fbfdb', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '930b629b-a633-5ba1-9ae8-2d24fc3bb999'; -- deve dar 19

-- Repertório 2027-06-20 — 12º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/junho/2027-06-20.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('454f6252-9261-5e48-b7dc-e30fc76f514b', '2027-06-20', '19:00', '12º Domingo do Tempo Comum', 'verde', '1ª Leitura: Jó 38,1.8-11 · Salmo: Sl 106 — refrão: Dai graças ao Senhor, porque ele é bom, porque eterna é a sua misericórdia! · 2ª Leitura: 2Cor 5,14-17 · Evangelho: Mc 4,35-41') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a5f81388-4722-53ee-9fff-1acc1e208a91', 'O Senhor É a Força de Seu Povo', 'André Zamur', 'G', 'Tom: G

[Refrão]
G/A D9       Em7          D9
O Senhor é a força de seu povo,
     Bm/D        G/B          A4   A
Fortaleza e salvação do seu ungido.
A4        G           A/G         F#m7       Bm   Bm/A
Salvai, Senhor, vosso povo, abençoai vossa herança
       Em7      A9               G      D
E governai para sempre os vossos servos.

[Estrofe 1]
       D                         A
Eu vos amo, ó Senhor! Sois minha força,
      Em           A            D
Minha rocha, meu refúgio e salvador!
  D                                Bm
Ó meu Deus, sois o rochedo que me abriga,
      D                     A
Minha força e poderosa salvação,
           Em                  A     D
Sois meu escudo e proteção: em vós espero!

[Refrão]
G/A D9       Em7          D9
O Senhor é a força de seu povo,
     Bm/D        G/B          A4   A
Fortaleza e salvação do seu ungido.
A4        G           A/G         F#m7       Bm   Bm/A
Salvai, Senhor, vosso povo, abençoai vossa herança
       Em7      A9               G      D
E governai para sempre os vossos servos.

[Estrofe 2]
       D                         A
Invocarei o meu Senhor: a Ele a glória!
      Em           A            D
E dos meus perseguidores serei salvo!
       D                         A
Ondas da morte me envolveram totalmente,
      Em           A            D
E as torrentes da maldade me aterraram;

[Refrão]
G/A D9       Em7          D9
O Senhor é a força de seu povo,
     Bm/D        G/B          A4   A
Fortaleza e salvação do seu ungido.
A4        G           A/G         F#m7       Bm   Bm/A
Salvai, Senhor, vosso povo, abençoai vossa herança
       Em7      A9               G      D
E governai para sempre os vossos servos.

[Estrofe 3]
       D                         A
Ao Senhor eu invoquei na minha angústia
      Em           A            D
E elevei o meu clamor para o meu Deus.
       D                         A
Lá do alto Ele estendeu a sua mão
      Em           A            D
E das águas mais profundas retirou-me.

[Refrão]
G/A D9       Em7          D9
O Senhor é a força de seu povo,
     Bm/D        G/B          A4   A
Fortaleza e salvação do seu ungido.
A4        G           A/G         F#m7       Bm   Bm/A
Salvai, Senhor, vosso povo, abençoai vossa herança
       Em7      A9               G      D
E governai para sempre os vossos servos.', '', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/o-senhor-e-a-forca-de-seu-povo', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a1b3c0c8-4c9e-50aa-aa06-84ef91052e24', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'entrada', 0, 'a5f81388-4722-53ee-9fff-1acc1e208a91', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bca067db-7be9-5f6a-ab3f-5f7981575aa3', 'O Povo de Deus', 'Pe. Zezinho', 'Bb', 'Tom: Bb

[Estrofe 1]
           Bb                F7              Cm   F7           Bb   F7
O povo de Deus no deserto andava, mas à sua frente alguém caminhava
           Bb               F7                Cm   F7            Bb
O povo de Deus era rico em nada, só tinha esperança e o pó da estrada

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm                 Cm   F7         Bb
Somente a tua graça me basta e mais nada

[Estrofe 2]
           Bb              F7             Cm     F7          Bb     F7
O Povo de Deus também vacilava, e às vezes custava a crer no amor
           Bb               F7             Cm    F7      Bb
O Povo de Deus, chorando rezava, pedia perdão e recomeçava

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm               Cm    F7           Bb
Perdoa se às vezes não creio em mais nada

[Estrofe 3]
           Bb               F7            Cm    F7          Bb  F7
O Povo de Deus também teve fome e Tu lhe mandaste o pão lá do céu
           Bb                F7                Cm     F7            Bb
O Povo de Deus, cantando, deu graças, provou teu amor, teu amor que não passa

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm                 Cm   F7         Bb
Tu és alimento na longa jornada!

[Estrofe 4]
           Bb                F7             Cm    F7           Bb   F7
O Povo de Deus ao longe avistou a terra querida que o Amor preparou
           Bb                F7                Cm     F7            Bb
O Povo de Deus corria e cantava e, nos seus louvores, Teu poder proclamava

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm                Cm    F7         Bb
Cada dia mais perto da terra esperada! (3x)', 'https://www.youtube.com/watch?v=CtVUwNdbaKQ', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/o-povo-de-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b8d58d2-0618-589c-baaf-7547f1df8cf0', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'entrada', 1, 'bca067db-7be9-5f6a-ab3f-5f7981575aa3', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b4dc4530-cedb-5bfb-beb3-c50a5341649f', 'Alegrai-vos Sempre no Senhor', 'Pe. Joãozinho', 'C', 'Tom: C

[Refrão]
C            F            C  G
Alegrai-vos sempre no Senhor
C            F      G     C   G
Alegrai-vos sempre no Senhor     (2x)

[Estrofe]
C              F
Não vos inquieteis com nada
C        F              G
em toda circunstância, orai ao Senhor
Am      Em       Am              Em          F
Apresentai a Deus as vossas preocupações com orações
Dm              Bb      G
Suplicas e louvor

[Final]
C           F         C                  F          G
E a paz do nosso Deus, maior que toda inteligência, há de guardar
Am     Em       Am       Em              F             Dm
Vossos corações, vossos pensamentos, em Jesus Cristo, Nosso
 Bb   G
Senhor...', 'https://www.youtube.com/watch?v=0UWPYgQR63w', 'Cifra Club', 'https://www.cifraclub.com.br/agnus-dei/alegrai-vos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('992f29cf-3186-5ff3-abaf-5b19e2b00138', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'entrada', 2, 'b4dc4530-cedb-5bfb-beb3-c50a5341649f', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15251a23-4a58-5717-bc24-3f434c7381d1', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9d1e02fc-db27-5199-8e3b-2f2e3a4474ca', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('afd60f03-d3f0-56b7-9c5f-70181d681bc5', 'Pão e Vinho', 'Ministério Amor e Adoração', 'A', 'Tom: A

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('151651f6-4615-592d-9f3e-ef2d91b1270a', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'oferendas', 5, 'afd60f03-d3f0-56b7-9c5f-70181d681bc5', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5cd78f1d-238f-5958-bd6d-aae854357018', 'Pão do Céu', 'Banda Rezza', 'G', 'Tom: G

[Intro] G  Bm  Em  Bm  C7+  F7+  Am  Dsus4

   G                         Em
Saberemos repartir o que nos destes
      C            G   D
Saberemos ser generosos
   G                Em
Assim seremos felizes
        C        G
Cheios do espírito
       Am
Como Vosso Filho
   C          D4  D  D/C
Doados no amor

G9/B                 C7+
E será este pão do céu
G9/B                 D/E  Em
E será este vinho Divinal
         C9
Que nos mostrarão
         G          F7+  D/F#
O que queres afinal

   G           Em
Servir sempre mais
   C9                 G9/B  B9/D#
Sem olhar a quem, sem olhar a quem
Em                 C
Amando não só os nossos
   G
Mas indo bem mais
     D4       D  D/C
Bem mais além

G9/B                 C7+
E será este pão do céu
G9/B                 D/E  Em
E será este vinho Divinal
         C9
Que nos mostrarão
         G          F7+  D/F#
O que queres afinal
Entregar todo nosso ser
Como velas no altar
Sendo testemunhas
Do Teu amor infinito', '', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/09/pao-do-ceu-banda-rezza.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7cc35b76-c9ab-5785-9f5b-21de8af833b3', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'oferendas', 6, '5cd78f1d-238f-5958-bd6d-aae854357018', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4a761fec-4f25-5dc1-8ddf-0c5e06dee565', 'Bendito Sejas, Senhor', 'Frei Fabretti', 'C', 'Tom: C

[Estrofe 1]
 C                Em
Bendito sejas, Senhor
      F          D7       G
Pelo trigo que a terra gerou
E7                  Am
Agora é pão neste altar
    D7                   G
Presente do teu grande amor

[Refrão]
C          Am        Em
Eis nossa oferta, Senhor
    F        A°     C  Am
Da vida que a vida contém
Dm       Fm  C        Am
Ao proclamar o teu louvor
     D7       G7          C
Num gesto de amor, Paz e Bem!

[Estrofe 2]
 C                Em
Bendito sejas, Senhor
      F           D7        G
Pela vinha que em ramos floriu
E7                Am
Uva brotou deste chão
    D7                 G
E assim doce vinho surgiu

[Refrão]
C          Am        Em
Eis nossa oferta, Senhor
    F        A°     C  Am
Da vida que a vida contém
Dm       Fm  C        Am
Ao proclamar o teu louvor
     D7       G7          C
Num gesto de amor, Paz e Bem!

[Estrofe 3]
 C                  Em
Junto do vinho e do pão
       F       D7       G
Nossa vida oferenda se faz
E7               Am
Para depois repartir
   D7                  G
Na ceia feliz deste altar

[Refrão]
C          Am        Em
Eis nossa oferta, Senhor
    F        A°     C  Am
Da vida que a vida contém
Dm       Fm  C        Am
Ao proclamar o teu louvor
     D7       G7          C
Num gesto de amor, Paz e Bem!', '', 'Cifra Club', 'https://www.cifraclub.com.br/frei-fabretti/bendito-sejas-senhor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('586038dc-02e2-568e-b079-a337d0138237', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'oferendas', 7, '4a761fec-4f25-5dc1-8ddf-0c5e06dee565', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6134867f-312d-51eb-933a-913daf6bddf7', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7451ed56-6bab-5698-b773-86598a23d449', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dd1d210f-9a5e-538f-935b-30ccbf0225c1', 'Tão Sublime Sacramento', 'Músicas Católicas', 'D', 'Tom: D

[Intro] D

A7    D       G    A
Tão sublime sacramento
    G      A7     D
Adoremos neste altar
A7    D       G     A
Pois o Antigo Testamento
    G       A7    D
Deu ao Novo seu lugar
A7    D       A7    A
Venha a fé, por suplemento
G      D     Gm  A7   D
Os sentidos completar

A7    D          G     A
Ao eterno Pai cantemos
    G      A7        D
E a Jesus, o Salvador
A7    D          G     A
Ao Espírito exaltemos
    G      A7        D
Na Trindade eterno amor
A7   D      A7       D
Ao Deus uno e trino demos
G      D     Gm  A7  D
A alegria do louvor
A7    D     A7  D
Amém! Amém!', 'https://www.youtube.com/watch?v=1_O-Udi_bn0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/tao-sublime-sacramento/indefinida-3/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a106b9e9-2c55-5af3-915b-fc8952711eaa', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'comunhao', 10, 'dd1d210f-9a5e-538f-935b-30ccbf0225c1', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('43d1b810-e989-5e68-ad4a-e47c6371185d', 'Pão da Vida (Na Comunhão, Jesus Se Dá no Pão)', 'Católica Jovem', 'E', 'Tom: E

[Intro] E  A9  A
        D  D9  B7

[Estrofe 1]
E       A/E     E          A/E
Na Comunhão, Jesus Se dá no pão
      E      C#m7          D  B7(4)  B7
O cordeiro imolado é refeição
E         A/E       E       A/E
Nosso alimento de amor e salvação
    E          C#m7           D    B7(4)
Em torno deste altar somos irmãos

[Refrão]
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor

[Estrofe 2]
E                A        E            A
Toma e come, isto é o Meu corpo que do trigo se faz pão, é
D  B7
refeição
E                A              E                    A
Na Eucaristia o vinho se torna sangue, verdadeira bebida, nossa
D  B7
Alegria

[Refrão]
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/catolica-jovem/pao-da-vida-na-comunhao-jesus-se-da-no-pao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2cad58fd-503c-5271-9335-c107384a4824', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'comunhao', 11, '43d1b810-e989-5e68-ad4a-e47c6371185d', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8c9f48b9-205b-50f3-9a2a-f8c00167d960', 'Vós Nos Destes, Senhor', 'Frei Wanderson Luiz', 'Eb', 'Tom: Eb

[Refrão]
Eb      Eb°       Eb    Cm D    D7 Gm  E°
VÓS NOS DESTES, SENHOR, O  PÃO  DO CÉU
       Fm  D°       Cm
QUE CONTÉM TODO O SABOR
Ab     Eb/G        Bb7 Eb
E SATISFAZ  TODO O PALADAR. (BIS)

[Estrofe 1]
   Eb                             Bb
TUDO AQUILO QUE OUVIMOS E APRENDEMOS
  Ab                              Eb/G
E TRANSMITIRAM PARA NÓS OS NOSSOS PAIS,
Ab                         Bb     Cm
NÃO HAVEREMOS DE OCULTAR A NOSSOS FILHOS,
Fm           Bb7            Eb
MAS À NOVA GERAÇÃO NÓS CONTAREMOS.

[Refrão]
Eb      Eb°       Eb    Cm D    D7 Gm  E°
VÓS NOS DESTES, SENHOR, O  PÃO  DO CÉU
       Fm  D°       Cm
QUE CONTÉM TODO O SABOR
Ab     Eb/G        Bb7 Eb
E SATISFAZ  TODO O PALADAR. (BIS)

[Estrofe 2]
   Eb                             Bb
AS GRANDEZAS DO SENHOR E SEU PODER
  Ab                              Eb/G
AS MARAVILHAS QUE POR NÓS REALIZOU;
Ab                         Bb     Cm
UM PRECEITO EM JACÓ ELE ORDENOU,
Fm           Bb7            Eb
UMA LEI INSTITUIU EM ISRAEL.

[Refrão]
Eb      Eb°       Eb    Cm D    D7 Gm  E°
VÓS NOS DESTES, SENHOR, O  PÃO  DO CÉU
       Fm  D°       Cm
QUE CONTÉM TODO O SABOR
Ab     Eb/G        Bb7 Eb
E SATISFAZ  TODO O PALADAR. (BIS)

[Estrofe 3]
   Eb                             Bb
ORDENOU, ENTÃO, ÀS NUVENS LÁ DOS CÉUS,
  Ab                              Eb/G
E AS COMPORTAS DAS ALTURAS FEZ ABRIR;
Ab                         Bb     Cm
FEZ CHOVER-LHES O MANÁ E ALIMENTOU-OS,
Fm           Bb7            Eb
E LHES DEU PARA COMER O PÃO DO CÉU.

[Refrão]
Eb      Eb°       Eb    Cm D    D7 Gm  E°
VÓS NOS DESTES, SENHOR, O  PÃO  DO CÉU
       Fm  D°       Cm
QUE CONTÉM TODO O SABOR
Ab     Eb/G        Bb7 Eb
E SATISFAZ  TODO O PALADAR. (BIS)

[Estrofe 4]
   Eb                             Bb
O HOMEM SE NUTRIU DO PÃO DOS ANJOS,
  Ab                              Eb/G
E MANDOU-LHES ALIMENTO EM ABUNDÂNCIA;
Ab                         Bb     Cm
ELES COMERAM E BEBERAM À VONTADE;
Fm           Bb7            Eb
O SENHOR SATISFIZERA OS SEUS DESEJOS.

[Refrão]
Eb      Eb°       Eb    Cm D    D7 Gm  E°
VÓS NOS DESTES, SENHOR, O  PÃO  DO CÉU
       Fm  D°       Cm
QUE CONTÉM TODO O SABOR
Ab     Eb/G        Bb7 Eb
E SATISFAZ  TODO O PALADAR. (BIS)', '', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/506-vos-nos-destes-senhor-frei-wanderson-luiz', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d654c47f-223f-5f70-8539-d3492169a35e', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'comunhao', 12, '8c9f48b9-205b-50f3-9a2a-f8c00167d960', 'Eb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8519b094-ba83-54b2-ade1-ffa3cfd2cf4d', 'Eu Te Louvarei, Senhor', 'Músicas Católicas', 'A', 'Tom: A

[Estrofe 1]
A  C#m  D  Dm  A  E
Eu te louvarei Senhor, de todo meu coração
A  C#m  D  Dm  A
Eu te louvarei Senhor, de todo meu coração
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores

[Estrofe 2]
A  C#m  D  Dm  A  E
Eu te bendirei Senhor, de todo meu coração
A  C#m  D  Dm  A
Eu te bendirei Senhor, de todo meu coração
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores

[Estrofe 3]
A  C#m  D  Dm  A  E
Eu te exaltarei Senhor, de todo meu coração
A  C#m  D  Dm  A
Eu te exaltarei Senhor, de todo meu coração
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores', '', 'CifraNET', 'https://www.cifranet.com.br/repertorio-pdf.php?slug=corpus-christi', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1a9e11fe-3602-5520-b4a0-201efcabd5f5', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'pos-comunhao', 13, '8519b094-ba83-54b2-ade1-ffa3cfd2cf4d', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2eaac6b7-bcaa-5afd-be17-b41410c719b4', 'Deus Está Aqui', 'Músicas Católicas', 'C', 'Tom: C

[Intro] G7  C  G7  Am  C7  F  G7

[Estrofe 1]
C      G  Am7  C  G
Deus está aqui, sim, Ele está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir

[Estrofe 2]
C      G  Am7  C  G
Jesus está aqui, sim, Ele está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir

[Estrofe 3]
C      G  Am7  C  G
Maria está aqui, sim, ela está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir', 'https://www.youtube.com/watch?v=HQbOtM6vFJs', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/1169035/letra/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f37e6183-6603-5ff6-99cb-f6bb1eb67eda', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'pos-comunhao', 14, '2eaac6b7-bcaa-5afd-be17-b41410c719b4', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a1725f53-59bf-5cd8-95e7-b9f3af3203ef', 'O Senhor É Bom', 'Comunidade Católica Colo de Deus', 'C', 'Tom: C

[Intro] F/A  C  G7/4

F/A      C    G7/4
O Senhor é bom
      F/A C G7/4
Ele é bom
F/A   C       G7/4
O Senhor é bom
      F/A C G7/4
Ele é bom

  F    C   Am7       G7/4
Eterna é a sua misericórdia
  F    C   Am7        G7/4
Eterna é a sua misericórdia
  F    C   Am7      G7/4
Eterna é a sua misericórdia
      F/A C  G7/4
Ele é bom', 'https://www.youtube.com/watch?v=5uE5S-fYjD0', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-colo-de-deus/o-senhor--bom/acustico-2018.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f6526a45-04da-5627-9cc3-420eec56eae4', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'pos-comunhao', 15, 'a1725f53-59bf-5cd8-95e7-b9f3af3203ef', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9756a6b2-148c-5dd1-9fc2-e5fbb1efe952', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'final', 16, '52120a6b-3f9d-57db-b904-a6cfbb7fbfdb', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('487237fe-702c-5eb8-8c04-0dbe8bc1dc97', 'Envia-me, Senhor', 'Juventude Missionária', 'D', 'Tom: D

[Primeira Parte]
        D        F#m    Bm          G        Em            A            D
Foi meu Deus quem me chamou, me escolheu, me quis, me consagrou, para anunciar ao
 F#m        Bm   Bm/A          G   Em        A      A4       D       A4
mundo o seu grande amor e respondi: Aqui eu estou, envia-me Senhor! (2x)

[Segunda Parte]
    D        F#m       Bm            G     Em       A       D       F#m        Bm
O mundo precisa conhecer Jesus. O amor precisa ser amado. A minha alegria está em te
  G          Em         A           D     A4
servir. Te anunciar é o meu maior prazer.

[Refrão]
    D         F#m     Bm        G        Em          A        D        F#m
A minha vocação é o amor, servir a Deus nas pequenas coisas. E se ao mundo o
Bm          G         Em                A          D    A4
Senhor me enviar, não hesitarei, vou pra onde me mandar.

[Refrão]
        D        F#m    Bm          G        Em            A            D
Foi meu Deus quem me chamou, me escolheu, me quis, me consagrou, para anunciar ao
 F#m        Bm   Bm/A          G   Em        A      A4       D       A4
mundo o seu grande amor e respondi: Aqui eu estou, envia-me Senhor!

[Final — um tom acima]
      E         G#m    C#m          A        F#m           B            E
Foi meu Deus quem me chamou, me escolheu, me quis, me consagrou para anunciar
   G#m        C#m                 A  F#m        B            E
ao mundo o seu grande amor e respondi: Aqui eu estou, envia-me Senhor!
F#m    B         E
Envia-me Senhor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/juventude-missionaria/envia-me-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9b26ddef-bd74-5442-87c8-7b3995803815', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'final', 17, '487237fe-702c-5eb8-8c04-0dbe8bc1dc97', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2195a11c-eff8-51f0-987e-d13ec8676ce2', 'Que o Senhor Te Abençoe', 'Músicas Católicas', 'D', 'Tom: D

D                  A
Que o Senhor te abençoe e te guarde
                         G A  D    D7
Que o Senhor te mostre a sua face
     G            A         D              Bm       Em
E conceda-te sua graça o Senhor volte seu rosto para Ti
      G     A    D
E te dê a sua paz', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/que-o-senhor-te-abencoe/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('347ef5fb-c3d1-5198-853f-4068962f09ed', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'final', 18, '2195a11c-eff8-51f0-987e-d13ec8676ce2', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '454f6252-9261-5e48-b7dc-e30fc76f514b'; -- deve dar 19

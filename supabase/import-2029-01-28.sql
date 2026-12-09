-- Repertório 2029-01-28 — 4º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/janeiro/2029-01-28.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('ce6177b3-a1e7-581d-beec-b42fc415e02d', '2029-01-28', '19:00', '4º Domingo do Tempo Comum', 'verde', '1ª Leitura: Sf 2,3; 3,12-13 · Salmo: Sl 145(146) — refrão: Felizes os pobres em espírito, porque deles é o Reino dos Céus. · 2ª Leitura: 1Cor 1,26-31 · Evangelho: Mt 5,1-12') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('04e5e038-ba07-5d4a-9884-3243dbcb0b89', 'Bem-Aventurados', 'Marcos da Matta e Cristiane da Matta', 'C', 'Tom: C

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 1]
                             Am                          Dm              G7
Os pobres de espírito. Quem constrói comunidade
              F                         C              Dm          C
para quem seu Deus é tudo. É valor  absoluto.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 2]
                          Am                  Dm                        G7
Aquele que é aflito. Com as dores do desprezado.
                 F                  C                       Dm                    C
Todo aquele que é manso. Quer os povos apaziguados.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 3]
                               Am                  Dm                  G7
Quem tem misericórdia Compreende os limitados.
                    F                       C                   Dm                C
Quem perdoa sempre e sempre e consola os cansados.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 4]
                           Am                Dm                        G7
O puro de coração Que no bem sempre acredita.
                F                     C           Dm                         C
Quem é reto na intenção e sincero com seu irmão.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.', 'https://www.youtube.com/watch?v=wUnb-eKhdjQ', 'YouTube — descrição do vídeo (Joelma Datovo)', 'https://www.youtube.com/watch?v=wUnb-eKhdjQ', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7697cfb-3a19-54b6-8de0-0c2de756c7a3', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'entrada', 0, '04e5e038-ba07-5d4a-9884-3243dbcb0b89', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fdf681e1-979e-590b-99c4-19c6a281e09a', 'Senhor, Se Tu Me Chamas', 'Frei Luiz Carlos Susin', 'D', 'Tom: D

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G        A
1. Profetas te ouviram e seguiram tua voz;
  Em          A7                  D
Andaram mundo afora e pregaram sem temor.
     G           Em          A7         D
Seus passos tu firmaste sustentando seu vigor.
Bm          Em          A7               D
Profeta tu me chamas: Vê, Senhor, aqui estou.

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G          A
2. Nos passos do teu Filho toda a Igreja também vai,
  Em          A7                  D
Seguindo teu chamado de ser santo qual Jesus.
     G           Em      A7         D
Apóstolos e mártires se deram sem medir;
Bm          Em        A7               D
Apóstolo me chamas: Vê, Senhor, estou aqui.

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G        A
3. Os séculos passaram, não passou porém tua voz
  Em          A7                  D
Que chama ainda hoje, que convida a te seguir.
     G           Em          A7         D
Há homens e mulheres que se amam mais que a si.
Bm          Em          A7               D
E dizem com firmeza: Vê, Senhor, estou aqui.', 'https://www.youtube.com/watch?v=5KkzmL3x-4g', 'Música Católica', 'https://musicacatolica.com.br/cantosmissa/cifra/senhor-se-tu-me-chamas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8b53805f-b313-58b9-a882-0f32296dbe60', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'entrada', 1, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9e85e8e3-3602-53c1-8be8-a51aff4a6cd1', 'Vinde, Adoremos a Deus', 'Gílson Celerino', 'Bb', 'Tom: Bb

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

              Bb               F    Bb
1. VINDE, EXULTEMOS DE ALEGRIA NO SENHOR,
  C                  C7      F
ACLAMEMOS O ROCHEDO QUE NOS SALVA!

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

         Bb                 F      Bb
2. AO SEU ENCONTRO CAMINHEMOS COM LOUVORES
      C                   C7   F
E COM CANTOS DE ALEGRIA O CELEBREMOS!

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

       Bb                  F    Bb
3. NA VERDADE, O SENHOR É O GRANDE DEUS,
         C                       C7     F
O GRANDE REI, MUITO MAIOR QUE OS DEUSES TODOS.

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

       Bb                    F      Bb
4. TEM NAS MÃOS AS PROFUNDEZAS DOS ABISMOS,
       C                   C7     F
E AS ALTURAS DAS MONTANHAS LHE PERTENCEM.

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

         Bb                    F      Bb
5. GLÓRIA AO PAI E AO FILHO E AO ESPÍRITO SANTO.
C                              C7       F
COMO ERA NO PRINCÍPIO, AGORA E SEMPRE. AMÉM.

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/vinde-adoremos-a-deus-gilson-celerino/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d6cecd84-3f6d-5ad5-847f-170d33f428bb', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'entrada', 2, '9e85e8e3-3602-53c1-8be8-a51aff4a6cd1', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('84839c01-190b-556c-b759-efe3edfc9412', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cc38d02c-6ea5-53df-b3da-6c748acdc969', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e665c66f-c571-50a3-858b-f17cf1de534a', 'Minha Oferta', 'Voz de Deus', 'A', 'Tom: A

Intro: G5(9)   F#m7   E/G#   A9   A/B

    E
Estendo minhas mãos agora
    F#m/E        B/D#
Na tua direção Senhor
    F#m7          B/D#          E        D/E     E7
Em tuas mãos agora entrego a minha oferta
    A             B/A
E junto deste pão e vinho
 G#m7                 C#m7
Senhor está meu coração

 F#m7   E/G#   A9   A/B     E       A/B
Minha vida venho te entregar
    E                       C#m7
Aceita nossa humanidade
    F#m7                         B
Que sofre a dor da solidão
    F#m7                       B/D#           E     D/E    E7
E o grito deste nosso povo que clama justiça
    A             B/A
Transforma o meu egoísmo
   G#m7             C#m7
Em grandes gestos de amor
 F#m7    E/G#   A9   A/B      E          D/E
É o que peço agora meu Senhor
Eb/E       A7M                  E/G#    F#m7
Recebe Senhor tudo que há em meu coração
    B/A   G#m7      G#7(#5)       C#m7
A minha alegria, minha dor, minha canção
 C#7/9-   F#m4/7                      A/B
Recebe Senhor em teu santo altar
            B      E      Bm7
A oferta do meu coração
 A#4+/7    A7M                         F#m7
Recebe Senhor a humanidade em seu sofrer
    B/A              G#m7       G#5+/7      C#m7
A dor de quem sofre por não ter o que comer
 C#7/9-   F#m4/7   E/G#   A   F#/Bb   B4       B       E
Recebe Senhor em teu santo altar e dá-nos sempre a tua paz

Solo:
E   E7/9+   E7/9-   A7+/9   F#m4/7   C#m7   D7+
D#m5-/7   G#4+/7   G#7/9   C#7+   F#m7/9   A/B   E', 'https://www.youtube.com/watch?v=K4L8PdZaQiI', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/07/minha-oferta-voz-de-deus.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff5ad85d-c482-520c-9b61-024fedca789f', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'oferendas', 5, 'e665c66f-c571-50a3-858b-f17cf1de534a', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('32aed83f-8692-5a33-8cab-dedd762b2050', 'A Mesa Santa', 'Irmã Custódia Maria Cardoso — letra: Pe. Almir G. dos Reis, música: Fr. Valtair Francisco da Silva', 'Bb', 'Tom: Bb
Capotraste: 1ª casa

Intro: D   E   F#m   C#m   D   E7   A

A       F#m             C#m
A mesa santa que preparamos
             D       E        A
Mãos que se elevam a Ti, ó Senhor
         F#m               C#m
O pão e o vinho, frutos da Terra
         D        G#        C#
Duro trabalho, carinho e amor

D    E    F#m          C#m
Ô, ô, ô, recebe, Senhor
D    E       E7         A
Ô, ô, recebe, Senhor

         F#m                C#m
Flores, espinhos, dor e alegria
             D       E          A
Pais, mães e filhos diante do altar
         F#m             C#m
A nossa oferta em nova festa
         D          G#          C#
A nossa dor vem, Senhor, transformar

D    E    F#m          C#m
Ô, ô, ô, recebe, Senhor
D    E       E7         A
Ô, ô, recebe, Senhor

       F#m             C#m
A vida nova, nova família
          D        E         A
Que celebramos aqui tem lugar
       F#m                C#m
Tua bondade vem com fartura
        D       G#          C#
É só saber reunir, partilhar

D    E    F#m          C#m
Ô, ô, ô, recebe, Senhor
D    E       E7         A
Ô, ô, recebe, Senhor', 'https://www.youtube.com/watch?v=Q6CiguAG0bo', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/09/mesa-santa-que-preparamos.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d4d20f25-68e7-56d0-bff9-de32c4b97d9f', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'oferendas', 6, '32aed83f-8692-5a33-8cab-dedd762b2050', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7290787-ffac-52b5-a076-ce68d86c4e30', 'Minha Vida Tem Sentido', 'Pe. Zezinho, SCJ', 'D', 'Tom: D

[Intro] D  A  D  A

       D    A     D
Minha vida tem sentido
Bm      Em         A7      D  A7
  Cada vez que eu venho aqui
      D      A    D    Bm
E te faço o meu pedido
          Em    A7     D A7
De não me esquecer de ti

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

          D           A7
Eu te ofereço vinho e pão
         Em     A7    D  A
Eu te ofereço o meu amor
        D             A7
Eu te ofereço vinho e pão
         Em     A7    D
Eu te ofereço o meu amor', 'https://www.youtube.com/watch?v=IwLl4_Z6TTk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/minha-vida-tem-sentido/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9aea0aa-0618-58b8-9cbd-33ff989dac40', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'oferendas', 7, 'f7290787-ffac-52b5-a076-ce68d86c4e30', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a97c2801-2047-574a-a3df-81b7d4795ba5', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7b17737e-7244-51a7-a173-b02d8193aa47', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('25de38a9-6404-5139-a781-824b928b46fb', 'Bem-Aventurados os que têm um coração de pobre', 'Frei Joel Postma', 'E', 'Tom: E

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 1]
                    E                                        B
1 - Senhor Deus, a vós elevo minha alma
                    C#m                  G#m               C#m
Em vós confio: Que eu não seja envergonhado!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 2]
                E                                              B
2 - Mostrai-me, ó Senhor, vossos caminhos
       C#m               G#m                C#m
E fazei-me conhecer a vossa estrada!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 3]
                        E                                             B
3 - Vossa verdade me oriente e me conduza
       C#m                  G#m            C#m
Porque sois o Deus da minha salvação!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 4]
                  E                                                     B
4 - Recordai, Senhor meu Deus, vossa ternura
      C#m               G#m                 C#m
E a vossa compaixão que são eternas!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 5]
                 E                                  B
5 - O Senhor é piedade e retidão
             C#m                G#m                  C#m
E reconduz ao bom caminho os pecadores

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 6]
                E                                       B
6 - Ele dirige os humildes na justiça
          C#m                G#m               C#m
E aos pobres ele ensina o seu caminho

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 7]
                 E                                                  B
7 - O Senhor se torna íntimo aos que o temem
          C#m           G#m           C#m
E lhes dá a conhecer sua Aliança

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!', 'https://www.youtube.com/watch?v=T2VRRCw3LjU', 'YouTube — descrição do vídeo (Priscila Souza)', 'https://www.youtube.com/watch?v=T2VRRCw3LjU', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2bddd2d5-3e6b-5a7f-8417-d3f95a8ea118', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'comunhao', 10, '25de38a9-6404-5139-a781-824b928b46fb', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('896d6847-7ef9-5a05-8ee4-b98146713e82', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'comunhao', 11, '9998937d-2fac-5192-ad8f-81c85a569aa5', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('99cfbe05-31a1-5c1c-ba04-079a6acd8148', 'É Bom Estarmos Juntos', 'Ir. Míria T. Kolling', 'Bb', 'Tom: Bb

Bb        A7    Dm      Eb   F        Bb
1. É bom estarmos juntos à mesa do Senhor
    C7          F      C7    C7/G    F
E unidos na alegria, partir o Pão do Amor
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

   Bb      A7     Dm        Eb    F     Bb
2. Embora sendo muitos, é um o nosso Deus
    C7           F         C7              F
Com Ele, vamos juntos, seguindo os passos seus
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

    Bb       A7 Dm       Eb    F      Bb
3. Formamos a Igreja, o Corpo do Senhor
       C7          F      C7          F
Que em nós o mundo veja a luz do seu amor
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

       Bb          A7  Dm       Eb      F       Bb
4. Foi Deus quem deu outrora ao povo o pão do céu
  C7          F    C7            F
Porém, nos dá agora o próprio Filho seu
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

    Bb       A7      Dm        Eb        F    Bb
5. Será bem mais profundo o encontro: a comunhão
    C7          F     C7            F
Se formos para o mundo sinal de salvação
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

     Bb       Am  Dm   Eb     F      Bb
6. Nossa Eucaristia ajude a sustentar
     C7           F     C7            F
Quem quer no dia-a-dia o amor testemunhar
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão', 'https://www.youtube.com/watch?v=aM1wWNKjt3Q', 'Cifras.com.br', 'https://www.cifras.com.br/cifra/irma-miria-t-kolling/e-bom-estarmos-juntos', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e4cf8567-6337-5a1c-b9ce-bbed4a61c01f', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'comunhao', 12, '99cfbe05-31a1-5c1c-ba04-079a6acd8148', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5b162452-89bd-55c5-a18e-3f7aba9973d3', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'pos-comunhao', 13, '6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('397632f8-efd6-5752-8f8c-57ec3837579a', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'pos-comunhao', 14, 'd69bc9cf-9a2b-5ffd-b113-d9992200e85f', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Cantai ao Senhor', 'Vaninha', 'Em', 'Tom: Em

[Intro] Am  D/F#  G  Em
        Am7  B7  Em

    B7       Em              Am7
Cantai ao Senhor um cântico novo
             B7               Em
Cantai ao Senhor um cântico novo
                    E7      Am7
Cantai ao Senhor um cântico novo
            Em        B7     Em
Cantai ao Senhor, cantai ao Senhor

    B7      Em                  Am7
Porque Ele fez, Ele fará maravilhas
            B7               Em
Porque Ele fez, Ele fará maravilhas
                      E7      Am7
Porque Ele fez, Ele fará maravilhas
            Em        B7     Em
Cantai ao Senhor, cantai ao Senhor', 'https://www.youtube.com/watch?v=R7xTy_KzIGM', 'Cifra Club', 'https://www.cifraclub.com.br/vaninha/cantai-ao-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('16075b79-c7dd-5f75-a03b-68f808f9f967', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'pos-comunhao', 15, 'dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('98178450-7dd3-5842-9f94-7f3c167afa0b', 'Oração de São Francisco', 'Pe. Irala', 'Am', 'Tom: Am

  Am
Senhor
C             Dm             Am
Fazei-me um instrumento de vossa paz!
       Dm                 F      Am
Onde houver ódio, que eu leve o Amor
             Dm             F       Am
Onde houver ofensas, que eu leve o perdão
               C               G      Am
Onde houver discórdia, que eu leve a união
             C             Dm      Am
Onde houver dúvidas, que eu leve  a  fé
           Dm              F     Am
Onde houver erros, que eu leve a verdade
                Dm             F      Am
Onde houver desespero, que eu leve esperança
                C           G        Am
Onde houver tristeza, que eu leve   alegria
            C              Dm       E
Onde houver trevas, que eu leve  a  luz

  Am
Ó Mestre
  C            Am    Dm
Fazei que eu procure mais
  Am          E     Am     A7
Consolar, que ser consolado
      Dm         C             G
Compreender, que ser    compreendido
 C               Am
Amar,   que ser Amado
     E                Am    A7
Pois é dando, que se recebe
      Dm           C         G
É perdoando, que se é    perdoado
      C       E    Am
E é morrendo que se vive
        F     E7           Am
Para a vida eterna', 'https://www.youtube.com/watch?v=hUVQLlTjM6U', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6c2316be-c134-5d97-8b34-451755ce7af2', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'final', 16, '98178450-7dd3-5842-9f94-7f3c167afa0b', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
  (Ide  Anunciai)     Ide  Anunciai   OOOOOooooo   Ide  Anunciai', 'https://www.youtube.com/watch?v=QB5RcU9d1Dw', 'Música Católica', 'https://musicacatolica.com.br/elianaribeiro/cifra/eliana-ribeiro-ide-anunciai/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('834e4a56-7f4c-53ee-9874-02e250f0ade0', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'final', 17, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'Envia, Senhor, Operários para a Messe', 'Músicas Católicas', 'G', 'Tom: G

G                  C            G
1. Como membro desta Igreja Peregrina,
                           A7                 D7
Recebi de Jesus Cristo uma missão:
       G              C                 G
De levar a Boa Nova a toda gente,
Em     Am      D7              G      G7
A  Verdade  a Paz e o Perdão.

    C      D7        Bm  Em
Envia, envia, Senhor,
     Am      D7           G   G7
Operários para a messe.
     C       D7              Bm  Em
Escuta, escuta esta prece,
    Am            D7              G
Multidões te esperam, Senhor!

G                  C            G
2. Por caminhos tão difíceis
                           A7                 D7
Muita gente vai andando
       G              C                 G
Sem ter rumo e direção.
Em     Am      D7              G      G7
Não conhecem a verdade do Evangelho
Que liberta e dá força ao coração.

    C      D7        Bm  Em
Envia, envia, Senhor,
     Am      D7           G   G7
Operários para a messe.
     C       D7              Bm  Em
Escuta, escuta esta prece,
    Am            D7              G
Multidões te esperam, Senhor!

G                  C            G
3. A missão nos acompanha
                           A7                 D7
Dia a dia
       G              C                 G
Na escola, no trabalho e no lar.
Em     Am      D7              G      G7
Precisamos ser no mundo testemunhas
Pra que Deus possa em nós
Se revelar.

    C      D7        Bm  Em
Envia, envia, Senhor,
     Am      D7           G   G7
Operários para a messe.
     C       D7              Bm  Em
Escuta, escuta esta prece,
    Am            D7              G
Multidões te esperam, Senhor!', 'https://www.youtube.com/watch?v=cDNWdgT5ubE', 'E-Chords', 'https://www.e-chords.com/chords/catolicas/envia-senhor-operarios-para-a-messe', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ceee535f-93cb-5083-9a32-91ac5ac99e5b', 'ce6177b3-a1e7-581d-beec-b42fc415e02d', 'final', 18, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ce6177b3-a1e7-581d-beec-b42fc415e02d'; -- deve dar 19

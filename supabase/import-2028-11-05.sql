-- Repertório 2028-11-05 — Todos os Santos (branco) — 19 músicas
-- Gerado de repertorio-2028/novembro/2028-11-05.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', '2028-11-05', '19:00', 'Todos os Santos', 'branco', '1ª Leitura: Ap 7, 2-4. 9-14 · Salmo: Sl 23(24) — refrão: É assim a geração dos que procuram o Senhor! · 2ª Leitura: 1Jo 3, 1-3 · Evangelho: Mt 5, 1-12a') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8de3f4b1-9cb6-5f92-b4ff-d3afde7626f5', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'entrada', 0, '04e5e038-ba07-5d4a-9884-3243dbcb0b89', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2206db6a-23fd-5b49-a480-e37bc9faabc6', 'Senhor, quem entrará?', 'Pe. Zezinho', 'C', 'Tom: C

 C                   Am       Dm    G       C
 Senhor quem entrará no Santuário pra Te Louvar?
 C                   Am       Dm    G       C
 Senhor quem entrará no Santuário pra Te Louvar?
 C7               F     G             Em  Am
 Quem tem as mãos limpas, e o coração puro
              Dm     G         C
 Quem não é vaidoso e sabe amar
      C             Am          Dm    G      C
 Senhor eu quero entrar no Santuário pra Te Louvar
 C7              F    G             Em  Am
 Oh dai-me mãos limpas e um coração puro
             Dm     G         C
 Arranca vaidade ensina a Me amar
 C                   Am       Dm    G      C
 Senhor já posso entrar no Santuário pra te Louvar
C7               F     G             Em  Am
 Teu sangue me lava, Teu fogo me queima
              Dm     G         C
 O Espírito Santo inunda meu ser', 'https://www.youtube.com/watch?v=LrA4JDvoU9g', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/senhor-quem-entrara/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('91758bf3-db1c-56f7-aba4-2efc6cee872a', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'entrada', 1, '2206db6a-23fd-5b49-a480-e37bc9faabc6', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b520a7c8-be0d-5a72-bbc0-412c64be985d', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'entrada', 2, 'bca067db-7be9-5f6a-ab3f-5f7981575aa3', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('26c05677-40f9-5562-880f-f4d92cb02b19', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('84585db4-3417-57e4-ab03-580877320595', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'A Nossa Oferta Apresentamos no Altar', 'Maria de Fátima de Oliveira / Frei Joel Postma', 'C', 'Tom: C

[Intro] D#º  C/E  F  C  Dm  G4  C

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm   G        C
1. A chuva molhou a terra
   F         C/E     G4
O homem plantou um grão
    D#º       C/E     F C
A planta deu flor e frutos
     Dm      G7    C
Do trigo se fez o pão

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm      G     C
2. O homem plantou videiras
     F         C/E     G
Cercou-as com seu carinho
    D#º     C/E   F G
Da vinha brotou a uva
    Am     Dm    C
Da uva se fez o vinho

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm      G      C
3. Os frutos de nossa terra
      F         C/E     G
E as lutas dos filhos teus
   D#º     C/E   F C
Serão pela tua graça
    Dm         G7    C
Pão vivo que vem do céu

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

    Dm         G      C
4. Recebe, Pai nossas vidas
   F       C/E    G
Unidas ao pão e vinho
   D#º     C/E      F C
E vem conduzir teu povo
   Dm        G7      C
Guiando-o em teu caminho

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar', 'https://www.youtube.com/watch?v=iTc7lodG44s', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/a-nossa-oferta-apresentamos-apresentacao-das-oferendas/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('733587b3-8a05-5c91-9a51-09b7ff7d5ce6', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'oferendas', 5, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('51dfd2b5-f8be-59e8-b27e-c3af4184ea20', 'Bendito Sejais, Senhor', 'Hinário Litúrgico da CNBB (letra: Frei José Moacyr Cadenassi; música: Pe. Ney Brasil)', 'G', 'Tom: G

[Intro]
G  D  Em
C  Am  D

[Estrofe 1]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELO PÃO,
   Bm   Am   D
BENDITO PELO VINHO
   C               Bm Em
BENDITO SEJAIS, TAMBÉM
     Am    C    D G
PELA GRAÇA NO CAMINHO!

[Estrofe 2]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELA FÉ,
   Bm   Am   D
BENDITO PELA IGREJA,
   C               Bm Em
BENDITO SEJAIS, TAMBÉM,
     Am    C    D G
PELA FORÇA NA PELEJA!

[Estrofe 3]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELO AMOR,
   Bm   C    D
BENDITO PELA VIDA,
   C               Bm Em
BENDITO SEJAIS, TAMBÉM,
     Am      C    D G
PELAS NOSSAS MÃOS UNIDAS!', 'https://www.youtube.com/watch?v=drGFWzo7WsA', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/86-bendito-sejais-senhor-cantos-do-hinario-liturgico-da-cnbb', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4ec52d81-a626-500c-885e-eee90feab249', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'oferendas', 6, '51dfd2b5-f8be-59e8-b27e-c3af4184ea20', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('534df3df-7a49-5a44-acfc-ada386e6869f', 'Nossos Dons Apresentamos', 'Frei José Moacyr Cadenassi / Adenor Leonardo Terra', 'Dm', 'Tom: Dm
[Intro] Dm  G  Dm  Am  Dm Em  Dm  G Dm

        Dm    G    Dm
Nossos dons apresentamos
           Em     Am
Em memória do Cordeiro
    G    Dm         G
Revivemos os seus passos
        Dm   Am   Dm
Somos povo caminheiro

           F    C    Dm
Eis que o novo nascimento
     G       Dm
Da humana criatura
    F      C     Dm
É sinal da Páscoa nova
      G        Dm/A  Am
Nesta mesa já fulgura!

Dm            G    Dm
É feliz quem persevera
      Em           Am
Na justiça e na verdade
G             Dm    G
Espalhando o bom perfume
       Dm       Am   Dm
E o frescor da caridade!

        Dm    G       Dm
Nossa terra, grande ventre!
      Em        Am
É o lugar da esperança
        G    Dm    G
Somos todos cultivados
     Dm   Am   Dm
No jardim da Aliança!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/nossos-dons-apresentamos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a1b527ec-3585-53d6-bd8b-5fdc4fe6036f', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'oferendas', 7, '534df3df-7a49-5a44-acfc-ada386e6869f', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3dbc1927-bc94-5f6b-a09e-693899bbd52a', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6a7cf53-1d74-5096-ad9b-f6c729965248', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bb0e386a-3d32-5130-9c33-88b46d3e0d2c', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'comunhao', 10, '25de38a9-6404-5139-a781-824b928b46fb', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3c81baae-826b-5bd0-b625-d23e6b304df0', 'Fica Conosco, Senhor', 'Pe. João Carlos', 'G', 'Tom: G

[Intro] G7M  C9/G  G7M  C9/G

[Primeira Parte]
   G                    G7M
Andavam pensando, tão tristes
    G6            Am  Am7M
De Jerusalém a Emaús
    Am7                 D
Os dois seguidores de Cristo
                C         G/B  D7/A
Logo após o episódio da cruz
    G                     G7M
Enquanto assim vão conversando
   G7                C
Jesus se chegou devagar
     Am                 D
De que vocês vão palestrando
         C         D          G  D7
E ao Senhor não puderam enxergar

[Refrão]
 G      G7M    G6    G
Fica conosco, Senhor
   Em                 Am  Dm/F
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Segunda Parte]
     G                 G7M
Não sabes então, forasteiro
   G6             Am  Am7M
Aquilo que aconteceu
      Am7            D
Foi preso Jesus nazareno
                  C      G/B  D7/A
Redentor que esperou Israel
     G                G7M
Os chefes a morte tramaram
    G7               C
Do Santo Profeta de Deus
   Am               D
O justo foi crucificado
       C        D       G  D
A esperança do povo morreu

[Refrão]
 G      G7M    G6    G
Fica conosco, Senhor
   Em                 Am  Dm/F
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Terceira Parte]
      G                G7M
Três dias enfim se passaram
     G6               Am  Am7M
Foi tudo uma doce ilusão
    Am7                   D
Um susto, as mulheres pregaram
                     C           G/B
Não encontraram Seu corpo mais, não
D7/A     G                  G7M
     Disseram que Ele está vivo
     G7                  C
Que disso souberam em visão
   Am                D
Estava o sepulcro vazio
        C          D         G  D
Mas do Mestre ninguém sabe, não

[Refrão]
 G      G7M    G6    G
Fica conosco, Senhor
   Em                 Am  Dm/F
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Interlúdio] G  C/G  A2  D6/A

[Quarta Parte]
   A                   A7M
Jesus foi então relembrando
      F#m                Bm  Bm7M
Pro Cristo na glória entrar
    Bm7               E7
Profetas já tinham falado
               D         A  E
Sofrimentos devia enfrentar
   A             A7M
E pelo caminho afora
   A7             D
Ardia-lhes o coração
   Bm                 E7
Falava-lhes das escrituras
    D         E      A  E
Explicando a Sua missão

[Refrão]
 A      A7M    A6    A
Fica conosco, Senhor
   F#m                Bm  Em/F#
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        A  D  E
Somos Teus seguidores também

[Quinta Parte]
    A                  A7M
Chegando afinal ao destino
   F#m/A             Bm  Bm7M
Jesus fez que ia passar
    Bm7               E7
Mas eles demais insistiram
                    D       A/C#  E7/B
Vem, Senhor, vem conosco ficar
    A               A7M
Sentado com eles à mesa
      A7                 D
Deu graças e o pão repartiu
     Bm                        E7
Dos dois foi tão grande a surpresa
        D           E          A  E
Jesus Cristo, o Senhor, ressurgiu

[Refrão]
 A      A7M    A6    A
Fica conosco, Senhor
   F#m                Bm  Em/F#
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       D         E        A  E
Somos Teus seguidores também

 A
Fica conosco, Senhor
   F#m                Bm  F#
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        F  G  A9
Somos Teus seguidores também', 'https://www.youtube.com/watch?v=tliXqsPJ6sM', 'Cifra Club', 'https://www.cifraclub.com.br/padre-joao-carlos/fica-conosco-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b9181f10-d936-5294-a96d-f40a971a92c1', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'comunhao', 11, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('be333065-b47c-56e8-b004-28fbf5e0133c', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'comunhao', 12, '7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('96dc710b-b147-5903-8e46-ee479d6d41a7', 'Oração de São Francisco', 'Pe. Irala', 'Am', 'Tom: Am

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
Onde houver dúvidas, que eu leve a fé
Dm              F     Am
Onde houver erros, que eu leve a verdade
Dm             F      Am
Onde houver desespero, que eu leve esperança
C           G        Am
Onde houver tristeza, que eu leve alegria
C              Dm       E
Onde houver trevas, que eu leve a luz

Am
Ó Mestre
C            Am    Dm
Fazei que eu procure mais
Am          E     Am     A7
Consolar, que ser consolado
Dm         C             G
Compreender, que ser compreendido
C               Am
Amar, que ser Amado
E                Am    A7
Pois é dando, que se recebe
Dm           C         G
É perdoando, que se é perdoado
C       E    Am
E é morrendo que se vive
F     E7           Am
Para a vida eterna', 'https://www.youtube.com/watch?v=7QVlNsODVkY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1abceb44-4ba0-5573-a679-11f8361172ae', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'pos-comunhao', 13, '96dc710b-b147-5903-8e46-ee479d6d41a7', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('75c6657f-cc43-5726-94d2-09ed3bf9703b', 'Cantarei Eternamente', 'Comunidade Católica Shalom', 'G', 'Tom: G

[Intro] G  Bm7  C9  C/D

G        Bm7      C       C/D      G
Cantarei eternamente as bondades do Senhor,
Bm7      C        C#°      D9
pois Ele resgatou-me, rendo graças pelas
D#°      Em7      E7
maravilhas que Ele fez
Am7      Bm7      C9       D       Em7      Bm7
Viverei eternamente a serviço do meu Rei
C9       D9       Em7      Bm7
Cantarei eternamente júbilos ao Senhor
C9             D
Ao Senhor meu Rei

Em7      Bm7      C9       D9       Em7
Louvores sejam dados àquele que é o Senhor,
Bm7      C9       D9       Em7
Glórias sejam dadas sempre com fervor
Bm7      C9       D9       G
Pois Ele nos libertou

Am7      Bm7      C9       D       Em7      Bm7
Viverei eternamente a serviço do meu Rei
C9       D9       Em7      Bm7
Cantarei eternamente júbilos ao Senhor
C9             D
Ao Senhor meu Rei

[Modulação para Bb]
A#       Dm7      Eb9      F9
Viverei eternamente a serviço do meu Rei
A#       Dm7      Eb9      F9
Cantarei eternamente júbilos ao Senhor
Cm7      Dm7      Eb9      F9
Ao Senhor meu Rei', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/cantarei-eternamente/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e0c0618b-04f4-551f-9415-a47f46715c81', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'pos-comunhao', 14, '75c6657f-cc43-5726-94d2-09ed3bf9703b', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2ab83ec7-fd02-5403-a73c-5934a64ee00a', 'Te louvo, Senhor', 'João Pedro Limeira', 'A', 'Tom: A

[Primeira Parte]
F#m                       E
Eu amo o Senhor porque ouve
        F#m
Ouve o grito
              E
Da minha oração
 F#m                      C#m
Cercavam me os laços da morte
  A                           B
Na angústia invoquei o Senhor

[Refrão]
 A
Te louvo Senhor
     E
Pelas graças da minha vida
F#m                         B
Meu Coração transborda de Alegria
 A
Quero louvar
  C#m
Te glorificar
       F#m                     B
Não tenho palavras para agradecer
A
Te louvo Senhor
     E
Pelo que fez em mim
F#m                        B
Quero entregar-me inteiramente a ti
 A
Quero louvar
  C#m
Te glorificar
       F#m                     E
Não tenho palavras para agradecer

[Segunda Parte]
F#m                E
Deus é Bom, é Amor
        F#m
Eu fraquejava
         E
E Ele me salvou
 F#m                 C#m
Volta ao repouso minha vida
  A           B
O Senhor te libertou

[Terceira Parte]
A
Senhor
       E
Como posso
      A               B
Agradecer todo esse amor
   C#m
Pois fizestes
   B                 A
Muito mais que eu merecia', '', 'Cifra Club', 'https://www.cifraclub.com.br/joao-pedro-limeira/te-louvo-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9eafe20e-ad6b-5089-928a-303c8f17cd3a', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'pos-comunhao', 15, '2ab83ec7-fd02-5403-a73c-5934a64ee00a', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d3a9e7cb-4ded-59c2-9f62-08f2db307951', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'final', 16, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fe348950-5bed-5045-9ff4-ac599bac8663', 'Estrela da Manhã', 'Melissa e Mateus', 'A', 'Tom: A
Intro: F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#  A
       F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A      D(add9)  F#m  E     A Bm7 D(add9) E
Mãe do meu Senhor, Mãe do Amor
A      D(add9)   F#m  E    A   Bm7 D(add9) E
Mãe Rainha do Céu, Mãe da Igreja
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A       D(add9)  F#m   E    A   Bm7   D(add9) E
Mãe, senhora da Paz, consolo dos pobres
A       D(add9)    F#m   E    A   Bm7 D(add9) E
Mãe, primeiro sacrário, Ó Imaculada
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor
     E              D
Em ti resplandece o Sol da Justiça
    E              F#m  E   D  F#m E D
Bem-Aventurada pra sempre Maria, Maria
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7   A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   D    A', 'https://www.youtube.com/watch?v=nbymKQN3F7U', 'Cifra Club', 'https://www.cifraclub.com.br/melissa-e-mateus/estrela-da-manha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bf0d1516-938c-57bc-9310-98b6583246bb', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'final', 17, 'fe348950-5bed-5045-9ff4-ac599bac8663', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'Ide por Todo o Mundo', 'Renato Caron', 'C', 'Tom: C
[Estrofe 1]
   C                 Em        Am          G
1. Ide por todo o universo meu Reino anunciar
C                Em           Am          F
Dizei a todos os povos que eu vim pra salvar
F                  G                 C
Quero que todos conheçam a luz da verdade
Dm                   G7             C
Possam trilhar os caminhos da felicidade

[Refrão]
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G         C
Estarei convosco e serei vossa luz na missão

[Estrofe 2]
    C                 Em        Am            G
2. Vós sois os meus mensageiros e meus missionários
C               Em        Am        F
Ide salvar o meu povo de tantos calvários
F               G                  C
Minha verdade liberta e a vida promove
Dm              G7                   C
Meu Evangelho ilumina e as trevas remove

[Refrão]
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G       C
Estarei convosco e serei vossa luz na missão

[Estrofe 3]
      C             Em        Am         G
3. Eu anunciei o meu Reino na cruz e no templo
C                 Em        Am          F
Dei minha vida por todos, deixei meu exemplo
F                    G                C    Am
Quem por amor der a vida, será meu amigo
Dm              G7               C
E na riqueza do Pai terá parte comigo

[Refrão]
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G       C
Estarei convosco e serei vossa luz na missão', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/ide-por-todo-o-mundo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e21c03d5-a5a9-50f0-b5c6-83a0587e8c3d', '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2', 'final', 18, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6e4d29f5-dbd0-5986-89c0-70e68e6a98d2'; -- deve dar 19

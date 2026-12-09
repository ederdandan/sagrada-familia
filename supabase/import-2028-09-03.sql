-- Repertório 2028-09-03 — 22º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/setembro/2028-09-03.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('0f993966-b55c-56b9-975b-4c4c8660c970', '2028-09-03', '19:00', '22º Domingo do Tempo Comum', 'verde', '1ª Leitura: Eclo 3,19-21.30-31 · Salmo: Sl 67(68) — refrão: Com carinho preparastes uma mesa para o pobre. · 2ª Leitura: Hb 12,18-19.22-24 · Evangelho: Lc 14,1.7-14') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('660b2eb4-b766-5bd9-8752-f69ebb1143f1', '0f993966-b55c-56b9-975b-4c4c8660c970', 'entrada', 0, 'bf673894-80d4-5e25-9363-19ec5b35b634', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7f782205-165d-533d-9503-a5edc0050e00', '0f993966-b55c-56b9-975b-4c4c8660c970', 'entrada', 1, '5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e35dcd8e-01a0-5197-aae1-6d19e018b86f', '0f993966-b55c-56b9-975b-4c4c8660c970', 'entrada', 2, 'bca067db-7be9-5f6a-ab3f-5f7981575aa3', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a315ce34-622f-595b-aea2-6511fd74a153', '0f993966-b55c-56b9-975b-4c4c8660c970', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4a2489c5-0c1a-5cd0-b200-54ef06fc81ab', '0f993966-b55c-56b9-975b-4c4c8660c970', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'Tudo é Teu, Senhor', 'Fr. Luiz Turra', 'G', 'Tom: G

G        D        G
Com o sinal do pão, com o sinal do vinho;
        D        G
vamos apresentar: conquistas do caminho.
G7       C        D        G
Tudo é teu, Senhor, acolhe nosso amor. (2x)

G        D        G
Conosco o mundo está, com seu progresso novo;
        D        G
com sua dor também, e a vida do teu povo.
G7       C        D        G
Tudo é teu, Senhor, acolhe nosso amor. (2x)', '', 'Hinário da Paróquia Catedral São João Batista', 'https://cantos.psjb.org.br/home?pagina=4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4772e943-5402-5f0c-b9bf-af00f9abb864', '0f993966-b55c-56b9-975b-4c4c8660c970', 'oferendas', 5, 'f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('00152014-fb58-5c06-aa26-718e57333542', 'De Mãos Estendidas', 'Coral Palestrina', 'Dm', 'Tom: Dm
Forma de execução: Dm com capotraste na 1ª casa (soa Ebm)

[Refrão]
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos

[Estrofe 1]
D7             Gm        C         F
A natureza tão bela, que é louvor, que é serviço
Bb             Gm        A7        Dm
O sol que ilumina as trevas, transformando-as em luz
D7             Gm        C         F
O dia que nos traz o pão e a noite que nos dá repouso
Bb             Gm        A         Dm
Ofertemos ao Senhor o louvor da criação

[Estrofe 2]
D7             Gm        C         F
Nossa vida toda inteira ofertamos ao Senhor
Bb             Gm        A         Dm
Como prova de amizade, como prova de amor
D7             Gm        C         F
Com o vinho e com o pão ofertemos ao Senhor
Bb             Gm        A         Dm
Nossa vida toda inteira, o louvor da criação', 'https://www.youtube.com/watch?v=wwgrRppuuP0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/de-maos-estendidas-liturgicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2a6f5157-a47e-54ba-bc52-4ce69534c455', '0f993966-b55c-56b9-975b-4c4c8660c970', 'oferendas', 6, '00152014-fb58-5c06-aa26-718e57333542', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5bfbe110-ab6b-56fe-90eb-b3490cc37d92', '0f993966-b55c-56b9-975b-4c4c8660c970', 'oferendas', 7, '3047805f-afb7-544e-9b1d-caabc1a549db', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0d622a90-8a59-5074-aae2-5c96f3eb5300', '0f993966-b55c-56b9-975b-4c4c8660c970', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bc0c701b-96e6-57d0-9563-e354037fdf02', '0f993966-b55c-56b9-975b-4c4c8660c970', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('70c05e8e-e56c-53c4-8401-82cc875413f0', '0f993966-b55c-56b9-975b-4c4c8660c970', 'comunhao', 10, '25de38a9-6404-5139-a781-824b928b46fb', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ccd128b-6fc7-5d84-b459-e90af4616fe8', '0f993966-b55c-56b9-975b-4c4c8660c970', 'comunhao', 11, 'a14be5f2-fdc2-5ffd-b472-2f1603c32b4e', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('10d48d27-3325-5cb3-814c-5635a6004629', '0f993966-b55c-56b9-975b-4c4c8660c970', 'comunhao', 12, '7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('89ac3d35-c6cd-511d-b6f4-d71fa32b6de5', '0f993966-b55c-56b9-975b-4c4c8660c970', 'pos-comunhao', 13, '96dc710b-b147-5903-8e46-ee479d6d41a7', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'Em Tudo Dai Graças', 'Ministério Santo Sopro', 'G', 'Tom: G
[Intro] G  D9  Em  C

[Primeira Parte]
G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia
G              D
Em tudo daí graças
Em             C9
Daí graças!

G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Segunda Parte]
G              D
Vou esperar com paciência
Em
E humilhar meu coração
C9
Vou aprender a sofrer
Em             D9
As demoras do Senhor
G              D
Sustenta a minha decisão
Em
Pois é na minha fraqueza
C9
Que Tua força manifesta
G              D         Em        C9
Em minha vida

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Terceira Parte]
Em             D9        C9
Conheces as minhas vontades
Em             D9        C9
Sondas o meu interior
Em             D9        C9
Sei que sou quem mais preciso
Em             D9        C9
Permaneço em Teu amor

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9        E
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças, dai graças

[Final] A  E  F#m7  D9', '', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-santo-sopro/em-tudo-dai-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('02e91952-1fdb-53a4-867e-b79dafbfe4d9', '0f993966-b55c-56b9-975b-4c4c8660c970', 'pos-comunhao', 14, 'a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fc35e257-3669-547a-ac9d-1f4e44d4d601', '0f993966-b55c-56b9-975b-4c4c8660c970', 'pos-comunhao', 15, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ef9302ea-4543-5445-ab5f-f543826d3bfc', '0f993966-b55c-56b9-975b-4c4c8660c970', 'final', 16, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('00a8a584-f521-57ae-a236-1fb974e6b72f', '0f993966-b55c-56b9-975b-4c4c8660c970', 'final', 17, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f5a0c16-1e5e-5d2c-abdd-0b2255501cbd', 'Hoje É Tempo de Louvar a Deus', 'Mons. Jonas Abib', 'D', 'Tom: D
[Intro] D  G  A

D              G         A
Hoje é tempo de louvar a Deus
D              G         A
Em nós agora habita o Seu Espírito
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)

D              G         A
No meio dos louvores Deus habita
D              G         A
É seu prazer cumprir o que nos diz
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)
D              G         A
Vem louvar', 'https://www.youtube.com/watch?v=Eh7zSfGxvYI', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/hoje-tempo-de-louvar-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7741775b-c286-5c19-ad68-2f67697c5a12', '0f993966-b55c-56b9-975b-4c4c8660c970', 'final', 18, '8f5a0c16-1e5e-5d2c-abdd-0b2255501cbd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '0f993966-b55c-56b9-975b-4c4c8660c970'; -- deve dar 19

-- Repertório 2029-05-27 — Santíssima Trindade (branco) — 19 músicas
-- Gerado de repertorio-2029/maio/2029-05-27.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('bc3ea7cc-276e-518d-9243-93f8937b1022', '2029-05-27', '19:00', 'Santíssima Trindade', 'branco', '1ª Leitura: Ex 34,4-6.8-9 · Salmo: Dn 3 — refrão: A vós louvor, honra e glória eternamente! · 2ª Leitura: 2Cor 13,11-13 · Evangelho: Jo 3,16-18') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b2e758ba-c32b-54c9-bdfd-68dadefc4103', 'À Santíssima Trindade', 'Coral Palestrina', 'G', 'Tom: G

[Intro] C  G  D  G

G             D7     G
DEUS ETERNO A VÓS LOUVOR!
G              D7
GLÓRIA A VOSSA MAJESTADE!
G              D7     G
ANJOS E HOMENS COM FERVOR,
G           D7
VOS ADORAM, DEUS TRINDADE.
Am            G
CANTE A TERRA COM AMOR!
C      G/B   Am    G
SANTO, SANTO É O SENHOR.
D7            G
CANTE A TERRA COM AMOR!
C      G/B   Am    G
SANTO, SANTO É O SENHOR.

G             D7  G
PAI ETERNO, A CRIAÇÃO
G            D7
QUE TIRASTES VÓS DO NADA,
G             D7    G
REPOUSANDO EM VOSSA MÃO,
G          D7
UM ACORDE IMENSO BRADA:
Am              G
QUEM ME FEZ FOI VOSSO AMOR,
C        G/B      Am  G
GLÓRIA A VÓS, PAI CRIADOR!
D7              G
QUEM ME FEZ FOI VOSSO AMOR,
C        G/B  Am     G
GLÓRIA A VÓS, PAI CRIADOR!

E             B7      E
FILHO ETERNO, NOSSO IRMÃO,
E           B7
VOSSA MORTE DEU-NOS VIDA,
E             B7   E
VOSSO SANGUE, SALVAÇÃO.
E               B7
TODA A IGREJA, AGRADECIDA,
F#m             E
LOUVA, EXALTA A VÓS, JESUS,
A      E/G#    F#m   E
GLÓRIA CANTA A VOSSA CRUZ!
B7              E
LOUVA, EXALTA A VÓS, JESUS,
A      E/G#    F#m   E
GLÓRIA CANTA A VOSSA CRUZ!

E             B7      E
DEUS ESPÍRITO, SOL DE AMOR,
E            B7
PROCEDEIS DO PAI, DO FILHO.
E             B7   E
VOSSOS DONS SEMPRE MANDAIS
E               B7
A NÓS POBRES QUE CANTAMOS.
F#m             E
SANTO, SANTO É O SENHOR,
A      E/G#    F#m   E
UNO E TRINO, DEUS DE AMOR.
B7              E
SANTO, SANTO É O SENHOR,
A      E/G#    F#m   E
UNO E TRINO, DEUS DE AMOR.', 'https://www.youtube.com/watch?v=arpFkHiyoLg', 'Cifras Católicas', 'https://cifrascatolicas.com.br/coral-palestrina-de-apucarana/a-santissima-trindade', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5af9a334-7023-52f1-a9b1-689844948065', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'entrada', 0, 'b2e758ba-c32b-54c9-bdfd-68dadefc4103', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bd812f1a-3da0-53f7-bc8b-7145cbffdfae', 'Ó Trindade Santa', 'Daio', 'E', 'Tom: E

E        F#m  B9            E    C#m        F#m       B9   E    E7
Em nome do Pai, em nome do filho em nome do Espirito Santo amém
                A   B9              G#m    C#m        F#m
Louvemos a Deus Pai Louvemos a Deus filho louvemos e adoremos
           B9       E      E7
O Deus no Espirito Santo
                A    B9             G#m    C#m        F#m
Louvemos a Deus Pai Louvemos a Deus filho louvemos e adoremos
B9             E
A trindade Santa
 E        F#m  B9           E    C#m        F#m      B9    E
Em nome do Pai, em nome do filho em nome do Espirito Santo amém', '', 'Cifra Club', 'https://www.cifraclub.com.br/daio/o-trindade-santa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dbf38ca5-6952-51da-b31e-848eebdc6a18', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'entrada', 1, 'bd812f1a-3da0-53f7-bc8b-7145cbffdfae', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e3ad2ad5-c8ae-583f-bb51-4e9d7e78af5b', 'Glória ao Pai, dos Homens, dos Anjos', 'Pe. Josmar Braga / Pe. José Alves', 'F', 'Tom: F

   F         Am       Bb
1. GLÓRIA AO PAI, DOS HOMENS,
    Dm        Gm          F
DOS ANJOS, DO MUNDO O CRIADOR.
F        Bb    F
GLÓRIA A TI, SENHOR!
   F        Am       Bb      Dm
2. GLÓRIA A CRISTO, FILHO DE DEUS,
Gm               F
NOSSO IRMÃO REDENTOR.
F        Bb    F
GLÓRIA A TI, SENHOR!
   F        Am       Bb   Dm
3. GLÓRIA A DEUS ESPÍRITO SANTO
    Gm       F
E SANTIFICADOR.
F        Bb    F
GLÓRIA A TI, SENHOR!', 'https://www.youtube.com/watch?v=rFSQJjk4ilw', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/gloria-ao-pai-dos-homens-dos-anjos-padre-jose-alves/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dcfa430c-fe67-5d2e-8c03-7e09e4e26cdc', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'entrada', 2, 'e3ad2ad5-c8ae-583f-bb51-4e9d7e78af5b', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43bd5b35-6042-5861-98d1-26ca5a0fa491', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bc266984-7246-5b2f-8384-5fd090644df4', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e810f65a-1541-50ef-baaf-1c746d5b6a39', 'Nossa Oferta na Trindade Santa', 'Coral Palestrina', 'F', 'Tom: F

F                    Gm
Quando esse tudo era nada
     C            F
Só três Pessoas havia
  Dm         Gm
Numa comunicação de amor
     C7          F       F7
Em total e perfeita harmonia
Bb                F
Uma doou-se na Criação
   Gm                    F
A outra doou-se na Encarnação
     Bb          F                 Gm
E a terceira se doa e trabalha na Igreja
       C           F
Por nossa santificação
       Bb
Nossa oferta, na Trindade Santa
                             F
De nossas vidas, talentos e bens
   Dm                         C
Apresentemos, pra que as consagrem
              Bb       C       F
Pai, Filho e Espírito Santo. Amém
         Bb
Nossa oferta, na Trindade Santa
                             F
De nossas vidas, talentos e bens
      Dm               G
Ofereçamos em nome do Pai
               C7              F
Do Filho e do Espírito Santo. Amém
  F                Gm
Temos que ser solidários
C                  F
Saber nossos bens partilhar
Dm                   Gm
Tal qual o amor Trinitário
C                  F
Que se doa no comunicar
  Bb              F
O Pai doou-se no Filho
   Gm             F
O Filho se deu a nós por amor
Bb              F                 Gm
E ao Espírito Santo no Pai e no Filho
     C               F
Prestemos o nosso louvor', 'https://www.youtube.com/watch?v=Ws240tNo6Ks', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/06/nossa-oferta-na-trindade-coral.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('95eabccf-5b16-58a8-b813-efe277e72e7f', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'oferendas', 5, 'e810f65a-1541-50ef-baaf-1c746d5b6a39', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a5af6553-7720-5993-8cd7-0042fe017057', 'Ó Trindade, Imensa e Una', 'Ir. Míria T. Kolling', 'F', 'Tom: F

C7   F     C7      F           Am    D    Gm
1. Ó Trindade imensa e una, vossa força tudo cria
       Bb               F           C7      F
Vossa mão que rege os tempos, antes deles existia
   C7      F    C7     F            Am      D      Gm
2. Pai, da graça fonte viva, luz da glória de Deus Pai
       Bb          F            C7         F
Santo Espírito da vida, que no amor os enlaçais
   C7     F       C7     F        Am       D    Gm
3. Só por vós, Trindade Santa, suma origem, todo bem
       Bb       F          C7        F
Todo ser, toda beleza, toda vida se mantém
   C7      F     C7    F         Am    D     Gm
4. Nós os filhos adotivos, pela graça consagrados
       Bb         F            C7            F
Nos tornemos templos vivos, a vós sempre dedicados', 'https://www.youtube.com/watch?v=7RRAVIrW5DA', 'Cifra Club', 'https://www.cifraclub.com.br/musicas-de-igreja/o-trindade-imensa-e-una/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('17d53013-0c31-5146-88b3-49cc069bee48', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'oferendas', 6, 'a5af6553-7720-5993-8cd7-0042fe017057', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Bendito Sejas, Ó Rei da Glória', 'Pe. José Cândido da Silva', 'Fm', 'Tom: Fm

[Intro] Fm  C7  Db  C7

[Primeira Parte]
 Fm      C7
Bendito sejas
Fm         C7
Ó Rei da glória
 Fm      Bbm
Ressuscitado
 Eb          C7
Senhor da Igreja
Fm       C7
Aqui trazemos as
 Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Segunda Parte]
 Fm         C7
Vidas se encontram
   Fm        C7
No altar de Deus
 Fm       Bbm
Gente se doa
 Eb          C7
Dom que se imola
Fm       C7
Aqui trazemos as
 Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Terceira Parte]
 Fm      C7
Maior motivo
Fm    C7
De oferenda
Fm         Bbm
Pois, o Senhor
Eb      C7
Ressuscitou
Fm       C7
Para que todos
   Fm     C7  F
Tivessem vida

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Quarta Parte]
Fm         C7
Irmãos da terra
Fm         C7
Irmãos do céu
Fm        Bbm
Juntos cantemos
  Eb       C7
Glória ao Senhor
Fm       C7
Aqui trazemos as
Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor', 'https://www.youtube.com/watch?v=BPXOO7gPx4Y', 'Cifra Club', 'https://www.cifraclub.com.br/pe-jose-candido-da-silva/bendito-sejas-o-rei-da-gloria/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('366519dc-1e3b-5abb-819d-17208b88f281', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'oferendas', 7, 'f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Fm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('409cd499-56cc-566a-92cc-3d52046acfa6', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('02eb2273-817f-5b0c-a254-5e27d6910b8d', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7023b167-10b0-54ec-a7ca-48831759f036', 'Glória ao Pai e ao Filho e ao Espírito Santo', 'Delphim Rezende Porto', 'Em', 'Tom: Em

[Intro] Em  D

          D   Am6/C B
Glória ao Pai, e ao Filho
             Em
E ao Santo Espírito
            G      A         F#m
Ao Deus que é, que era e que vem
Bm    G               A     D G D
Pelos séculos dos séculos. Amém

  D          Bm            A
Ó justos, alegrai-vos no Senhor!
    F#m        G          Em
Aos retos fica bem glorificá-lo
    G           A              Em
Dai graças ao Senhor ao som da harpa
   Em6         A          D
Na lira de dez cordas celebrai-o!

          D   Am6/C B
Glória ao Pai, e ao Filho
             Em
E ao Santo Espírito
            G      A         F#m
Ao Deus que é, que era e que vem
Bm    G               A     D G D
Pelos séculos dos séculos. Amém

   D            Bm            A
Cantai para o Senhor um canto novo
    F#m        G          Em
Com arte sustentai a louvação!
     G          A          Em
Pois reta é a palavra do Senhor
   Em6            A          D
E tudo o que Ele faz merece fé

          D   Am6/C B
Glória ao Pai, e ao Filho
             Em
E ao Santo Espírito
            G      A         F#m
Ao Deus que é, que era e que vem
Bm    G               A     D G D
Pelos séculos dos séculos. Amém

      D      Bm           A
Deus ama o direito e a justiça
     F#m             G           Em
Transborda em toda a terra a sua graça
      G          A             Em
A palavra do Senhor criou os céus
    Em6           A            D
E o sopro de seus lábios, as estrelas

          D   Am6/C B
Glória ao Pai, e ao Filho
             Em
E ao Santo Espírito
            G      A         F#m
Ao Deus que é, que era e que vem
Bm    G               A     D G D
Pelos séculos dos séculos. Amém

 D         Bm             A
Adore ao Senhor a terra inteira
       F#m             G          Em
E o respeitem os que habitam o universo!
      G            A            Em
Ele falou e toda a terra foi criada
        Em6             A         D
Ele ordenou e as coisas todas existiram

          D   Am6/C B
Glória ao Pai, e ao Filho
             Em
E ao Santo Espírito
            G      A         F#m
Ao Deus que é, que era e que vem
Bm    G               A     D G D
Pelos séculos dos séculos. Amém', '', 'Cifra Club', 'https://www.cifraclub.com.br/delphim-rezende-porto/gloria-ao-pai-e-ao-filho-e-ao-santo-espirito-comunhao-ssa-trindade/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1f416b1-e80c-54dc-bf3d-d76dfe4f3391', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'comunhao', 10, '7023b167-10b0-54ec-a7ca-48831759f036', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('77887266-3311-5a91-b6cc-a250a260a967', 'Trindade Santa (Kyrios Dei)', 'Kyrios Dei', 'Em', 'Tom: Em

Em         Em/D C               D
Tanto questionei, tanto te busquei
              Em
E tudo que eu consegui
     C               D   D#°
Foi ser conquistado por Teu amor
          Em    C      D
Pelo Teu amor
      Em                   D
E sem nada entender mergulhei
         C               D
E me lancei em Teus mistérios de amor
       Em                 D
E sem nada entender mergulhei
        C              D          D#dim
E me lancei em teus mistérios de amor
               G Em                   C    D
Pai Santo Criador, Jesus Cristo Salvador
         G    D/F#  Em
Espírito Santificador
    C            Cm          D
O amor em Ti resume-se, Trindade Santa
     G        A/G
Trindade Santa,
   F#7         Bm
Em Ti se consome toda a vida
   G           A/G         D       D7
Deus Uno e Trino, Deus meu e Senhor
     G            A/G
Trindade Santa,
   F#7         Bm
Em Ti se consome toda a vida
  G          A/G           D
Deus Uno e Trino, meu Senhor

(Am    D)
Am          G
Derrama todo Teu poder e graça
C           D               Em
A criação agora por Ti se fará
        C               D
Dos desertos brotarão flores
       Bm         Em
Dos corações água viva
      C             D      Bm    Em
E da majestade todo o amor
C            D           G    G7
Vida nova flui em mim, ó meu Senhor
       C           D          Bm   Em
E da majestade todo o amor
      C         D            E
Vida nova flui em mim, ó meu Senhor
       A       B/A
Trindade Santa,
  G#7        C#m
Em Ti se consome toda a vida
A           B/A         E         E7
Deus Uno e Trino, Deus meu e Senhor
       A       B/A
Trindade Santa,
  G#7            C#m
Em Ti se consome toda a vida
   A            B           E
Deus Uno e Trino, meu Senhor
       E        B7          A        E     B7
(Deus Uno e Trino, Deus meu e Senhor...)
      E      B7         A         B7/9-     E
(Deus Uno e Trino, Deus meu e Senhor...)', 'https://www.youtube.com/watch?v=nOO_5AP3NDY', 'Música Católica', 'https://www.musicacatolica.com.br/kyriosdei/cifra/kyrios-dei-trindade-santa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e8800c92-84c3-5377-ba2b-b9df96dd67c5', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'comunhao', 11, '77887266-3311-5a91-b6cc-a250a260a967', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a9a16d9f-8c12-5418-9ded-86c64fc90083', 'Trindade Santa (Dunga)', 'Dunga', 'Em', 'Tom: Em

[Intro] Em7   Em7   Am7   Am7   Em7   Em7   C7 9   B4

Cantemos glória ao Pai, ao Filho
Cantemos glória ao Santo Espírito
Trindade Santa, vamos cantar
              Em7
Glória a Deus
           Am                   Em
Ao Criador, Soberano e Pai
            Am7
Glória a Deus
                 Em7
Soberano e Pai
     B4           A                        Em7
Aleluuuuuia! Glória e Aleluia, Amém!
              Em7
Glória ao Filho
             Am7                 Em7
Ao Redentor, Príncipe da Paz
             Am7
Glória ao Filho
                     Em7
Ao Príncipe da Paz
     B4        A                        Em
Aleluuuuia! Glória e Aleluia, Amém!
                    Em Em7+ Em7 Em6
Glória ao Espírito
             Am7                   Em
Ao Defensor, Paráclito do Pai
                  Am Am7+ Am7 Am6
Glória ao Espírito
                 Em
Paráclito do Pai
     B4         A                       Em       G   B7 9+
Aleluuuuia! Glória e Aleluia, Amém!
              Em
Trindade Santa
                  Am7                   Em7
Presente no começo, meio e fim
               Am7
Trindade Santa
                        Em7
Começo, meio e fim
     B4         A                      Em
Aleluuuuia! Glória e Aleluia Amém!
     B4         A                       Em     Em7+
Aleluuuuia! Glória e Aleluia Amém!', 'https://www.youtube.com/watch?v=162Xp-5mOpQ', 'Música Católica', 'https://www.musicacatolica.com.br/dunga/cifra/dunga-trindade-santa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9f130764-eb9a-5c9c-a8c8-58dc8e4d044c', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'comunhao', 12, 'a9a16d9f-8c12-5418-9ded-86c64fc90083', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3039a792-2aa7-5a5d-b55f-dfb6151fb168', 'Ó Meu Deus, Trindade Santa', 'Irmã Míria T. Kolling', 'D', 'Tom: D

[Estrofe 1]
          D              F#7
Ó meu Deus, Trindade Santa
         G      Gm      D    B7
Eu me ofereço ao vosso amor!
         Em    Gm         D
Sede vós mesmo minha santidade
Bm       Em       A7     D
Coração amável do meu Senhor!
      F#m    C#7           F#m
E atendei, ó Deus, o meu desejo
B7          E7               A7    D
Vinde tomar posse do meu coração!
         F#7            Bm
Vossa vontade em mim se faça
E7        A7
Quero só amar!
Bm        F#m
Em vosso amor
        D7          G     B7
Chama ardente de paixão
Em        G°      F#m      B7
Vou consumir minh''alma meu ser
Em            Gm             D
Até vos contemplar, enfim no céu!

[Estrofe 2]
       D          F#7
Coração divina chama
        G    Gm     D   B7
Vos agradeço tanto amor
         Em   Gm            D
Que se revela no sofrer, na glória
Bm          Em         A7     D
De quem escolheis para vós, Senhor!
       F#m   C#7         F#m
Desejo apenas, ó meu bem-amado
B7         E7                    A7   D
Entregar a vida pra os irmãos salvar
         F#7                Bm
Nas mãos vazias, vós, meu tesouro
E7              A7
Nossa oferta ao Pai!', 'https://www.youtube.com/watch?v=TcCjK5xpkdQ', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/06/o-meu-deus-trindade-santa-banda-paixao.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d73464d9-e52a-577b-bf11-df5bf74bd350', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'pos-comunhao', 13, '3039a792-2aa7-5a5d-b55f-dfb6151fb168', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('17a04343-9893-5f74-ab85-a5aee27532ea', 'Cantemos Glória', 'Músicas Católicas', 'D', 'Tom: D

 D                                A
Cantemos glória ao nosso Pai do céu
                                  D
Cantemos glória ao nosso irmão Jesus
          D7                 G
Cantemos glória ao Espírito Santo
             D              A           D
Santíssima Trindade, um só Deus que é amor
            G             D             A        D
Glória ao Pai, glória ao Filho e ao Espírito também
      G             D           A            D
À Santíssima Trindade, glória para sempre! Amém!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/cantemos-gloria/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2591613f-e7b8-5745-90e9-0e87b56ba493', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'pos-comunhao', 14, '17a04343-9893-5f74-ab85-a5aee27532ea', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bb6bc683-16a1-54de-b02b-1e4f1c9fab53', 'Glória, Glória a Deus nos Altos Céus', 'Músicas Católicas', 'D', 'Tom: D

[Refrão]
   D
Glória, glória à Deus nos altos céus!
        A7                         Em  A7     D
Reine a paz sobre terra entre os filhos de Deus. (2x)

             Bm                       G
1. Glória ao Pai que nos criou, com poder e grande amor!
         Em         A7  D         Bm    Em  A7  D
À Santíssima Trindade, nosso canto de louvor.

[Refrão]
   D
Glória, glória à Deus nos altos céus!
        A7                         Em  A7     D
Reine a paz sobre terra entre os filhos de Deus. (2x)

              Bm                         G
2. Glória ao Filho que salvou, com seu sangue redentor!
         Em         A7  D         Bm    Em  A7  D
À Santíssima Trindade, nosso canto de louvor.

[Refrão]
   D
Glória, glória à Deus nos altos céus!
        A7                         Em  A7     D
Reine a paz sobre terra entre os filhos de Deus. (2x)

             Bm                          G
3. Glória, glória ao Santo Espírito, nos une em seu amor!
         Em         A7  D         Bm    Em  A7  D
À Santíssima Trindade, nosso canto de louvor.

[Refrão]
   D
Glória, glória à Deus nos altos céus!
        A7                         Em  A7     D
Reine a paz sobre terra entre os filhos de Deus. (2x)', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/gloria-gloria-a-deus-nos-altos-ceus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b491959-a192-53ed-bb5e-c5abc5eddc19', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'pos-comunhao', 15, 'bb6bc683-16a1-54de-b02b-1e4f1c9fab53', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e3b18d1a-88c1-5e3c-97c7-85e9945ea4d2', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'final', 16, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d1429642-6b86-5ae8-a7b1-ae5d5ca53c15', 'Glória ao Pai Criador', 'Músicas Católicas', 'G', 'Tom: G

[Intro] C (C C C C C)  G (G G)

       Em  Am  D  G
 G C  G   C D  G
Glóória, glóória
    C       D
Ao Pai criador
    G          Em
Ao Filho redentor
       Am      D   G
E ao Espírito glória
    G       C      G
Ao Pai criador do mundo
    C          D       G
Ao Filho redentor dos homens
        C   D      G
E ao Espírito de Amor
         Em     Am D G
Demos sempre glóri-a', '', 'Som e Liturgia', 'https://www.someliturgia.com.br/som-e-liturgia/gloria-ao-pai-criador/102/cifra', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05d33a90-ce62-5151-8a53-57deac2ecae5', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'final', 17, 'd1429642-6b86-5ae8-a7b1-ae5d5ca53c15', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a419390e-54fd-5265-a213-0eafa7174c44', 'bc3ea7cc-276e-518d-9243-93f8937b1022', 'final', 18, 'ebe2802c-e9e9-5476-9bc2-050e37a875fb', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bc3ea7cc-276e-518d-9243-93f8937b1022'; -- deve dar 19

-- Repertório 2028-05-14 — 5º Domingo da Páscoa (branco) — 19 músicas
-- Gerado de repertorio-2028/maio/2028-05-14.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('cdbddc70-e141-531c-b8c9-ffa076f17cd6', '2028-05-14', '19:00', '5º Domingo da Páscoa', 'branco', '1ª Leitura: At 14,21-27 · Salmo: Sl 144(145) — refrão: Bendirei o vosso nome, ó meu Deus, meu Senhor e meu rei para sempre. · 2ª Leitura: Ap 21,1-5 · Evangelho: Jo 13,31-35') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bc391f07-509d-5680-bc7f-36ca93042bd0', 'Amai-vos', 'Marcos Pavan', 'G', 'Tom: G

[Intro] G  C  Am  D  G  C  Am  D

[Refrão] (2x)
  G                             C                  Am
Amai-vos uns aos outros eis o novo mandamento  Amai-vos uns
             D                  G                    C  Am
Aos outros sem ressentimento Amai-vos uns aos outros      e
        D
Sejam felizes

            C              D          G           Em
Que seja assim no meio de vós amor comum sem intenção amar
  C                Am                D              C
Amar a quem te acompanha e te quer feliz  Também assim aqui e
  D            G           Em        C               Am
Agora abrir o coração perdoar amar amar a quem te magoa e ter
        D
Quer infeliz

(Refrão)

[Solo] C  D  G  Em  C  Am  D  G', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcos-pavan/amai-vos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e033eed1-f356-5fee-bb63-70f42f625e70', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'entrada', 0, 'bc391f07-509d-5680-bc7f-36ca93042bd0', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('248dd978-4bec-5bab-8c34-6927ceef3780', 'Deus é Amor', 'Pe. Ezequiel Dal Pozzo', 'E', 'Tom: E

[Intro] E  A  B7  E  C#m  F#m  B7  E  B7  E  B7

         E    B7        E
Em cada passo, no meu caminhar
         A           C#m                B7
Sei que Deus em seu amor irá me acompanhar
       B7          E   B/D# C#m
Nele espero, nele quero ficar.
    F#m                    A          B7
Sua luz é como o sol, que não se apagará.
E quem ama essa luz refletirá.

  E                A        C#m          B7
Deus é amor e quem ama permanece em seu amor.
 B7              E    B/D# C#m
Mesmo o mais distante coração,
    F#m             B7         E   B7
Se abrindo a esse amor renascerá.

 E            B7
Como a chuva cai
       A             E
E não passa sem dar vida ao chão.
             A             B7                     E
Quero ser sinal daquele grande coração que me criou.

 E             A             E
Quero compreender cada vez mais,
      A           E           B7
O mistério que envolve cada coisa.
        A              B7            E   B/D#  C#m
Para em tudo ver a presença e a grandeza do amor,
          F#m  B7               E  B7
Que me formou, que me projetou

 E            B7
Repartir os dons
            A             E           B7
Com as pessoas, as quais Deus me confiar.
       E             A               B7
Gritar alto: Deus é amor, sem me cansar de anunciar
               E
A Ele testemunhar.
              A            E
Ajudar as pessoas a descobrir,
     A               E                  B7
O sentido que está além e por trás das coisas.
       A           B7           E   B/D#  C#m
Somos feitos para juntos construirmos a união.
           F#m  B7
Somos comunhão.
               E  B7
Somos todos irmãos.', '', 'Música Católica', 'https://www.musicacatolica.com.br/padreezequieldalpozzo/cifra/padre-ezequiel-dal-pozzo-deus-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('18f43064-597a-5378-abb3-f0a8da5d0f1e', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'entrada', 1, '248dd978-4bec-5bab-8c34-6927ceef3780', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e283b40a-6626-51f2-8bf5-82ee2b0e3971', 'Ressuscitou', 'Músicas Católicas', 'Em', 'Tom: Em

[Intro] Em  Em/D  Em/C  Em/B  Em

[Refrão]
                Em           D           C       B
Ressuscitou, Ressuscitou, Ressuscitou Aleluia,
            Em       D        C           B
      Aleluia, Aleluia, Aleluia Ressuscitou.

[Estrofe 1]
     Em                    D
O morte, onde estás, ó morte?
                 C
Quem és tu ó morte?
                 B
Qual a sua vitória

[Refrão]
                Em           D           C       B
Ressuscitou, Ressuscitou, Ressuscitou Aleluia,
            Em       D        C           B
      Aleluia, Aleluia, Aleluia Ressuscitou.

[Estrofe 2]
     Em               D
Alegria, irmãos alegria.
                C
Nós hoje Cantamos.
                 B
O senhor ressurgiu

[Refrão]
                Em           D           C       B
Ressuscitou, Ressuscitou, Ressuscitou Aleluia,
            Em       D        C           B
      Aleluia, Aleluia, Aleluia Ressuscitou.

[Estrofe 3]
        Em                  D
Com Cristo, nos ressuscitamos.
                 C
Juntos Proclamamos
               B C D Em
O Senhor nos salvou.', 'https://www.youtube.com/watch?v=Rr--7IwKUdk', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/ressuscitou/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('54dc95ce-2692-5c9c-9a96-09b8b54406c8', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'entrada', 2, 'e283b40a-6626-51f2-8bf5-82ee2b0e3971', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3148f48f-5923-5e0b-9ccc-bc6ff1b17b74', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9a75f8a8-6d60-54b1-beab-6560ccd01dee', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('412a607a-44b3-57e7-b833-e59b1fc96fc2', 'Oferta de Amor', 'Willen Soares', 'G', 'Tom: G

[Intro] G  D/F#  C  D4/7  D7

G                    D/F#      Em  Em/D
Venho, Senhor, minha vida oferecer
 C          G        Am7       D4/7  D7
Como oferta de amor e sacrifício
G            D/F#   Em       Em/D
Quero, minha vida, a Ti entregar
 C          D             G   C  D7
Como oferta viva em Teu altar

G                    D/F#      Em  Em/D
Venho, Senhor, minha vida oferecer
 C          G        Am7       D4/7  D7
Como oferta de amor e sacrifício
G            D/F#   Em       Em/D
Quero, minha vida, a Ti entregar
 C          D             G   Dm7  G7
Como oferta viva em Teu altar

 C      D/C      Bm     Em
Pois, pra Te adora____ar
Am7    D         E  Em
foi que eu nasci___i
 Am                   C         G11/B
Cumpre em mim o Teu querer
Am          D               G  Dm7  G7
Faça o que está em Teu coração
C            D/C
E que, a cada dia
    G      D/F#   Em
eu queira mais e mais
Am7           D       G  Dm7  G7
Estar ao Teu lado, Senhor

 C      D/C      Bm     Em
Pois, pra Te adora____ar
Am7    D         E  Em
foi que eu nasci____i
 Am          Bm        C          G11/B
Cumpre em mim o Teu querer
Am          D               G  Dm7  G7
Faça o que está em Teu coração
C            D/C
E que, a cada dia
    G      D/F#   Em
eu queira mais e mais
   Am7       D      Am7        D
Estar ao Teu lado, estar ao teu lado
Am7         D7        G  C  G
estar ao teu lado, Senhor', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolica-jovem/oferta-de-amor-venho-senhor-minha-vida-oferecer/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c3d5571c-5f7b-568f-a062-4c6e917fd1df', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'oferendas', 5, '412a607a-44b3-57e7-b833-e59b1fc96fc2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1e2e8929-f740-5a61-b8b9-8586f6bbd44f', 'Nossa Oferta de Amor', 'Comunidade Católica Shalom', 'D', 'Tom: D

[Intro] Bm  G/B  D  A/C#  Bm  G/B  D  A/C#  Em  D/F#  G

[Estrofe 1]
D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A           Em   D/F#   G
Como o grão de trigo cai e morre para frutificar
D              A              G
Dons que se consagram neste altar
    D           A       G
O Eterno vem o tempo tocar
     Bm         G       D         A    Em
Sacrifício de amor que sempre se renovará
          D/F#              G                  A   A#°
Como no Altar da Cruz, o milagre da vida se fará

[Refrão]
Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor

[Refrão]
Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor
    Bm   G   D    A      Bm   G   D  A/C#
De amo...o...o...or, de amo...o...o...or

[Solo] Em  D/F# G

[Estrofe 2]
D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A           Em   D/F#   G
Como o grão de trigo cai e morre para frutificar
 D              A              G
Dons que se consagram neste altar
    D           A       G
O Eterno vem o tempo tocar
     Bm         G       D         A    Em
Sacrifício de amor que sempre se renovará
D/F#              G                  A   A#°
Como no Altar da Cruz, o milagre da vida se fará

[Refrão]
Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor
Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor

[Refrão]
    Bm  G   D  A/C#    Bm  G    D   A
De amor(Ô...Ô...Ô) de amor(Ô....Ô...Ô)
     Bm G   D  A/C#     Bm G   D   A
De amor(Ô...Ô...Ô) de amor(Ô...Ô...Ô)

[Solo] Em   D/F#   G', '', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1087-nossa-oferta-de-amor-shalom', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('51e4a1be-e5ef-585a-b6ab-f5e743a1e4a7', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'oferendas', 6, '1e2e8929-f740-5a61-b8b9-8586f6bbd44f', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a6d5a0de-43b1-582f-9987-59727687f116', 'Recebe, Senhor, sobre Este Altar', 'Wodson Mota', 'C', 'Tom: C

[Estrofe 1]
C                          G
Entrego ao senhor toda minha vida
                F             C         C7
Te entrego também toda a minha família
       F                   G       C    G/B     Am
Os dons que me deste, a saúde e o trabalho
      Dm         G        C             G7
A casa onde moro, o alimento diário

[Refrão]
C                           G
Recebe senhor sobre este altar
                          C
Aceita senhor quero lhe ofertar
   C7                      F
Tudo que tenho e tudo que sou
        Em             Dm              C        G7
Minha vida inteira eu te entrego eu te dou

[Estrofe 2]
C                           G
Recebe senhor este vinho e o pão
                                C
Que será consagrado e será comunhão
   C7                       F
Alimento pra alma e pro coração
          Em          Dm      C         G7
Caminho seguro para a salvação

[Estrofe 3]
C                        G
Nesta mesa santa, o milagre acontece
                F                    C          C7
Foi cristo quem disse que assim se fizesse
    F          G           C  G/B Am
Em memoria de tudo que ele fez
       Dm              G           C     G7
Enquanto esperamos que volte outra vez

[Estrofe 4]
C                              G
As coisas do mundo me afastam de ti
           F              C     C7
Por isso senhor eu estou aqui
             F       G       C   G/B    Am
Me toca bem fundo no meu coração
         Dm            G        C
Me ensina a amar e perdoar meu irmão

[Estrofe 5]
C                          G
Eu creio senhor na sua fidelidade
             F                C         C7
Consolo pra alma, paz e felicidade
          F            G        C  G/B          Am
Força e coragem pra viver cada dia
        Dm            G       C
Viver com jesus é a minha alegria', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/recebe-senhor-sobre-este-altar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4e1150cf-3e8d-5d5f-936f-d774542797bd', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'oferendas', 7, 'a6d5a0de-43b1-582f-9987-59727687f116', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2e94e5ae-6b04-5a61-aca6-ea318d3aac68', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fcbe701e-2303-5bcd-a76b-b1d2a1c351e5', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('260aabfb-b5c0-568e-8324-374cd4eeaa38', 'Permanecei em Mim', 'Ney Brasil', 'C', 'Tom: C

C
Permanecei em mim
         G7
É teu pedido Senhor
E eu ficarei em vós
             C
É a tua promessa de amor

C
Permanecei em mim
C7           F
É o teu pedido Senhor
         C
Eu ficarei em vós
        G7     C
É a tua promessa de amor

     C7       F
- Minha vida em tua vida
   C         G7
Teu desejo é transformar
  C          F
Meu sorriso em teu sorriso
  D7        G7
Meu olhar em teu olhar

    C7        F
- Une em ti, meu Senhor
   C       G7
O meu nada com teu Ser
    C          F
Minha fraqueza com tua força
  D7        G7
Meu viver com teu viver', '', 'Cifra Club', 'https://www.cifraclub.com.br/ney-brasil/permanecei-em-mim/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3c6d7b8e-ba1b-51bb-af32-89ae7806e6da', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'comunhao', 10, '260aabfb-b5c0-568e-8324-374cd4eeaa38', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8a56b398-7cb2-5c2d-b614-f7d55d2cfba3', 'Eu Sou a Videira', 'CNBB', 'D', 'Tom: D

[Estrofe 1]
D          Bm         G              A7
Eu sou a videira Meu Pai é o agricultor
G           D       Em   A7          D
Vós sois os ramos Permanecei no meu amor
D               A7                     D
Para dar muitos frutos: Permanecei no meu amor
               A7                  D
Para dar amor puro: Permanecei no meu amor
 D7             G          A7         D
Como ramos ao tronco: Permanecei em mim

[Estrofe 2]
D          Bm         G              A7
Eu sou a videira Meu Pai é o agricultor
G           D       Em   A7          D
Vós sois os ramos Permanecei no meu amor
D               A7                   D
Para amar sem medida Permanecei no meu amor
               A7                     D
Para dar vossas vidas Permanecei no meu amor
 D7             G        A7          D
Para ser meus amigos Permanecei em mim

[Estrofe 3]
D          Bm         G              A7
Eu sou a videira Meu Pai é o agricultor
G           D       Em   A7          D
Vós sois os ramos Permanecei no meu amor
 D             A7                   D
Para ver o caminho Permanecei no meu amor
               A7                  D
Para ver a verdade Permanecei no meu amor
 D7                G       A7          D
Para ter sempre a vida Permanecei em mim

[Estrofe 4]
D          Bm         G              A7
Eu sou a videira Meu Pai é o agricultor
G           D       Em   A7          D
Vós sois os ramos Permanecei no meu amor
 D               A7                    D
Para ser sal da terra Permanecei no meu amor
                A7                    D
Para ser luz do mundo Permanecei no meu amor
 D7            G         A7          D
Para ser testemunhas Permanecei em mim

[Estrofe 5]
D          Bm         G              A7
Eu sou a videira Meu Pai é o agricultor
G           D       Em   A7          D
Vós sois os ramos Permanecei no meu amor
D             A7                 D
Se o mundo odeia Permanecei no meu amor
                A7                   D
Se a dor vos assalta Permanecei no meu amor
 D7              G         A7         D
Se a morte vos chega Permanecei em mim

[Estrofe 6]
D          Bm         G              A7
Eu sou a videira Meu Pai é o agricultor
G           D       Em   A7          D
Vós sois os ramos Permanecei no meu amor
 D                    A7                  D
Quando a estrada é difícil Permanecei no meu amor
                     A7                     D
Quando o passo é impossível Permanecei no meu amor
 D7                 G        A7          D
Quando treme a esperança Permanecei em mim

[Estrofe 7]
D          Bm         G              A7
Eu sou a videira Meu Pai é o agricultor
G           D       Em   A7          D
Vós sois os ramos Permanecei no meu amor
D                    A7                  D
Sem cansar ou desanimar: Permanecei no meu amor!
D                 A7                D
Sem amarras a Segurar: Permanecei no meu amor!
  D7                G        A7          D
Sem temor, sempre a cantar: Permanecei em mim!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-sou-a-videira/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c283cbad-084f-5f7d-8cd1-2638d4b80819', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'comunhao', 11, '8a56b398-7cb2-5c2d-b614-f7d55d2cfba3', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fdd7a255-6cda-5bfc-b819-b81e8b1f81fb', 'Pão da Vida', 'Músicas Católicas', 'G', 'Tom: G

[Estrofe 1]
G        C9     G           C9
Na comunhão, Jesus Se dá no pão
     G          C9        D  (C  D)
O Cordeiro imolado é refeição
G           C9      G          C9
Nosso alimento de amor e salvação
   G              C9           D  (C  D)
Em torno deste altar somos irmãos

[Refrão]
          G           C9             G  (C  D)
O pão da vida és Tu Jesus, o Pão do Céu
    G            C9           G
O Caminho, a Verdade, via de amor
         F     D          G  (C  D)
Dom de Deus, nosso Redentor

[Estrofe 2]
G       C9        G         C9
Toma e come, isto é o meu Corpo
        G            C9         D   (C  D)
Que do trigo se faz pão, é refeição
G          C9     G              C9
Na Eucaristia, o vinho se torna Sangue
      G      C9                D  (C  D)
Verdadeira bebida, nossa alegria

[Refrão]
          G           C9             G  (C  D)
O pão da vida és Tu Jesus, o Pão do Céu
    G            C9           G
O Caminho, a Verdade, via de amor
         F      D         G  (C  D)
Dom de Deus, nosso Redentor', '', 'Cantar a Missa', 'https://www.cantaramissa.com.br/cantos-missa/ver/o-pao-da-vida/cifra/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e8d88549-6c1e-5c9f-9d28-d6553e9a163e', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'comunhao', 12, 'fdd7a255-6cda-5bfc-b819-b81e8b1f81fb', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2a9c24aa-154c-5317-b62c-bc9a8418bdf8', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'pos-comunhao', 13, '9dc9eb4a-9ca6-58fe-9dfe-7da52c5e4166', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b6903c67-4d49-5ae9-8d31-22e36bb7f655', 'Vem, Espírito Santo', 'Comunidade Católica Shalom', 'F#', 'Tom: F#

[Intro] Gb7M  B7M  Gb7M  B7M  G#m7

Gb7M           B7M
Vem, Espírito Santo
 Gb7M               B7M
Vem e crava em mim Teu amor
Ebm7(9)           Bbm7
Vem, ensina-me a caminhar
Ebm7(9)         Bbm7
e alegra-me com Teu falar
E7M            Db7(4/9)
E então me faz reviver

Gb7M             B7M/D#
Vem, ó vento tão forte
Gb7M          B7M/D#
Vem e muda meu coração
Ebm7(9)               B7M  Bbm7  Ebm7(9)
Meus valores, minhas decisões
                        Bbm7
faz nascer em mim Teus frutos
         E7M/B  Db7(4/9)
Pois sou Teu e somente Teu

Gb7M             B7M  Ebm7(9)       D7M
Vem, ó Espírito Santo. Vem, inunda meu ser
B7M            Bbm7   G#m7    E7M      Db7(4/9)
E preenche os meus vazios. Vem, derrama Teu poder
Gb7M             B7M  Ebm7(9)      D7M
Vem, ó Espírito Santo. Vem, inunda meu ser
B7M            Bbm7   G#m7    E7M   Db7(4/9)
E preenche os meus vazios. Só em Ti quero viver', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43553d34-697d-58e9-bc8b-7acf7e5b329b', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'pos-comunhao', 14, 'b6903c67-4d49-5ae9-8d31-22e36bb7f655', 'F#', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2b276b84-294f-5102-9457-18541750e3b0', 'Procurais a Jesus de Nazaré?', 'Paulo Neto', 'E', 'Tom: E

[Intro] E  C#m  A  B
        E  G#m  A  F#m
        E  B  E

     E
Procurais a
  C#m    A   B  E
Jesus de Nazaré
    G#m   A   F#m
Ele não está aqui
    E  B    E
Ele ressuscitou

     E
Procurais a
  C#m    A   B  E
Jesus de Nazaré
    G#m   A   F#m
Ele não está aqui
    E  B    E
Ele ressuscitou (bis)', 'https://www.youtube.com/watch?v=ZwhKHu6dhJI', 'Cifra Club', 'https://www.cifraclub.com.br/pn-liturgia-catolica/pos-comunhao-para-vigilia-pascal-e-domingo-de-pascoa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15d46dc9-5bf5-59e1-856f-ba05e0c2309d', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'pos-comunhao', 15, '2b276b84-294f-5102-9457-18541750e3b0', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8b884baa-9494-508e-a1fd-a417ab9aec73', 'Ide Anunciai', 'Eliana Ribeiro', 'Dm', 'Tom: Dm

[Intro] Dm  Bb9  C  Am (2x)

Dm                      Bb9              C9          G
Eu te escolhi antes que fosse formado no seio de tua mãe
Dm               Bb9            C9           G
Olhei por tua infância te recobri com meu amor
Dm                 Bb9              C9                   G
Olhei por tua juventude para que o mal não pudesse te tocar
Bb9      C9            Bb9                   C9
Te formei te consagrei chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide anunciai o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar o meu amor aos corações
Bb9                  C9
Usai os dons do céu E vos deixai tomar
Bb9                C9            Bb9   C9         Dm
pelo poder do meu santo espírito Ide anunciai!

[Passagem] Dm  Bb9  C  Am

Dm                 Bb9          C9             G
Não olhei o teu passado nem os erros que cometeste
Dm                      Bb9             C9                  G
Não te escolhi pelo que és mas te escolhi porque em ti eu sou
Dm              Bb9              C9         G
Eu vou te purificar cada vez que eu te enviar pois
Bb9      C9            Bb9                   C9
Te formei te consagrei chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide anunciai o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar o meu amor aos corações
Bb9                  C9
Usai os dons do céu E vos deixai tomar
Bb9                C9            Bb9   C9         Dm    Bb9
pelo poder do meu santo espírito Ide anunciai!
   C9          Am
OOOOOOOOOOOOooooooooooooooo
Dm      Bb9         C9          Am
Para levar o meu amor aos corações
Bb9                  C9
Usai os dons do céu E vos deixai tomar
Bb9                C9            Bb9   C9         Bb9
pelo poder do meu santo espírito Ide anunciai!

  Dm          F       C          Dm     Bb9    G              Dm
  (Ide Anunciai)     Ide Anunciai   OOOOOooooo   Ide Anunciai', '', 'Música Católica', 'https://www.musicacatolica.com.br/elianaribeiro/cifra/eliana-ribeiro-ide-anunciai/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1a0ff8dc-6db8-504a-9f82-1af37a2e194e', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'final', 16, '8b884baa-9494-508e-a1fd-a417ab9aec73', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('35131334-ac8b-5819-a57c-89731a33f703', 'Anunciamos o Rei', 'Comunidade Palavra Viva', 'F#', 'Tom: F#

[Intro] F#  B  B  F#  B  F#  C#  B

F# C# B
Das montanhas e dos vales,
F# C# B
Dos nosso campos e cidades
F# C# Bmaj7
O povo novo se une,
Abm7 C#
Louvando a Deus e proclamando seu Nome ôôô

F# C# B
Ele é o criador,
F# C# Bmaj7
Que em meio a nós faz Sua Morada
F# C# B
Para ser sal e luz,
Abm7 C#
Deus nos chama a anunciá-Lo ao mundo

[Refrão]
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, Ab B C#
Vivendo os dons do Santo Espírito
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, C# F#
Elevamos o Nome de Jesus

[Solo] B  F#  C#  B

F# C# B
Nós somos o Seu Exército
F# C# B, Preparados pra Batalha, F# C# Bmaj7, Se contigo estivermos, Abm C# F#
Não temeremos certo é a Vitória ôôô
C# B
A fé é nosso escudo
F# C# B
a nossa espada é a Palavra
F# C# B
Reveste-nos da Tua Força
Ab7 C# Fm C#
E nos ajuda tudo superar

[Refrão]
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, Ab B C#
Vivendo os dons do Santo Espírito
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, C#
Elevamos o Nome de Jesus

[Solo] D  E  F#  D  E  C#  D

[Modulação para G]
G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D
Vivendo os dons do Santo Espírito
G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D G
Elevamos o Nome de Jesus

G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D
Vivendo os dons do Santo Espírito
G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D G
Elevamos o Nome de Jesus

C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D G
Elevamos o Nome de Jesus', '', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/anunciamos-o-rei-com-palavra-viva.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('63e47433-972e-598a-9e7f-71e13cc2e89d', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'final', 17, '35131334-ac8b-5819-a57c-89731a33f703', 'F#', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b6a2e9a-b01a-56a9-9c76-406d35894d01', 'cdbddc70-e141-531c-b8c9-ffa076f17cd6', 'final', 18, '79b25a4e-84f6-52d8-967b-9e3bb9f3de79', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'cdbddc70-e141-531c-b8c9-ffa076f17cd6'; -- deve dar 19

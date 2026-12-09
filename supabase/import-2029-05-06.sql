-- Repertório 2029-05-06 — 6º Domingo da Páscoa (branco) — 19 músicas
-- Gerado de repertorio-2029/maio/2029-05-06.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('7ff47cb2-8550-551b-9a1e-52f62e10a236', '2029-05-06', '19:00', '6º Domingo da Páscoa', 'branco', '1ª Leitura: At 8,5-8.14-17 · Salmo: Sl 65(66) — refrão: Aclamai o Senhor Deus, ó terra inteira, cantai salmos a seu nome glorioso! · 2ª Leitura: 1Pd 3,15-18 · Evangelho: Jo 14,15-21') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('562ffa3f-ffb0-5494-9e98-83ce943b3f7d', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'entrada', 0, 'bc391f07-509d-5680-bc7f-36ca93042bd0', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0278f711-89a8-5393-92e0-44e5c415e2cc', 'Cantai ao Senhor um Cântico Novo', 'Pe. Jonas Abib', 'Gm', 'Tom: Gm
[Intro] Gm  Dm  A7  Dm

[Estrofe 1]
Dm             A7
Cantai ao Senhor um cântico novo
Dm
Cantai ao Senhor um cântico novo
D7             Gm
Cantai ao Senhor um cântico novo
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 2]
Dm             A7
Porque Ele fez, Ele faz maravilhas
Dm
Porque Ele fez, Ele faz maravilhas
D7             Gm
Porque Ele fez, Ele faz maravilhas
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 3]
Dm             A7
É Ele quem dá o Espírito Santo!
Dm
É Ele quem dá o Espírito Santo!
D7             Gm
É Ele quem dá o Espírito Santo!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 4]
Dm             A7
Jesus é o Senhor! Amém Aleluia!
Dm
Jesus é o Senhor! Amém Aleluia!
D7             Gm
Jesus é o Senhor! Amém Aleluia!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 5]
Dm             A7
Louvai o Senhor! Amém Aleluia!
Dm
Louvai o Senhor! Amém Aleluia!
D7             Gm
Louvai o Senhor! Amém Aleluia!
Dm             A7        Dm
Louvai o Senhor! Louvai o Senhor!
Dm             A7        Dm        A7        Dm
Louvai o Senhor! Louvai o Senhor!', 'https://www.youtube.com/watch?v=R1_smH9qX7o', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1560-cantai-ao-senhor-um-cantico-novo-pe-jonas-abib', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d75d1a86-e046-554b-82a1-701a1684f0a7', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'entrada', 1, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('859d476e-bc52-50ef-922a-5abacca9690a', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'entrada', 2, '248dd978-4bec-5bab-8c34-6927ceef3780', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f2cdbcb5-4428-541c-9dc9-c26b2f57ade3', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b28f809e-8a60-5753-9858-37c773d263eb', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4ee7e426-1f1e-5be0-ba8b-4fefc714696e', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'oferendas', 5, '412a607a-44b3-57e7-b833-e59b1fc96fc2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b712cf56-30b3-58cf-87e7-d43fa0ac015b', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'oferendas', 6, '1e2e8929-f740-5a61-b8b9-8586f6bbd44f', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b3920139-5e79-5327-b876-a49c1342b062', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'oferendas', 7, 'a6d5a0de-43b1-582f-9987-59727687f116', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7a18ad9d-aa11-59bf-9f99-18d4f3f7c30a', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2fb638af-415e-5e74-ab49-50c5042549fc', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d1d31303-3c83-5894-b5d0-643884f79f20', 'Prova de Amor Maior Não Há', 'Pe. José Weber', 'Dm', 'Tom: Dm

[Intro] Gm  C  A7
Dm  Gm  A7

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 1:
Gm             C      F        Dm
Eis que eu vos dou um novo mandamento
Gm                C         F             A7
Amai-vos uns aos outros como eu vos tenho amado

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 2:
Gm                  C             F            Dm
Vós sereis os meus amigos se seguirdes meu preceito
Gm               C           F             A7
Amai-vos uns aos outros como eu vos tenho amado

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 3:
Gm           C       F            Dm
Permanecei em meu amor e segui meu mandamento
Gm                C           F             A7
"Amai-vos uns aos outros como eu vos tenho amado"

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 4:
Gm                    C          F        Dm
E chegando a minha páscoa, vos amei até o fim
Gm               C           F             A7
Amai-vos uns aos outros como eu vos tenho amado

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 5:
Gm        C            F              Dm
Nisto todos saberão que vós sois os meus discípulos
Gm                C         F             A7
Amai-vos uns aos outros como eu vos tenho amado"

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!', 'https://www.youtube.com/watch?v=Y0aX1eYbIFA', 'Cifra Club', 'https://www.cifraclub.com.br/padre-jose-weber/prova-de-amor-maior-nao-ha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9e2f45b5-0f5f-5821-805c-f65eb85f0a21', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'comunhao', 10, 'd1d31303-3c83-5894-b5d0-643884f79f20', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d5c71ab0-80fe-521f-a60c-b56f0587be18', 'Eis Jesus, o Pão da Vida', 'Músicas Católicas', 'Em', 'Tom: Em

Em                      Am
Eis Jesus, o Pão da vida
B7               Em
Imolado neste altar
                    B7
Nosso pão de cada dia
                   Em
Para o nosso caminhar!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em              Am
Nesta santa Eucaristia
B7                      Em
Deus nos mostra o seu caminho
                  B7
Quer à nossa comunhão
                      Em
Neste pão e neste vinho

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em                 Am
Vem, Jesus, ser alimento
B7                 Em
Pra vivermos teu amor!
                    B7
Nossa força e sustento
                   Em
És somente tu, Senhor!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em               Am
Precisamos de tua força
B7                  Em
Vem, Jesus, nos redimir
                   B7
Vem, inspira os que têm tanto
                   Em
Que eles saibam repartir!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em               Am
Obrigado, meu Senhor
B7                 Em
Pela santa comunhão!
                   B7
Nesta mesa da partilha
                   Em
Quero amar o meu irmão!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eis-jesus-o-pao-da-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5884f78c-0c98-57c5-abeb-50e0bb980a90', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'comunhao', 11, 'd5c71ab0-80fe-521f-a60c-b56f0587be18', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bbc85c49-833f-5660-80a2-f86377676793', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'comunhao', 12, 'fdd7a255-6cda-5bfc-b819-b81e8b1f81fb', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dc899a83-e987-5f0b-9a5a-4ea6fa50de22', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'pos-comunhao', 13, 'b6903c67-4d49-5ae9-8d31-22e36bb7f655', 'F#', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bc89b70a-266d-5388-9c5d-2d2d3face41c', 'Vem, Vem, Vem, Espírito Santo', 'Católica Jovem', 'G', 'Tom: G

[Intro] G  C  D7
        G  D7

G            Bm           C
Vem, Vem, Vem, Espírito Santo
                   D7
Transforma a minha vida
           G   D7
Quero Renascer
G            Bm           C
Vem, Vem, Vem, Espírito Santo
                   D7
Transforma a minha vida
           G   Dm7
Quero Renascer

       G7    C              D7
Quero abandonar-me em Seu Amor
       G             Bm       Em
Encharcar-me em Seus Rios, Senhor
     C             D7
Derrubar as barreiras
             Dm7  G7
Em meu coração
      C              D7
Quero abandonar-me em Seu Amor
       G             Bm       Em
Encharcar-me em Seus Rios, Senhor
     C             D7
Derrubar as barreiras
             G  D7
Em meu coração

G            Bm           C
Vem, Vem, Vem, Espírito Santo
                   D7
Transforma a minha vida
           G   D7
Quero Renascer
G            Bm           C
Vem, Vem, Vem, Espírito Santo
                   D7
Transforma a minha vida
           G   Dm7
Quero Renascer

 G7          C              D7
Quero abandonar-me em Seu Amor
       G             Bm       Em
Encharcar-me em Seus Rios, Senhor
     C             D7
Derrubar as barreiras
             Dm7  G7
Em meu coração
      C              D7
Quero abandonar-me em Seu Amor
       G             Bm       Em
Encharcar-me em Seus Rios, Senhor
     C             D7
Derrubar as barreiras
             G  D7
Em meu coração

G                       C
Vem, Vem, Vem, Espírito Santo
                   D7
Transforma a minha vida
           G   D7
Quero Renascer
G                       C
Vem, Vem, Vem, Espírito Santo
                   D7
Transforma a minha vida
           G   C  Cm  G
Quero Renascer', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolica-jovem/vem-vem-vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d04b340f-91a6-5ba7-bd60-f261cb81eb96', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'pos-comunhao', 14, 'bc89b70a-266d-5388-9c5d-2d2d3face41c', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f42e18db-02f9-5c5d-8bc5-957edab95038', 'O Senhor Ressurgiu', 'Pe. Ney Brasil', 'Eb', 'Tom: Eb

[Intro] Eb  Gm  Ab  Gm  Fm  Bb  Eb4  Eb

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!

[Primeira Parte]
  Cm        Dm           Gm
O Cristo, Senhor ressuscitou
  Fm        Eb         Bb
A nossa esperança realizou
   Eb     Eb7        Fm
Vencida a morte para sempre
   F      F7         Bb
Triunfa a vida eternamente!

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!

[Segunda Parte]
  Cm       Dm           Gm
O Cristo remiu a seus irmãos
   Fm          Eb          Bb
Ao Pai os conduziu por sua mão
     Eb     Eb7           Fm
No Espírito Santo unida esteja
    F        F7             Bb
A família de Deus, que é a Igreja!

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!

[Terceira Parte]
  Cm            Dm            Gm
O Cristo, nossa Páscoa, se imolou
    Fm        Eb          Bb
Seu sangue da morte nos livrou
    Eb         Eb7        Fm
Incólumes, o mar atravessamos
    F          F7       Bb
E à Terra Prometida caminhamos!

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!', 'https://www.youtube.com/watch?v=mKb86inKMyA', 'Cifra Club', 'https://www.cifraclub.com/cnbb/o-senhor-ressurgiu/stspzhp.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c66159b9-1296-519f-a15a-d342f90aa052', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'pos-comunhao', 15, 'f42e18db-02f9-5c5d-8bc5-957edab95038', 'Eb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e54be163-f7c0-5b5b-9ab0-1940be5bcc26', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'final', 16, '8b884baa-9494-508e-a1fd-a417ab9aec73', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('772043b7-1868-532f-b6fc-e50c91a1f2e7', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'final', 17, '35131334-ac8b-5819-a57c-89731a33f703', 'F#', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8704f379-152e-501d-8889-7ddcef422c33', 'Eu Creio Num Mundo Novo', 'Pe. Geraldo Pennock', 'E', 'Tom: E

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 1]
    B7             E           B7       E
Em toda pequena oferta,  na força da união
        A                E    F#           B7
No  pobre  que  se  liberta Eu  vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 2]
     B7              E         B7            E
Na mão que foi estendida, no dom da libertação
A               E         F#         B7
Nascendo uma nova vida, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 3]
      B7         E         B7            E     B7
Nas flores oferecidas e quando se dá perdão
      A           E           F#         B7
Nas dores compadecidas, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 4]
      B7               E          B7                 E
Nos homens que estão unidos/ com outros, partindo o pão
    A         E
Nos fracos fortalecidos
     F#         B7
Eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!', 'https://www.youtube.com/watch?v=8SwkZ_1DYJ4', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-creio-num-mundo-novo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('97ed8d97-4894-586e-8c70-0cf3501f028e', '7ff47cb2-8550-551b-9a1e-52f62e10a236', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7ff47cb2-8550-551b-9a1e-52f62e10a236'; -- deve dar 19

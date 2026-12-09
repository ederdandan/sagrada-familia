-- Repertório 2029-09-09 — 23º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/setembro/2029-09-09.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('f30ca31f-63b9-5766-9bb5-9d5b21a3d273', '2029-09-09', '19:00', '23º Domingo do Tempo Comum', 'verde', '1ª Leitura: Ez 33,7-9 · Salmo: Sl 94(95) — refrão: Não fecheis o coração; ouvi hoje a voz de Deus! · 2ª Leitura: Rm 13,8-10 · Evangelho: Mt 18,15-20') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3d29b191-3207-5d23-a445-75cc2b578da7', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'entrada', 0, '5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('367c5961-8e11-5077-b4b3-9744e90d21f4', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'entrada', 1, 'bc391f07-509d-5680-bc7f-36ca93042bd0', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5de75d44-1033-5df3-a6fa-d5943aee041a', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'entrada', 2, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3ccd6b71-5a9e-5ae8-bd1b-1c9dc1d25186', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('03f04392-37f7-55e0-acdf-629c7dff7a1d', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('210f3b93-f0ca-5193-83c6-15feb9713a7c', 'Um Coração para Amar', 'Pe. Zezinho', 'G', 'Tom: G

[Estrofe 1]
G              Am
Um coração para amar,
D7             C         G
Pra perdoar e sentir
G7             C
Para chorar e sorrir
D              E
Ao me criar tu me destes
Em             Am
Um coração pra sonhar,
D7             G
Inquieto e sempre a bater
G7             C
Ansioso por entender
D              E
As coisas que tu me deste

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)

[Estrofe 2]
G              Am
Quero que o meu coração,
D7             C         G
Seja tão cheio de paz
G7             C
Que não se sinta capaz,
D              E
De sentir ódio ou rancor
Em             Am
Quero que a minha oração,
D7             G
Possa me amadurecer
G7             C
Leve-me a compreender
D              E
As consequências do amor

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)', 'https://www.youtube.com/watch?v=LadrZqwfq3A', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/157-um-coracao-para-amar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('da598610-2c3a-5fa2-ab66-c0a8b0bb0fae', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'oferendas', 5, '210f3b93-f0ca-5193-83c6-15feb9713a7c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('94b8d1b4-07e5-5696-9f18-1ef328cbb76d', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'oferendas', 6, '412a607a-44b3-57e7-b833-e59b1fc96fc2', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c79042d9-4a37-5032-be3a-bced60a950c0', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'oferendas', 7, '3047805f-afb7-544e-9b1d-caabc1a549db', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e7c1f35a-75ea-5b81-8d4f-8320475d8e5b', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d6944506-a4c8-51b0-91a9-e923ab8b56ef', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fa9423b9-70ff-570b-b39a-c2b438ab1fc9', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'comunhao', 10, '99cfbe05-31a1-5c1c-ba04-079a6acd8148', 'Bb', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c50dbd91-2d7c-5921-a312-93d8c3f3b867', 'Como o Pai Me Amou', 'José Miguel Cubeles', 'D', 'Tom: D

[Refrão]
C        Em       Am
Como o Pai me amou,
F        Dm       G
eu vos tenho amado.
C        G        Am
Permanecei no meu amor,
F        G        C
permanecei no meu amor.

[Estrofe 1]
Am       Em
Se guardarem minhas palavras
F        G        C
e se amarem como irmãos,
Em       Am
partilharão com alegria
F        Dm       G
o dom da fraternidade.

[Estrofe 2]
Se fizerem o que vos mando
e se amarem a verdade,
frutos dareis em abundância,
meu amor manifestar-se-á.

[Estrofe 3]
Não vereis amor tão grande
como aquele que vos dei.
Por vós darei a minha vida,
amai-vos como Eu vos amei.

[Estrofe 4]
Se forem firmes no caminho,
seguindo sempre a verdade,
partilharão meu pleno gozo,
de amar como o Pai me amou.

[Refrão]
C        Em       Am
Como o Pai me amou,
F        Dm       G
eu vos tenho amado.
C        G        Am
Permanecei no meu amor,
F        G        C
permanecei no meu amor.', '', 'Cancioneiro MMaría (Yumpu)', 'https://www.yumpu.com/pt/document/view/12723298/mmaria-musicas-maravilhas-missao-mariamusicasinfo/43', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1ebde938-f74c-5e90-8d4c-2b2082f067c3', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'comunhao', 11, 'c50dbd91-2d7c-5921-a312-93d8c3f3b867', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c9a42c55-c8a4-527c-9d40-d659f702404c', 'Quem Come a Minha Carne', 'Cristiane e Marcos da Matta', 'E', 'Tom: E

[Refrão]
      E           F#m     B7          E
Quem come a minha carne e bebe o meu sangue
C#m         F#m   B7             E              F#m
Tem a vida eterna diz o Senhor: e Eu o ressuscitarei
  B7             E      E7              A     B7       E
E Eu o ressuscitarei, e Eu o ressuscitarei no último dia

[Primeira Parte]
    E           F#m      B7               E
O Senhor é meu pastor,  nada pode me faltar
   E   E7     A Am    E      B7       E
Em verdes pastagens,  Ele me faz repousar

[Segunda Parte]
       E             F#m     B7                    E
Me conduz às águas frescas, e minhas forças restaura
    E     E7      A Am    E     B7         E
Me guia a bons caminhos,  pelo amor de seu nome

[Terceira Parte]
     E              F#m   B7               E
Se caminho em vale escuro, nada terei a temer
        E      E7    A Am     E      B7           E
Pois estás sempre comigo,   tranquilizando o meu ser

[Quarta Parte]
      E            F#m   B7                  E
Um banquete em tua mesa, preparas diante de mim
     E      E7     A  Am E       B7          E
E me unges com perfume,   a minha taça transborda

[Quinta Parte]
       E          F#m   B7                    E
Sua bondade e seu amor, sem fim vão me acompanhar
     E   E7     A Am      E             B7       E
E na casa do Senhor,     pra sempre eu irei habitar', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcos-da-matta-e-cristiane-da-matta/quem-come-a-minha-carne/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e4841d60-7357-5e8e-8ddc-09a1b187e51a', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'comunhao', 12, 'c9a42c55-c8a4-527c-9d40-d659f702404c', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3ce1d1bf-4de9-569d-8ee6-bc7d681749cc', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'pos-comunhao', 13, '9dc9eb4a-9ca6-58fe-9dfe-7da52c5e4166', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cf8aaa13-1e62-53da-be93-e2e1eb1e5491', 'Um Só Corpo', 'Comunidade Católica Shalom', 'G', 'Tom: G

Intro: G D/F#   Am Em   C D4 D   G C/G D/G C/G

 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G     C/G D/G C/G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.
 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G     C/G G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.

       Em     D/F#  C/G   G
O teu corpo é ali...men..to
     Em       D       C
Repartido no meio de nós.
G/B  Am       G/B     D4   D
O milagre que nos sustenta
       Am     G/B    D4 D
Nos permite tocar o céu.

Felizes os que vêm...

O teu sangue nos traz a vi..da
Que floresce no lenho da cruz.
Sacrifício que nos transforma,
Realiza em nós a paz.

Felizes os que vêm...

Tua Igreja exultante espe..ra
O banquete que não findará.
No teu corpo e no teu sangue
O mistério do Amor se dá.

 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G     C/G D/G C/G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.
 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G   C/G G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.

Instrumental  G D/F# C G/B  Am G/B D  G D/F# Am Em
C              D   G  C/G G
Um só corpo e coração. (bis)', 'https://www.youtube.com/watch?v=VAcsyG2UsIk', 'Música Católica', 'https://www.musicacatolica.com.br/comunidadecatolicashalom/cifra/comunidade-catolica-shalom-um-so-corpo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('76902c67-4aaa-5557-b9ee-2522c8caf8f3', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'pos-comunhao', 14, 'cf8aaa13-1e62-53da-be93-e2e1eb1e5491', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dcfe7c30-9b10-53b3-a34f-5bd618e49974', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'pos-comunhao', 15, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a3e69e17-3c98-5e63-be8c-b9b3b0575dda', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'final', 16, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c93cd524-0d7f-577c-bf79-eb7b92a81f6b', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'final', 17, '487237fe-702c-5eb8-8c04-0dbe8bc1dc97', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('95c855a6-caa5-58de-80f6-c956b3d84597', 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273', 'final', 18, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'f30ca31f-63b9-5766-9bb5-9d5b21a3d273'; -- deve dar 19

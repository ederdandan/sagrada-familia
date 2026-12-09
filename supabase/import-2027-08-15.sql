-- Repertório 2027-08-15 — Assunção de Nossa Senhora (branco) — 19 músicas
-- Gerado de repertorio-2027/agosto/2027-08-15.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('e4ace613-6a4b-570c-978b-41de3fe259b4', '2027-08-15', '19:00', 'Assunção de Nossa Senhora', 'branco', '1ª Leitura: Ap 11,19a;12,1-6a.10ab · Salmo: Sl 44(45),10bc.11.12ab.16 (R. 10b) — refrão: À vossa direita se encontra a rainha, com veste esplendente de ouro de Ofir. · 2ª Leitura: 1Cor 15,20-27a · Evangelho: Lc 1,39-56 (Cântico de Maria)') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7b7a6d4-b664-5351-8e4e-3181f782ec13', 'Ó Mãe do Redentor', 'Pe. José Weber', 'D', 'Tom: D
[Intro] G  Bm  A9  D

D              G         D         Bm
Ó Mãe do Redentor, do céu, ó porta,
Em             Bm        A
Ao povo que caiu, socorre e exorta,
Bm7            D         F#m
Pois busca levantar-se, Virgem pura,
Em             Bm        A
Nascendo o Criador da criatura:
G              A         G         Bm        Em
Tem piedade de nós e ouve, suave,
G              Em        A7        D
O anjo te saudando com seu Ave!', 'https://www.youtube.com/watch?v=sOrGvvEhbeM', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/05-jan-2025-epifania-01847602.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ffbce40e-9b88-5e75-8520-de1d0a1936ba', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'entrada', 0, 'f7b7a6d4-b664-5351-8e4e-3181f782ec13', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('68880481-6769-5329-9945-b6a443edf46e', 'A Escolhida', 'Tradicional (DR)', 'D', 'Tom: D

[Intro]
D                     A
Uma entre todas foi a escolhida
Bm                      F#m
Foste tu Maria a serva preferida
G             D
Mãe do meu Senhor
E               A
Mãe do meu salvador
D      G        A      D
Maria, cheia de graça e consolo
G      A              D
Venha caminhar com teu povo
G          A     D    A
Nossa mãe sempre serás
D                     A
Roga pelos pecadores desta Terra
Bm                         F#m
Roga pelo povo que em seu Deus espera
G             D
Mãe do meu Senhor
E              A
Mãe do meu salvador', 'https://www.youtube.com/watch?v=rR1r1G9TY8Q', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/a-escolhida/versao-3.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('952f3c40-5b70-5b2f-81f5-feb8d0f171d8', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'entrada', 1, '68880481-6769-5329-9945-b6a443edf46e', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e90e34d9-7378-553a-9e0f-282a5dc5b91b', 'Maria, Mãe da Igreja', 'Rafael Porto', 'G', 'Tom: G

[Intro] G  D/F#  C  D

[Estrofe 1]
G             D     C          G
Mãe do novo Homem, mãe da Salvação
   C           G          Am         D
Maria mãe da Igreja, para nós intercessão.

[Estrofe 2]
G           D      C            G
Virgem concebida, Mãe do meu Senhor,
 C          G         Am            F       D
Mãe do meu Salvador, Jesus meu Redentor.

[Estrofe 3]
  G        D/F#      Em       Bm
Maria nossa Mãe, o caminho a Jesus,
     C      G/B         Am           D
Me ajuda a seguir, no caminho para o Céu

[Refrão]
G                  D               C         G
Jesus foi que nos disse: " Filho, eis a tua Mãe.
   C              G           Am             D
Mulher eis o teu Filho, permanecei com esse Amor.

[Estrofe 2]
G           D      C            G
Virgem concebida, Mãe do meu Senhor,
 C          G         Am           F     D
Mãe do meu Salvador, Jesus meu Redentor.

[Estrofe 3]
 G         D/F#      Em       Bm
Maria nossa Mãe, o caminho a Jesus,
   C        G/B        Am            D
Me ajuda a seguir, no caminho para o Céu

[Refrão]
G                  D               C         G
Jesus foi que nos disse: " Filho, eis a tua Mãe.
   C              G           Am             D
Mulher eis o teu Filho, permanecei com esse Amor.', '', 'Cifra Club', 'https://www.cifraclub.com.br/rafael-porto/maria-mae-da-igreja/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4e3c7b13-0135-5ed6-a64d-735f8dabae4f', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'entrada', 2, 'e90e34d9-7378-553a-9e0f-282a5dc5b91b', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6cea76ed-d2ba-51cb-938e-cb522eff5875', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba35a8be-a400-5dcf-aa12-cb7b6238ae9e', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('11de1e44-8417-57a0-82db-bd1a1cbab777', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'oferendas', 5, '3047805f-afb7-544e-9b1d-caabc1a549db', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2095f827-81bf-5874-b6ec-8af587c55ad9', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'oferendas', 6, 'dbb465b2-19c0-5888-8491-5b6a064a84d1', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('21785980-ac1d-5967-b6b8-b86c9876a2d5', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'oferendas', 7, '210f3b93-f0ca-5193-83c6-15feb9713a7c', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d65a0d64-6236-5db3-a350-4cf333ffe062', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c854594c-6219-5559-b0dd-b9395609a10d', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('301b28ee-b563-5c98-8874-3e46a29bd594', 'Magnificat', 'Ministério Amor e Adoração', 'E', 'Tom: E

Intro: C#m A B C#m A B
       C#m A E

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador (2x)

A              B              A
Porque ele olhou minha pequenez
B               E/G#
Fez-me bendita entre as nações
A              B
Realizou em mim maravilhas
A        B          A         B         E/G#
Os poderosos derrubou, os humildes exaltou
A            B     A/C#
O seu nome é santo
F#m     E/G#       A               B
Sua misericórdia se estende de geração em geração

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador (2x)

A     B          A             B               E/G#
Os famintos saciou, de mãos vazias os ricos deixou
A               B
Acolheu Israel, seu servidor
A      B          A         B        E/G#
Como aos nossos pais prometera a Abraão
A               B
Em favor dos seus filhos para sempre
F#m      E/G#      A              B
Sua misericórdia se estende de geração em geração

Solo: E B/D# D A/C# E F#m G A

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador

Final: C#m A B
       C#m A E', 'https://www.youtube.com/watch?v=1f_1N6_rw8M', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/ministerio-amor-e-adoracao-magnificat.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('684af4e0-c334-54ce-ae26-0bb9b971fea7', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'comunhao', 10, '301b28ee-b563-5c98-8874-3e46a29bd594', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'O Cântico de Maria', 'Walmir Alencar (Ministério Adoração e Vida)', 'F', 'Tom: F

Intro: F9 F4 F F9 F4 F Dm C Bb

F                Dm7         F/C
A minha alma engrandece e glorifica ao Senhor
Bb                  Gm7            C/E
Meu espírito se alegra em Deus, meu Salvador
Bb             C9/E   C      Bb9       Gm         C/E
Meu Salvador, Meu Salvador, Meu Salvador, Meu Salvador

F             Dm                      F/C
Ele olhou minha pequenez, fez-me bendita entre as nações
Bb                      Gm7       C/E
Realizou em mim maravilhas, o Poderoso
Bb9      C9/E  C    Bb9  Gm7      C/E
Poderoso, Poderoso, Poderoso, Poderoso

F           Dm             F/C
A sua misericórdia é de geração em geração
Bb                    Gm7          C
Sobre os que temem Aquele, cujo nome é Santo
Bb9      C9/E  C  Bb9  Gm7      C
É Santo, É Santo, É Santo, É Santo

Bb9
Agiu com poder, com o seu braço forte
C/E                   C
Orgulhosos dispersou, poderosos destronou
Bb9                 Gm7
Exaltou os humildes, saciou os famintos
Bb/C
Despediu os ricos sem nada
Bb9
Lembrou-se do amor a Israel, o seu servo
C9/E               C
Conforme prometeu a nossos pais, em favor
Bb9                   Gm7
De Abraão e sua posteridade, para todo o sempre
Bb/C
Para todo o sempre (2x)

Bb7M(9)    C9/E    C    Bb7M(9)   Gm7      C
Para sempre, Para sempre, Para sempre, Para sempre
Bb9         C9/E    C           Bb9   Gm7       C
Meu Salvador, Poderoso, cujo nome é Santo para sempre!
Gm7          C       Gm7   C      Gm7      C
Para sempre, Para sempre, sempre', 'https://www.youtube.com/watch?v=d6YA9xWcU1M', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-adoracao-vida/o-cantico-de-maria/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f4c2e906-0bf7-5811-a6e3-34b972efba77', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'comunhao', 11, '276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bb292b10-764d-5819-ac6c-d4f6fab686df', 'Magnificat - Cântico de Maria', 'Marcelo Oliveira', 'D', 'Tom: D

Intro: D C G D (bis)

D G C G
C       G                  D
Manifestou o poder do seu braço
C         G                 D
Desconcertou os corações assoberbados
C            G            D
Derrubou do trono os poderosos
C    G        D      D A/C#
Exaltou os humildes

(Refrão)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D    D A/C#
Meu espírito exulta de alegria
Bm                F#m
Minha alma glorifica o Senhor
C               G           D   C
Meu espírito exulta de alegria
G              D                     C
Em Deus, meu Salvador. Meu espírito exulta. (3x)

(Verso 1)
C          G             D
Saciou os indigentes de bens
C            G               D
Despediu os ricos de mãos vazias
C   G        D    C            G         D
Acolheu a Israel, lembrado de sua misericórdia
C         G           D
Conforme prometera a nossos pais
C         G         D        C G D
Em favor da posteridade de Abraão

(Refrão)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D    D A/C#
Meu espírito exulta de alegria
Bm                F#m
Minha alma glorifica o Senhor
C               G           D   C
Meu espírito exulta de alegria
G              D                     C
Em Deus, meu Salvador. Meu espírito exulta. (3x)

(Refrão final)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D
Meu espírito exulta de alegria', '', 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/magnificat-cantico-de-maria', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7e5d4f3f-817c-5799-b56c-d192814520d8', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'comunhao', 12, 'bb292b10-764d-5819-ac6c-d4f6fab686df', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'Santa Maria, Eu Quero Te Agradecer (Ação de Graças)', 'Irmã Míria T. Kolling', 'A', 'Tom: A

        A                      D
Santa Maria, eu quero te agradecer
                                 A
Por teu Filho que é a nossa salvação
                                   E
Santa Maria, escuta, eu quero te dizer
                                 A
Teu Jesus está aqui, no meu coração!

        E                  A
Santa Maria, estou tão contente
                   E
Jesus, que está contigo
                   A
Também está com a gente!

        E                     A
Santa Maria, ouve o que eu te digo
                E                  A
Na Santa Eucaristia, Jesus ficou comigo', 'https://www.youtube.com/watch?v=syMrwve_vF0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/santa-maria-eu-quero-te-agradecer-acao-de-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('deed56aa-dcb7-506f-9ca2-d33a544b17dc', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'pos-comunhao', 13, '27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5b1e26ef-5a2a-5ca6-880a-3ba202e89ee1', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'pos-comunhao', 14, '96dc710b-b147-5903-8e46-ee479d6d41a7', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'Sempre Te Darei Graças', 'Coral Pequenos Cantores de Curitiba', 'B', 'Tom: B

[Intro] B  F#  G#m
        E  B  F#

B                           F#         G°  G#m                D#m
Graças, sempre te darei graças Senhor,   graças, pelo teu infinito amor
E                         B      C#m            F#            B  B7
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

   E                   F#          D#m      G#m
Jesus, estou em tua mesa de fraterna refeição
C#m                  F#                    B  B7
Fonte de vida, esperança e presença de luz
         E           F#   D#m         G#m
Que me faz ficar contigo e com teu amor
       C#m             F#                E  B/D#
Transborda em meu coração tua paz, Jesus

E                           F#         G°  G#m                D#m
Graças, sempre te darei graças senhor,   graças, pelo teu infinito amor
   E                     B        C#m            F#           B  F#
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

[Solo] B  F#  G#m  E
       B  F#  B7

   E              F#         D#m             G#m
Jesus, eu te agradeço pela tua presença sagrada
    C#m                F#                  B  B7
Tu és verdadeiro alimento no vinho e no pão
       E                 F#            D#m           G#m
Teu corpo e teu sangue saciam toda a sede e toda a fome
      C#m              F#               E  B/D#
Te louvo e te dou graças nesta comunhão

  E                       B           G°  G#m                D#m
Graças, sempre te darei graças senhor,   graças, pelo teu infinito amor
    E                     B       F#                          B  F#
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

[Solo] B  F#  G#m  E
       B  F#  B

  E                   F#         D#m                 G#m
Jesus, és pão vivo do céu, que desceu para a vida do mundo
 C#m           F#                 B       B7
Teu Espírito Santo renova-me e traz a luz
 E                    F#        D#m          G#m
Luz que ilumina os caminhos e conduz a tua igreja
    C#m         F#                E   B/D#
Com fé e confiança, te louvo, Jesus', 'https://www.youtube.com/watch?v=UPKQKcmTKJI', 'Cifra Club', 'https://www.cifraclub.com.br/grupo-de-canto-dalbergia/sempre-te-darei-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('92e21753-c7ac-5677-8f76-4ce1c87e9738', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'pos-comunhao', 15, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f6d059f-4ffd-5c2c-a4a1-b721a90a9098', 'À Senhora Aparecida', 'Pe. Zezinho', 'G', 'Tom: G
[Intro] G  D7  G  D7   G

[Refrão]
G                       E               Am
Venho cantar meu canto, cheio de amor e vida
               D                                  G
Venho louvar aquela a quem chamo "Senhora de Aparecida"
G              E                 Am
Venho louvar Maria mãe do libertador
C              G               D              G
Venho louvar a virgem de cor morena, por seu amor
C              G               D              G   C  G  D7  G
Venho louvar a virgem de cor morena, por seu amor

[Estrofe 1]
G                                E             Am
Quero lembrar os fatos que aconteceram naquele dia
                    D                          G
Quando por entre as redes, aquela imagem aparecia
G                E                             Am
Vendo surgir das águas a tosca imagem de negra cor
C           G              D                 G
Agradeceram todos à mãe de Cristo por tanto amor
C           G              D                 G   C  G  D7  G
Agradeceram todos à mãe de Cristo por tanto amor

[Refrão]

[Estrofe 2]
 G                             E                Am
Quero entender o culto que começou, desde aquele dia
 D                                          G
Muitos não compreendem, dizendo ser uma idolatria
 G              E                             Am
Mas neste simbolismo daquela imagem, de negra cor
 C            G           D              G
Chega-se com Maria ao santuário do Salvador
 C            G           D              G  C G D7 G
Chega-se com Maria ao santuário do salvador

[Refrão]

[Estrofe 3]
G                                  E             Am
Torno a lembrar os fatos que agora tocam a tanta gente
                D                              G
Esta senhora humilde, de cor morena, se fez presente
G            E                                Am
Numa nação, aonde imperava a mancha da escravidão
C               G                  D                  G
Nossa senhora escura nos diz que o Cristo nos quer irmãos
C               G                  D                  G  C G D7 G
Nossa senhora escura nos diz que o Cristo nos quer irmãos

[Refrão]

[Estrofe 4]
G                                  E            Am
Hoje, que eu vejo gente voltar contente de aparecida
                 D                            G
Penso na minha igreja com os pequenos comprometida
G             E                             Am
Penso nas diferenças que ainda ferem o meu país
C                  G               D                G
Peço que a mãe do Cristo conduza o povo ao final feliz
C                  G               D                G  C G D7 G
Peço que a mãe do Cristo conduza o povo ao final feliz

[Refrão]

[Estrofe 5]
G                              E            Am
Hoje eu me fiz romeiro sem ilusão e sem utopia
              D                              G
Fui visitar a casa que construíram pra mãe Maria
G               E                            Am
E, no meu jeito simples de entender esta devoção
C                G                 D              G
Virgem morena eu disse: conduz meu povo à libertação
( C  G  D7  G  C  G )', 'https://www.youtube.com/watch?v=oxtflFnXPTk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/-senhora-aparecida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7cd0cd02-5b5c-5d30-9da8-89784e24273b', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'final', 16, '8f6d059f-4ffd-5c2c-a4a1-b721a90a9098', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('259aa271-ec23-54c2-8045-8023949177b1', 'Mãe do Céu Morena', 'Pe. Zezinho', 'D', 'Tom: D

[Intro]  D  A7/C#  Bm  Bm/A  G  G/F#  Em  Em7  A  A7  G  D

 D            A  D
Mãe do Céu morena
                      G  A  D
Senhora da América lati-i-na
      G                    A
De olhar e caridade tão divina
    A7                       G  D
De cor igual a cor de tantas raças

 D            A  D
Virgem tão serena
                             G  A  D
Senhora destes povos tão sofri-i-dos
    G                       A
Patrona dos pequenos e oprimidos
   A7                      G  D  D7
Derrama sobre nós as tuas graças

   G
Derrama sobre os jovens tua luz
    D                           Bm
Aos pobres vem mostrar o teu Jesus
   Em              A
Ao mundo inteiro traz
        G  A7  D  D7
O teu amor de mãe

  G
Ensina quem tem tudo a partilhar
  D                             Bm
Ensina quem tem pouco a não cansar
  Em          A
E faz o nosso povo
      G  A7  D
Caminhar em paz

( D  Bm  Bm/A  A  D )
( Bm  Bm/A  G  A  D )

 D            A  D
Mãe do Céu morena
                      G  A  D
Senhora da América lati-i-na
      G                    A
De olhar e caridade tão divina
    A7                       G  D
De cor igual a cor de tantas raças

 D            A  D
Virgem tão serena
                             G  A  D
Senhora destes povos tão sofri-i-dos
    G                       A
Patrona dos pequenos e oprimidos
   A7                      G  D  D7
Derrama sobre nós as tuas graças

   G
Derrama a esperança sobre nós
  D                          Bm
Ensina o povo a não calar a voz
   Em           A
Desperta o coração
            G  A7  D  D7
De quem não acordou

  G
Ensina que a justiça é condição
  D                         Bm
De construir um mundo mais irmão
  Em           A
E faz o nosso povo
      G  A7  D  G  Gm  D
Conhecer Je-sus', 'https://www.youtube.com/watch?v=ckyMMXD8Jqc', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/mae-do-ceu-morena/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0aec115f-0dbe-5e1b-9e72-cc0c0cd66849', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'final', 17, '259aa271-ec23-54c2-8045-8023949177b1', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'Imaculada, Maria de Deus', 'Frei Fabreti — letra: José Thomaz Filho', 'G', 'Tom: G
Intro: G  C  D
       G  C  G

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 1:
                               C
Um coração que era sim para a vida
        D                        G
Um coração que era sim para o irmão
        C                    G
Um coração que era sim para Deus
 E7       Am7       D           G
Reino de Deus renovando este chão

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 2:
                           C
Olhos abertos pra sede do povo
           D                   G
Passo bem firme que o medo desterra
           C                     G
Mãos estendidas que os tronos renegam
 E7       Am7         D7        G
Reino de Deus que renova esta terra

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 3:
                                C
Faça-se, ó Pai, vossa plena vontade
               D                  G
Que os nossos passos se tornem memória
          C               G
Do amor fiel que Maria gerou
 E7       Am7     D7          G
Reino de Deus atuando na História

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz', 'https://www.youtube.com/watch?v=McjfV4cizfA', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1034-imaculada-maria-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fe7c973a-fc9a-5d85-a407-bf75855fe750', 'e4ace613-6a4b-570c-978b-41de3fe259b4', 'final', 18, 'ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'e4ace613-6a4b-570c-978b-41de3fe259b4'; -- deve dar 19

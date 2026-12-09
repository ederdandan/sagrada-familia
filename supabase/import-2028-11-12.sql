-- Repertório 2028-11-12 — 32º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/novembro/2028-11-12.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('add2b3bf-7aec-5570-9609-c7cb0cc83813', '2028-11-12', '19:00', '32º Domingo do Tempo Comum', 'verde', '1ª Leitura: 2Mc 7, 1-2. 9-14 · Salmo: Sl 16(17) — refrão: Ao despertar, me saciará vossa presença e verei a vossa face! · 2ª Leitura: 2Ts 2, 16-3, 5 · Evangelho: Lc 20, 27-38') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5f074044-c1b7-5a50-a74b-a3dc9c4df2fc', 'Cristo Vive', 'Músicas Católicas', 'C', 'Tom: C

C               G/B
Cristo vive em mim, Aleluia
Am              Em
Cristo vive em mim, Aleluia
F           C     Am
Oh! Que maravilha é
Dm       G7         C
Que Cristo vive em mim.

Cristo vive em Ti...
Cristo vive em nós...

C               G/B
Cristo vive em mim, Aleluia
Am            Em
Cristo vive em Ti, Aleluia
F           C     Am
Oh! Que maravilha é
Dm       G7         C
Que Cristo vive em Nós.', 'https://www.youtube.com/watch?v=gjD_O7XFxtU', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/cristo-vive/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1b8261f4-ac76-578f-abe1-aa1f4db448d7', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'entrada', 0, '5f074044-c1b7-5a50-a74b-a3dc9c4df2fc', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2469fe22-8b15-50c2-9ab5-78a98eb88f84', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'entrada', 1, 'e283b40a-6626-51f2-8bf5-82ee2b0e3971', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('178ddf9d-d34c-53ff-bc2d-ed18b3671c6a', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'entrada', 2, 'b4dc4530-cedb-5bfb-beb3-c50a5341649f', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('da2a64d7-3565-5500-a512-1552759843db', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4ced00b7-05f8-5a62-bdee-157cd0dda1a4', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('38ace66e-dc7c-5624-acf9-31a0841705b5', 'As Nossas Ofertas de Vinho e de Pão', 'Maria de Fátima de Oliveira / André J. Zamur', 'C', 'Tom: C

[Intro] C

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 1]
      Am                  Em
1. O grão que morrera no seio do chão
   F                  C
Renasce no trigo tornando-se pão
  Dm       G        Em       Am
A uva amassada, pisada, moída
    D                 F        G
Ressurge no vinho, sustento da vida

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 2]
     Am                 Em
2. O pão e o vinho são hoje memória
    F                 C
Do novo Cordeiro na sua vitória
  Dm        G         Em         Am
Sinais da aliança da terra e dos céus
    D                    F         G
No corpo e no sangue do Filho de Deus

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 3]
      Am                 Em
3. Ao Pai ofertamos também nossa vida
    F                   C
O chão que pisamos, a relva florida
    Dm        G          Em       Am
Os frutos da terra, por nós cultivados
    D                  F        G
Se tornem o corpo do Ressuscitado

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição', 'https://www.youtube.com/watch?v=JZkaTIffyK0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/nossa-oferta-de-vinho-e-pao-catolicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c5add3e4-678d-5a37-a79e-fbc70b9f2a74', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'oferendas', 5, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('269a3488-d480-5f49-9c0b-b79b210ef658', 'Pão e Vinho Apresentamos com Louvor', 'Pe. José Weber', 'C', 'Tom: C

[Intro] C  F  G  C

[Refrão] (2x)
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
1. Pão e vinho, repartidos entre irmãos,
   Dm       G       C     C7
são o laço da unidade do teu povo.
F        G       C       Am
Nossas vidas são também pequenos grãos,
   Dm       G       C
que contigo vão formar o homem novo.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
2. Eis aqui a nossa luta, dia a dia,
   Dm       G       C     C7
pra ganhar com o trabalho nosso pão.
F        G       C       Am
Mas Tu és o alimento da alegria,
   Dm       G       C
que dos pobres fortalece o coração.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
3. Vem, Senhor, vem caminhar à nossa frente,
   Dm       G       C     C7
vem conosco toda a terra transformar.
F        G       C       Am
E no mundo libertado e transparente,
   Dm       G       C
os irmãos à mesma mesa vão sentar.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!', 'https://www.youtube.com/watch?v=JtKWIxq5VO8', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/P%C3%A3o+e+vinho+apresentamos+com+louvor-1732/t=-1', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('92428195-bfb9-5961-a58d-2ef3d6b4fbae', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'oferendas', 6, '269a3488-d480-5f49-9c0b-b79b210ef658', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'Muitos Grãos de Trigo', 'José Acácio Santana', 'C', 'Tom: C
Intro: C  G  C

[Primeira Parte]
 C       G7       C C7 F     G     C
Muitos grãos de trigo se tornaram pão
 Am           Dm     G          C
Hoje são teu Corpo, ceia e comunhão
 Am              Dm   G7           C
Muitos grãos de trigo se tornaram pão

[Refrão]
 C      C7           F
Toma, Senhor, nossa vida em ação
 G               C         G
Para mudá-la em fruto e missão!
 C       C7          F
Toma, senhor, nossa vida em ação
 G      G7          C
Para mudá-la em missão

[Segunda Parte]
 C      G7       C C7 F     G     C
Muitos cachos de uva se tornaram vinho
 Am           Dm      G          C
Hoje são teu Sangue, força no caminho
 Am              Dm  G7           C
Muitos cachos de uva se tornaram vinho

[Refrão]

[Terceira Parte]
 C      G7     C C7  F      G   C
Muitas são as vidas feitas vocação
 Am        Dm   G          C
Hoje oferecidas em consagração
 Am           Dm    G7         C
Muitas são as vidas feitas vocação

[Refrão]', 'https://www.youtube.com/watch?v=RD6UG3Mlg64', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/muitos-graos-de-trigo/principal.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8d7ed759-1e10-5cae-a99b-f38b4ba3412a', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'oferendas', 7, '3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bf932d5e-ffbe-5883-82de-0c2a08cbfa9e', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('36d0b4ee-2a04-55b0-91e2-0d48eff145d9', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('41c5716c-815e-5459-bb2b-15f7de099505', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'comunhao', 10, '4d728d6c-9ebb-500b-a564-55a890d1e895', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('93ad5aa9-5678-5efb-b64f-141342b484c0', 'O Pão da Vida, a Comunhão', 'Pe. José Weber', 'D', 'Tom: D

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 1]
           F#           Bm
LÁ NO DESERTO A MULTIDÃO
         B7             Em
COM FOME SEGUE O BOM PASTOR,
         Bm             F#
COM SEDE BUSCA A NOVA PALAVRA:
          G        F#7     Bm  D
JESUS TEM PENA E REPARTE O PÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 2]
             F#           Bm
NA PÁSCOA NOVA DA NOVA LEI,
        B7            Em
QUANDO AMOU-NOS ATÉ O FIM,
         Bm                      F#
PARTIU O PÃO, DISSE: “ISTO É MEU CORPO
          G      F#7    Bm  D
POR VÓS DOADO: TOMAI, COMEI!”

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 3]
            F#             Bm
SE NESTE PÃO, NESTA COMUNHÃO,
           B7                Em
JESUS, POR NÓS, DÁ A PRÓPRIA VIDA,
         Bm              F#
VAMOS TAMBÉM REPARTIR OS DONS,
       G        F#7     Bm
DOAR A VIDA POR NOSSO IRMÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 4]
               F#             Bm
ONDE HOUVER FOME REPARTE O PÃO
       B7                Em
E TUAS TREVAS HÃO DE SER LUZ;
        Bm              F#
ENCONTRARÁS CRISTO NO IRMÃO,
         G        F#7   Bm
SERÁS BENDITO DO ETERNO PAI.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 5]
            F#                Bm
NÃO É FELIZ QUEM NÃO SABE DAR.
          B7                  Em
QUEM NÃO APRENDE A LIÇÃO DO ALTAR
           Bm          F#
DE ABRIR A MÃO E O CORAÇÃO,
       G        F#7     Bm  D
PARA DOAR-SE NO PRÓPRIO ALTAR.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 6]
            F#                 Bm
ABRI, SENHOR, ESTAS MINHAS MÃOS,
          B7               Em
QUE, PARA TUDO GUARDAR, SE FECHAR!
          Bm            F#
ABRI MINH''ALMA, MEU CORAÇÃO,
       G        F#7    Bm   D
PARA DOAR-ME NO ETERNO DOM!

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO', 'https://www.youtube.com/watch?v=sq91NWbCivU', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/509-o-pao-da-vida-a-comunhao-18-domingo-ano-a-e-b-corpus-christi', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('709cbbe6-daad-54b2-b7cf-470f06f9a7f6', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'comunhao', 11, '93ad5aa9-5678-5efb-b64f-141342b484c0', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('be555271-7c0b-5e32-a1cf-4f51b46088ca', 'Se o Grão de Trigo Não Morrer', 'Pe. José Weber', 'Em', 'Tom: Em

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 1]
Em             D              Em
Eu vou exalto, ó Senhor, pois me livrastes
C            Am6         Am
E não deixastes rir de mim meus inimigos!
Am6           C               D
Senhor, clamei por vós pedindo ajuda
B            B7          Em
E vós meu Deus, me devolvestes a saúde

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 2]
Em             D           Em
Vós tirastes minha alma dos abismos
C            Am6         Am
E me salvastes, quando estava já morrendo!
Am6           C               D
Por vós, ó meu Senhor, agora eu clamo
B            B7          Em
E imploro a piedade do meu Deus

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 3]
Em             D           Em
Escutai-me, Senhor Deus, tende piedade!
C            Am6         Am
Sede, Senhor, o meu abrigo protetor!
Am6           C               D
Transformastes o meu pranto em uma festa,
B            B7          Em
Meus farrapos em adornos de alegria.

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 4]
Em             D           Em
Cantai salmos ao Senhor, povo fiel,
C            Am6         Am
Dai-lhe graças e invocai seu santo nome.
Am6           C               D
Se a tarde vem o pranto visitar-nos,
B            B7          Em
De manhã nos vem saudar a alegria.

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cantos-quaresmais-ano-b/se-grao-de-trigo-nao-morrer/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9ff978b1-21d5-53de-9138-58c7d8afc3fc', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'comunhao', 12, 'be555271-7c0b-5e32-a1cf-4f51b46088ca', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'Na Verdade o Cristo Ressuscitou', 'Marcelo Oliveira', 'C', 'Tom: C

[Intro] C  D  Em
        C  D  G

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 1]
      D
1. DESDOBRA-SE NO CÉU
         Em
RESPLANDECENTE AURORA.
      D               D/F#
ALEGRE, EXULTA O MUNDO;
         G
GEMENDO, O INFERNO CHORA.
         Am
POIS EIS QUE O REI, DESCIDO
         Em
À REGIÃO DA MORTE,
         F
ÀQUELES QUE O ESPERAVAM
         B7(4)        B7
CONDUZ À NOVA SORTE.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 2]
      D
2. POR SOB A PEDRA POSTO,
         Em
POR GUARDAS VIGIADO,
      D               D/F#
SEPULTA A PRÓPRIA MORTE
         G
JESUS RESSUSCITADO.
         Am
DA REGIÃO DA MORTE
         Em
ENCERRE O APELO INGENTE:
         F
RESSUSCITOU! EXCLAMA
         B7(4)        B7
O ANJO REFULGENTE.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 3]
      D
3. JESUS, PERENE PÁSCOA,
         Em
A TODOS ALEGRAI-NOS.
      D            D/F#
NASCIDOS PARA A VIDA,
         G
DA MORTE LIBERTAI-NOS.
         Am
LOUVOR AO QUE DA MORTE
         Em
RESSUSCITADO VEM,
         F
AO PAI E AO PARÁCLITO
         B7(4)            B7
ETERNAMENTE. AMÉM.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.', '', 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/perene-pascoa-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('51d3fadd-e0da-5c45-aa67-3f4f40ee4485', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'pos-comunhao', 13, '3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('28e1cec2-a548-581b-8ffe-e340e7d573ad', 'Obrigado, Senhor', 'Martin Valverde', 'G', 'Tom: G
Intro: Am7  D7/9  Am7  D7/9

Am7          D7/9 F7+         E7/9-  E7/9+
Cada dia que passa, em cada momento.
Am7               D7/9     Bm7/5-    E7/9+
Sei que vai ao meu lado Senhor e que Tu me amas
Am7                  D7/9 B7          Em7          D9 C9         G/B
Em cada coisa que eu faço, em cada problema Senhor Tu vais aí
Am7      G/B C9               C/D  D9 D/F#
Perto de mim dando-me fortaleza.

Refrão:
    G9          B7            Em7          A7
Obrigado Senhor, cada dia obrigado meu Senhor.
  Am7   G/B   C9 G/B       C/D  C/E Am7 C/D
O sol cada manhã brilha mais.
    G9          B7            Em7          A7
Obrigado Senhor, cada dia obrigado meu Senhor.
  Am7   G/B   C9 C/D        ( G9  F7+  C9  C/D )
O sol cada manhã brilha mais.

Am7         D7/9 F7+      E7/9-    E7/9+
Tu és meu refúgio e minha rocha forte
Am7      D7/9 Bm7/5-        E7/9+
Me leva pela mão por todo este longo caminho
Am7           D7/9 B7   Em7             D9          C9
Mesmo que não seja fácil seguir pela estrada Senhor
G/B       Am7    G/B  C9                C/D D9 D/F#
Me guiarás, me usarás como instrumento Teu

Refrão:
    G9
Obrigado Senhor...
         Am7   G/B   C9 C/D       F7+  Cm7        G9
O sol cada manhã brilha mais, brilha mais.', 'https://www.youtube.com/watch?v=tsap8J8mNzI', 'Música Católica (musicacatolica.com.br)', 'https://www.musicacatolica.com.br/martinvalverde/cifra/martin-valverde-obrigado-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('83289ff0-7c17-534c-8a22-b1a8785de751', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'pos-comunhao', 14, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2cdbd9c3-9b61-5c5f-8e78-e4e89c753421', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'pos-comunhao', 15, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff62964a-1408-55bf-a086-5ec94785a62f', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'final', 16, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b90671cf-ae01-5aea-9c34-fdd651603127', 'Ó Morte, Estás Vencida', 'Antônio do Prado', 'F', 'Tom: F

Refrão:
F       Bb       F
Ó morte, estás vencida
C
Pelo Senhor da vida
Dm    Gm    C F
Pelo Senhor da vida!

Estrofe 1:
Dm    C    F       Gm         C
O Servo do Senhor Fez sua, nossa dor

Estrofe 2:
Dm     C       F            Gm              C
De Adão a triste sorte, Ao Cristo trouxe a morte

Estrofe 3:
Dm     C       F     Gm         C
Eis o Cordeiro mudo, Vazio está de tudo

Estrofe 4:
Dm      C      F     Gm         C
Amou a humilhação, Por ela a redenção

Estrofe 5:
Dm      C      F     Gm         C
Ao Filho e a ti, Senhora,Chegada é a hora

Estrofe 6:
Dm      C      F     Gm         C
A espada te feria, Pois, Mãe tu és, Maria', 'https://www.youtube.com/watch?v=iv2tRdxyUE8', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/o-morte-estas-vencida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0de18329-7a72-5dbb-bf32-d7f7fdad3dd5', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'final', 17, 'b90671cf-ae01-5aea-9c34-fdd651603127', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('584afeb6-3fe6-5a0d-a9f9-8c6dc3572f33', 'Este é o Dia do Senhor', 'Pe. Geraldo Pennock', 'F', 'Tom: F

          F   C      F
Este é o dia do Senhor
           C         F
Dia de festa e de alegria
F7      Bb   C7         F
Cristo Jesus ressuscitou
    Dm    Gm  C7          F
Venceu a morte, nos libertou
F7      Bb   C7        F
Cristo Jesus, ressuscitou
    Dm    Gm  C7          F
Venceu a morte, nos libertou
Bb  C7      F  Dm    Gm  C  F  F7
Aleluia, aleluia, aleluia
Bb  C7     F  Dm     Gm  C7  F
Aleluia, aleluia, aleluia!', 'https://www.youtube.com/watch?v=n8BgbAX0IYI', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/este-e-o-dia-do-senhor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e9ada8e0-5b97-5108-ad99-57778259d660', 'add2b3bf-7aec-5570-9609-c7cb0cc83813', 'final', 18, '584afeb6-3fe6-5a0d-a9f9-8c6dc3572f33', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'add2b3bf-7aec-5570-9609-c7cb0cc83813'; -- deve dar 19

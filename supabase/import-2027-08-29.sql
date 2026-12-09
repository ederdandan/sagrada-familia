-- Repertório 2027-08-29 — 22º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/agosto/2027-08-29.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('bb125cbd-1ad1-5b80-a006-73a9cac6d89c', '2027-08-29', '19:00', '22º Domingo do Tempo Comum', 'verde', '1ª Leitura: Dt 4, 1-2. 6-8 · Salmo: Sl 14 — refrão: Senhor, quem morará em vossa casa e no vosso monte santo habitará? · 2ª Leitura: Tg 1, 17-18. 21b-22. 27 · Evangelho: Mc 7, 1-8. 14-15. 21-23') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('63f873c2-75ed-536e-ab6e-137f38c082be', 'Senhor, Quem Entrará', 'Monsenhor Jonas Abib', 'D', 'Tom: D
[Primeira Parte]
    D             Bm
Senhor quem entrará
        Em     A7        D  A7
no santuário pra te louvar
    D             Bm
Senhor quem entrará
        Em     A7       D  D7
no santuário pra te louvar
                  G      A              D    Bm
Quem tem as mãos limpas, e o coração puro
               Em   A7          C/D  D7
Quem não é vaidoso, e sabe amar!
                  G      A              D    Bm
Quem tem as mãos limpas, e o coração puro
               Em   A7          D   A7
Quem não é vaidoso, e sabe amar!

[Segunda Parte]
    D                Bm
Senhor, eu quero entrar
        Em     A7        D  A7
No santuário pra te louvar
    D                Bm
Senhor, eu quero entrar
        Em     A7        D  D7
No santuário pra te louvar
                G      A               D    Bm
Oh! Dá-me mãos limpas, e um coração puro
              Em   A7               C/D  D7
Arranca a vaidade, ensina-me a amar!
                G      A               D    Bm
Oh! Dá-me mãos limpas, e um coração puro
              Em   A7               D   A7
Arranca a vaidade, ensina-me a amar!

[Terceira Parte]
    D                Bm
Senhor, já posso entrar
        Em     A7        D  A7
No santuário pra te louvar
    D                Bm
Senhor, já posso entrar
        Em     A7        D  D7
No santuário pra te louvar
               G    A               D    Bm
Teu sangue me lava, teu fogo me queima
            Em    A7             C/D  D7
O Espírito Santo inunda meu ser!
               G    A               D    Bm
Teu sangue me lava, teu fogo me queima
            Em    A7             D   A7
O Espírito Santo inunda meu ser!', 'https://www.youtube.com/watch?v=818HBtCR36E', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/senhor-quem-entrara/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eeb9891f-038d-5784-89c2-e2ea5034d5d3', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'entrada', 0, '63f873c2-75ed-536e-ab6e-137f38c082be', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7baa6f1c-e5c4-5d7e-98bd-8b7a0c8b533f', 'A lei do Senhor é perfeita', 'Músicas Católicas', 'E', 'Tom: E

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 1]
C           D               E
A lei do Senhor Deus é perfeita
C    D            E
Conforto para a alma
A        B  G#m B C#m  B
O testemunho do senhor é fiel
A E       A      B
Sabedoria dos humildes

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 2]
C        D          E
É puro o temor do senhor
C   D          E
Imutável para sempre
A            B          C#m   B
Os julgamentos do Senhor são corretos
e justos igualmente

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 3]
A         G#m  B    C#m
Mais desejáveis do que o ouro são eles,
do que o ouro refinado
A              G#m    B     C#m  B
Suas palavras são mais doces que o mel,
que o mel que sai dos favos

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/salmo-18-a-lei-do-senhor-deus-e-perfeita/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c7f4be3e-9611-5158-bff5-f73623033c21', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'entrada', 1, '7baa6f1c-e5c4-5d7e-98bd-8b7a0c8b533f', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1fccf8ca-d5be-53ec-b8ca-fd1124b73852', 'Vinde, Adoremos a Deus', 'Gílson Celerino', 'Bb', 'Tom: Bb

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f830084b-9d93-564b-95c6-296ec4c8cca8', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'entrada', 2, '1fccf8ca-d5be-53ec-b8ca-fd1124b73852', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ceac5a6-ea9d-5bdb-bf77-0aa35422c43d', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ebaaa179-8567-556e-8af6-4bd489650d07', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('34b0c8df-613a-5b0c-a353-e99fc02f0ed8', 'Purifica-me, Senhor', 'Pe. João Carlos', 'C', 'Tom: C
[Intro] C  F

C           Am
Purifica-me, Senhor
Dm
Nas tuas águas
G       G7
Purifica-me, Senhor
C    G7
Com o fogo santo
C
Para então cantar
Am       Dm
Para proclamar o teu louvor
G          G7          C
Para bendizer e engrandecer o teu amor
C       C7         F
Para publicar as tuas maravilhas
G/C
Com teu espírito
G7        C
Purifica-me, Senhor

C           Am
Renova-me, Senhor
Dm
Nas tuas águas
G       G7
Renova-me, Senhor
C    G7
Com o fogo santo
C           C7    F       G/C
Para então cantar, com teu espírito
G7        C
Renova-me, Senhor

( G/A  A7 )
D           Bm
Consagra-me, Senhor
Em
Nas tuas águas
A      A7
Consagra-me, Senhor
D    A7
Com o fogo santo
D
Para então cantar
Bm         Em
Para proclamar o teu louvor
A             A7       D
Para bendizer e engrandecer o teu amor
D7           G
Para publicar as tuas maravilhas
A/D       A       D    D/F#   G
Com teu espírito   Consagra-me, Senhor
A/D       A       D
Com teu espírito   Consagra-me, Senhor', 'https://www.youtube.com/watch?v=LM9gl_SXO0M', 'Cifra Club', 'https://www.cifraclub.com/pe-joao-carlos/purifica-me/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d95f4395-d264-550f-96cf-0e8f3148b19a', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'oferendas', 5, '34b0c8df-613a-5b0c-a353-e99fc02f0ed8', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e81bfa43-d48a-5d7e-b490-cf2ffece2a12', 'Não Pediste, Meu Senhor', 'Pe. Zezinho', 'C', 'Tom: C

C Am Dm A5+ G C
O teu Filho quando esteve por aqui muitas vezes, por amor, se antecipou
Am Dm G C
Quando via alguém sofrer interferia muitas vezes a pessoa nem pedia
C Am Dm G C
Mas ao ver o sofrimento de alguém, sobretudo se ninguém o ajudava
Am Dm G C
Dava um jeito de ajudar essa pessoa por amor, Jesus então se antecipava

G F C
Não pediste, meu Senhor, mas eu te trago a minha oferta
Dm G C
Não precisas dos meus bens mas eu preciso me lembrar
G F C
Que me deste o teu amor e a tua graça é mais que certa
Dm G C
Muito grato eu vim deixar a paz que eu tenho em teu altar', 'https://www.youtube.com/watch?v=1nZGuNGbMHY', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/nao-pediste-meu-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('50826874-3829-5e1b-810b-bd468e42b67a', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'oferendas', 6, 'e81bfa43-d48a-5d7e-b490-cf2ffece2a12', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('066765b0-f2a6-58cf-9a83-4a159e149ee8', 'Por Um Pedaço de Pão', 'Pe. Zezinho', 'F', 'Tom: F

F C7
Por um pedaço de pão e por um pouco de vinho
Gm C7 Bb C7 F
Eu já vi mais de um irmão se desviar do caminho
F7 Bb
Por um pedaço de pão e por um pouco de vinho
Gm F Bb C7 F F7
Eu também vi muita gente encontrar novamente o caminho do céu
Gm F Bb C7 F
Eu também vi muita gente voltar novamente ao convívio de Deus
C7 Bb F
Por um pedaço de pão e um pouquinho de vinho
C7 Bb F
Deus se tornou refeição e se fez o caminho
Dm Gm Bb C7 F
Por um pedaço de pão, por um pedaço de pão
Dm Gm Bb C7 F C7
Por um pedaço de pão, por um pedaço de pão

F C7
Por não ter vinho nem pão, por lhe faltar a comida
Gm C7 Bb C7 F
Eu já vi mais de um irmão desiludido da vida
F7 Bb
E por não dar do seu pão, e por não dar do seu vinho
Gm F Bb C7 F F7
Vi quem dizia ser crente, perder de repente os valores morais
Gm F Bb C7 F
Vi que o caminho da paz só se faz com justiça e direitos iguais

F C7
Por um pedaço de pão e por um pouco de vinho
Gm C7 Bb C7 F
Eu já vi mais de um irmão tornar-se um homem mesquinho
F7 Bb
Por um pedaço de pão e por um pouco de vinho
Gm F Bb C7 F F7
Vejo as nações em conflito e este mundo maldito por não partilhar
Gm F Bb C7 F F7
Vejo metade dos homens morrendo de fome, sem Deus e sem lar', 'https://www.youtube.com/watch?v=HysprPkWYAU', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/por-um-pedaco-de-pao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d65176ee-3e8a-5cae-8443-0fca66dd8afb', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'oferendas', 7, '066765b0-f2a6-58cf-9a83-4a159e149ee8', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bbde8e6f-34b2-5f89-a917-7b62431935d4', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0b7a95c9-f56c-5c18-a148-cc82a8e9c418', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'Eu Não Sou Digno', 'Pe. Zezinho, SCJ', 'G', 'Tom: G
Intro: Am7 D7 C#º G
       E7 Am7 C G D7 G

G Am7 D7
EU NÃO SOU DIGNO, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNO
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA,
Dm7 G7 C C#º
PORQUE ÉS TÃO SANTO E EU PECADOR.
G Am D7 G
EU NEM ME ATREVO A TE PEDIR ESTE FAVOR

G Am7 D7
EU NÃO SOU DIGNA, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNA
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA.
Dm7 G7 C C#º
MEU CORAÇÃO É TÃO PECADOR
G Am D7 G
QUE NEM ME ATREVO A TE PEDIR ESTE FAVOR

D7 G
MAS SE DISSERES UMA PALAVRA,
D Am7 D7 G
A MINHA CASA SE TRANSFOR..MA....RÁ
D7 G
UMA PALAVRA É SUFICIENTE,
Am D7 G
SUAVEMENTE ELA NOS SALVARÁ.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Conexão+', 'https://conexao-catolica.vercel.app/musicas/eu-nao-sou-digno', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4f5837b4-e342-552e-aca9-2722fd5465ad', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'comunhao', 10, '6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b7b24b99-fa87-5f61-8446-c2f6eb596011', 'É Bom Estarmos Juntos', 'Ir. Míria T. Kolling', 'Bb', 'Tom: Bb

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('76e4cdd4-244f-585b-ab60-c7765ff02d7f', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'comunhao', 11, 'b7b24b99-fa87-5f61-8446-c2f6eb596011', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f718da1b-411b-5d80-963e-d2282a0571a9', 'Vós Sois o Caminho, a Verdade e a Vida', 'Pe. Arcanjo Vigne', 'C', 'Tom: C

[Intro] Am  Em  F  C
        Dm  C/G  G7  C4  C

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Primeira Parte]
     Am         Em
Nós somos caminheiros
     F               C
Que marcham para os céus
   F         C         Dm           G
Jesus é o caminho que nos conduz a Deus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Segunda Parte]
    Am          Em
Da noite da mentira
      F            C
Das trevas para a luz
     F          C        Dm          G
Busquemos a verdade, verdade é só Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Terceira Parte]
   Am        Em
Pecar é não ter vida
   F             C
Pecar é não ter luz
     F            C
Tem vida só quem segue
    Dm          G
Os passos de Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Quarta Parte]
   Am             Em
Jesus, verdade e vida
    F           C
Caminho que conduz
   F            C
As Igreja peregrina
     Dm            G
Que marcha para a luz

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Final] F  G7  C', 'https://www.youtube.com/watch?v=qxXb6sMiF3Q', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vos-sois-caminho/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ebcdd020-c98e-5829-9075-4ea069e9ec84', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'comunhao', 12, 'f718da1b-411b-5d80-963e-d2282a0571a9', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5e8ea76a-e5bb-5726-9946-e30800ba2cdc', 'Bendize, Ó Minha Alma, ao Senhor', 'Cantando a Santa Missa', 'C', 'Tom: C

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1dd90f3c-4dcb-5e33-b47a-fe3abfd0505e', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'pos-comunhao', 13, '5e8ea76a-e5bb-5726-9946-e30800ba2cdc', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a63f5514-9fb4-597a-89d4-b1370dac8903', 'Oração da Noite', 'Pe. Zezinho', 'F', 'Tom: F

F                          A7      Bb   C          F
Mais outro dia findou, eu venho te ver para conversar
                             A7         Bb  C              F
Mais outra noite chegou, eu venho agradecer antes de repousar
               Gm7          C            F
Andei o dia inteiro procurando o meu irmão
                   Gm7          C               F
Eu quis ser instrumento do teu amor, do teu perdão
                             A7              Bb
Muito obrigado, Senhor pelo amor que eu ensinei
       C              F
Pelo amor que eu recebi
                             A7          Bb          C           F
Muito obrigado, Senhor pela dor que suavizei por sorrisos que sorri
                         A7  Bb  C  F
Sou peregrino do amor e venho agradcer o dia que vivi
                           A7             Bb         C           F
Houve tristeza, Senhor mas eu não quis sofrer, pois caminhei em ti', 'https://www.youtube.com/watch?v=7TjK0KHK2PY', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/oracao-da-noite/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba99cd48-b595-5ad0-b79f-4e5184b884cf', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'pos-comunhao', 14, 'a63f5514-9fb4-597a-89d4-b1370dac8903', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('19c5285d-a4a2-5af3-98b6-35ef95dd923d', 'Senhor, Meu Deus, Obrigado, Senhor!', 'CNBB', 'Am', 'Tom: Am

[Intro] Am  C  F  Am  G  F  G4  G

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          G
Porque tudo é teu!
        Em             Am
É teu o pão que apresentamos
F     C       Dm   G      Am  G       C
É tua dor que suportamos: Obrigado, Senhor!

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          G
Porque tudo é teu!
        Em            Am
É teu o vinho que trazemos
F     C    Dm    G      Am  G       C
É tua vida que vivemos: Obrigado, Senhor!

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          G
Porque tudo é teu!
       Em          Am
Na tua cruz crucificados
F       C       Dm   G      Am  G       C
Seremos teus ressuscitados: Obrigado, Senhor!

Am          C    F            C
Senhor, meu Deus, obrigado, Senhor
   F          C
Porque tudo é teu!', 'https://www.youtube.com/watch?v=5rUZxoYNjN0', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/senhor-meu-deus-obrigado-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('94426fd2-b01a-53dd-ad5c-29459edc6ac0', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'pos-comunhao', 15, '19c5285d-a4a2-5af3-98b6-35ef95dd923d', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'Maria, Mãe dos Caminhantes', 'Pe. Geraldo Pennock', 'F', 'Tom: F

[Refrão]
C7  F  C7            F     F7   Bb    D7         Gm   C7
Maria, mãe dos caminhantes, ensina-nos a caminhar
     F     C7         F                  Gm   C7       F
Nós somos todos viandantes, mas é difícil sempre andar

1.
                      C7                       F
Fizeste longa caminhada, para seguir a Isabel
                     C7                         F
Sabendo-te de Deus morada, após teu sim a Gabriel

2.
                      C7                          F
Depois de dura caminhada, para a cidade de Belém
                      C7                       F
Não encontraste lá pousada, mandaram-te passar além

3.
                        C7                              F
Com fé fizeste a caminhada, levando ao templo teu Jesus
                      C7                          F
Mas lá ouviste da espada, da longa estrada para a cruz

4.
                     C7                           F
De medo foi a caminhada, que para longe te levou
                      C7                         F
Para escapar à vil cilada, que um rei atroz preparou

5.
                         C7                       F
Quão triste foi a caminhada, de volta a Jerusalém
                      C7                       F
Sentindo-te angustiada, na longa busca do teu bem

6.
                     C7                        F
Humilde foi a caminhada, em companhia de Jesus
                      C7                            F
Quando pregava, sem parada, levando aos homens sua luz!

7.
                     C7                          F
De dores foi a caminhada, no fim da vida de Jesus!
                      C7                        F
Mas o seguiste conformada, com ele foste até a cruz!

8.
                 C7                           F
Vitoriosa caminhada, fez finalmente te chegar
                      C7                       F
Ao céu, a meta da jornada, dos que caminham sem parar!

(Repete-se o refrão entre as estrofes)', 'https://www.youtube.com/watch?v=FZFmN5SfR2w', 'Cifra Club (Cantando Louvor a Maria)', 'https://www.cifraclub.com.br/cantando-louvor-a-maria/maria-mae-dos-caminhantes/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8c55766b-eca1-5eeb-919a-91162de0ab25', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'final', 16, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4c9cb027-ab12-514e-bda3-26a6d322bec1', 'Maria de Nazaré', 'Padre Zezinho', 'E', 'Tom: E

    E        A       B7        E
1-Maria de Nazaré, Maria me cativou.
                       A    B7               E
Fez mais forte a minha fé, e por filho me adotou
 E7                 A
Às vezes eu paro e fico a pensar.
 B7                E
E sem perceber me vejo a rezar
  C#m            F#m
E meu coração se põe a cantar.
B7                 E
Para a virgem de Nazaré
  E7             A
Menina que Deus amou e escolheu.
   B                        E
Pra mãe de Jesus o filho de Deus
  C#m               F#m
Maria que o povo inteiro elegeu.
   B              E
Senhora e mãe do céu.
 E    B     B7   E    E7     A    B       E
Ave Maria, Ave Maria, Ave Maria, Mãe de Jesus
    E                 A     B7            E
2- Maria que eu quero bem, Maria do puro amor.
               A         B7             E
Igual a você ninguém Mãe pura do meu Senhor
   E7                  A
Em cada mulher que a terra criou
    B7            E
Um traço de Deus Maria deixou.
   C#m           F#m
Um sonho de mãe Maria plantou,
   B7                E
Pro mundo encontrar a paz.
  E7              A           B7             E
Maria que fez o Cristo falar Maria que fez Jesus caminhar
 C#m         F#m                  B7           E
Maria que só viveu pra seu Deus  Maria do povo meu', 'https://www.youtube.com/watch?v=odo3QEDVCFA', 'O Canto na Missa – Blog do Jura (folhetosdecanto.com)', 'https://www.folhetosdecanto.com/2014/10/maria-nazare-cativou-forte-fe.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2aba5d51-72b1-5846-80f1-5363fdc36109', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'final', 17, '4c9cb027-ab12-514e-bda3-26a6d322bec1', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7105a91d-e416-579a-8bd7-d2fdc639ab6d', 'Salve Rainha', 'Iahweh', 'G', 'Tom: G

Intro 3x: G  D  C  D

 G      D
Salve Rainha
 C        D
Mãe de misericórdia
 G       D         C     D
vida, doçura, esperança nossa, salve!
   G       D             C        D
A vós bradamos os degredados filhos de Eva.
   G        D        C          D
A vós suspiramos, gemendo e chorando
Em     Bm      C    D
neste vale de lágrimas.
Em   Bm    C        D  G  D  C  D
Eia pois, advogada nossa,
G            D            C           D
esses vossos olhos misericordiosos a nós volvei,
     G             D         C       D
e depois deste desterro mostrai-nos Jesus,
   Em    Bm    C        D
bendito fruto do vosso ventre,
Em    Bm
ó clemente, ó piedosa,
   C              D      G  D  C  D
ó doce sempre Virgem Maria.
       G  D  C  D
Ave Maria.
         G  D  C  D
Santa Maria.
Solo: G  D  C  D
( G  D  C  D )
   G                  D
Rogais por nós Santa Mãe de Deus
      C           D
Para que sejamos dignos
 G                D                C  D
das promessas do teu filho Jesus Cristo.
  G D  C  D
amém.      (4x)
( G  D  C  D  G )', 'https://www.youtube.com/watch?v=eRfQ6yzV_7E', 'Música Católica (musicacatolica.com.br)', 'https://www.musicacatolica.com.br/iahweh/cifra/iahweh-salve-rainha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b75b46ee-7215-50cb-8662-6b796135a247', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'final', 18, '7105a91d-e416-579a-8bd7-d2fdc639ab6d', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c'; -- deve dar 19

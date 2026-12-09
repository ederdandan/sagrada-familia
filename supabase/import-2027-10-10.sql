-- Repertório 2027-10-10 — 28º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/outubro/2027-10-10.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('3f9465d1-a345-53c5-9729-9643d74f68d7', '2027-10-10', '19:00', '28º Domingo do Tempo Comum', 'verde', '1ª Leitura: Sb 7,7-11 · Salmo: Sl 89 — refrão: Saciai-nos, ó Senhor, com vosso amor, e exultaremos de alegria! · 2ª Leitura: Hb 4,12-13 · Evangelho: Mc 10,17-30') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c198f8a8-44b1-5b85-8fb2-99c20f367204', 'Tua Palavra', 'Pe. Zezinho, SCJ', 'F', 'Tom: F

   Dm       A   Dm
Eu vim para escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm       A   Dm
Eu gosto de escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm         A      Dm
Eu quero entender melhor
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm          A     Dm
O mundo ainda vai viver
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.', 'https://www.youtube.com/watch?v=orXD8NT0SUE', 'Cifra Club', 'https://www.cifraclub.com.br/liturgia-em-cancao/tua-palavra-senhor-eu-vim-para-escutar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b4cec5dd-a555-5bb1-b363-1eaaf3318ff5', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'entrada', 0, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'O Senhor é minha luz e salvação', 'Católicas', 'F', 'Tom: F

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)

     Dm                     Am
O Senhor é minha luz e salvação
   Bb              C  C#º
De quem eu terei medo?
     Dm                        C/E
O Senhor é a proteção da minha vida
        Bb   Gm       C7
Perante quem eu tremerei?

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F
O Senhor é minha luz e salvação

     Dm                      Am
Ao Senhor eu peço apenas uma coisa
       Bb              C
E é só isto que eu desejo
  Dm                      Am
Habitar no santuário do Senhor
   Bb              C  C#º
Por toda a minha vida
     Dm                   C/E
Saborear a suavidade do Senhor
          Bb   Gm       C7
E contemplá-lo no seu templo

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F
O Senhor é minha luz e salvação

              Dm                      Am
Sei que a bondade do Senhor eu hei de ver
    Bb          C  C#º
Na terra dos viventes
     Dm                   C/E
Espera no Senhor e tem coragem
  Bb   Gm     C7
Espera no Senhor!
     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas-2/salmo-26-27-o-senhor-e-minha-luz-e-salvacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aaf95bbe-641f-5e03-a786-f3ac2183f8d6', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'entrada', 1, 'a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ca6f8884-516a-5d24-ac6f-ce6373382cee', 'Vem e Segue-me', 'Gen Rosso', 'G', 'Tom: G

G           C                 G
Deixa que o mundo siga pela sua estrada,
         Bm           C           D/C
Deixa que o Homem retorne a sua casa.
        Em               C               G
Deixa que os outros conservem a sua riqueza.
      D   C          G         D  C          G
Mas tu, vem, vem e segue-me. Tuuu vem e segue-me.

         G            C             G
Deixa que o barco abra velas ao vento.
         Bm7           C           D/C
Deixa que encontre afeto quem segue o coração.
        Em               C               G
Deixa que da árvore caiam os frutos maduros.
      D   C          G         D  C          G
Mas tu vem, vem e segue-me. Tuuu vem e segue-me.

E                     A9       E               Bm    A9
E serás luz para os homens, e serás como sal da terra,
E                     A         E
no mundo deserto abrirás uma nova estrada. ( bis)

E           D/F#    E/G#     D/F#                  E
E por esta estrada vai.... vai...., e não te voltes para trás,
D/F#                  E/G#     D/F#                  E
e não te voltes para trás, e não te voltes para trás.', 'https://www.youtube.com/watch?v=wejieTO2_kE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-e-segue-me/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('533c33dc-b07f-525d-b06c-29a827e5e6d6', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'entrada', 2, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f0904ff2-5ca1-5f51-9cb1-d7c47ffc9700', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('feaa820d-4c9b-5eeb-82cd-c82193c3fe09', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e9e7b7e5-14a3-56c1-a3ab-818b0b17707e', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'oferendas', 5, 'f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6909b468-d126-5ab9-b8b8-69d12693b0dd', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'oferendas', 6, '412a607a-44b3-57e7-b833-e59b1fc96fc2', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'Senhor, Aceita Nosso Vinho e Nosso Pão', 'José Acácio Santana', 'C', 'Tom: C
Intro: C  G  F  C
       Dm  G  C  F  C

[Refrão]
    C           G       F      C   Am
Senhor, aceita nosso vinho e nosso pão
    F             C       G7    C   G7  C
Que eles mereçam teu amor e salvação
    C           G       F      C   Am
Senhor, aceita nosso vinho e nosso pão
    F             C       G7    C   G7  C
Que eles mereçam teu amor e salvação

[Estrofe 1]
    C              F       G7       C
Pai Eterno, as oferendas do teu povo
    Em      (Am)    D7       G
Sua vida colocada em tuas mãos
    C                 F
Que por elas venha ao mundo
    C
Um tempo novo
    C            G7             C   G7
Onde todos sejam vistos como irmãos

[Interlúdio]
C  G  F  C  Dm
G  C  F  C

[Refrão]

[Estrofe 2]
    C              F       G7       C
Tu serás o bom pastor à nossa frente
    Em       (Am)   D7       G
Dando rumo à caminhada dos irmãos
    C            F             C
Que teu reino seja verdadeiramente
    C             G7              C   G7
De justiça, de verdade e salvação

[Refrão]

[Final]
B  C', 'https://www.youtube.com/watch?v=IvqaG4xs3T4', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/12/senhor-aceita-nosso-vinho-e-nosso-pao.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e6d4abbf-bdce-5a1d-bc8f-5bab3c0b71f8', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'oferendas', 7, 'cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('497a3afd-0491-59fb-a797-289bb28322f4', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8e2f7a5f-c0f5-5526-b89c-b457000af169', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0c0afe71-6baf-51d7-beba-7814d05a0e33', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'comunhao', 10, '9998937d-2fac-5192-ad8f-81c85a569aa5', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('57e76463-b3c7-597d-a049-7ade2bba8c19', 'Provai e vede quão suave é o Senhor', 'Flávio Cardoso Matias', 'C', 'Tom: C

[Refrão]
         C           F          C (C4 C)
Provai e vede quão suave é o Senhor!
         F            G          C F/G
Provai e vede quão suave é o Senhor!

[Estrofe 1]
      C           C/E            F   (F4 F)
Bendirei o Senhor Deus em todo o tempo
       C           F               G
Seu louvor estará sempre em minha boca
       F         E7       Am  Am/G
Minha alma se gloria no Senhor
    D7         C/E   D/F#   G7
Que ouçam os humildes e se alegrem!
( G/F  Em7  G/D )

[Estrofe 2]
  C            C/E           F  (F4 F)
Comigo engrandecei ao Senhor Deus
     C           F           G
Exaltemos todos juntos o seu nome!
          F              E7            Am Am/G
Todas às vezes que o busquei, ele me ouviu
     D7         C/E  D/F#   G7
E de todos os temores me livrou
( G/F  Em7  G/D )

[Estrofe 3]
       C         C/E       F    (F4 F)
Contemplai a sua face e alegrai-vos
        C              F          G
E vosso rosto não se cubra de vergonha!
         F            E7            Am  Am/G
Este infeliz gritou a Deus, e foi ouvido
       D7         C/E    D/F#   G7
E o Senhor o libertou de toda angústia
( G/F  Em7  G/D )

[Estrofe 4]
  C         C/E           F (F4 F)
O anjo do Senhor vem acampar
     C              F         G
Ao redor dos que o temem, e os salva
         F            E7         Am Am/G
Provai e vede quão suave é o Senhor!
        D7            C/E   D/F#  G7
Feliz o homem que tem nele o seu refúgio!
( G/F  Em7  G/D )', '', 'Cifra Club', 'https://www.cifraclub.com.br/flavio-cardoso-matias/provai-e-vede-quao-suave-e-o-senhor-salmo-33-34-melodia-flavio-cardoso/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0466d4c3-03cc-5781-925e-bedfba3b75cd', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'comunhao', 11, '57e76463-b3c7-597d-a049-7ade2bba8c19', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('58fab00e-c63e-5e51-970b-8ca4e477d9c9', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'comunhao', 12, 'c9a42c55-c8a4-527c-9d40-d659f702404c', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('50b6b891-959c-56d9-bfc7-b82d705f3a52', 'Dai graças ao Senhor, porque Ele é bom', 'Músicas Católicas', 'E', 'Tom: E

     A          E                   B
Dai graças ao Senhor, porque ele é bom!
E   A9        B                    E
Dai graças ao senhor, porque ele é bom!
 A9        B         C#m    B
Eterna é a sua misericórdia!
A9 E   B    A9           E
A casa de Israel agora o diga
 F#m        B        C#m    B
Eterna é a sua misericórdia!
E A9    B           E
A mão direita do senhor
A9  B   C#m    B
Fez maravilhas
A9 E    B          A9           E
A mão direita do Senhor me levantou
        F#m         B           C#m    B
A mão direita do senhor fez maravilhas!
E        A9             B          E
Não morrerei, mas ao contrário viverei
        A9              B         C#m  B
Para cantar as grandes obras do Senhor!
A9   E       B               A9         E
Vós sois meu Deus, eu vos bendigo e agradeço!
             F#m           B            C#m   B
Vós sois meu Deus, eu vos exalto com louvores!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/dai-gracas-ao-senhor-porque-ele-e-bom/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4e9ec6d4-6e3d-5c58-8903-978a639eda85', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'pos-comunhao', 13, '50b6b891-959c-56d9-bfc7-b82d705f3a52', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('676725c0-6c07-559e-b7c6-77da385e5a78', 'Crer em Ti', 'Canal da Graça', 'E', 'Tom: E

Intro:  C#m7  B  A9

E		       A9	 		 B7	         C#m7
Creio em Ti, Senhor, mas aumentai a minha fé
G#m7      	       F#m7 		 B7	               E
Creio em Ti, Senhor, mas aumentai a minha fé (2x)

        C9	      D		     E			          C9            D		           E
Submeto minha inteligência e todo o meu ser à Tua vontade, Pai (2x)

E		          A9	 	    B7	                   C#m7
Espero em Ti, Senhor, mas aumentai minha esperança
G#m7      	       F#m7 		     B7	              	           E
Espero em Ti, Senhor, mas aumentai minha esperança (2x)

        C9	      D		     E			          C9            D		           E
Submeto minha inteligência e todo o meu ser à Tua vontade, Pai (2x)

E		A9	 	    B7	             C#m7
Amo-te, Senhor, mas aumentai o meu amor
G#m7                     F#m7 		      B7	              	       E
Amo-te, Senhor, mas aumentai o meu amor (2x)', 'https://www.youtube.com/watch?v=VD6dbCKVZts', 'Música Católica', 'https://www.musicacatolica.com.br/canaldagraca/cifra/canal-da-graca-crer-em-ti/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8be0cf02-867c-5ee0-a952-0948f53ae9e6', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'pos-comunhao', 14, '676725c0-6c07-559e-b7c6-77da385e5a78', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c5bf055a-b538-5979-82d7-99adfde5ea62', 'Guardai-me, ó Deus', 'Comunidade Católica Shalom', 'C', 'Tom: C

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!

[Primeiro Verso]
C        F      Dm    Em   F    Em
Ó Senhor sois minha herança e minha taça, meu destino está
Dm     Em     (F G#º)
Seguro em Vossas mãos
Am     Em     F     G    G#º   Am   Em
Tenho sempre o Senhor ante meus olhos pois se o tenho ao meu
Am     G#     G4    G
Lado, Não vacilo

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!

[Segundo Verso]
C        F      Dm    Em   F    Em   Dm
Eis porque meu coração está em festa, minha alma rejubila de
Em
Alegria
F      Em     Dm    Em    (F G#º)
E até meu corpo no repouso está tranquilo
Am     Em     F     G    G#º   Am   Em
Pois não haveis de me deixar entregue à morte
Am     G#     G4    G
Nem vosso amigo conhecer a corrupção

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!

[Terceiro Verso]
C        F      Dm    Em   F    Em
Vós me ensinais vosso caminho para vida, delícia eterna e
Dm     Em     (F G#º)
Alegria ao vosso lado
Am     Em     F     G    G#º   Am   Em   F
Junto de vós felicidades sem limite, delícia eterna e alegria ao
G#     G4    G
Vosso lado

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/guardai-me-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c77a964a-3c3f-5d83-9fc9-2d3dc05a7e58', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'pos-comunhao', 15, 'c5bf055a-b538-5979-82d7-99adfde5ea62', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a713d189-72c6-5f30-acf1-0211ac5c5958', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'final', 16, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6674acb1-1743-5ffa-9d17-b191868d0736', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'final', 17, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5bbe0d7e-9763-54b4-b0a3-5f6a1103e397', '3f9465d1-a345-53c5-9729-9643d74f68d7', 'final', 18, 'fe348950-5bed-5045-9ff4-ac599bac8663', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '3f9465d1-a345-53c5-9729-9643d74f68d7'; -- deve dar 19

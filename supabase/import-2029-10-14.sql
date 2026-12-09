-- Repertório 2029-10-14 — 28º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/outubro/2029-10-14.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('7abe501e-80a5-58ba-8ec5-398f8c38c06f', '2029-10-14', '19:00', '28º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 25,6-10 · Salmo: Sl 22(23) — refrão: Na casa do Senhor habitarei eternamente. · 2ª Leitura: Fl 4,12-14.19-20 · Evangelho: Mt 22,1-14') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8a146794-7d11-5a1e-a382-ebf1acc45f74', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'entrada', 0, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e9fd852c-e00e-56da-a334-7c8dea09af81', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'entrada', 1, 'a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('19d0f01d-63ce-566d-bc3a-baa63b8d58a2', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'entrada', 2, 'bf673894-80d4-5e25-9363-19ec5b35b634', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6293ab26-8c6f-5d17-9568-c8f7ad084575', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cb877345-48a8-5ac4-8b17-8b7cb74d06b6', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('281c094e-be03-5256-b0df-b43d24bf3b73', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'oferendas', 5, 'f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('95ee0ed1-13f9-5c96-b3ca-1a642f6d4fa4', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'oferendas', 6, '412a607a-44b3-57e7-b833-e59b1fc96fc2', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e1195273-3e20-5e07-9350-d8d4ca0bfc90', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'oferendas', 7, 'cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7b484df5-41ef-5982-bce6-8da02eff3c96', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('13698211-a676-598a-8e50-07fcf2dd7cf7', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('00f83af7-6753-5bef-9faa-cd2cb4a98ca4', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'comunhao', 10, 'c9a42c55-c8a4-527c-9d40-d659f702404c', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9886b918-4c25-5028-b0af-c748d074c38b', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'comunhao', 11, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6f89b999-f333-5260-b2c7-6d9b3bf7cb2f', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'comunhao', 12, 'd5c71ab0-80fe-521f-a60c-b56f0587be18', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1d482d4-3212-53d9-a5e9-93c8b3cae01f', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'pos-comunhao', 13, 'c5bf055a-b538-5979-82d7-99adfde5ea62', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7350b99-e0aa-5ce5-8505-8ff21e45d444', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'pos-comunhao', 14, '676725c0-6c07-559e-b7c6-77da385e5a78', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Cantai ao Senhor', 'Vaninha', 'Em', 'Tom: Em

[Intro] Am  D/F#  G  Em
        Am7  B7  Em

    B7       Em              Am7
Cantai ao Senhor um cântico novo
             B7               Em
Cantai ao Senhor um cântico novo
                    E7      Am7
Cantai ao Senhor um cântico novo
            Em        B7     Em
Cantai ao Senhor, cantai ao Senhor

    B7      Em                  Am7
Porque Ele fez, Ele fará maravilhas
            B7               Em
Porque Ele fez, Ele fará maravilhas
                      E7      Am7
Porque Ele fez, Ele fará maravilhas
            Em        B7     Em
Cantai ao Senhor, cantai ao Senhor', 'https://www.youtube.com/watch?v=R7xTy_KzIGM', 'Cifra Club', 'https://www.cifraclub.com.br/vaninha/cantai-ao-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6bf93080-5ebc-5ee0-8e9d-3d411a69e28c', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'pos-comunhao', 15, 'dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('50a84740-7bf8-55e8-87df-86847a174a48', 'Ide, Anunciai', 'Eliana Ribeiro', 'Dm', 'Tom: Dm

Intr: Dm  Bb9  C  Am (2x)

Dm                      Bb9              C9          G
Eu te escolhi antes que fosse formado no seio de tua mãe
Dm               Bb9            C9           G
Olhei por tua infância  te recobri com meu amor
Dm                 Bb9              C9                   G
Olhei por tua juventude  para que o mal não pudesse te tocar
Bb9      C9            Bb9                   C9
Te formei  te consagrei  chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide  anunciai  o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Dm
pelo poder do meu santo espírito       Ide  anunciai!

Passagem: Dm  Bb9  C  Am

Dm                 Bb9          C9             G
Não olhei o teu passado  nem os erros que cometeste
Dm                      Bb9             C9                  G
Não te escolhi pelo que és  mas te escolhi porque em ti eu sou
Dm              Bb9              C9         G
Eu vou te purificar  cada vez que eu te enviar  pois
Bb9      C9            Bb9                   C9
Te formei  te consagrei  chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide  anunciai  o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Dm    Bb9
pelo poder do meu santo espírito       Ide  anunciai!

   C9          Am
OOOOOOOOOOOOooooooooooooooo
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Bb9
pelo poder do meu santo espírito       Ide  anunciai!
  Dm          F       C          Dm     Bb9    G              Dm
  (Ide  Anunciai)     Ide  Anunciai   OOOOOooooo   Ide  Anunciai', 'https://www.youtube.com/watch?v=QB5RcU9d1Dw', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/ide-anunciai/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8f4b245f-24a0-580f-851a-146b8b423ffc', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'final', 16, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('df4d8eff-5433-54e3-9862-c271a7ac0b22', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'final', 17, 'e90e34d9-7378-553a-9e0f-282a5dc5b91b', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c35dd9d3-c30a-59f8-a444-a0f402be75f9', '7abe501e-80a5-58ba-8ec5-398f8c38c06f', 'final', 18, '96dc710b-b147-5903-8e46-ee479d6d41a7', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7abe501e-80a5-58ba-8ec5-398f8c38c06f'; -- deve dar 19

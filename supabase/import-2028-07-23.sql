-- Repertório 2028-07-23 — 16º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/julho/2028-07-23.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('85083a63-6f2f-55e5-a0eb-3df9628d2d71', '2028-07-23', '19:00', '16º Domingo do Tempo Comum', 'verde', '1ª Leitura: Gn 18,1-10 · Salmo: Sl 14(15) — refrão: Senhor, quem morará em vossa casa? · 2ª Leitura: Cl 1,24-28 · Evangelho: Lc 10,38-42') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1a6db1db-bdf7-508d-82b7-6a68f98fb9a4', 'Alegres vamos à casa do Pai', 'Ir. Míria T. Kolling', 'D', 'Tom: D

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor

[Primeira Parte]
      B7                Em        A7
A alegria nos vem do Senhor, seu amor nos
            D
Conduz pela mão
      B7                    Em
Ele é luz que ilumina o seu povo, com
    A7
Segurança lhe dá a salvação

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor

[Segunda Parte]
    B7                        Em
O Senhor nos concede os seus bens, nos
  A7                  D
Convida à sua mesa sentar
    B7                   Em            A7
E partilha conosco o seu pão, somos irmãos
Ao redor deste altar

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor

[Terceira Parte]
     B7                   Em          A7
Voltarei sempre à casa do Pai, de meu Deus
              D
Cantarei o louvor
     B7               Em
Só será bem feliz uma vida, que busque em
  A7
Deus sua fonte de amor

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor', 'https://www.youtube.com/watch?v=vkMUftMaGs8', 'Cifra Club — Alegres Vamos à Casa do Pai, CNBB', 'https://www.cifraclub.com.br/cnbb/alegres-vamos-casa-do-pai/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('00a8c438-bf09-5314-97e7-4a5fd4430ba4', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'entrada', 0, '1a6db1db-bdf7-508d-82b7-6a68f98fb9a4', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('49fa7c2f-a21e-52ab-b355-f80849e7bbaf', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'entrada', 1, '5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e00da649-5c14-57b3-bfc0-e8be15aedac8', 'Fala, Senhor, que Teu Servo Escuta', 'Reinaldo Cordeiro', 'E', 'Tom: E

E
Fala senhor que teu servo escuta

C#m
Na dor ou no amor, na tristeza ou alegria

  A
Fala senhor que teu servo escuta

  F#m            B7             E
Fala senhor que teu servo escuta

  E                             C#m
Se você quer ouvir a palavra do pai

   A
Tem que limpar o seu coração,

     B
renovar o seu ser.

E                         C#m
Transformar sua vida pra poder compreender

A                             B
O que nos fala o senhor é sabedoria

   E
Fala senhor que teu servo escuta

C#m
Na dor ou no amor, na tristeza ou alegria

   A
Fala senhor que teu servo escuta

  F#m            B7             E
Fala senhor que teu servo escuta', '', 'Cifra Club', 'https://www.cifraclub.com.br/reinaldo-cordeiro/fala-senhor-que-teu-servo-escuta/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a374feb7-1ab9-54fa-98f5-f90af772ffd5', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'entrada', 2, 'e00da649-5c14-57b3-bfc0-e8be15aedac8', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3d033662-0f3f-59f9-9848-395227e14c98', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fafb57b3-1560-54e9-862a-90bdc0311eef', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bfc43be4-6371-5990-b407-eed8aad78c38', 'Em Procissão Vão o Pão e o Vinho', 'D. Carlos Alberto Navarro (Clamor Celeste)', 'F', 'Tom: F

[Primeira Parte]
          F       Ab°     Gm7
Em procissão vão o pão e o vinho
       C7(9)               F
Acompanhados de nossa devoção
           F7      F7(13-)      Bb
Pois simbolizam aquilo que ofertamos
       F        C7        F
Nossa vida e o nosso coração

[Refrão]
         F   D7          Bb   Gm
Ao celebrar    nossa páscoa
               C7       F/F7
E ao vos trazer nossa oferta
          Bbm             F   C/E   Dm
Fazei de nós, ó Deus de amor
      Gm7       C7    F
Imitadores do redentor!

[Segunda Parte]
          F             Ab°   Gm7
A nossa igreja, que é mãe deseja
             C7(9)                F
Que a consciência do gesto de ofertar
        F7      F7(13-)       Bb
Se atualize durante toda a vida
          F        C7             F
Como o Cristo se imola sobre o altar

[Terceira Parte]
        F      Ab°   Gm7
Eucaristia é sacrifício, aquele
  C7(9)                 F
Mesmo que Cristo ofereceu
             F7                Bb
O mundo e o homem serão reconduzidos
        F       C7           F
Para a nova aliança com seu Deus

[Quarta Parte]
           F       Ab°    Gm7
O pão e o vinho serão em breve
             C7(9)                F
O corpo e o sangue de Cristo salvador
        F7        F7(13-)   Bb
Tal alimento nos une num só corpo
          F         C7              F
Para a glória de Deus e o seu louvor!', 'https://www.youtube.com/watch?v=T3ahHMn77NI', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/04/em-procissao-vao-o-pao-e-o-vinho.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d1c236dd-1cd8-520b-b47a-e45e576860a6', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'oferendas', 5, 'bfc43be4-6371-5990-b407-eed8aad78c38', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e6d5000c-ce48-595d-9b5d-c5ed8ebd8a45', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'oferendas', 6, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a2201379-16a3-5fbf-983d-952d80501a84', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'oferendas', 7, '3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d53f8611-df6a-581e-b1fb-53de60f508b0', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8b18643c-d63d-51ad-88b7-3af3dceac39c', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('61ea98c4-8c8d-52a2-84af-c02567e3e04f', 'Mesa da Partilha', 'Alex N. Luz', 'Bb', 'Tom: Bb
[Intro]
 Cm7  Bb  F/A  Gm7
 Eb  F4  F  Bb

[Primeira Parte]
Bb             F/A        Gm7  Dm7
Quando na última ceia, Jesus abençoou o pão
Eb              F4     F
Deu graças e o partiu
Bb               F/A          Gm7  Eb
Distribuiu aos apóstolos e dessa forma
Cm7              F4     F
A Eucaristia instituiu

[Segunda Parte]
Bb                    F/A
Ele se tornou o alimento santo
Gm                   Dm
Que nos traz a união
Eb                  Bb
Seu corpo e seu sangue
Cm7             F4     Bb
Nos levam à salvação

[Refrão]
Bb                Dm                 Eb
"Tomai e comei, pois este é o meu corpo..."
Bb/D      Cm7  F4     Bb
Recebeis
F4     Bb
"Tomai e bebei, pois este é meu sangue que derramei."
Dm                         Eb
Para limpar o mundo de todo o pecado
Bb/D          Cm7        F4     Bb
"Até o fim dos tempos, assim vós fareis."

[Interlúdio]
 Bb  Gm  Dm
 Eb  Bb/D  Cm7
 F4  Bb

[Terceira Parte]
Bb                    F/A
Aumenta nossa fé e nossa esperança
Gm                    Dm
Pela Santa Comunhão
Eb                 Dm              Gm
Desta forma repetimos a partilha de amor
Cm7                          Eb
Comungando o corpo e o sangue de Jesus Cristo
F4           Bb
O nosso Senhor

[Refrão]
Bb                Dm                 Eb
"Tomai e comei, pois este é o meu corpo..."
Bb/D      Cm7  F4     Bb
Recebeis
F4     Bb
"Tomai e bebei, pois este é meu sangue que derramei."
Dm                         Eb
Para limpar o mundo de todo o pecado
Bb/D          Cm7        F4     Bb
"Até o fim dos tempos, assim vós fareis."

[Ponte]
Bb          Gm          Dm  Eb
Com reverência, alegria e humildade
Dm              Bb/D       Cm7       F4     Bb
Para que um dia possamos contemplar a sua face
Eb          Bb/D       Eb       F4     Bb
E Contigo viver, o seu amor

[Final]
F/A       Gm       Eb  Bb/D
Sua Santa Eucaristia
Cm7              Gm       Eb  Bb/D
Partilharemos, ó Senhor
 Cm7  F4  Bb

[Final Instrumental]
 F/A  Gm
 Eb  F4
 Bb4  Bb', '', 'Cifra Club', 'https://www.cifraclub.com.br/alex-n-luz/mesa-da-partilha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('07fecc1e-63a0-52f3-81b9-0aefc7944221', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'comunhao', 10, '61ea98c4-8c8d-52a2-84af-c02567e3e04f', 'Bb', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'Pão da Vida', 'Eliana Ribeiro', 'D', 'Tom: D

[Intro] D  G/D  Gm/D

D       A/D     G/D
Na comunhão, Jesus
         D
Se dá no pão
      G/D     D/F#         C/G  G/A  A/C#
O cordeiro imolado e refeição
D         A/D
Nosso alimento
    G/D        D
De amor e salvação
    G/D          D/F#         C/G  G/A  A/C#
Em torno deste altar somos irmãos

         D            G/D      A/D   D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C# D            G/D      A/D   D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A    A7  D
Dom de Deus, nosso redentor

[Solo] D  G/D  Gm/D

D        A/D
Toma e come
     G/D       D
Isto é o meu corpo
          G         D/F#         C/G  G/A  A/C#
Que do trigo se faz pão, é refeição
D          A/D
Na Eucaristia
   G/D              D
O Vinho de torna Sangue
      A/D G/D  D/F#      C/G  G/A
Verdadeira bebida, nossa alegria

  A/C#   D             G/D    A/D    D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D          G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C#    D          G/D    A/D    D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A   A7   D
Dom de Deus, nosso redentor

[Final] D  G/D  Gm/D', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f5131e46-3d05-5ac4-bec9-33051ef4aa0f', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'comunhao', 11, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('373cc6a4-636f-5c5e-afa1-a6b35c2128d8', 'Na Mesa da Eucaristia', 'Pe. Vanildo', 'G', 'Tom: G

       G               C Am    D7         G D7
1. Na mesa da Eucaristia, o amor se faz doação
        G G7               C      Am     D7               G D7
A um povo que vive e partilha, trabalha e constrói mundo irmão

[Refrão]
  G        Am      D7          G     Em          B7  C          G
Comigo irá cear, o Pão da Vida ter, quem até o fim fiel permanecer!
           Am   D7          G Am D7
Quem até o fim fiel permanecer!

       G              C Am D7                    G  D7
2. Na mesa da Eucaristia, lugar do encontro de iguais
        G G7               C       Am       D7            G D7
Há um povo que quer a justiça, que sonha com um mundo de paz

       G             C Am D7                 G  D7
3. Na mesa da Eucaristia, a festa fazemos por crer
        G G7           C     Am       D7              G D7
Que o povo alegre anuncia que a vida vai a morte vencer

       G              C   Am  D7           G D7
4. Na mesa da Eucaristia, divina lição de amar
         G G7                C     Am       D7         G D7
Há um povo que sofre e caminha, pra vida com alegria gerar

       G              C Am     D7            G D7
5. Na mesa da Eucaristia, não deve haver divisão
       G G7                   C Am        D7               G D7
Um povo que exclui outro povo, irmão que abandona outro irmão

       G              C     Am   D7          G D7
6. Na mesa da Eucaristia, miséria não pode existir
       G G7                  C   Am   D7            G D7
Pois povo que aqui se alimenta, quer pão e amor dividir

      G                C   Am   D7     D        G D7
7. Na mesa da Eucaristia, é Cristo, o Deus-comunhão
           G G7             C  Am      D      D7            G D7
De um povo que quer nova terra, e unido construir novos céus!', 'https://www.youtube.com/watch?v=rT9E_UQOY9w', 'Cifra Club', 'https://www.cifraclub.com.br/padre-vanildo/na-mesa-da-eucaristia/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0278ccec-9a77-5159-9d2f-03f57cd2143d', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'comunhao', 12, '373cc6a4-636f-5c5e-afa1-a6b35c2128d8', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('831fb9f0-8307-587f-b0c2-b6c54f487398', 'Graças, Pai', 'Pe. Fábio de Melo', 'E', 'Tom: E

E                         B/Eb              Bm/D
Graças Pai, hoje venho te dar e prostra-me aos Teus pés
               C#          B/Eb    C#/F F#m9
Somente para agradecer-te, somente para dar-te graças,
                   E                     B/Eb B9
pois não encontro outras palavras em meu ser.

E                           B/Eb                    Bm/D
Graças Pai, sei que te fiz chorar por ser um mal-agradecido
                    C#       B/Eb C#/F     F#m9
Por não haver te obedecido, mesmo assim me tens amado
             F#m/E                        Bm/D              B9   Esus4
Não me tens abandonado, permaneces ao meu lado, venho agradecer.

 A9                    C#4/7       C#/F
Graças Pai por amar-me numa cruz,
         F#m    F#m/E                Bm7 D D/E
com amor incomparável em teu filho Jesus.
  A9                    C#4/7          C#/F          F#m   F#m/E
Graças Pai por teu amor e tua bondade, tua força e amizade
                Bm7          D7+      D/E A/B A/C# B/Eb E
Por ser um Pai leal, sempre leal.

E                             B/Eb
Graças Pai pelos pequenos e belos detalhes
               Bm/D                          C#
Por cada coisa que me deste, por cada coisa que me negaste
B/Eb     C#/F   F#m9                        F#m/E
Mais que isso, graças Pai, por ti mesmo e pelo que és
                Bm/D     B9          Esus4
Por ti mesmo e como és, venho agradecer!

A9                    C#4/7       C#/F
Graças Pai por amar-me numa cruz,
         F#m    F#m/E                Bm7 D D/E
com amor incomparável em teu filho Jesus.
  A9                    C#4/7          C#/F          F#m   F#m/E
Graças Pai por teu amor e tua bondade, tua força e amizade
                Bm7          D7+      D/E A/B A/C# B/Eb E
Por ser um Pai leal, sempre leal.

A9                       C#4/7    C#/F
Graças Pai pelas dores e alegrias
                   F#m9       F#m/E           Bm7          D7+ D/E
Por estar sempre ao meu lado, por teu grande amor, Meu Senhor.

A9     C#4/7 F#m9 F#m/E   Bm7  D7+ D/E
Graças Pai...Graças Pai...
A9 A/G   D/F# E   A9 A/G   D/F# E
Graças...Graças...Graças...Graças', 'https://www.youtube.com/watch?v=iTivp_CiiY8', 'Palco Católico', 'https://www.palcocatolico.com.br/letra/pe-fabio-de-melo-gracas-pai.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('28c3c2ce-8666-519d-bbea-0b5d8e011727', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'pos-comunhao', 13, '831fb9f0-8307-587f-b0c2-b6c54f487398', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ff2384f8-9007-5393-afac-f6c778cc539b', 'Como És Lindo', 'Vida Reluz', 'D', 'Tom: D

[Intro] D  Bm  G  A

[Primeira Parte]
     D
Que bom, Senhor
             Bm    G
Ir ao Teu encontro
               A           D
Poder chegar e adentrar a Tua casa
    Bm        F#m
Sentar-me contigo
   G                  A4
E partilhar da mesma mesa

[Refrão]
 D    F#m
Te olhar
 Bm   F#m
Te tocar
   G             A4            D    A/C#
E Te dizer: Meu Deus, como és lindo
 Bm   F#m
Te olhar
 Bm   F#m
Te tocar
   G             A4            D
E Te dizer: Meu Deus, como és lindo

[Segunda Parte]
   D
Ó meu Senhor
 F#m             Bm  G
Sei que não sou nada
                A             D
Sem merecer, fizeste em mim Tua morada
A/C#      Bm      F#m
     Mas, ao receber-Te
    G          A
Perfeita comunhão se cria

[Refrão 2]
 D      F#m
Sou em Ti
Bm     F#m
És em mim
     G              A             D
Minh''alma diz: Meu Deus, como és lindo
A/C#  Bm     F#m
     Sou em Ti
Bm     F#m
És em mim
     G              A             D    A
Minh''alma diz: Meu Deus, como és lindo

[Final] D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A  D', 'https://www.youtube.com/watch?v=YdKLScXHX5o', 'Cifra Club', 'https://www.cifraclub.com.br/vida-reluz/como-es-lindo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1c3b7ec1-1199-5a08-92fa-c493b80fcc82', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'pos-comunhao', 14, 'ff2384f8-9007-5393-afac-f6c778cc539b', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b0c1a39f-4a97-5082-87bb-4a8e034f386e', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'pos-comunhao', 15, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('194be78d-62b7-5e94-bf97-73dd269e81a8', 'Tu És a Razão da Jornada', 'José Acácio Santana', 'D', 'Tom: D

[Intro] D7  G  A7  G  D
        D7  G  D  A7  D

[Estrofe 1]
    D              A7
Um dia escutei teu chamado
        Bm                A G D
Divino recado batendo no coração
      G                  D
Deixei deste mundo as promessas e
          A7                 G A D
Fui bem depressa no rumo da Tua mão!

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 2]
   D             A7
Os anos passaram ligeiro
          Bm                  A  G  D
Me fiz um obreiro do reino de paz e amor
    G                 D
Nos mares do mundo navego
                 A7                   G A D
E às redes me entrego, tornei-me teu pescador

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 3]
  D                A7
Embora tão fraco e pequeno
         Bm                     A    G  D
Caminho sereno com a força que vem de ti
    G                D
E a cada momento que passa
             A7                G A7 D
Revivo esta graça de ser teu sinal aqui

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim', 'https://www.youtube.com/watch?v=Cck20G-xgdI', 'Cifra Club', 'https://www.cifraclub.com.br/jose-acacio-santana/tu-es-razao-da-jornada/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9179005f-5f0d-5595-a9bd-97d1d15f1ac5', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'final', 16, '194be78d-62b7-5e94-bf97-73dd269e81a8', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('054a1bc2-54dc-5ce6-bc7b-711ec4f30026', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'final', 17, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ef6d0918-58d9-5835-b577-0f4bfbcefbe1', '85083a63-6f2f-55e5-a0eb-3df9628d2d71', 'final', 18, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '85083a63-6f2f-55e5-a0eb-3df9628d2d71'; -- deve dar 19

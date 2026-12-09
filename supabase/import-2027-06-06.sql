-- Repertório 2027-06-06 — 10º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/junho/2027-06-06.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('ddfb7b0e-dad8-538d-88c4-bae1939f1847', '2027-06-06', '19:00', '10º Domingo do Tempo Comum', 'verde', '1ª Leitura: Gn 3,9-15 · Salmo: Sl 129(130) — refrão: No Senhor toda graça e redenção! · 2ª Leitura: 2Cor 4,13-18.5,1 · Evangelho: Mc 3,20-35') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'O Senhor É Minha Luz', 'Pe. Jocy Rodrigues', 'Bm', 'Tom: Bm

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 1]
                    Em
1. O Senhor é minha luz,
      A          D
ele é minha salvação.
Bm                   F#
O que é que eu vou temer?
                  Bm
Deus é minha proteção.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 2]
                       Em
2. Quando os maus vêm avançando,
     A           D
procurando me acuar,
Bm                F#
desejando ver meu fim,
              Bm
querendo me matar,
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 3]
                       Em
3. Se um exército se armar
       A            D
contra mim, não temerei.
Bm               F#
Meu coração está firme,
            Bm
e firme ficarei.
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 4]
                     Em
4. Sei que eu hei de ver,
             A         D
um dia, a bondade do Senhor:
Bm                 F#
lá, na terra dos viventes,
               Bm
viverei no seu amor.
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!', 'https://www.youtube.com/watch?v=4As0uVJO1-o', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/o-senhor-e-minha-luz-10-domingo-do-tempo-comum/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6c9dda82-c3e9-57f8-bcf0-d28b775bb8df', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'entrada', 0, 'c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'Alegres Vamos à Casa do Pai', 'Irmã Míria T. Kolling', 'E', 'Tom: E

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 1]
      C#m               F#m
A alegria nos vem do Senhor,
      B7        B7/F#  B7/A  G#m
seu amor nos conduz pela mão
       Fº        C#7        F#m
Ele é luz que ilumina o seu povo,
       Bbm5+      F#7       B7
com segurança lhe dá a salvação

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 2]
    C#m                      F#m
O Senhor nos concede os seus bens,
       B7         B7/F#    B7/A    G#m
nos convida à sua mesa sentar
     Fº      C#7         F#m
E partilha conosco o seu pão,
        Bbm5+     F#7         B7
somos irmãos ao redor deste altar

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 3]
     C#m                  F#m
Voltarei sempre à casa do Pai,
        B7       B7/F#  B7/A  G#m
de meu Deus cantarei o louvor
     Fº      C#7      F#m
Só será bem feliz uma vida
              Bbm5+     F#7       B7
que busque em Deus sua fonte de amor

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor', 'https://www.youtube.com/watch?v=vkMUftMaGs8', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/alegres-vamos-a-casa-do-pai/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('650e2c80-cbdb-5c94-9e44-305d77a47b35', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'entrada', 1, '9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7eea15b9-f348-5671-8c7c-85e6d28beb59', 'Ó Pai, Somos Nós o Povo Eleito', 'Pe. José Campos', 'E', 'Tom: E

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 1]
E7                 A        B
Pra viver da sua vida, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 2]
E7                 A           B
Pra ser Igreja peregrina, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 3]
E7                 A         B
Pra ser sinal da salvação, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 4]
E7                 A         B
Pra anunciar o Evangelho, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 5]
E7                 A         B
Pra servir na unidade, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 6]
E7                 A            B
Pra celebrar a sua glória, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 7]
E7                 A              B
Pra construir um mundo novo, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 8]
E7                 A             B
Pra caminhar na esperança, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!', 'https://www.youtube.com/watch?v=m1Uv46S3gXg', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/182-o-pai-somos-nos-o-povo-eleito', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('218189af-2b81-5407-a5e2-3a282d3352c4', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'entrada', 2, '7eea15b9-f348-5671-8c7c-85e6d28beb59', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('17b565a4-3261-598a-8f14-8aba8c1947dd', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e4667905-acba-5bd9-b906-14485f2c93ef', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('11a6c559-2246-510c-9d03-8b13e0a42ec2', 'Eterna Aliança', 'Mensageiros da Paz', 'D', 'Tom: D
Intro: D  G  D  G  D

D         G
É chegado o momento,
D           G        Em
de ao Senhor me apresentar
G           Em
E livrar-me dos tormentos,
G          A
e na paz eu repousar.

D         G
Somos todos convidados,
D           G        Em
nesta ceia com Jesus
G           Em
Pão e vinho ofertado,
G          A
alimento que traz luz.

D       G     Em    A
Pão que preenche é o corpo do Senhor
D       G     Em    A
Vinho inocente é o sangue salvador
Bm      Bm/A   G
Que derramado por nós perdoou
Bm      Bm/A   G     D   G
Todo pecado que o homem praticou.

D       G
Nesta eterna aliança,
D       G       Em
vamos todos comungar,
G        Em
pela mesma esperança,
G        A
que Jesus irá voltar.', 'https://www.youtube.com/watch?v=-CEiTBgQH6g', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/eterna-alianca', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('33231115-9f51-5c21-83b9-fb3083b1822d', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'oferendas', 5, '11a6c559-2246-510c-9d03-8b13e0a42ec2', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'Bendito Seja Deus Pai', 'Pe. José Cândido da Silva', 'E', 'Tom: E

[Estrofe 1]
E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo pão que nós recebemos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

[Estrofe 2]
E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo vinho que nós recebemos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

[Estrofe 3]
E             G#   C#m     F#m       B          E
E nós participamos da construção do mundo novo
B7    E              G#   C#m     F#m       B7        E   E7
Com Deus que jamais despreza nossa imensa pequenez
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir', 'https://www.youtube.com/watch?v=QPXjXRkyW6Y', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/09/bendito-sejas-deus-pai-catolicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0a88445e-4d31-5f94-b065-39f918b416ab', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'oferendas', 6, 'c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5b0b475c-4a10-5c54-8f85-50ad8045f018', 'Eis os Dons', 'Marcelo Oliveira', 'D', 'Tom: D

[Intro] D  A/C#  C  G  A
        D  A/C#  Bm  Bm/A
        G  Bm  G  A  A7

    D        A/C#      Bm       Bm/A
A semente do trigo foi posta na terra
  G      Bm       A  A7
E veio o seu germinar
    D        A/C#     Bm        Bm/A
A videira já foi cultivada, e a uva
        G          Bm       A
Em seus cachos frondosos, está

          Bm         A         G
Eis que o campo se encontra dourado
     D/F#    Em       Bm        A
E o trigo maduro, em pão, se dará
          Bm         A        G
Eis que a vinha se encontra repleta
     D/F#       Em        Bm       A
E, então, vinho novo no altar se verá

     D            A/C#
Eis o vinho! eis o pão!
       G        Bm     A
Eis os dons que apresentamos!
     D               A/C#
O trabalho de nossas mãos
     C     G           A         D
A partilha que, com alegria, ofertamos!
     D            A/C#
Eis o vinho! eis o pão!
       G        Bm     A
Eis os dons que apresentamos!
     D               A/C#
O trabalho de nossas mãos
     C     G           A         D
A partilha que, com alegria, ofertamos!

( A/C#  C  G )
( A  D  A/C# )
( Bm  Bm/A  G  F# )

          Bm         A         G
Eis que o campo se encontra dourado
     D/F#    Em       Bm        A
E o trigo maduro, em pão, se dará
          Bm         A        G
Eis que a vinha se encontra repleta
     D/F#       Em        Bm       A
E, então, vinho novo no altar se verá

     D            A/C#
Eis o vinho! eis o pão!
       G        Bm     A
Eis os dons que apresentamos!
     D               A/C#
O trabalho de nossas mãos
     C     G           A         D
A partilha que, com alegria, ofertamos!
     D            A/C#
Eis o vinho! eis o pão!
       G        Bm     A
Eis os dons que apresentamos!
     D               A/C#
O trabalho de nossas mãos
     C     G           A         D
A partilha que, com alegria, ofertamos!

( A/C#  C  G  A )
( D  A/C#  Bm  Bm/A  G )
( Bm  A  Em  G  Bm  A )', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-oliveira/eis-os-dons/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3a188f53-8e53-5dc9-af6e-44ccbd41a003', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'oferendas', 7, '5b0b475c-4a10-5c54-8f85-50ad8045f018', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('de9d6f26-8580-5d35-9e88-f2238e7cc7ec', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('67a9b7a2-3959-5b2d-835b-dc702be93bfd', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6da5158b-38d6-5df6-96e3-da92cb698b88', 'Quem Faz a Vontade de Deus', 'Pe. Jocy Rodrigues', 'Dm', 'Tom: Dm

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 1]
Dm  Am  Dm
1. Vamos juntos dar glória ao Senhor
F  C  F
e a seu nome fazer louvação.
Dm  Am  Dm
Procurei o Senhor, me atendeu,
Gm  Am  Dm
me livrou de uma grande aflição.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 2]
Dm  Am  Dm
2. Olhem todos pra ele e se alegrem,
F  C  F
todo tempo sua boca sorria!
Dm  Am  Dm
Este pobre gritou e ele ouviu,
Gm  Am  Dm
fiquei livre de minha agonia.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 3]
Dm  Am  Dm
3. Acampou na batalha seu anjo,
F  C  F
defendendo seu povo e o livrando.
Dm  Am  Dm
Provem todos, pra ver como é bom
Gm  Am  Dm
o Senhor que nos vai abrigando.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 4]
Dm  Am  Dm
4. Santos todos, adorem o Senhor,
F  C  F
aos que o amam, nenhum mal assalta.
Dm  Am  Dm
Quem é rico, empobrece e tem fome,
Gm  Am  Dm
mas, a quem busca a Deus, nada falta.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 5]
Dm  Am  Dm
5. Ó meus filhos, escutem o que eu digo,
F  C  F
pra aprender o temor do Senhor.
Dm  Am  Dm
Qual o homem que ama sua vida,
Gm  Am  Dm
e a seus dias quer dar mais valor?

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 6]
Dm  Am  Dm
6. Tua língua preserva do mal
F  C  F
e não deixes tua boca mentir.
Dm  Am  Dm
Ama o bem e detesta a maldade,
Gm  Am  Dm
vem a paz procurar e seguir!

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 7]
Dm  Am  Dm
7. Sobre o justo o Senhor olha sempre,
F  C  F
seu ouvido se põe a escutar.
Dm  Gm  Dm
Que teus olhos se afastem dos maus,
Gm  Am  Dm
pois, ninguém deles vai se lembrar.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 8]
Dm  Am  Dm
8. Deus ouviu, quando os justos chamaram
F  C  F
e livrou-os de sua aflição.
Dm  Am  Dm
Está perto de quem se arrepende,
Gm  Am  Dm
ao pequeno ele dá salvação.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 9]
Dm  Am  Dm
9. Para o justo há momentos amargos,
F  C  F
mas vem Deus pra lhe dar proteção.
Dm  Am  Dm
Ele guarda com amor os seus ossos,
Gm  Am  Dm
nenhum deles terá perdição.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 10]
Dm  Am  Dm
10. A malícia do ímpio o liquida,
F  C  F
quem persegue o inocente é arrasado.
Dm  Am  Dm
O Senhor a seus servos liberta,
Gm  Am  Dm
quem o abraça, não é castigado.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!', '', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/quem-faz-a-vontade-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('704e0df2-8b4c-5d87-b7f4-a714161b614f', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'comunhao', 10, '6da5158b-38d6-5df6-96e3-da92cb698b88', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('610387b0-4193-5c1b-b4a8-b4b367f441ba', 'Minha Mãe e Meus Irmãos', 'Pe. José Weber', 'D', 'Tom: D

[Refrão]
D     A     Bm     D7
Minha mãe e meus irmãos
     G  D       F#m
são aqueles que fazem
  Bm Em7     A
a vontade do meu Pai. (bis)

[Estrofe 1]
           D        Bm          A
1. Vossa vontade ensinai-me a cumprir,
       D          Bm       A
porque sois o meu Deus e Senhor!
        F#m    G6       A
Vosso Espírito bom me dirija
     D        A         D
e me guie por terra bem plana!

[Refrão]
D     A     Bm     D7
Minha mãe e meus irmãos
     G  D       F#m
são aqueles que fazem
  Bm Em7     A
a vontade do meu Pai. (bis)

[Estrofe 2]
       D          Bm        A
2. Indicai-me o caminho a seguir,
       D       Bm           A
pois a vós eu elevo a minha alma!
     F#m        G6      A
Libertai-me dos meus inimigos,
       D          A        D
porque sois meu refúgio, Senhor!

[Refrão]
D     A     Bm     D7
Minha mãe e meus irmãos
     G  D       F#m
são aqueles que fazem
  Bm Em7     A
a vontade do meu Pai. (bis)

[Estrofe 3]
             D          Bm     A
3. Por vosso nome e por vosso amor
      D        Bm        A
conservai, renovai minha vida!
     F#m      G6        A
Pela vossa justiça e clemência,
     D           A         D
arrancai a minha alma da angústia!

[Refrão]
D     A     Bm     D7
Minha mãe e meus irmãos
     G  D       F#m
são aqueles que fazem
  Bm Em7     A
a vontade do meu Pai. (bis)

[Estrofe 4]
        D          Bm        A
4. Para vós minhas mãos eu estendo;
      D        Bm      A
minha alma tem sede de vós,
      F#m       G6          A
respondei-me, ó vós, Deus fiel,
    D          A        D
escutai-me por vossa justiça!

[Refrão]
D     A     Bm     D7
Minha mãe e meus irmãos
     G  D       F#m
são aqueles que fazem
  Bm Em7     A
a vontade do meu Pai. (bis)', 'https://www.youtube.com/watch?v=XzY0e1lofk', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/minha-mae-e-meus-irmaos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aeb976f9-95de-5e36-98e8-d9cb1b116fa3', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'comunhao', 11, '610387b0-4193-5c1b-b4a8-b4b367f441ba', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cf27a8ab-b7fa-5c54-b2e9-901d6a632080', 'A Força da Eucaristia', 'Irmã Míria T. Kolling', 'G', 'Tom: G

[Estrofe 1]
  G             Eº        Am  D7
1. Quando te domina o cansaço
G            Em         Am    B7
E já não puderes dar um passo
         Em             G7
Quando o bem ao mal ceder
      C              E7
E tua vida não quiser
        Am       D7
Ver um novo amanhecer
G          G7      C         Cm
Levanta-te e come! Levanta-te e come
G                A7   D         G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!

[Estrofe 2]
  G         Eº              Am   D7
2. Quando te perderes no deserto
G           Em          Am   B7
E a morte então sentires perto
           Em           G7
Sem mais força pra subir
      C              E7
Sem coragem de assumir
        Am         D7
O que Deus de ti pedir
 G          G7       C         Cm
Levanta-te e come! Levanta-te e come
G                A7   D         G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!

[Estrofe 3]
  G              Eº           Am    D7
3. Quando a dor, o medo, a incerteza
G         Em            Am   B7
Tentam apagar tua chama acesa
    Em          G7
E tirar do coração
      C             E7
A alegria e a paixão
          Am           D7
De lutar, não ser em vão
G            G7        C         Cm
Levanta-te e come! Levanta-te e come
G          A7   D          G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!

[Estrofe 4]
  G            Eº        Am   D7
4. Quando não achares o caminho
G          Em           Am   B7
Triste e abatido, vais sozinho
    Em                G7
O olhar sem brilho e luz
        C             E7
Sob o peso de tua cruz
        Am           D7
Que a lugar nenhum conduz
G            G7      C         Cm
Levanta-te e come! Levanta-te e come
G                A7   D          G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!', 'https://www.youtube.com/watch?v=1RrG0ztKHUY', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/a-forca-da-eucaristia/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('21448630-76b7-5666-a1ef-0697bb960ce3', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'comunhao', 12, 'cf27a8ab-b7fa-5c54-b2e9-901d6a632080', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7a8a698d-7f26-55af-b69f-1aa0da7756bd', 'Bom É Louvar o Senhor', 'Pe. Ney Brasil', 'C', 'Tom: C

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 1]
  Am                   Em             F                     C
1. Como tuas obras me alegram, Senhor, os teus prodígios suscitam louvor
 F       G          C        Am          Dm         D          G
Tua presença eu contemplo no céu, olho a terra: também nela estás

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 2]
  Am                 Em           F                  C
2. Tu engrandeces o homem mortal: da natureza ele é rei e senhor
F            G          C          Am         Dm             D
De honra o coroaste, de glória e poder, pouco menos que aos anjos do
G
Céu

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 3]
  Am                    Em           F                C
3. Narram os céus o que fez tua mão, todo universo teu nome bendiz
F      G        C        Am           Dm         D      G
A criação é um canto de amor, e esse canto é também meu louvor

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder', 'https://www.youtube.com/watch?v=l0ZbWYQQvFA', 'Cifra Club', 'https://www.cifraclub.com.br/pe-ney-brasil/bom--louvar-o-senhor-nosso-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('162bd06c-4fa3-5eb5-980f-48af1d4eb723', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'pos-comunhao', 13, '7a8a698d-7f26-55af-b69f-1aa0da7756bd', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d616fd3e-bbd5-5e0e-aab3-388d4e5172b9', 'Vou Cantar Teu Amor', 'Pe. Fábio de Melo', 'E', 'Tom: E

[Estrofe 1]
E        G#m
Vou cantar teu amor,
       A          B
ser no mundo um farol.
       G#m    C#m
Eis-me aqui Senhor,
     F#m                B7       E   B7
vem abrir as janelas do meu coração.
     E       G#m
E então falarei,
    A         B
imitando tua voz.
         G#m    C#m
Creio em ti Senhor,
      F#m                B7       E   B7
nas pegadas deixadas por ti vou andar.
      E
Vou falar do teu coração,
       F#m                B7
com ternura nas mãos e na voz
      G#m                  C#m
proclamar que a vida é bem mais
        F#m
do que aquilo que o mundo
  B         B7 A G#m F#m
ensina e cantar

[Refrão]
E                   B
Cantar um canto ensinado por Deus,
C#m            G#m
com poesia ensinar nossa fé,
A                    E
plantar o chão, cultivar o amor,
F#m             B7
como poetas que querem sonhar.
E                    B
Pra realizar o que o Mestre ensinou,
C#m              G#m
viemos cear, restaurar o coração,
A                  E
fonte de vida no altar a brotar,
F#m    B7    E  B7
a nos alimentar.

[Estrofe 2]
    E          G#m
Celebrar meu viver
       A         B
pra no mundo ser mais.
       G#m   C#m
Faz de mim Senhor,
     F#m                B7        E   B7
aprendiz da verdade, justiça e da paz.
     E         G#m
Comungar teu viver
      A            B
neste vinho, neste pão.
      G#m    C#m
Quero ser, Senhor,
     F#m              B7       E   B7
novo homem nascido do teu coração.

[Refrão]
E                   B
Cantar um canto ensinado por Deus,
C#m            G#m
com poesia ensinar nossa fé,
A                    E
plantar o chão, cultivar o amor,
F#m             B7
como poetas que querem sonhar.
E                    B
Pra realizar o que o Mestre ensinou,
C#m              G#m
viemos cear, restaurar o coração,
A                  E
fonte de vida no altar a brotar,
F#m    B7    E  B7
a nos alimentar.', 'https://www.youtube.com/watch?v=JDDF4s561PA', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/221-vou-cantar-teu-amor', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('486a091c-86a7-5572-9b55-d910641bfe5b', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'pos-comunhao', 14, 'd616fd3e-bbd5-5e0e-aab3-388d4e5172b9', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('59ddf7b2-72ab-5961-a0b9-28adbdcd567d', 'Um Só Corpo', 'Comunidade Católica Shalom', 'G', 'Tom: G

[Intro]
G  D/F#  Am  Em
C  D4  D  G
C/G  D/G  C/G

[Refrão]
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração

[Estrofe 1]
      Em      D/F#  C/G G
O teu corpo é alimento
     Em      D       C
repartido no meio de nós
    Am        G/B    D4 D
O milagre que nos sustenta
       Am     G/B   D4  D
nos permite tocar o céu

[Refrão]
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração

[Estrofe 2]
      Em         D/F#   C/G G
O teu sangue nos traz a vida
       Em       D        C
que floresce no lenho da cruz
      Am        G/B      D4 D
Sacrifício que nos transforma
   Am      G/B   D4  D
realiza em nós a paz

[Refrão]
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração

[Estrofe 3]
     Em        D/F#    C/G G
Tua igreja exultante espera
     Em        D        C
o banquete que não findará
       Am      G/B    D4 D
No teu corpo e no teu sangue
      Am        G/B    D4 D
o mistério do amor se dá

[Refrão]
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração
G D/F#  C      G/B
Felizes os que vêm
      Am    G/B  D4  D
ao banquete do Senhor!
G      D/F# Am     Em
Em sua mesa somos irmãos.
C             D4 D  G
Um só corpo e coração

[Final]
C             D   G
Um só corpo e coração', 'https://www.youtube.com/watch?v=VAcsyG2UsIk', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/2088-um-so-corpo-ao-banquete-do-senhor', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a682122c-1632-5c84-a60b-3eea5cd1d8b4', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'pos-comunhao', 15, '59ddf7b2-72ab-5961-a0b9-28adbdcd567d', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a930f526-ae84-59a3-9bf3-0e465430134b', 'Brilhe a Vossa Luz', 'Pe. Ney Brasil', 'C', 'Tom: C

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 1]
                     G7                 C
Vós sois a luz do mundo, a todos aclarai
               G7                    C
Afugentando as trevas, ao pai glorificai!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 2]
                   G7                         C
A vossa luz é o Cristo que dentro em vós está
               G7                C
Via, verdade e vida, ele vos guiará!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 3]
                    G7                   C
Rompendo o jugo iníquo, banindo a opressão
              G7                     C
A vossa luz rebrilha e as trevas fugirão!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 4]
                  G7                       C
Ninguém a luz acende deixando-a se esconder
             G7                   C
Vossa luz ilumine, faça a vida vencer!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!', 'https://www.youtube.com/watch?v=3OGNgZgtELw', 'Cifra Club', 'https://www.cifraclub.com.br/pe-ney-brasil/brilhe-a-vossa-luz/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cfbbe6c1-7ada-5d48-b31a-5144638eec88', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'final', 16, 'a930f526-ae84-59a3-9bf3-0e465430134b', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1516f912-274b-52d5-9979-f2746dd11a24', 'Mãe do Meu Senhor', 'Comunidade Católica Missão Maria de Nazaré', 'C', 'Tom: C

[Intro] C9  G/B  Am7  Am/G
        F7  C/E  Dm7  G4

  C9   G/B          Am7
Maria mãe do meu Senhor
   Am/G       F  C/E    Dm  G4
A mãe do Salvador, Maria
   C9     G/B        Am
Ensina a amar o Redentor
  Am/G             F
Amar com o mesmo amor
          Dm    G4  G
Com que você amou

 C9    G/B               Am
Amar, amar com o mesmo olhar
   Am/G        F      Dm  G4
Olhar e contemplar o Salvador
      C9        G/B     Am
Pois já que foste escolhida
    Am/G          F  C/E
Por Deus és tu bendita
     Dm     G4   A7
Te peço ó mãe

   D9  A/C#          Bm
Maria mãe do meu Senhor
               G  D/F#   Em  A4
A mãe do Salvador, Maria
   D9      A/C#      Bm
Ensina a amar o Redentor
                   G
Amar com o mesmo amor
          Em    A4  A   B7
Com que você amou

  E    B/D#               C#m
Amar, amar com o mesmo olhar
               A      F#m  B4
Olhar e contemplar o Salvador
      E7M       B/D#    C#m
Pois já que foste escolhida
                  A   E/G#
Por Deus és tu bendita
     F#m11  B4
Te peço ó mãe

[Final] E7M  F#m11  G#m11  A  E7M
        E7M  F#m11  G#m11  A  E7M', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-missao-maria-de-nazare/mae-do-meu-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fe170c39-bf85-596a-9c56-b7148df36ada', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'final', 17, '1516f912-274b-52d5-9979-f2746dd11a24', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2a5a13ff-3b44-53eb-a672-0aba6bf257e4', 'Glórias ao Rei Jesus', 'Anjos de Resgate', 'D', 'Tom: D

[Intro] D  G/D  A/D  D
        D  G/D  A/D  D
        D  G/D  A/D  D
        D  G/D  A/D  D

[Estrofe 1]
   D         G/D   A/D       D               G      D
Um grito pela paz ecoa pelo ar (Glórias ao Rei Jesus)
    D      G/D      A/D           D                G     D
Ensinando corações o milagre de amar (Glórias ao Rei Jesus)
D         G/D   A/D       D               G      D
Um grito pela paz ecoa pelo ar (Glórias ao Rei Jesus)
    D      G/D      A/D           D                G     D
Ensinando corações o milagre de amar (Glórias ao Rei Jesus)
Em                 F#m            G          A
Até as nuvens que passam no ar irão se alegrar
Em                F#m           G               A
Pois sobre elas Jesus nosso Rei em sua glória virá

[Refrão]
        Em  G        D
Oh! Aleluia, Deus é nosso Rei.
        Em  G          D
Oh! Aleluia, glória ao nosso Deus.
           Em        G          Bm
Glórias ao Rei Jesus, Santo dos Santos.
        G         A        D
O seu amor sobre nós reinará

[Estrofe 2]
D          G/D    A/D          D                  G    D
É tempo de orar e juntos vamos dar (Glórias ao Rei Jesus)
     D          G/D     A/D       D                 G    D
Que desce sobre nós com júbilo e paz (Glórias ao Rei Jesus)
Em                 F#m            G          A
Até as nuvens que passam no ar irão se alegrar
Em                F#m           G               A
Pois sobre elas Jesus nosso Rei em sua glória virá (assim será)

[Refrão]
        Em  G        D
Oh! Aleluia, Deus é nosso Rei.
        Em  G          D
Oh! Aleluia, glória ao nosso Deus.
           Em        G          Bm
Glórias ao Rei Jesus, Santo dos Santos.
        G         A        D
O seu amor sobre nós reinará

[Final] D  G/D  A/D  D
         D  G/D  A/D  D
         D  G/D  A/D  D
         D  G/D  A/D  D', 'https://www.youtube.com/watch?v=p4jgQg_YAiY', 'Cifras Católicas', 'https://cifrascatolicas.com.br/anjos-de-resgate/glorias-ao-rei-jesus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('061287a1-135b-578b-bda8-a029cd5703c9', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'final', 18, '2a5a13ff-3b44-53eb-a672-0aba6bf257e4', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ddfb7b0e-dad8-538d-88c4-bae1939f1847'; -- deve dar 19

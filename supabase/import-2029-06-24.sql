-- Repertório 2029-06-24 — Natividade de São João Batista (branco) — 19 músicas
-- Gerado de repertorio-2029/junho/2029-06-24.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('27848f4b-683c-59b8-9485-306e05b6b59f', '2029-06-24', '19:00', 'Natividade de São João Batista', 'branco', '1ª Leitura: Is 49,1-6 · Salmo: Sl 138(139) — refrão: Eu vos louvo e vos dou graças, ó Senhor, porque de modo admirável me formastes! · 2ª Leitura: At 13,22-26 · Evangelho: Lc 1,57-66.80') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'Preparai o Caminho', 'Marcelo Oliveira', 'G', 'Tom: G
[Intro] Em D C  G/B
       Am D/F# G G4 G

[Estrofe 1]
      Am                   D
1. O ISAÍAS, PROFETA, ESCREVEU:
          G     G/B      C
EIS QUE ENVIO O MEU MENSAGEIRO;
     Am                 D
PREPARANDO, À FRENTE, CAMINHO
       Em       D         C    D
PARA O FILHO DO DEUS VERDADEIRO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 2]
        Am                  D
2. NO DESERTO, O BATISTA SURGIU,
      G     G/B      C
O BATISMO ERA O QUE ELE PREGAVA;
   Am                 D
SEU BATISMO ERA DE CONVERSÃO
     Em       D           C
E PERDÃO PARA QUEM SE ACHEGAVA.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 3]
        Am              D
3. DA JUDEIA E DE JERUSALÉM,
      G          G/B       C
TODOS VINHAM PRA TER COM JOÃO;
     Am                D
CONFESSAVAM ALI SEUS PECADOS,
    Em       D         C   D
BATIZAVAM-SE LÁ NO JORDÃO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 4]
         Am                   D
4. EU PROCLAMO QUE, DEPOIS DE MIM,
     G     G/B      C
OUTRO MAIS PODEROSO VIRÁ;
   Am                D
A CORREIA DE SUAS SANDÁLIAS
        Em       D     C   D
NÃO SOU DIGNO DE DESAMARRAR.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 5]
      Am                D
5. EU BATIZO APENAS COM ÁGUA,
     G           G/B      C
MAS AQUELE QUE ESTAIS ESPERANDO
  Am               D
É AQUELE QUE BATIZARÁ
      Em       D      C    D
TODOS VÓS NO ESPÍRITO SANTO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!', 'https://www.youtube.com/watch?v=WAXPko97cZs', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/preparai-o-caminho-marcelo-oliveira/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('93b69137-2111-5c45-9a6f-e37f35d91edf', '27848f4b-683c-59b8-9485-306e05b6b59f', 'entrada', 0, '34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('703515a9-c870-59da-9941-ce69eab76c18', 'O Espírito do Senhor Repousa Sobre Mim', 'Pe. José Weber', 'D', 'Tom: D

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 1]
D              G         A7        D
Para dilatar o seu Reino entre as nações,
Bm             Em        A7        D
Para anunciar a Boa-Nova a seus pobres,
D7             G         Em        F#m
Para proclamar a alegria e a paz:
Bm             Em        A7        D
Exulto de alegria em Deus meu Salvador.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 2]
D              G         A7        D
Para dilatar o seu reino entre as nações,
Bm             Em        A7        D
Consolar os corações esmagados pela dor;
D7             G         Em        F#m
Para proclamar sua graça e salvação
Bm             Em        A7        D
E acolher quem sofre e chora sem apoio, sem consolo.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 3]
D              G         A7        D
Para dilatar o seu Reino entre as nações,
Bm             Em        A7        D
Para anunciar libertação e salvação;
D7             G         Em        F#m
Para anunciar seu amor e seu perdão,
Bm             Em        A7        D
E para celebrar sua glória entre os povos.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.', 'https://www.youtube.com/watch?v=_PNrgEpowf0', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/12/10_Batismo_do_Senhor_Ano_A_11-jan-2026.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f92ce019-921a-544b-8aec-43c3d271e632', '27848f4b-683c-59b8-9485-306e05b6b59f', 'entrada', 1, '703515a9-c870-59da-9941-ce69eab76c18', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('366a2261-4c39-570b-8fe5-6e77bb2c8c81', '27848f4b-683c-59b8-9485-306e05b6b59f', 'entrada', 2, '9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a2f57751-ceb2-5ba5-ac98-a7eb9e6ddeb9', '27848f4b-683c-59b8-9485-306e05b6b59f', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('79ce5cfd-0e38-53be-8895-bbb1c57e127d', '27848f4b-683c-59b8-9485-306e05b6b59f', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'É Dom de Amor', 'João de Araújo (letra) / Ir. Míria T. Kolling (música)', 'Am', 'Tom: Am

[Intro] Dm  Am  E7  Am  A7

      Am                  Dm
1. Do céu vai descer o cordeiro!
  E         E7        Am
É dom, puro dom, salvação!
     Am       A7        Dm
No altar do penhor verdadeiro
   Am        E7      A   E7
Também vamos ser oblação

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

      Am                   Dm
2. Na terra já brota a esperança
    E        E7         Am
E a graça de deus vem dizer
      Am      A7      Dm
Que o povo da nova aliança
   Am     E7        A    E7
Também oferenda vai ser

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

     Am                  Dm
3. Irmãos na fé viva exultante
   E        E7         Am
Partilham o pão sempre mais
   Am        A7        Dm
E campos já mais verdejantes
   Am        E7        A    E7
Também já se tornam trigais!

[Refrão]
A       F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am
Mais que fruto é dom de amor!', 'https://www.youtube.com/watch?v=UR4RUO7ez-8', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/e-dom-de-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('26086734-d1c9-5fe8-97de-f8f2a9bccae1', '27848f4b-683c-59b8-9485-306e05b6b59f', 'oferendas', 5, 'b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'Abençoa', 'Benedikt Enderle e Valerio Ciprì (Gen Rosso)', 'A', 'Tom: A

[Intro] Bm  A  G  F#

[1ª estrofe]
Bm                         A
Noite e dia, longas madrugadas
   F#m           Bm
E a semente espera
D                            A
E o milagre, antigo e sempre novo
   F#m            G
Fecunda toda a terra
        D        A        Bm         D
Do grão morto e pisado, a vida nascerá
   A      F#       B
Na mesa, eis o pão

[Refrão]
E    B    E    B
Abençoa, ó Senhor
A       E/G#              F#
Nossa oferta: dá-nos Tua paz
E       B      G#m    D#m
E a unidade no Teu corpo
C#         E       B
Que se consuma também por nós

[2ª estrofe]
Bm                         A
Nossas vinhas, com o sol aberto
  F#m           Bm
Já estão florindo
D                         A              F#m
E o orvalho, no silêncio, toca os primeiros
   G
Frutos
      D              A
E as cores são mais vivas
Bm                 D
Acendem os grãos maduros
   A          F#   B
Na mesa, eis o vinho

[Refrão]
E     B    E    B
Abençoa, ó Senhor
A        E/G#              F#
Nossa oferta: dá-nos Tua paz
E       B      G#m    D#m
E a unidade no Teu sangue
C#         E       B
Que se consuma também por nós', 'https://www.youtube.com/watch?v=sy29woRjiN0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/08/abencoa-focolares.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('70cd061a-4fe4-58be-8dd8-f52b615589c0', '27848f4b-683c-59b8-9485-306e05b6b59f', 'oferendas', 6, 'cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0bfe60fa-851a-5c4e-81b2-fbf367f8eaf8', 'Oferta de Amor', 'Ministério Koinonya de Louvor', 'G', 'Tom: G

[Primeira Parte]
G                   D        Em
Venho Senhor, minha vida oferecer
C           G      Am     D
Como oferta de amor e sacrifício
G         D      Em
Quero minha vida a Ti entregar
 C           D             G  D
Como oferta viva em teu altar
G                   D         Em
Venho Senhor, minha vida oferecer
C           G       Am      D
Como oferta de amor e sacrifício
G          D       Em
Quero minha vida a Ti entregar
 C           D      G        D
Como oferta viva em teu altar

[Segunda Parte]
C    D          Bm  Em
Pois pra te adorar
 C    D      Em
Foi que eu nasci
Bm               C
Cumpre em mim o teu querer
 Am            D             G  Am Bm
Faça o que está em teu coração
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am           D       G
Estar  ao  teu lado, Senhor
C    D          Bm  Em
Pois pra te adorar
 C    D      Em
Foi que eu nasci
Bm               C
Cumpre em mim o teu querer
 Am            D             G  Am Bm
Faça o que está em teu coração
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am           D       G   D
Estar  ao  teu lado, Senhor

[Final]
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am    C   G     D
Estar   ao  teu lado
   Am    C   G   Em
Estar   ao  teu lado
   Am    C   G   D        G
Estar   ao  teu lado, Senhor
( Bm  C  D )
   G
Senhor', 'https://www.youtube.com/watch?v=37NTtPilj0A', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-koinonya-de-louvor/oferta-de-amor/simplificada-2/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('42615307-906c-5595-b689-b81da9b545db', '27848f4b-683c-59b8-9485-306e05b6b59f', 'oferendas', 7, '0bfe60fa-851a-5c4e-81b2-fbf367f8eaf8', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a189f158-c12e-5da1-b416-1aa5ecddc99d', '27848f4b-683c-59b8-9485-306e05b6b59f', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2c621b80-8b67-559c-b289-4de2eee63830', '27848f4b-683c-59b8-9485-306e05b6b59f', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Em Vosso Meio Está Alguém', 'Pe. José Weber', 'Am', 'Tom: Am

Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 1]
Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 2]
Am           Em             Am
BENDIREI O SENHOR DEUS EM TODO O TEMPO,
       Am         Em              Am
SEU LOUVOR ESTARÁ SEMPRE EM MINHA BOCA.
      Am         Em       Am
MINHA ALMA SE GLORIA NO SENHOR;
    F          G            Am
QUE OUÇAM OS HUMILDES E SE ALEGREM!

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 3]
Am           Em            Am
COMIGO ENGRANDECEI AO SENHOR DEUS,
    Am          Em           Am
EXALTEMOS TODOS JUNTOS O SEU NOME!
         Am             Em              Am
TODAS AS VEZES QUE O BUSQUEI, ELE ME OUVIU,
     F          G          Am
E DE TODOS OS TEMORES ME LIVROU.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 4]
Am         Em        Am
CONTEMPLAI A SUA FACE E ALEGRAI-VOS,
        Am           Em          Am
E VOSSO ROSTO NÃO SE CUBRA DE VERGONHA!
         Am           Em            Am
ESTE INFELIZ GRITOU A DEUS, E FOI OUVIDO,
      F           G             Am
E O SENHOR O LIBERTOU DE TODA ANGÚSTIA.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 5]
Am          Em        Am
PROVAI E VEDE QUÃO SUAVE É O SENHOR!
        Am            Em           Am
FELIZ O HOMEM QUE TEM NELE O SEU REFÚGIO!
   Am        Em             Am
OS RICOS EMPOBRECEM, PASSAM FOME,
            F          G              Am
MAS AOS QUE BUSCAM O SENHOR NÃO FALTA NADA.

         Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.', 'https://www.youtube.com/watch?v=dlke0E3C-r4', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1483-em-vosso-meio-esta-alguem-3-domingo-do-advento-ano-c', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('741a26fc-af6d-52ba-bbd2-d9715dacbdac', '27848f4b-683c-59b8-9485-306e05b6b59f', 'comunhao', 10, '6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'És Tu o Messias', 'Pe. José Weber (José Henrique Weber)', 'Bm', 'Tom: Bm

[Intro] Bm  G7M  F#7  Bm

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 1]
D            G       A
Por que os povos agitados se revoltam?
D            Bm          A
Por que tramam as nações projetos vãos?
D            G       A
Por que os reis de toda terra se reúnem
Bm         A7          D
Contra o Deus onipotente e o seu Ungido?

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 2]
D            G       A
"Vamos quebrar suas correntes", dizem eles,
D            Bm          A
"E lançar longe de nós o seu domínio!"
D            G       A
Ri-se deles o que mora lá nos céus;
Bm         A7          D
Zomba deles o Senhor onipotente.

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 3]
D            G       A
Ele, então, em sua ira os ameaça,
D            Bm          A
E em seu furor os faz tremer, quando lhes diz:
D            G       A
"Fui eu mesmo que escolhi este meu Rei,
Bm         A7          D
E em Sião, meu monte santo, o consagrei!"

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 4]
D            G       A
Foi assim que me falou o Senhor Deus:
D            Bm          A
"Tu és meu Filho, e eu hoje te gerei!
D            G       A
Podes pedir-me, e em resposta eu te darei
Bm         A7          D
Por tua herança os povos todos e as nações."

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 5]
D            G       A
E agora, poderosos, entendei;
D            Bm          A
Soberanos, aprendei esta lição:
D            G       A
Com temor servi a Deus, rendei-lhe glória
Bm         A7          D
E prestai-lhe homenagem com respeito!

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?', 'https://www.youtube.com/watch?v=6NhD1Z6WIN4', 'Cantos Litúrgicos', 'https://www.cantosliturgicos.com.br/2026/12/02/es-tu-o-messias-coro-paulus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('90984179-2c8a-55c3-a244-f1e576f02e0a', '27848f4b-683c-59b8-9485-306e05b6b59f', 'comunhao', 11, 'b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'Vem, ó Senhor, com o Teu povo caminhar', 'Fátima de Oliveira e Pe. José Weber', 'G', 'Tom: G

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 1:
            D7                                       G
A boa nova proclamai com alegria
                      Em                                          D7
Deus vem a nós, ele nos salva e nos recria
           Am                                   D7
E o deserto vai florir e se alegrar
                Am                 D7                    G
Da terra seca, flores, frutos vão brotar (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 2:
                    D7                                     G
Eis nosso Deus, e Ele vem para salvar
                 Em                                         D7
Com sua força vamos juntos caminhar
            Am                                           D7
E construir um mundo novo e libertado
          Am                    D7                  G
do egoísmo, da injustiça e do pecado (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 3:
                  D7                                        G
Uma voz clama no deserto com vigor:
                 Em                                        D7
preparai hoje os caminhos do Senhor
                Am                                       D7
Tirai do mundo a violência e ambição
                       Am                  D7                         G
que não nos deixa ver no outro o nosso irmão (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 4:
          D7                                                 G
Distribuí os vossos bens com igualdade,
                 Em                                   D7
fazei na terra germinar fraternidade
                   Am                                         D7
O Deus da vida marchará com o seu povo
                     Am              D7                       G
e homens novos viverão um mundo novo (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 5:
                    D7                                          G
Vem, ó Senhor, ouve o clamor de tua gente
                  Em                                                 D7
que luta e sofre, porém crê que estás presente
                Am                                   D7
Não abandones o teu povo Deus fiel
                      Am                         D7                 G
porque teu nome é Deus conosco, Emanuel (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)', 'https://www.youtube.com/watch?v=owToYKM5if4', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=owToYKM5if4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1a310ab1-be68-5ba7-a977-6e5cd5fc2772', '27848f4b-683c-59b8-9485-306e05b6b59f', 'comunhao', 12, 'e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bd661ad9-0114-55ba-af0a-b57c178535f4', 'Sacramento da Comunhão', 'Diácono Nelsinho Corrêa (intérprete: Eliana Ribeiro)', 'G', 'Tom: G

[Intro] D  C  G  C
        G  C  D

  G               D            Em
Senhor, quando te vejo no sacramento da comunhão
C               D          G        G/B  C
Sinto o céu se abrir e uma luz a me atingir
    Am                G       C             D4  D
Esfriando minha cabeça  esquentando meu coração

  G                D           Em
Senhor graças e louvores sejam dados a todo momento
C                  D         G         G/B  C
Quero te louvar na dor na alegria e no sofrimento
        Am            D4  D      G    G/B    C
E se em meio a tribulação, eu me esquecer de ti
    Am                        D4  D
Ilumina minhas trevas com tua luz

   G  D               Em
Jesus, fonte de misericórdia que jorra do templo
  Am     G          D  D/C  Bm C°    Em              C
Jesus, o filho da Rainha  Jesus,     rosto divino do homem
  G   Em    D         G   C  D  G  G/B
Jesus,rosto humano de Deus

   G  D               Em
Jesus, fonte de misericórdia que jorra do templo
  Am     G          D  D/C  Bm  C°    Em              C
Jesus, o filho da Rainha  Jesus,     rosto divino do homem
  G   Em    D         G   C  D  G  G/B
Jesus,rosto humano de Deus

C                         D7
Chego muitas vezes em tua casa, meu senhor
Bm                     Em           Em/D
Triste e abatido, precisando de amor
      C               G/B     Am                G
Mas depois da comunhão    tua casa é meu coração
       C                    D4    D
Então sinto o céu dentro de mim
G/B        C                           D/C
    Não comungo porque mereço, isso eu sei
                  Bm                       E4  E
Oh, meu senhor, comungo, pois, preciso de ti
Am                   Am/G       F             G
Quando faltei na missa,   eu fugia de mim de ti
     Am              C          D4       C/E  D
Mas agora eu voltei, por favor aceita-me', 'https://www.youtube.com/watch?v=1Tj3gzS76W4', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/sacramento-da-comunhao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5dbc20cb-b08f-5908-b8e3-8614a72df188', '27848f4b-683c-59b8-9485-306e05b6b59f', 'pos-comunhao', 13, 'bd661ad9-0114-55ba-af0a-b57c178535f4', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7065b260-2d19-53da-a3f5-cfad05450dc2', 'Te louvo, meu Senhor', 'J. Thomaz Filho e Fr. Fabreti', 'F', 'Tom: F

F                      Am               Bb                    C
1. Te louvo, meu Senhor, pois olhastes para mim
F                    Am                G7                       C
Caídos e humilhados têm sempre o teu favor
A                         Dm            Gm                   C
Se eu não tinha nada, bastou-me dizer sim
Am               Dm                Bb                         C
És meu socorro, meu Deus, meu Salvador

F                   F7           Bb     Bbm                    F                     G7                  C
Teu amor sempre faz maravilhas, a quem se faz menor, estende tua mão
F                     F7           Bb   Bbm                F                               G C F
És a luz dos teus filhos e filhas, vigor de quem não fecha o coração

F                        Am             Bb                    C
2. Te louvo, meu Senhor, o teu nome é sem igual
F                          Am            G7                      C
Fizeste grandes coisas em mim que nada sou
A                      Dm            Gm                  C
O teu nome é santo, supera todo o mal
Am                            Dm            Bb                       C
E onde houver bondade, tua mão já transbordou

[Refrão: Teu amor sempre faz maravilhas...]

F                       Am                Bb                   C
3. Te louvo, meu Senhor, pois assim é teu poder
F                        Am         G7                       C
Dispersa os prepotentes, acolhe quem sofreu
A                   Dm               Gm                        C
Fere os poderosos, mas nutre e faz crescer
Am                    Dm          Bb               C
Quem se reconhece pequeno filho teu

[Refrão: Teu amor sempre faz maravilhas...]

F                     Am                  Bb              C
4. Te louvo, meu Senhor, que promessa é pra cumprir
F                  Am         G7                       C
Famintos conheceram a graça dos teus bens
A              Dm               Gm                 C
Ricos lá se foram sem nada conseguir
Am               Dm            Bb                C
Com misericórdia teu povo tu manténs

[Refrão: Teu amor sempre faz maravilhas...]', 'https://www.youtube.com/watch?v=czONWGi1LSw', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/te-louvo-meu-senhor.html/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cef90cac-e701-5133-9ebc-5125bb29fa4c', '27848f4b-683c-59b8-9485-306e05b6b59f', 'pos-comunhao', 14, '7065b260-2d19-53da-a3f5-cfad05450dc2', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2eaac6b7-bcaa-5afd-be17-b41410c719b4', 'Deus Está Aqui', 'Músicas Católicas', 'C', 'Tom: C

[Intro] G7  C  G7  Am  C7  F  G7

[Estrofe 1]
C      G  Am7  C  G
Deus está aqui, sim, Ele está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir

[Estrofe 2]
C      G  Am7  C  G
Jesus está aqui, sim, Ele está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir

[Estrofe 3]
C      G  Am7  C  G
Maria está aqui, sim, ela está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir', 'https://www.youtube.com/watch?v=HQbOtM6vFJs', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/1169035/letra/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('417d730f-972b-5b6c-af8a-53b93b2d9761', '27848f4b-683c-59b8-9485-306e05b6b59f', 'pos-comunhao', 15, '2eaac6b7-bcaa-5afd-be17-b41410c719b4', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f7cc9d0c-63ed-5c88-8e67-e0ca6c41383a', '27848f4b-683c-59b8-9485-306e05b6b59f', 'final', 16, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d9e89759-11df-5a79-b257-6607750e2b41', '27848f4b-683c-59b8-9485-306e05b6b59f', 'final', 17, '259aa271-ec23-54c2-8045-8023949177b1', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2bcbce0c-3212-566a-a183-3ba83f72ba78', '27848f4b-683c-59b8-9485-306e05b6b59f', 'final', 18, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '27848f4b-683c-59b8-9485-306e05b6b59f'; -- deve dar 19

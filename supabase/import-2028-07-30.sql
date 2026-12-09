-- Repertório 2028-07-30 — 17º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/julho/2028-07-30.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('f8e84dc5-5cc0-53cc-98ca-045a8c583520', '2028-07-30', '19:00', '17º Domingo do Tempo Comum', 'verde', '1ª Leitura: Gn 18,20-32 · Salmo: Sl 137(138) — refrão: Naquele dia em que gritei, vós me escutastes, ó Senhor! · 2ª Leitura: Cl 2,12-14 · Evangelho: Lc 11,1-13') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0997704d-d048-5155-ba7a-db1fdded9aa4', 'Por Um Pedaço de Pão', 'Pe. Zezinho', 'F', 'Tom: F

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2272d2ec-5ead-516e-94e5-5387b6694745', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'entrada', 0, '0997704d-d048-5155-ba7a-db1fdded9aa4', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d83014d9-f297-5c70-90b7-c1e9af04edbc', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'entrada', 1, '7eea15b9-f348-5671-8c7c-85e6d28beb59', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f3369661-d3d0-582e-90ce-aab99745a2de', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'entrada', 2, '2eaac6b7-bcaa-5afd-be17-b41410c719b4', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dd3a86b5-2c81-5dd8-98be-055d1e4771a6', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f4888b08-0535-5a5d-94f7-03df71d7effe', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a3e31189-1f5c-5061-a970-85c9085d8e02', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'oferendas', 5, '269a3488-d480-5f49-9c0b-b79b210ef658', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'Em Tuas Mãos', 'Comunidade Católica Palavra Viva', 'C', 'Tom: C

C                 G/B       F7+                 G
Venho oferecer ao meu Senhor, junto com o vinho e o pão,
      Am          Em       Dm                 G       Am
O desejo de cada dia, servi-lo de todo coração, e pra sempre ao
       Em          Dm                  G
teu lado estar, e só a Ele então adorar.

C                 G/B   Am7                 F7+
Toma ó Pai minha vida, está segura em tuas mãos
C                    G/B   Am7                 F7+
Cumpra a tua vontade e faça o que está em teu coração.

C                 G/B       F7+                    G
Todos os meus sonhos e planos coloco hoje, aqui, a teus pés,
       Am       Em      Dm                  G
E minha alma eu derramo, como prova do meu amor por Ti.
     Am              Em       Dm
E assim pra sempre hei de cantar, tua glória diante do teu
     G
altar.

C                 G/B   Am7                 F7+
Toma ó Pai minha vida, está segura em tuas mãos
C                    G/B   Am7                 F7+
Cumpra a tua vontade e faça o que está em teu coração.', 'https://www.youtube.com/watch?v=SRo89IHRyKk', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/07/em-suas-maos-com-palavra-viva.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('71a410d9-2782-5af8-8c98-13d8aaaa920d', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'oferendas', 6, 'ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('64a41b7a-0321-5174-84bf-46c3f1649dce', 'Tudo o Que Tenho', 'Banda Em Nome do Pai', 'E', 'Tom: E

[Intro] E  B4/D#  C#m  E/B  A9

[Estrofe 1]
E                A9                  E
Sei que está pra acontecer um milagre
A9                B/A                 E
Pois o pão que eu levo se transformará
B/D#         C#m      C#m/B       B/A       A9
Em teu corpo que sofreu tanto por mim
E                A9                  E
Sei que o vinho que eu levo ao altar
A9                B/A              E
Em breve será o teu sangue
B/D#         C#m      C#m/B       B/A       A9     B
Que foi derramado pelos pecados meus

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Estrofe 2]
E                A9                    E
Sei que a minha vida não me pertence
A9                B/A              E
Pois fui criado e redimido
B/D#         C#m      C#m/B       B/A       A9
Por este Cristo que hoje já se donou
E                A9                  E
Sei que eu não mereço nem presenciar
A9                B/A              E
A este sacrifício de tão grande amor
B/D#         C#m      C#m/B       B/A       A9     B
E então por isso me prostrarei aos teus pés

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Final] E  A  E  A', 'https://www.youtube.com/watch?v=Ha7snTzHmkc', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/05/tudo-o-que-tenho.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0e91f69c-2083-5870-8a9e-786ae092d0a4', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'oferendas', 7, '64a41b7a-0321-5174-84bf-46c3f1649dce', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('65168999-07fb-5b3b-8713-0dce737e73d9', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('034e06f7-f3c2-53d9-9375-e7be6c01679e', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d63efa9e-01da-586c-86bb-cd6a7ccb1684', 'Quem Come a Minha Carne e Bebe o Meu Sangue', 'Frei Wanderson Luiz Freitas, O. Carm.', 'G', 'Tom: G

[Refrão]
      G          D/F#     Em          C
Quem come a minha carne e bebe o meu sangue
     Am      Em        C        G
Permanece em mim e eu permaneço Nele

[Estrofe 1]
           G          D/F#              Em  G
1. Feliz o homem sem pecado em seu caminho
      C                             D
Que na lei do Senhor Deus vai progredindo
          G         D/F#          Em     G
Feliz o homem que observa seus preceitos
      C                      D
E de todo coração procura a Deus

[Estrofe 2]
         G         D/F#            Em     G
2. Conservai no coração vossas palavras
   C                              D
A fim de que eu não peque contra vós
     G            D/F#           Em    G
Lembrai-vos da promessa ao vosso servo
       C                        D
Pela qual me cumulastes de esperança!

[Estrofe 3]
             G          D/F#          Em    G
3. O que me anima na aflição é a certeza
        C                         D
Vossa palavra me dá a vida, ó Senhor
   G           D/F#       Em  G
A lei de vossa boca, para mim
       C                            D
Vale mais do que milhões em ouro e prata

[Estrofe 4]
           G           D/F#       Em     G
4. Como é doce ao paladar vossa palavra
           C                          D
Muito mais doce do que o mel na minha boca
         G           D/F#             Em     G
Vossa palavra é uma luz para os meus passos
        C                        D
É uma lâmpada luzente em meu caminho', 'https://www.youtube.com/watch?v=GRNUS1sxfeA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/quem-come-a-minha-carne-e-bebe-o-meu-sangue/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('605226cc-39c1-5329-b959-b4501796aa02', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'comunhao', 10, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('872dc70c-1b60-5df2-bc29-4aee937652f2', 'Eu Não Sou Digno', 'Pe. Zezinho', 'G', 'Tom: G

[Estrofe 1]
G                Am7                     D7
Eu não sou digno, ó meu Senhor.
                   Gº  G                   Am7                    D7
Eu não sou digno de que Tu entres, ó meu Senhor.
        Gº     G                Dm7    G7                      C     C#º
Na minha casa, porque és tão Santo e eu pecador.
                     G       Em   Am    D7   G
Eu nem me atrevo até pedir este favor

[Estrofe 2]
G                  Am7                    D7
Eu não sou digna, ó meu Senhor.
                   Gº  G                    Am7                   D7
Eu não sou digna de que tu entres, ó meu Senhor.
         Gº    G                  Dm7 G7            C     C#º
Na minha casa. Meu coração é tão pecador
                       G       Em   Am    D7   G
que nem me atrevo a te pedir este favor

[Refrão]
                  D7             G                        D              Am7   D7(9)    G
Mas se disseres uma palavra, a minha casa se transformará
             D7             G      E7        Am             D7      G
Uma palavra é suficiente, suavemente ela nos salvará.

[Refrão]
                  D7             G                        D              Am7   D7(9)    G
Mas se disseres uma palavra, a minha casa se transformará
             D7             G      E7        Am             D7      G
Uma palavra é suficiente, suavemente ela nos salvará.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Música Católica', 'https://www.musicacatolica.com.br/padrezezinho/cifra/padre-zezinho-eu-nao-sou-digno/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2b1abe3d-2271-5218-b32a-1c4d1c7d833b', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'comunhao', 11, '872dc70c-1b60-5df2-bc29-4aee937652f2', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('43d1b810-e989-5e68-ad4a-e47c6371185d', 'Pão da Vida (Na Comunhão, Jesus Se Dá no Pão)', 'Católica Jovem', 'E', 'Tom: E

[Intro] E  A9  A
        D  D9  B7

[Estrofe 1]
E       A/E     E          A/E
Na Comunhão, Jesus Se dá no pão
      E      C#m7          D  B7(4)  B7
O cordeiro imolado é refeição
E         A/E       E       A/E
Nosso alimento de amor e salvação
    E          C#m7           D    B7(4)
Em torno deste altar somos irmãos

[Refrão]
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor

[Estrofe 2]
E                A        E            A
Toma e come, isto é o Meu corpo que do trigo se faz pão, é
D  B7
refeição
E                A              E                    A
Na Eucaristia o vinho se torna sangue, verdadeira bebida, nossa
D  B7
Alegria

[Refrão]
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor
 B7      E             A9            E  A9
O Pão da Vida és Tu Jesus, o Pão do céu
     E          A9              E
O Caminho, a Verdade, via de Amor
        F#m   B7           E  A9
Dom de Deus, nosso Redentor', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/catolica-jovem/pao-da-vida-na-comunhao-jesus-se-da-no-pao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('60ea9437-cc99-5335-8379-c0ab23d55f87', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'comunhao', 12, '43d1b810-e989-5e68-ad4a-e47c6371185d', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dcd581d4-2ed4-5582-8bb3-349f64ae9550', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'pos-comunhao', 13, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('08b344bd-40d5-5635-a76c-76206992128d', 'Oração da Noite', 'Pe. Zezinho', 'F', 'Tom: F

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('03d2f2bd-cb22-55f8-bc94-4b2d19641b71', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'pos-comunhao', 14, '08b344bd-40d5-5635-a76c-76206992128d', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('889306c1-69aa-599f-86b1-4a01892feed9', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'pos-comunhao', 15, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fae1eaa5-72d6-5844-b7f0-0ef2fd31f78e', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'final', 16, 'cf8aaa13-1e62-53da-be93-e2e1eb1e5491', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3a61cf6b-fd85-5289-9879-97d23f6632d9', 'Quando Jesus Passar', 'Pe. Zezinho', 'D', 'Tom: D

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu telônio ou jogando a rede, sob a figueira ou a caminhar,
D              A7        D         D7        Em        A7        D
Buscando água pra minha sede. Querendo ver meu Senhor passar.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu trabalho e na minha casa, no meu estudo e no meu lazer,
A7             D         D7        Em        A7        D
No compromisso e no meu descanso, no meu direito e no meu dever.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Nos meus projetos olhando em frente, no meu sucesso e na decepção
A7             D         D7        Em        A7        D
No sofrimento que fere a gente, sonhando o sonho de um mundo irmão.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Com meus amigos, com minha gente, com quem da vida já se cansou.
A7             D         D7        Em        A7        D
A semear e a espalhar sementes, na terra onde meu Deus andou.', 'https://www.youtube.com/watch?v=IKt4cNZ_Yl4', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/quando-jesus-passar/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('600b8a9d-593b-5720-9c4b-dbe535a5546e', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'final', 17, '3a61cf6b-fd85-5289-9879-97d23f6632d9', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('73e83c1a-bdfd-5d81-bac8-a706feb34559', 'f8e84dc5-5cc0-53cc-98ca-045a8c583520', 'final', 18, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'f8e84dc5-5cc0-53cc-98ca-045a8c583520'; -- deve dar 19

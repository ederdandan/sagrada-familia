-- Semana de exemplo 2026-12-17 — 5ª feira da 3ª Semana do Advento (roxo) — 8 músicas
-- Gerado de repertorio-semana-exemplo/json/2026-12-17.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('621ead36-822e-5b59-bc53-1a205b9e8abd', '2026-12-17', '19:00', '5ª feira da 3ª Semana do Advento', 'roxo', '1ª Leitura: Gn 49,2.8-10 · Salmo: Sl 71(72) — refrão: Nos seus dias a justiça florirá e paz em abundância, para sempre. · Evangelho: Mt 1,1-17') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'Ó vem, ó vem, Emanuel', 'D.R.', 'E', 'Tom: E

A               E               F#m
Ó vem, ó vem, Emanuel!
A            B7                 E
És esperança de Israel!
Bm              A               E
Promessa de libertação,
B7                                     E
Vem nos trazer a salvação.
                        A
Refrão: Dai glória a Deus,
       Bm           C#m  F#m
Louvai, povo fiel.
                 E                    A       E
Virá em breve o Emanuel! (2x)

A               E                 F#m
2. Ó vem aqui nos animar,
A                 B7                   E
As nossas vidas despertar.
Bm                     A                       E
Dispersas as sombras do temor,
B7                                           E
Vem pra teu povo, ó Salvador.

Refrão: Dai glória a Deus, louvai, povo fiel. Virá em breve o Emanuel! (2x)

A                E                 F#m
3. Ó vem, Rebento de Jessé,
A                   B7                     E
e aos filhos teus renova a fé.
Bm                 A                    E
Que possam o mal dominar
B7                                 E
e sobre a morte triunfar.

Refrão: Dai glória a Deus, louvai, povo fiel. Virá em breve o Emanuel! (2x)

A                 E                   F#m
4. Vem, esperança das nações,
A                  B7                 E
habita em nossos corações.
Bm           A                     E
Toda discórdia se desfaz.
B7                                      E
Tu és, Senhor, o Rei da paz!

Refrão: Dai glória a Deus, louvai, povo fiel. Virá em breve o Emanuel! (2x)', 'https://www.youtube.com/watch?v=7qNo4oh6NLc', 'Cantos Litúrgicos', 'https://www.cantosliturgicos.com.br/2026/12/07/o-vem-o-vem-emanuel/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4dda9b89-aa03-51f8-bb61-f224465d6e89', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'entrada', 0, '6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8ab6b690-88f1-57b5-84ca-73b1dcf91ca4', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'ato-penitencial', 1, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2dee340d-dc82-5eff-983d-4ac8d78bac63', 'Recebe, ó Pai', 'Logos7 (Waldete Alves de Oliveira)', 'G', 'Tom: G

[Intro] G  D  Em  C
        G  D  C  D

[Refrão]
G                 D
Recebe, ó Pai, o que trazemos ao Teu altar
Em                 C
Nossa vida, nosso pão, nosso amar
G                   D
Tudo é Teu, tudo vem de Tuas mãos
Em               C       D
Recebe, Senhor, nossa oferta em oração

[Primeira Parte]
G                 D
Do trigo que a terra fez brotar
Em                   C
Do suor que aprendemos a ofertar
G                  D
Trazemos o fruto do nosso viver
Em                C       D
O pouco que somos, confiamos a Ti, Senhor Deus

[Segunda Parte]
G                    D
Neste pão, colocamos o nosso caminhar
Em                  C
Neste vinho, as dores que aprendemos a amar
G                  D
Que sejam transformados por Teu imenso amor
Em                 C        D
Como o coração que se entrega ao Teu querer, Senhor

[Terceira Parte]
G                  D
Recebe, ó Pai, nosso tempo e labor
Em                   C
Nossas quedas, conquistas, cansaço e ardor
G                    D
Une à oferta do Filho no santo altar
Em                  C        D
Faz da nossa vida um dom a se entregar

[Refrão Final]
G                 D
Recebe, ó Pai, o que trazemos ao Teu altar
Em                 C
Nossa vida, nosso pão, nosso amar
G                   D
Tudo é Teu, tudo vem de Tuas mãos
Em               C       D       G
Recebe, Senhor, nossa oferta em oração

[Final] G  D  Em  C  G  D  G', '', 'Cifra Club', 'https://www.cifraclub.com.br/logos7/recebe-o-pai/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('85dc1c38-7642-56f3-9ca7-bd39ccd0c883', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'oferendas', 2, '2dee340d-dc82-5eff-983d-4ac8d78bac63', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0554579-92ce-5651-951a-116f48ada5c6', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'santo', 3, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fe97a8a8-310d-51a7-91bf-c51c8328ea47', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'cordeiro', 4, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('601a7f1f-b634-568f-8a10-4b717cc737d5', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'comunhao', 5, 'e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d1b20efd-53cb-54f6-a984-56bfdd9ef81f', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'pos-comunhao', 6, '301b28ee-b563-5c98-8874-3e46a29bd594', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b4ea9068-5d75-578e-8d7f-6a9760fc75bf', '621ead36-822e-5b59-bc53-1a205b9e8abd', 'final', 7, '259aa271-ec23-54c2-8045-8023949177b1', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '621ead36-822e-5b59-bc53-1a205b9e8abd'; -- deve dar 8

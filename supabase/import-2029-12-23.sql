-- Repertório 2029-12-23 — 4º Domingo do Advento (roxo) — 18 músicas
-- Gerado de repertorio-2029/dezembro/2029-12-23.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('c3414d36-410f-5cb4-a528-a05f83e539c6', '2029-12-23', '19:00', '4º Domingo do Advento', 'roxo', '1ª Leitura: 2Sm 7,1-5.8-12.14.16 · Salmo: Sl 88(89) — refrão: Ó Senhor, eu cantarei eternamente o vosso amor! · 2ª Leitura: Rm 16,25-27 · Evangelho: Lc 1,26-38') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'Céus, deixai cair o orvalho', 'Ruzye (Cantando Antífonas)', 'C', 'Tom: C

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!

  F                                G
1. Os céus proclamam a glória do Senhor,
       F                       G
E o firmamento, a obra de suas mãos;

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!

  F                               G
2. O dia ao dia transmite esta mensagem,
F                              G
A noite à noite publica esta notícia.

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!', 'https://www.youtube.com/watch?v=0Ry646bweMQ', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1173-ceus-deixai-cair-o-orvalho-advento', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ffacd4af-12f9-59a3-926d-eb0711798d0a', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'entrada', 0, '5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7b818130-37ed-5d27-9937-64a9fe1aa4e3', 'Das alturas orvalhem os céus', 'Reginaldo Veloso', 'Am', 'Tom: Am

Intro: Bm7(5-)  E7  Am

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7             E7
E germine o Deus Salvador
      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
1. Foste amigo, antigamente
        F   G     Am7  A/C#
Desta terra que amaste,
Dm7     Bm7(5-)  Am
Deste povo que escolheste;
B7         E7
Sua sorte melhoraste,
Dm7     Bm7(5-)  Am
Perdoaste seus pecados,
Bm7(5-)  E7     Am
Tua ira acalmaste.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
2. Escutemos suas palavras,
        F   G     Am7  A/C#
É de paz que vai falar;
Dm7     Bm7(5-)  Am
Paz ao povo, a seus fiéis,
B7         E7
A quem dele se achegar.
Dm7     Bm7(5-)  Am
Está perto a salvação
Bm7(5-)  E7     Am
E a glória vai voltar.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
3. Eis: amor, fidelidade
        F   G     Am7  A/C#
Vão unidos se encontrar;
Dm7     Bm7(5-)  Am
Bem assim, justiça e paz
B7         E7
Vão beijar-se e se abraçar.
Dm7     Bm7(5-)  Am
Vai brotar fidelidade
Bm7(5-)  E7     Am
E a justiça se mostrar.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
4. E virão os benefícios
        F   G     Am7  A/C#
Do Senhor a abençoar,
Dm7     Bm7(5-)  Am
E os frutos de amor
B7         E7
Desta terra vão brotar.
Dm7     Bm7(5-)  Am
A justiça diante dele
Bm7(5-)  E7     Am
E a paz o seguirá.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador', 'https://www.youtube.com/watch?v=y45hWHf6CsI', 'Cifra Club', 'https://www.cifraclub.com.br/reginaldo-veloso/das-alturas-orvalhem-os-ceus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2bca0f8a-3d1e-5f2e-bbd4-dd8383167538', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'entrada', 1, '7b818130-37ed-5d27-9937-64a9fe1aa4e3', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b5d864c4-06d0-5faf-afd0-f1e17e3adbeb', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'entrada', 2, '6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43690626-1311-572d-a0bb-d6976e489967', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9b9766fe-3a6e-5c55-ba28-81e6f15139e7', 'É Prova de Amor', 'Frei Luiz Turra (Luiz Turra)', 'F', 'Tom: F

[Estrofe 1]
    F                 C           F
É prova de amor, junto à mesa partilhar
    Dm          Gm          C           F   F7
É sinal de humildade, nossos dons apresentar

[Refrão]
    Bb          Bbm          F         Dm
Acolhei as oferendas deste vinho e deste pão
     Gm          C          F   F7
E o nosso coração também
    Bb                   Bbm       F          Dm
Senhor que vos doastes totalmente por amor
    Gm          C          Bb   F
Fazei de nós o que convém!

[Estrofe 2]
    F                  C           F
Quem vive para si, empobrece seu viver
    Dm           Gm             C           F   F7
Quem doar a própria vida, vida nova há de colher

[Refrão]
    Bb          Bbm          F         Dm
Acolhei as oferendas deste vinho e deste pão
     Gm          C          F   F7
E o nosso coração também
    Bb                   Bbm       F          Dm
Senhor que vos doastes totalmente por amor
    Gm          C          Bb   F
Fazei de nós o que convém!

[Estrofe 3]
     F             C                  F
Oferta é bem servir, por amor a nosso irmão
      Dm          Gm          C         F   F7
É reunir-se nesta mesa é celebrar a redenção

[Refrão]
    Bb          Bbm          F         Dm
Acolhei as oferendas deste vinho e deste pão
     Gm          C          F   F7
E o nosso coração também
    Bb                   Bbm       F          Dm
Senhor que vos doastes totalmente por amor
    Gm          C          Bb   F
Fazei de nós o que convém!', 'https://www.youtube.com/watch?v=LDXzvhteCM8', 'Cifra Club', 'https://www.cifraclub.com.br/frei-luiz-turra/-prova-de-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('16c727d6-0c2a-57d5-8e45-b5a6af687777', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'oferendas', 4, '9b9766fe-3a6e-5c55-ba28-81e6f15139e7', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('51dfd2b5-f8be-59e8-b27e-c3af4184ea20', 'Bendito Sejais, Senhor', 'Hinário Litúrgico da CNBB (letra: Frei José Moacyr Cadenassi; música: Pe. Ney Brasil)', 'G', 'Tom: G

[Intro]
G  D  Em
C  Am  D

[Estrofe 1]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELO PÃO,
   Bm   Am   D
BENDITO PELO VINHO
   C               Bm Em
BENDITO SEJAIS, TAMBÉM
     Am    C    D G
PELA GRAÇA NO CAMINHO!

[Estrofe 2]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELA FÉ,
   Bm   Am   D
BENDITO PELA IGREJA,
   C               Bm Em
BENDITO SEJAIS, TAMBÉM,
     Am    C    D G
PELA FORÇA NA PELEJA!

[Estrofe 3]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELO AMOR,
   Bm   C    D
BENDITO PELA VIDA,
   C               Bm Em
BENDITO SEJAIS, TAMBÉM,
     Am      C    D G
PELAS NOSSAS MÃOS UNIDAS!', 'https://www.youtube.com/watch?v=drGFWzo7WsA', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/86-bendito-sejais-senhor-cantos-do-hinario-liturgico-da-cnbb', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('909c6904-6e54-5c1f-8acc-08398e5d41e2', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'oferendas', 5, '51dfd2b5-f8be-59e8-b27e-c3af4184ea20', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8b718002-1c30-5045-a6e3-55fe5a7cdeae', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'oferendas', 6, '2dee340d-dc82-5eff-983d-4ac8d78bac63', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f1a2d3e8-07a3-5f53-85a3-320041eac7df', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('324d6a8e-8255-5bc4-a860-e53808bd70e7', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3ecb84a4-5b2e-5936-8bda-d1a334d9f31a', 'A Anunciação (4° Domingo do Advento)', 'Marcelo Oliveira', 'G', 'Tom: G

[Intro] Eb  F  G

G                   D/F#
O Anjo Gabriel foi enviado
    F                   C
À Galileia, para Nazaré
    Eb                      Bb
À virgem prometida em casamento
        F                    D  C/E  D/F#
A um homem cujo nome era José

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                       D/F#
Davi tinha José por descendente
   F                         C
Maria, assim a virgem se chamava
   Eb                            Bb
O anjo entrou onde ela estava e disse
   F                         D     C/E  D/F#
“Alegra-te, tu és cheia de graça!”

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                           D/F#
Maria perturbou-se com as palavras
   F                     C
“O que significava a saudação?”
    Eb                         Bb
“De ti virá, por graça do Altíssimo
   F                        D    C/E  D/F#
Aquele que do mundo é redenção!”

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                          D/F#
“E saibas que Isabel, tua parenta
   F                    C
Um filho na velhice concebeu
 Eb                               Bb
Já está no sexto mês a que era estéril
  F                           D   C/E  D/F#
Pois nada é impossível para Deus!”

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                           D/F#
Maria disse ao anjo, quando soube
     F                     C
Que iria ser a mãe do Salvador
 Eb                              Bb
Conforme tua palavra, em mim se faça
F                       D    C/E  D/F#
Está aqui a serva do Senhor!

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus', 'https://www.youtube.com/watch?v=Bmoz1g-EYbY', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-oliveira-catolico/a-anunciacao-4-domingo-do-advento/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c9c85982-fb47-5317-8454-97b5b3a92754', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'comunhao', 9, '3ecb84a4-5b2e-5936-8bda-d1a334d9f31a', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d856c829-6158-52b7-8c10-7efe5e1a565b', 'Eu Sou o Pão da Vida', 'Padre Kleber Tostes', 'C', 'Tom: C

C               Dm
Eu sou o Pão da Vida!
 Am                            Em
Aquele que crê em mim não terá fome
    F             G     C    G/B  Am
Aquele que crê em mim jamais terá sede
 Dm   G7       C
Disse Jesus às gerações!

 C                   Dm  Am           Em
Quando se come deste pão e se bebe do vinho
F         G    C  G/B Am  Dm    G7             C
Fica me amando em oração, e esperando a minha volta

          Am              Em
Podes confiar, Eu estou aqui
              F  G7          C
Pra te resgatar, és um filho meu!

          Am                Em
Prova de amor já dei pra você
  F           G7               C
Quando numa cruz eu me entreguei!', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-kleber-tostes/eu-sou-o-pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('59cc8516-d00a-5e34-b2c6-000cb05f1f35', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'comunhao', 10, 'd856c829-6158-52b7-8c10-7efe5e1a565b', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'Eis o Cordeiro de Deus', 'Marcus Vinícius Lima', 'D', 'Tom: D

[Estrofe 1]
D          Gm       D
Antes de mim, Ele era
          Gm     D
Depois me precederá
  F#m        Bm          F#m           Bm
João dá testemunho que o Verbo se encarnou
      G   Bm    A
E habitou entre nós

[Estrofe 2]
Gm    D
Ele não era o Cristo
             Gm        D
Nem se proclamou um profeta
        F#m      Bm
Mas sua voz no deserto
   F#m      Bm    G  D    A
Prepara o caminho do Senhor!

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Estrofe 3]
Gm     D            Gm      D
O Espírito Santo desceu sobre Jesus
       F#m       Bm
Permaneceu sobre Ele
     F#m       Bm
João viu e atestou
        G   Bm       A
Que Ele é o Filho de Deus!
     Gm         D
É preciso que o Cristo
         Gm     D
Cresça e eu diminua
  F#m      Bm       F#m         Bm
João nos ensina tão grande humildade
G        D      A
Tudo nos vem do céu!

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Estrofe 4]
A      D
E nos salvar', 'https://www.youtube.com/watch?v=yFLb-WgR3yg', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/621-eis-o-cordeiro-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e23db8b0-861c-525e-8d7e-69da7228aa7e', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'comunhao', 11, '8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7bba3e6f-e1fe-587f-88fa-4829408d4868', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'pos-comunhao', 12, 'bb292b10-764d-5819-ac6c-d4f6fab686df', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('420a4334-7928-5e8f-b915-b8929659fef8', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'pos-comunhao', 13, '276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b3d3917-4d8c-53aa-8c82-49ac4416ad9d', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'pos-comunhao', 14, '7065b260-2d19-53da-a3f5-cfad05450dc2', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('405237cf-7a5a-559c-a5af-66b8384a5459', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'final', 15, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f04e1c58-1bba-5e53-aa38-2898cf64c971', 'Consagração a Nossa Senhora', 'Fátima Garibelli', 'A', 'Tom: A

  A                     C#m
Ó, minha Senhora e também minha Mãe
Bm        E7          A             F#m
Eu me ofereço inteiramente, todo a vós
Bm    E7       A         F#m7
E em prova da minha devoção
Bm           E7          A    E
Eu hoje lhe dou meu coração

    A                              C#m
Consagro a vós meus olhos, meus ouvidos, minha boca
 Bm          E7        A            F#7
Tudo o que sou desejo que a vós pertença
   Bm         E7        A            F#m
Incomparável mãe, guardai-me e defendei-me
 Bm                   E7          A       F#7
Como filho e propriedade vossa, amém
      Bm            E7           F      G     A
Como filho e propriedade vossa, amém', 'https://www.youtube.com/watch?v=PYfi4cCJRF8', 'Cifra Club (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/consagracao--nossa-senhora/consagracao-a-nossa-senhora/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b5238aa8-813c-5b28-8906-c61532bae4bb', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'final', 16, 'f04e1c58-1bba-5e53-aa38-2898cf64c971', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e1bb73f6-4099-54d9-ad26-99cb72c07a00', 'Ave Maria dos Noivos', 'Pe. Zezinho (Padre José Fernandes de Oliveira, SCJ)', 'G', 'Tom: G

G                     D7
Ave Maria, cheia de graça
Am7            D7            G
Deus está contigo, e bendita és
G
Entre as mulheres
       G7   C       C#º     G
E bendito é quem te fez mulher
         Am7     D7      G
e em teu ventre quis nascer
D7           C      D     G
Santa Maria, mãe do nosso Deus
D7            Am7       D7      G
Santa Maria a quem Deus tanto amou
G         D         Am7   C    G
Roga por nós, que embora pecadores
          G
Também juramos agora e sempre
Amar-nos um ao outro
Amar-nos um ao outro
      G        D7      G
Como Jesus teu filho amou
G C G C  G  G C G
 Amém, amém, amém!', 'https://www.youtube.com/watch?v=SFeJhhDJbqg', 'Cifra Club (Padre Zezinho)', 'https://www.cifraclub.com.br/padre-zezinho/ave-maria-dos-noivos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9271fd06-604f-5c71-be57-64f39d406ff5', 'c3414d36-410f-5cb4-a528-a05f83e539c6', 'final', 17, 'e1bb73f6-4099-54d9-ad26-99cb72c07a00', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c3414d36-410f-5cb4-a528-a05f83e539c6'; -- deve dar 18

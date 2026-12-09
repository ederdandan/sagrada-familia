-- Repertório 2028-12-17 — 3º Domingo do Advento (rosa) — 18 músicas
-- Gerado de repertorio-2028/dezembro/2028-12-17.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('51700547-f35c-559e-a1c5-3af6cc50b4de', '2028-12-17', '19:00', '3º Domingo do Advento', 'rosa', '1ª Leitura: Is 35,1-6.10 · Salmo: Sl 145(146) — refrão: Vinde, Senhor, para salvar o vosso povo! · 2ª Leitura: Tg 5,7-10 · Evangelho: Mt 11,2-11') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('767d90f6-719f-5b11-913b-fd871b0bc2df', 'Alegrai-vos, Ele está bem perto', 'Joseph Gelineau', 'A', 'Tom: A

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 1:
                A              G               A
Foste amigo, Senhor, da tua terra
          Em             A                  D
Libertaste os cativos de Jacó
          G              Em                Bm
Perdoaste o pecado de teu povo
            A      G                 A
Encobriste toda a sua falta
                   D           Em              Bm
Não guardaste rancor contra nós
            Em             G             A
Acalmaste o furor da tua ira

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 2:
          A                   G                   A
Restaura-nos, ó Deus e Salvador
       Em                  A                      D
Esquece a tua mágoa contra nós
           G      Em              Bm
Ficarás irritado para sempre?
              Em         G                  A
Guardarás tua cólera sem fim?

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 3:
                A          G                 A
Não darás tua vida novamente
               Em                 A                  D
Ao teu povo que em ti se alegrará?
            G                Em               Bm
Mostra-nos, Senhor, tua bondade
        Em                 G              A
Concede-nos a tua salvação!

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)', 'https://www.youtube.com/watch?v=OV8WAgauFKA', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=OV8WAgauFKA', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0568714b-28f6-5362-93ed-5ffe52dfadf5', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'entrada', 0, '767d90f6-719f-5b11-913b-fd871b0bc2df', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ec3664d4-c2ac-58dc-81b9-9cf4eb151ff9', 'Sempre alegrai-vos no Senhor, sempre alegrai-vos!', 'CNBB', 'C', 'Tom: C
[Intro] F  G  C

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!

[Estrofe 1]
  C              F           Dm
Senhor, quem morará em vossa casa
     Dm          G           C
E em vosso Monte santo habitará?
   Am          Dm          G
É aquele que caminha sem pecado
     F         G7       C
E pratica a Justiça fielmente

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!

[Estrofe 2]
       C         F           Dm
Quem pensa a verdade no seu íntimo
      Dm          G          C
E não solta em calúnias sua língua
       Am        Dm           G
Que em nada prejudica o seu irmão
     F         G7             C
Nem cobre de insultos o seu vizinho

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!

[Estrofe 3]
       C             F              Dm
Que sustenta o que jurou, mesmo com dano
      Dm              G          C
Não empresta o seu dinheiro com usura
       Am         Dm              G
Nem se deixa subornar contra o inocente
  F          G7              C
Jamais vacilará quem vive assim!

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!', 'https://www.youtube.com/watch?v=AeX2HeAFvFY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/entrada-do-3-domingo-do-advento-sempre-alegrai-vos-no-senhor-sempre-alegrai-vos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('479a1195-d443-5814-a3bd-4c82b36b63fe', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'entrada', 1, 'ec3664d4-c2ac-58dc-81b9-9cf4eb151ff9', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('68afa58c-12d7-574f-8158-b8c92382704b', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'entrada', 2, '6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('725f60e2-ac1e-57de-8bf7-c622ad629d72', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('229cf36d-9898-55c2-8c60-fbe2f8ce531b', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'oferendas', 4, '2dee340d-dc82-5eff-983d-4ac8d78bac63', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('38cf99f1-9c3a-5e60-a5b2-4a36864e8e6d', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'oferendas', 5, '9b9766fe-3a6e-5c55-ba28-81e6f15139e7', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3c380cbb-7691-5f9a-b99b-b9878ece4492', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'oferendas', 6, '51dfd2b5-f8be-59e8-b27e-c3af4184ea20', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('86ddaaa1-e9ca-5a1f-9fe9-7a7f0db6b2d8', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('720646d8-7517-503a-84a2-f50fb0607c21', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dcdd4f64-a48d-5dcd-af5b-abe352e52a64', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'comunhao', 9, 'b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('928fc131-ba1a-52f8-b88c-817be87f8832', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'comunhao', 10, 'c9a42c55-c8a4-527c-9d40-d659f702404c', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('479434a6-1308-59b7-ae7d-41684918cd04', 'Eis o Cordeiro de Deus', 'Marcus Lima', 'D', 'Tom: D

D          Gm       D
  Antes de mim, ele era
          Gm     D
Depois me precederá
  F#m        Bm
João dá testemunho
      F#m           Bm
Que o verbo se encarnou
      G   Bm    A
E habitou entre nós

        Gm    D
Ele não era o Cristo
             Gm        D
Nem se proclamou um profeta
        F#m      Bm
Mas sua voz no deserto
   F#m      Bm    G  D   A
Prepara o caminho do Senhor!

[Refrão]
G        D        A
Eis o cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

    Gm     D            Gm      D
O Espírito Santo desceu sobre jesus
       F#m       Bm
Permaneceu sobre ele
     F#m       Bm
João viu e atestou
        G   Bm       A
Que ele é o filho de Deus!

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
Eis o cordeiro de Deus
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
Eis o cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcus-lima/eis-o-cordeiro-de-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a7c5e058-fa26-58b4-8ce4-e24c568b14c3', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'comunhao', 11, '479434a6-1308-59b7-ae7d-41684918cd04', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('644b4093-1992-5dee-b783-1433ace9df86', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'pos-comunhao', 12, '276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5a352b9e-2ab1-5009-8b66-29db9ed9d15d', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'pos-comunhao', 13, '301b28ee-b563-5c98-8874-3e46a29bd594', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('007b6d52-f711-5139-b54b-650a2980d4d1', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'pos-comunhao', 14, '7065b260-2d19-53da-a3f5-cfad05450dc2', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3ea9f7be-8d3f-5285-ac6d-7f85432e39d9', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'final', 15, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b49e0fd7-8ea5-59e2-98f3-3be448d07e85', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'final', 16, 'f04e1c58-1bba-5e53-aa38-2898cf64c971', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eea94e6a-139b-5fa9-b4c2-143c64d8398f', '51700547-f35c-559e-a1c5-3af6cc50b4de', 'final', 17, 'e1bb73f6-4099-54d9-ad26-99cb72c07a00', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '51700547-f35c-559e-a1c5-3af6cc50b4de'; -- deve dar 18

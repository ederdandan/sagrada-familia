-- Repertório 2029-02-04 — 5º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/fevereiro/2029-02-04.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('7722cf05-a014-5b6e-8e85-7a3011eca281', '2029-02-04', '19:00', '5º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 58,7-10 · Salmo: Sl 111(112) — refrão: Uma luz brilha nas trevas para o justo, permanece para sempre o bem que fez. · 2ª Leitura: 1Cor 2,1-5 · Evangelho: Mt 5,13-16') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fad2097e-42e2-58e2-b480-f2dd33306212', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'entrada', 0, 'c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ccf0e160-e041-5d39-80a3-5c860df89ae2', 'Reunidos aqui', 'Padre Marcelo Rossi', 'G', 'Tom: G
[Intro] G  C  D7

G                               C
Reunidos aqui só pra louvar ao Senhor
            D       G
Novamente aqui em união
Algo bom vai  acontecer
                       C
Algo bom Deus tem pra nós
           D                     G  C  G
Reunidos aqui só pra louvar ao Senhor

                                        C
Um mundo novo Jesus, tem preparado pra nós
                   D          G
Um mundo cheio de paz e de alegria
                                        C
Jesus Cristo está aqui e conosco vai ficar
           D                      G   C  G
Reunidos aqui só pra louvar ao Senhor', 'https://www.youtube.com/watch?v=rjGUnw7Nruk', 'Cifra Club', 'https://www.cifraclub.com.br/ernani-luis/reunidos-aqui/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('62936eb2-6637-5df9-8ba2-69c7fb25983b', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'entrada', 1, 'ccf0e160-e041-5d39-80a3-5c860df89ae2', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2206db6a-23fd-5b49-a480-e37bc9faabc6', 'Senhor, quem entrará?', 'Pe. Zezinho', 'C', 'Tom: C

 C                   Am       Dm    G       C
 Senhor quem entrará no Santuário pra Te Louvar?
 C                   Am       Dm    G       C
 Senhor quem entrará no Santuário pra Te Louvar?
 C7               F     G             Em  Am
 Quem tem as mãos limpas, e o coração puro
              Dm     G         C
 Quem não é vaidoso e sabe amar
      C             Am          Dm    G      C
 Senhor eu quero entrar no Santuário pra Te Louvar
 C7              F    G             Em  Am
 Oh dai-me mãos limpas e um coração puro
             Dm     G         C
 Arranca vaidade ensina a Me amar
 C                   Am       Dm    G      C
 Senhor já posso entrar no Santuário pra te Louvar
C7               F     G             Em  Am
 Teu sangue me lava, Teu fogo me queima
              Dm     G         C
 O Espírito Santo inunda meu ser', 'https://www.youtube.com/watch?v=LrA4JDvoU9g', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/senhor-quem-entrara/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f3ceee36-f936-51a2-8c99-a6e61421848f', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'entrada', 2, '2206db6a-23fd-5b49-a480-e37bc9faabc6', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e04ca1ff-6ea0-5b64-8c3c-fdedfc320add', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('171d51d6-7414-56e1-a30d-4d0b62cb67f7', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b9079c1e-f98c-5183-9e03-ab27c585d5cd', 'Bendito sejais, Senhor Deus do universo', 'Ministério São José', 'C', 'Tom: C

C         G/B          Am       F     G
Bendito sejais, Senhor Deus do universo
C    G/B         Am             F
Pelo pão que recebemos de vossa bondade
         F              G        C   G/B Am
Fruto da terra e do trabalho humano
    F     G    C    G/B Am
Que agora vos apresentamos
       F              G         C    G
E para nós vai se tornar pão da vida
F            G          C   G/B Am
Bendito seja Deus para sempre!
F            G             C
Bendito seja Deus para sempre!

C       G/B            Am          F   G
Bendito sejais, Senhor Deus do universo
  C   G/B          Am             F
Pelo vinho que recebemos de vossa bondade
         F               G         C  G/B Am
Fruto da videira e do trabalho humano
    F     G   C      G/B Am
Que agora vos apresentamos
       F              G                C   G
E para nós se vai tornar vinho da salvação', '', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-sao-jose/bendito-sejais-senhor-deus-do-universo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('77f39b9c-cf84-59ae-bd24-05e0b0e8be78', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'oferendas', 5, 'b9079c1e-f98c-5183-9e03-ab27c585d5cd', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b08a23c4-b927-59e5-9001-a99ff9855e23', 'Recebe, Senhor, nossos dons', 'Leandro Dim', 'E', 'Tom: E
[Intro] E  F#m7  G#m7
        A9  C#m  B  E
        F#m7  G#m7  A  Am

E9            B         C#m     G#m7
Novo dia a surgir, nova vida a viver
           A9            E/G#        F#m7    B
Ofertar a Deus, cada amanhecer, tudo entregar
              E9         B              C#m         G#m7
Na terra a semente, morrerá, da morte a vida, brotará
            A9          E/G#         F#m7  E/G#   B
Do nosso trabalho, se colherá, dons a ofertar!

  E     F#m7         G#m7
Recebe Senhor nossos dons
       A9       C#m   B
Pão e Vinho te oferecemos
  E     F#m7         G#m7
Recebe Senhor nossos dons
     A9             C#m   B
Com tudo que somos e temos
        F#m7     G#m7
Nossos frutos ofertamos a ti
        F#m7     G#m7
Nossas vidas ofertamos no altar
        A9       E/G#   F#m7
Nossa oferta se transformará
        A9       E/G#     B
Nossa oferta se transformará

[Solo] A9  E/G#  F#m7
       A9  E/G#  F#m7
       C#m7  B  A9
       C#m7  B  A9  Am

   E    F#m7         G#m7
Recebe Senhor nossos dons
     A9          C#m   B
Pão e Vinho te oferecemos
   E   F#m7          G#m7
Recebe Senhor nossos dons
     A9            C#m   B
Com tudo que somos e temos
       F#m7     G#m7
Nossos frutos ofertamos a ti
       F#m7     G#m7
Nossas vidas ofertamos no altar
        A9       E/G#    F#m7
Nossa oferta se transformará
        A9       E/G#     B
Nossa oferta se transformará', '', 'Cifra Club', 'https://www.cifraclub.com.br/leandro-dim/recebe-senhor-nossos-dons/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('100c062f-6222-5ae0-a429-8e679136ff03', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'oferendas', 6, 'b08a23c4-b927-59e5-9001-a99ff9855e23', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1475c9dd-fd10-52f2-9871-aa15c808a948', 'De mãos estendidas', 'Coral Palestrina', 'Dm', 'Tom: Dm
[Intro] Dm  Gm  A7  Dm  Gm  Dm

   Dm        Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos
             Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos

D7              Gm
 A natureza tão bela
C                       F
 Que é louvor, que é serviço
Bb                    Em7(5-)
 O sol que ilumina as trevas
A7                   Dm
Transformando-as em luz
D7                    Gm
 O dia que nos traz o pão
C                       F
 E a noite que nos dá repouso
Bb              Em7(5-)
 Ofertemos ao Senhor
A                Dm
 O louvor da criação

   Dm        Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos
             Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos

D7                 Gm
 Nossa vida toda inteira
C               F
 Ofertamos ao Senhor
Bb                Em7(5-)
 Como prova de amizade
A               Dm
 Como prova de amor
D7                   Gm
 Com o vinho e com o pão
C               F
 Ofertemos ao Senhor
Bb                 Em7(5-)
 Nossa vida toda inteira
A                Dm
 O louvor da criação

   Dm        Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos
             Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos', 'https://www.youtube.com/watch?v=wwgrRppuuP0', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/de-maos-estendidas-oferendas/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('37f6dfd0-c683-568a-a8a4-22b14b2ea6ad', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'oferendas', 7, '1475c9dd-fd10-52f2-9871-aa15c808a948', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dbad8ca3-8c02-583b-bee0-f1f4b6d609bc', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4a931705-cb8f-5d02-9d12-3a58711bb97d', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'Vinde a Mim', 'Grupo Chamas', 'D', 'Tom: D
[Intro] G  A  D  G  A  D
        G  A  D  D/F#  G  A7(4)

D            Bm
Vinde a mim, vinde a mim
D/F#                 G
Eu estarei sempre convosco
A7(4)            Bm
Não vos abandonarei
D/F#                 G
Eu estarei sempre convosco
A7(4)            D    G  A
Não vos abandonarei

    D
Vós todos que estais cansados
      Em7
Atribulados, sobrecarregados
          C            G
Deixai de lado o vosso fardo
A7(4)        A      D     G  A
Vinde descansar em mim

  D
Tomai sobre vós o meu jugo
       Em7
E aprendei do meu coração
           C         G
Porque sou manso e humilde
A7(4)       A     D   G   A
E descanso vos darei

D
Vinde vós todos a mim
    Em7
E vivei em conversão
    C            G     A7(4)      A   D   G  A
Afastai de vós o medo, eu vos iluminarei', '', 'Cifra Club', 'https://www.cifraclub.com.br/grupo-chamas/vinde-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a66489ff-ffbe-572d-95b9-ad6806b8fd2a', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'comunhao', 10, '7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('99d2c87c-19a1-5745-9686-772fdced9c56', 'O Senhor é meu pastor (Salmo 22/23)', 'Pe. Jocy Rodrigues', 'Bm', 'Tom: Bm

[Refrão]
Bm    Em         Bm
O Senhor é meu pastor
F#7          Bm
Nada me pode faltar
Em                   Bm
Onde houver muita fartura
                    F#7
Onde houver muita fartura
                Bm
Ele aí vai me levar!

 A                       D
Para as fontes de águas frias
A                D
Ele vai me conduzir
F#                   Bm
Eu repouso, e ganho força
     Em              Bm
Eu repouso, e ganho força
     F#7        Bm
E vontade de sorrir

[Refrão]
 A                  D
Por caminhos bem traçados
A               D
Ele me faz caminhar
F#                Bm
Nas passagens perigosas
      Em          Bm
Nas passagens perigosas
    F#7           Bm
Ele vem me acompanhar

[Refrão]
 A               D
Me prepara mesa farta
 A                D
Do meu inimigo invejar
  F#                    Bm
Vem, me abraça e põe perfume
         Em             Bm
Vem, me abraça e põe perfume
         F#7           Bm
Faz minha taça transbordar

[Refrão]
 A                    D
Me acompanha, noite e dia
  A               D
Tua força e teu amor
 F#              Bm
Vou morar na tua casa
     Em          Bm
Vou morar na tua casa
      F#7           Bm
Toda a vida, meu Senhor

[Refrão]
   A                         D
Glória ao Pai, glória a seu Filho
  A                   D
Glória ao Espírito Divino
  F#                Bm
Ao Pastor de nossas vidas
     Em             Bm
Ao Pastor de nossas vidas
    F#7        Bm
Ofertamos este hino', '', 'Cifra Club', 'https://www.cifraclub.com.br/pe-jocy-rodrigues/o-senhor-e-meu-pastor-salmo-22-23/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('78ec8b3a-2d34-5eaf-a9f1-249f678556d6', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'comunhao', 11, '99d2c87c-19a1-5745-9686-772fdced9c56', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('83e02798-41c7-5ad3-a734-dc941f5a35a0', 'Fica conosco, Senhor', 'Pe. João Carlos', 'G', 'Tom: G
[Intro] G  C  G  C

[Primeira Parte]
   G
Andavam pensando, tão tristes
                  Am
De Jerusalém a Emaús
                        D
Os dois seguidores de Cristo
                C         G  D
Logo após o episódio da cruz
     G
Enquanto assim vão conversando
                     C
Jesus se chegou devagar
     Am                 D
De que vocês vão palestrando
         C         D          G  D
E ao Senhor não puderam enxergar

[Refrão]
 G
Fica conosco, Senhor
   Em                 Am  Dm
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Segunda Parte]
     G
Não sabes então, forasteiro
                  Am
Aquilo que aconteceu
                     D
Foi preso Jesus nazareno
                  C      G  D
Redentor que esperou Israel
     G
Os chefes a morte tramaram
                     C
Do Santo Profeta de Deus
   Am               D
O justo foi crucificado
       C        D       G  D
A esperança do povo morreu

[Refrão]
 G
Fica conosco, Senhor
   Em                 Am  Dm
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Terceira Parte]
      G
Três dias enfim se passaram
                      Am
Foi tudo uma doce ilusão
                          D
Um susto, as mulheres pregaram
                     C           G
Não encontraram Seu corpo mais, não
D     G
  Disseram que Ele está vivo
                         C
Que disso souberam em visão
   Am                D
Estava o sepulcro vazio
        C          D         G  D
Mas do Mestre ninguém sabe, não

[Refrão]
 G
Fica conosco, Senhor
   Em                 Am  Dm
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Interlúdio] G  C  A  D

[Quarta Parte]
   A
Jesus foi então relembrando
      F#m                Bm
Pro Cristo na glória entrar
                      E
Profetas já tinham falado
               D         A  E
Sofrimentos devia enfrentar
   A
E pelo caminho afora
                  D
Ardia-lhes o coração
   Bm                 E
Falava-lhes das escrituras
    D         E      A  E
Explicando a Sua missão

[Refrão]
 A
Fica conosco, Senhor
   F#m                Bm  Em
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        A  D  E
Somos Teus seguidores também

[Quinta Parte]
    A
Chegando afinal ao destino
   F#m               Bm
Jesus fez que ia passar
                      E
Mas eles demais insistiram
                    D       A  E
Vem, Senhor, vem conosco ficar
    A
Sentado com eles à mesa
                         D
Deu graças e o pão repartiu
     Bm                        E
Dos dois foi tão grande a surpresa
        D           E          A  E
Jesus Cristo, o Senhor, ressurgiu

[Refrão]
 A
Fica conosco, Senhor
   F#m                Bm  Em
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       D         E        A  E
Somos Teus seguidores também
 A
Fica conosco, Senhor
   F#m                Bm  Em
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        F  G  A
Somos Teus seguidores também', 'https://www.youtube.com/watch?v=tliXqsPJ6sM', 'Cifra Club', 'https://www.cifraclub.com.br/padre-joao-carlos/fica-conosco-senhor/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a30fc353-9f4e-5b1a-8cc2-c6420fcf0d17', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'comunhao', 12, '83e02798-41c7-5ad3-a734-dc941f5a35a0', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2ab83ec7-fd02-5403-a73c-5934a64ee00a', 'Te louvo, Senhor', 'João Pedro Limeira', 'A', 'Tom: A

[Primeira Parte]
F#m                       E
Eu amo o Senhor porque ouve
        F#m
Ouve o grito
              E
Da minha oração
 F#m                      C#m
Cercavam me os laços da morte
  A                           B
Na angústia invoquei o Senhor

[Refrão]
 A
Te louvo Senhor
     E
Pelas graças da minha vida
F#m                         B
Meu Coração transborda de Alegria
 A
Quero louvar
  C#m
Te glorificar
       F#m                     B
Não tenho palavras para agradecer
A
Te louvo Senhor
     E
Pelo que fez em mim
F#m                        B
Quero entregar-me inteiramente a ti
 A
Quero louvar
  C#m
Te glorificar
       F#m                     E
Não tenho palavras para agradecer

[Segunda Parte]
F#m                E
Deus é Bom, é Amor
        F#m
Eu fraquejava
         E
E Ele me salvou
 F#m                 C#m
Volta ao repouso minha vida
  A           B
O Senhor te libertou

[Terceira Parte]
A
Senhor
       E
Como posso
      A               B
Agradecer todo esse amor
   C#m
Pois fizestes
   B                 A
Muito mais que eu merecia', '', 'Cifra Club', 'https://www.cifraclub.com.br/joao-pedro-limeira/te-louvo-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cc6f84b2-9ebc-5fe0-8386-2f2ec19400f9', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'pos-comunhao', 13, '2ab83ec7-fd02-5403-a73c-5934a64ee00a', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f76a12d5-5647-504d-803f-edddacf9d1b8', 'Bendito sejas Tu', 'José Alves', 'G', 'Tom: G

     G          C    Am              D
Bendito sejas Tu, Senhor de nossos pais
 G              Am       D
És pródigo de graças, ó Senhor
 G      C     G
Glória ao Senhor
Am    G  Am    C    G
Criador para sempre
 G      C     G
Glória ao Senhor
Am    G  Am    C    G
Criador para sempre

    G          C    Am              D
Bendito sejas Tu, ó Verbo de Deus Pai
   G              Am       D
A morte que sofreste nos deu vida
 G      C     G
Glória ao Senhor
Am    G  Am    C    G
Criador para sempre
 G      C     G
Glória ao Senhor
 Am    G  Am    C   G
Criador para sempre

  G          C    Am              D
Bendito sejas Tu, Espírito de Deus
  G              Am       D
Operas na igreja a salvação
 G      C     G
Glória ao Senhor
 Am    G  Am    C   G
Criador para sempre
 G      C     G
Glória ao Senhor
 Am    G  Am    C   G
Criador para sempre', 'https://www.youtube.com/watch?v=abwQk_33zJA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/bendito-sejas-tu/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0f545677-32cf-5043-9901-1d81ec49bc5e', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'pos-comunhao', 14, 'f76a12d5-5647-504d-803f-edddacf9d1b8', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e71a1c87-b695-56f4-80a4-4e5b0276eaf5', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'pos-comunhao', 15, '50b6b891-959c-56d9-bfc7-b82d705f3a52', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9d2ccb7c-402b-5f39-8658-63f5e9559e66', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'final', 16, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('030fe572-7fb0-5a6d-b2c2-528607a0022a', 'Virgem do silêncio', 'Pe. Jonas Abib', 'C', 'Tom: C

          C    Em       Dm           G
Vivias sempre silenciosa, ó Maria
         C       Em       Dm               G
Guardavas tudo meditando com muito amor
      C        Em         Dm          G
Jesus que veio nos trazer a Boa Nova
         C Em      Dm                  G
Geraste silenciosamente em teu coração
C   Em                    F      G
No Natal nos trouxestes, entre cantos
      C      Em      F       G     Em       Dm
A alegria de Cristo, Verbo Eterno
C           G    C        Em   Dm G7
Que veio a nós, Teu Jesus
C            Em             F         G
Virgem silenciosa, tu me ensinas silenciar também
C          Em             F        G
Para, no silêncio, Teu menino eu gerar também
C            Em            F            C         Am
Quero só contigo meditar tudo o que a vida me trouxer
Dm             E   Am        Dm    G7   C
Para em meus atos proclamar Cristo Jesus', 'https://www.youtube.com/watch?v=UKG09enKKyA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/virgem-do-silencio/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('27569e24-733c-5d01-9b88-bf6c7824b357', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'final', 17, '030fe572-7fb0-5a6d-b2c2-528607a0022a', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5fe1052d-2c8b-51bd-81d9-43c8059ada08', 'Ide por todo o mundo (Marcos 16)', 'Jesus Música Viva', 'A', 'Tom: A
[Intro] A  C#m  D  E4  E

A       C#m
Ide por todo o mundo
    D         E
Pregai o evangelho
  A        C#m D         E
A toda criatura disse Jesus
A       C#m
Ide por todo o mundo
    D         E
Pregai o evangelho
  A        C#m D         E4
A toda criatura disse Jesus

F#m                   C#m
    O que crer e for batizado
     D                E
Herdará o reino, será salvo
F#m                        C#m
  O que não crer e não aceitar
    D          E4      E
E o rejeitar será condenado
F#m                   C#m
    Estes milagres acompanharão
  D                E
Todos aqueles que crerem
F#m             C#m
    Expulsarão demônios em seu nome
D             E4    E
Falarão novas linguas
F#m                C#m
    Manusearão serpentes
       D
E se beberem algum veneno
     E
Não lhes fará mal
F#m             C#m
    Imporão as mãos aos enfermos
   D              E4  E
E eles ficaram curados', '', 'Cifra Club', 'https://www.cifraclub.com.br/jesus-musica-viva/marcos-16/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('63f31c27-de0c-57ed-be8d-15f78dc1b544', '7722cf05-a014-5b6e-8e85-7a3011eca281', 'final', 18, '5fe1052d-2c8b-51bd-81d9-43c8059ada08', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7722cf05-a014-5b6e-8e85-7a3011eca281'; -- deve dar 19

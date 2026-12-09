-- Repertório 2027-07-18 — 16º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/julho/2027-07-18.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('207555ed-8b2a-5cfd-ab61-629c17fa694c', '2027-07-18', '19:00', '16º Domingo do Tempo Comum', 'verde', '1ª Leitura: Jr 23, 1-6 · Salmo: Sl 22 — refrão: O Senhor é o pastor que me conduz: felicidade e todo bem hão de seguir-me! · 2ª Leitura: Ef 2, 13-18 · Evangelho: Mc 6, 30-34') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a800906b-c5b0-5eae-b89c-6f76b470f4bd', 'O Bom Pastor (Jo 10, 1-18)', 'Marcos da Matta e Cristiane da Matta', 'C', 'Tom: C

[Intro] F  G  Am  D  F  G  C  F  G

[Primeira Parte]
C              Em
1. Jesus o Bom pastor
F              G
És candura e amor
F        Fm       C
Tu vais a nossa frente
D7
Te seguimos bem contentes
D7/F#    G        F
O alimento nos darás

[Refrão]
G  F  G
Tu és nosso Pastor
Em  Am
Te conhecemos pela tua voz
F  G
Nosso Senhor e protetor
C
Cuidas de cada um de nós

[Segunda Parte]
C              Em
2. A porta és Tu Jesus
F              G
Para a vida nos conduz
F        Fm       C
Vida agora nesta terra
D7
E também à vida eterna
D7/F#    G        F
Tu nos chamas e esperas

[Refrão]
G  F  G
Tu és nosso Pastor
Em  Am
Te conhecemos pela tua voz
F  G
Nosso Senhor e protetor
C
Cuidas de cada um de nós

[Solo] F  G  Am  D  F  G  C  F  G

[Terceira Parte]
C              Em
3. Reunidos cá estamos
F              G
Tua Páscoa festejamos
F        Fm       C
E lutamos com fervor
D7
Pra só um ser o rebanho
D7/F#    G        F
E só um ser o Pastor

[Refrão]
G  F  G
Tu és nosso Pastor
Em  Am
Te conhecemos pela tua voz
F  G
Nosso Senhor e protetor
C  C7 (F  G | C  C)
Cuidas de cada um de nós', 'https://www.youtube.com/watch?v=lkj5udvDM-U', 'Som e Liturgia', 'https://www.someliturgia.com.br/coral-palestrina/o-bom-pastor-Jo-10-1-18/918/cifra', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('76899c15-5087-5de9-ae1e-d41315ccaff2', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'entrada', 0, 'a800906b-c5b0-5eae-b89c-6f76b470f4bd', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6df8b998-9a7a-5676-927d-4661ff509ceb', 'Salmo 22 — O Senhor é o Pastor que me Conduz', 'Comunidade Católica Shalom', 'D', 'Tom: D
[Intro] D7M(9)  Bm7  G7M  D9/F#  Em9  G7M  G/A

[Refrão]
D7M                           F#m7  Bm7
O Senhor é o pastor que me conduz
        Em7            A
Não me falta coisa alguma
D7M                           F#m7  Bm7
O Senhor é o pastor que me conduz
        Em7            A
Não me falta coisa alguma

[Verso 1]
        D7M                 F#m7 Bm7
Pelos prados e campinas verdejantes
         Em          A  F#7(5+)
Ele me leva a descansar
         G7M        F#m7         C7M(9)
Para as águas repousantes me encaminha
      Em7      G7M     Bm7  A
E restaura as minhas forças
     G7M      G#º       A
E restaura as minhas forças

[Refrão]

[Verso 2]
        D7M                 F#m7 Bm7
Ele me guia no caminho mais seguro
         Em7            A
Pela honra do seu nome
        D7M                 F#m7 Bm7
Mesmo que eu passe pelo vale tenebroso
         Em          A  F#7(5+)
Nenhum mal eu temerei
         G7M        F#m7         C7M(9)
Estais comigo com bastão e com cajado
      Em7      G7M     Bm7  A
Eles me dão a segurança
     G7M      G#º       A
Eles me dão a segurança

[Refrão]

[Verso 3]
        D7M                 F#m7 Bm7
Preparais à minha frente uma mesa
         Em7            A
Bem à vista do inimigo
        D7M                 F#m7 Bm7
E com óleo vós ungis minha cabeça
         Em          A  F#7(5+)
E o meu cálice transborda

[Refrão]

[Verso 4]
        D7M                 F#m7 Bm7
Felicidade e todo o bem hão de seguir-me
         Em7            A
Por toda a minha vida
        D7M                 F#m7 Bm7
E na casa do Senhor habitarei
         Em          A  F#7(5+)
Pelos tempos infinitos', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/salmo-22/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('148e6fbc-69ef-59e4-a17c-f5ca9f99e49a', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'entrada', 1, '6df8b998-9a7a-5676-927d-4661ff509ceb', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'A Barca (Pescador de Homens)', 'Cesáreo Gabarain', 'C', 'Tom: C

 C   F/G         G/B     Am   Gm6      Bb/C   F7M    Dm7
 Tu,      te abeiraste da praia,      não buscaste   nem sábios
 G  F/G
nem ricos
 G/B  C    F/G   G/B  Am
Somente queres que eu te siga
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G       G/B     Am Gm6   Bb/C   F7M      Dm7         G
Tu,      sabes bem que em meu barco,       eu não tenho espadas nem
F/G
ouro
 G/B  C   F/G  G/B  Am
Somente redes e o meu trabalho
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G       G/B     Am     Gm6    Bb/C  F7M     Dm7         G
Tu,      minhas mãos solicitas, meu cansaço que a outros descanse, amor
  F/G
 que
G/B   C    F/G  G/B   Am
Almejas, seguir  te amando
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G      G/B     Am   Gm6    Bb/C   F7M    Dm7         G  F/G
Tu,      pescador de outros lagos, Ância eterna de almas que esperam
    G/B   C   F/G G/B   Am
Bondoso amigo que assim  me chamas
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar', 'https://www.youtube.com/watch?v=ez7-GTH8Ajk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/a-barca/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c45809c9-3225-506e-a619-e1b87b82210a', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'entrada', 2, '574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0d3d64f-017b-594d-9fc2-11e53e50ee7e', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6cca0c2d-d485-5f48-8ec6-a8a76b649baa', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7b4e14b4-e1dc-51f9-b785-fa5de14608e9', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'oferendas', 5, '1475c9dd-fd10-52f2-9871-aa15c808a948', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('534df3df-7a49-5a44-acfc-ada386e6869f', 'Nossos Dons Apresentamos', 'Frei José Moacyr Cadenassi / Adenor Leonardo Terra', 'Dm', 'Tom: Dm
[Intro] Dm  G  Dm  Am  Dm Em  Dm  G Dm

        Dm    G    Dm
Nossos dons apresentamos
           Em     Am
Em memória do Cordeiro
    G    Dm         G
Revivemos os seus passos
        Dm   Am   Dm
Somos povo caminheiro

           F    C    Dm
Eis que o novo nascimento
     G       Dm
Da humana criatura
    F      C     Dm
É sinal da Páscoa nova
      G        Dm/A  Am
Nesta mesa já fulgura!

Dm            G    Dm
É feliz quem persevera
      Em           Am
Na justiça e na verdade
G             Dm    G
Espalhando o bom perfume
       Dm       Am   Dm
E o frescor da caridade!

        Dm    G       Dm
Nossa terra, grande ventre!
      Em        Am
É o lugar da esperança
        G    Dm    G
Somos todos cultivados
     Dm   Am   Dm
No jardim da Aliança!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/nossos-dons-apresentamos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('91a5df75-2581-549b-b2d1-9b584ffa8882', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'oferendas', 6, '534df3df-7a49-5a44-acfc-ada386e6869f', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8a2248d5-132e-5c7e-941b-0546adf2dad8', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'oferendas', 7, 'b08a23c4-b927-59e5-9001-a99ff9855e23', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3f0c4cd4-99f0-5cc5-9c6f-c2969203144a', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e8e297b6-9f25-5fb9-8b37-5ec449056585', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('22903bba-b482-581f-8ca9-c3d714f15931', 'O Senhor é o meu pastor', 'Daiana Máximo — letra: Lecionário', 'G', 'Tom: G

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)

G                        Em
 O SENHOR É O PASTOR QUE ME CONDUZ;
       C9            D
NÃO ME FALTA COISA ALGUMA.
G                        Em
 PELOS PRADOS E CAMPINAS VERDEJANTES
       C9        D
ELE ME LEVA A DESCANSAR.
G                          Em
 PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA,
     C9              D
E RESTAURA AS MINHAS FORÇAS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                       Em
 ELE ME GUIA NO CAMINHO MAIS SEGURO,
      C9           D
PELA HONRA DO SEU NOME.
G                             Em
 MESMO QUE EU PASSE PELO VALE TENEBROSO,
       C9         D
NENHUM MAL EU TEMEREI;
G                           Em
ESTAIS COMIGO COM BASTÃO E COM CAJADO;
        C9        D
ELES ME DÃO A SEGURANÇA!

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                         Em
 PREPARAIS À MINHA FRENTE UMA MESA,
      C9          D
BEM À VISTA DO INIMIGO,
G                     Em
 E COM ÓLEO VÓS UNGIS MINHA CABEÇA;
      C9          D
O MEU CÁLICE TRANSBORDA.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                          Em
 FELICIDADE E TODO BEM HÃO DE SEGUIR-ME
    C9           D
POR TODA A MINHA VIDA;
G                       Em
E, NA CASA DO SENHOR, HABITAREI
      C9         D
PELOS TEMPOS INFINITOS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/salmo-22-o-senhor-e-o-pastor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('087d4841-eefe-5b9e-88d3-6c030a312344', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'comunhao', 10, '22903bba-b482-581f-8ca9-c3d714f15931', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fb33f31f-0287-51c7-aa60-7b872937ef11', 'O Bom Pastor', 'Frei Fabreti', 'G', 'Tom: G

[Intro] G  G/B  C  D

[Primeira Parte]
      G          G/B
Pelos prados e campinas
      C         G
Verdejantes eu vou
      G/B           C
É o Senhor que me leva
         D
A descansar
            G              G/B
Junto às fontes de águas puras
     C          G
Repousantes eu vou
        G/B         C          D
Minhas forças o Senhor vai animar

[Refrão]
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G  G/B C D
Em minha vida faltará

[Segunda Parte]
      G             G/B
Nos caminhos mais seguros
      C        G
Junto Dele eu vou
      G/B           C
E pra sempre o Seu nome
         D
Eu honrarei
        G           G/B
Se eu encontro mil abismos
         C       G
Nos caminhos eu vou
    G/B            C             D
Segurança sempre tenho em Suas mãos

[Refrão]
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G  G/F
Em minha vida faltará
   C      D        G   Em
Tu és, Senhor, o meu pastor
          Am             D        G G/F
Por isso nada em minha vida faltará
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G
Em minha vida faltará
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G
Em minha vida faltará', 'https://www.youtube.com/watch?v=ges_S89tSBE', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/thiago-brado-o-bom-pastor.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7ae73138-de7f-5199-bfe2-1b9732b77cc0', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'comunhao', 11, 'fb33f31f-0287-51c7-aa60-7b872937ef11', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e2e39a9e-46f2-59e6-a5be-378d89026f20', 'Eu Vim Para Que Todos Tenham Vida', 'Reginaldo Veloso / José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9
        F#m7(5-)  B7  Em

[Tab - Intro]
     Em      E7       Am9          F#m7(5-) B7      Em
E|-------------7-12-7-10--8------7-8-7----------------|
B|---------7-9----------------10-------10-8-7---8-7---|
G|---9-8-9------------------------------------------9-|
D|-9------------------------------------------9-------|
A|----------------------------------------------------|
E|----------------------------------------------------|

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
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=giow4eYjHtg', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eu-vim-para-que-todos-tenham-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cb025b86-e4d0-5c24-b22a-61bdd3ce84ab', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'comunhao', 12, 'e2e39a9e-46f2-59e6-a5be-378d89026f20', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Oração de São Francisco', 'Pe. Casimiro Irala, sj', 'Am', 'Tom: Am

Am
Senhor
C              Dm              Am
Fazei-me um instrumento de vossa paz!
Dm             F         Am
Onde houver ódio, que eu leve o Amor
Dm             F         Am
Onde houver ofensas, que eu leve o perdão
C              G         Am
Onde houver discórdia, que eu leve a união
C              Dm        Am
Onde houver dúvidas, que eu leve a fé
Dm             F         Am
Onde houver erros, que eu leve a verdade
Dm             F         Am
Onde houver desespero, que eu leve esperança
C              G         Am
Onde houver tristeza, que eu leve alegria
C              Dm        E
Onde houver trevas, que eu leve a luz

Am
Ó Mestre
C              Am        Dm
Fazei que eu procure mais
Am             E         Am        A7
Consolar, que ser consolado
Dm             C         G
Compreender, que ser compreendido
C              Am
Amar, que ser Amado
E              Am        A7
Pois é dando, que se recebe
Dm             C         G
É perdoando, que se é perdoado
C              E         Am
E é morrendo que se vive
F              E7        Am
Para a vida eterna', 'https://www.youtube.com/watch?v=7QVlNsODVkY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5763c2ac-aaa1-5cd1-9a37-538fd3917bef', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'pos-comunhao', 13, '02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'Em Teu Altar', 'Walmir Alencar / Rodrigo Pires', 'E', 'Tom: E

 E9               G#m       E/G#        A             C#m B
Diante de Tua presença me encontro, Senhor, Deus infinito
E                   G#m    E/G#        A
O Teu olhar me acompanha e sabes quem sou
E                   G#m       E/G#     A            C#m B
Ao enxergar Tua grandeza e minha pequenez, eu reconheço
E                     G#m             A9
Que minha história é nada sem o Teu amor

          G#m        C#m
Por isso venho Te buscar
             F#m                       B4      B
Porque eu preciso, meu Deus, em Teus braços estar
G#m             C#m        F#m7                 C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m      A    B/D#    E
Me abandonarei em Ti, Senhor
G#m            A
Em Ti repousarei
   B/D#  A/C#      E
A Tua ternura me acolhe
     G#m               A
Um refúgio seguro encontrei
  G#m      A          B/D#   E
O meu coração venho a Ti render
 G#m                  A
Toma meu ser, meu querer
   B/D#     A/C#       E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  E/G#
Em Teu altar, Senhor

[Solo]
A B/D# E B C#m A D A/C# A9

          G#m         C#m
Por isso venho Te buscar
              F#m                      B4      B
Porque eu preciso, meu Deus, em Teus braços estar
   G#m           C#m         F#m7                C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m     A     B/D#    E
Me abandonarei em Ti, Senhor
G#m           A
Em Ti repousarei
   B/D#   A/C#     E
A Tua ternura me acolhe
     G#m                A
Um refúgio seguro encontrei
G#m        A          B/D#   E
O meu coração venho a Ti render
G#m                   A
Toma meu ser, meu querer
   B/D#    A/C#        E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m B  E
Em Teu altar Senhor

[Solo]
A B/D# E B C#m A9', 'https://www.youtube.com/watch?v=5YH0VlUB_c8', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1083-em-teu-altar-walmir-alencar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b44b8c10-8ca8-541b-ae35-6ec4af1448d4', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'pos-comunhao', 14, '6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bf32f481-8c38-5d36-bb3c-2b3f03fb180a', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'pos-comunhao', 15, '676725c0-6c07-559e-b7c6-77da385e5a78', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'Envia, Senhor, Operários para a Messe', 'Músicas Católicas', 'G', 'Tom: G

G                  C            G
1. Como membro desta Igreja Peregrina,
                           A7                 D7
Recebi de Jesus Cristo uma missão:
       G              C                 G
De levar a Boa Nova a toda gente,
Em     Am      D7              G      G7
A  Verdade  a Paz e o Perdão.

    C      D7        Bm  Em
Envia, envia, Senhor,
     Am      D7           G   G7
Operários para a messe.
     C       D7              Bm  Em
Escuta, escuta esta prece,
    Am            D7              G
Multidões te esperam, Senhor!

G                  C            G
2. Por caminhos tão difíceis
                           A7                 D7
Muita gente vai andando
       G              C                 G
Sem ter rumo e direção.
Em     Am      D7              G      G7
Não conhecem a verdade do Evangelho
Que liberta e dá força ao coração.

    C      D7        Bm  Em
Envia, envia, Senhor,
     Am      D7           G   G7
Operários para a messe.
     C       D7              Bm  Em
Escuta, escuta esta prece,
    Am            D7              G
Multidões te esperam, Senhor!

G                  C            G
3. A missão nos acompanha
                           A7                 D7
Dia a dia
       G              C                 G
Na escola, no trabalho e no lar.
Em     Am      D7              G      G7
Precisamos ser no mundo testemunhas
Pra que Deus possa em nós
Se revelar.

    C      D7        Bm  Em
Envia, envia, Senhor,
     Am      D7           G   G7
Operários para a messe.
     C       D7              Bm  Em
Escuta, escuta esta prece,
    Am            D7              G
Multidões te esperam, Senhor!', 'https://www.youtube.com/watch?v=cDNWdgT5ubE', 'E-Chords', 'https://www.e-chords.com/chords/catolicas/envia-senhor-operarios-para-a-messe', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ce64f66a-d88d-5791-88b8-469d96832a2d', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'final', 16, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('971028c2-179e-55cc-bc00-3ecf23690e89', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'final', 17, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a92f33ad-3c09-54e5-a29d-2e25d916c83f', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'final', 18, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '207555ed-8b2a-5cfd-ab61-629c17fa694c'; -- deve dar 19

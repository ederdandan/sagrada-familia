-- Repertório 2027-12-25 — Natal do Senhor (branco) — 19 músicas
-- Gerado de repertorio-2027/dezembro/2027-12-25.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('8433a540-031b-5cbb-a337-26d4287b89a1', '2027-12-25', '19:00', 'Natal do Senhor', 'branco', '1ª Leitura: Is 52,7-10 · Salmo: Sl 97(98) — refrão: Os confins do universo contemplaram a salvação do nosso Deus. · 2ª Leitura: Hb 1,1-6 · Evangelho: Jo 1,1-18') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a398f0d1-24b8-53d8-bfec-5e7669529230', 'Nasceu o Salvador', 'Marcus Lima', 'F#', 'Tom: F#
Intro: F#  G#  A#m  F#  C#/F  D#m  A#m  F#  G#
       F#  G#  A#m  F#  C#/F

[Estrofe 1]
F#  G#  A#m  F#  C#/F
Em meio à escuridão, nos veio a grande luz
D#m  A#m  F#  G#  C#/F
A morte não será o fim!
F#  C#/F
Se perdemos a esperança,
G/B  A#m  A#m/G#
o horizonte se findou:
F#  C#/F  D#m  B  C#
Do alto, um novo amanhecer enfim nos visitou!

[Refrão]
C#  F#  A#m  G#/C  C#/F
É Natal, Deus conosco aqui está
F#  C#/F  A#m  G#  C#/F
O Grande Emanuel nos trouxe a Salvação!
F#  C#/F  F/A  A#m  A#m/G#
Uma grande alegria para todos nós:
F#  C#/F  C#/G#  G#  A#m
Nasceu o Salvador, o Messias e Senhor!

[Solo]
D#m  G#

[Estrofe 2]
F#  G#  A#m  F#  C#/F
A paz será caminho, o perdão será anúncio:
D#m  A#m  F#  G#  C#/F
Nosso Deus misericórdia é amor!
F#  C#/F
A tristeza enxugará,
G/B  A#m  A#m/G#
o amor vem renovar
F#  C#/F  D#m  B  C#
Onde as trevas existiam, o sol irá brilhar!

[Refrão]
C#  F#  A#m  G#/C  C#/F
É Natal, Deus conosco aqui está
F#  C#/F  A#m  G#  C#/F
O Grande Emanuel nos trouxe a Salvação!
F#  C#/F  G/B  Cm
Uma grande alegria para todos nós:
F#  C#/F  C#/G#  G#  C#  Eb
Nasceu o Salvador, o Messias e Senhor!

[Refrão final — modulação]
Eb  Ab  Cm  Bb/D  Eb/G
É Natal, Deus conosco aqui está
Ab  Eb/G  Cm  Bb  Eb/G
O Grande Emanuel nos trouxe a Salvação!
Ab  Eb/G  G/B  Cm
Uma grande alegria para todos nós:
Ab  Eb/G  Eb/G  Bb  Cm
Nasceu o Salvador, o Messias e Senhor!
Ab  Eb/G  G/B  Cm  Cm/Bb  Aº7
Uma grande alegria para todos nós:
Ab  Eb/G  Eb/G  Bb  B  Db  Eb
Nasceu o Salvador, o Messias e Senhor!', 'https://www.youtube.com/watch?v=nfH6XhsSRl4', 'Som e Liturgia', 'https://www.someliturgia.com.br/marcus-lima/nasceu-o-salvador/1439/cifra/imprimir', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('176c3982-7f68-5d3e-b8f0-d96ec9afb0b3', '8433a540-031b-5cbb-a337-26d4287b89a1', 'entrada', 0, 'a398f0d1-24b8-53d8-bfec-5e7669529230', 'F#', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cc73b1f9-f907-5b7f-97ff-7ba182b0fc6c', 'Ó Vinde, Adoremos', 'John Francis Wade (Adeste Fideles); versão em português tradicional', 'G', 'Tom: G
Intro: G

[Primeira Parte]
    G/B    D          G         D
Ó! Vinde fiéis, triunfantes e alegres
      Em        D
Sim, vinde a Belém,
Já movidos de amor!
      D
Nasceu vosso Rei, o Messias prometido

[Refrão]
    G       C  G
Ó! Vinde, adoremos!
    G       C  D
Ó! Vinde, adoremos!
    Am  G     D/F#  Em  D  C  G/B
Ó! Vinde, adoremos
Am  G  D     G
Ao nosso Senhor!

[Segunda Parte]
   G        D        G        D
Olhai, admirados, a sua humildade
   Em       D
Os anjos o louvam com grande fervor!
      D
Pois veio conosco habitar, encarnado

[Refrão]
    G       C  G
Ó! Vinde, adoremos!
    G       C  D
Ó! Vinde, adoremos!
    Am  G     D/F#  Em  D  C  G/B
Ó! Vinde, adoremos
Am  G  D     G
Ao nosso Senhor!

[Terceira Parte]
     G          D       G         D
Por nós, das alturas celestes baixando
    Em       D
Em forma de servo se fez, por amor!
    D
E em glórias a vida nos dá, sempiterna

[Refrão]
    G       C  G
Ó! Vinde, adoremos!
    G       C  D
Ó! Vinde, adoremos!
    Am  G     D/F#  Em  D  C  G/B
Ó! Vinde, adoremos
Am  G  D     G
Ao nosso Senhor!

( C  Em  C )

[Quarta Parte]
     G
Nos céus adorai-o, vós anjos, em coro
E todos na terra lhe rendam louvor!
       D
A Deus honra e glória
Contentes rendamos

[Refrão]
    G       C  G
Ó! Vinde, adoremos!
    G       C  D
Ó! Vinde, adoremos!
    Am  G     D/F#  Em  D  C  G/B
Ó! Vinde, adoremos
Am  G  D     G
Ao nosso Senhor!

[Final]
G  C  Em  C
G  C  Em  C
G  C  Em  C', 'https://www.youtube.com/watch?v=zPApR0lvIXE', 'Cifra Club', 'https://www.cifraclub.com.br/projeto-sola/o-vinde-adoremos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0442ed96-e019-5191-b28e-6301e7e1cf90', '8433a540-031b-5cbb-a337-26d4287b89a1', 'entrada', 1, 'cc73b1f9-f907-5b7f-97ff-7ba182b0fc6c', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('732c3263-754f-584a-9d8a-31959e84e366', 'Nasceu-nos hoje um menino', 'Reginaldo Veloso (letra) / Silvio Milanez (música)', 'Bm', 'Tom: Bm
Intro: Bm  Bm/A  G  F#m7  Em7  F#7  Bm

[Refrão]
Bm                 Em        A              D
Nasceu-nos hoje um menino / E um filho nos foi dado
           Bm        Em           F#          Bm
Grande é este pequenino / Rei da paz será chamado
    Em       Bm      F#        Bm
Aleluia, aleluia / Aleluia, aleluia (bis)

[Estrofe 1]
               F#        Bm   Em        F#          Bm
1. Cantai, cantai ao Senhor / Um canto novo, um louvor!
         F#         Bm   Em        F#          Bm
Por maravilha tão grande / Um canto novo, um louvor!
 Em                Bm    G        C#          F#
Por tal vitória e poder / Um canto novo, um louvor!
Em                Bm    G        F#          Bm
Por um amor tão fiel / Um canto novo, um louvor!

[Refrão]

[Estrofe 2]
             F#      Bm   Em        F#          Bm
2. A salvação resplendeu / Um canto novo, um louvor!
         F#   Bm   Em        F#          Bm
Justiça, apareceu / Um canto novo, um louvor!
Em                   Bm   G        C#          F#
Toda a terra contemplou / Um canto novo, um louvor!
Em              Bm   G        F#          Bm
Com alegria aplaudi / Um canto novo, um louvor!

[Refrão]

[Estrofe 3]
             F#       Bm   Em          F#         Bm
3. Clarins, violões tocai / Um canto novo, um louvor!
           F#      Bm   Em        F#          Bm
Ao Rei Senhor aclamai / Um canto novo, um louvor!
Em                 Bm    G        C#          F#
Cante o mar, o universo / Um canto novo, um louvor!
Em                Bm   G          F#          Bm
Na presença do Senhor / Um canto novo, um louvor!

[Refrão]

[Estrofe 4]
             F#      Bm   Em          F#         Bm
4. Ao justo juiz que vem / Um canto novo, um louvor!
          F#      Bm   Em        F#          Bm
Por todo sempre amém / Um canto novo, um louvor!
Em                      Bm   G        C#          F#
Glória ao Pai por seu Filho / Um canto novo, um louvor!
Em                  Bm   G          F#          Bm
A quem no Espírito vem / Um canto novo, um louvor!

[Refrão]', 'https://www.youtube.com/watch?v=ICZ4zkwoneg', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/nasceu-nos-hoje-um-menino/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('68c7fac2-e4e5-52c2-ba7e-0227664f2858', '8433a540-031b-5cbb-a337-26d4287b89a1', 'entrada', 2, '732c3263-754f-584a-9d8a-31959e84e366', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('34e27123-66b6-5dd3-b597-df7d706004aa', '8433a540-031b-5cbb-a337-26d4287b89a1', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f0c15a69-ece2-5b16-912e-bd2a49d9a388', '8433a540-031b-5cbb-a337-26d4287b89a1', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('84958598-df46-50d0-8da7-60c4dcba3ace', 'A Festa dos Dons', 'João de Araújo (letra) / André J. Zamur (música)', 'C', 'Tom: C

[Estrofe 1]
C         G               Am
No templo santo, a te ofertar
           F                 G
Um dom sublime, ó Deus de amor
    F       F#º   Em       A7
Teu filho infante a nos salvar
Dm        G        F    C
Da vida escrava, libertador!

[Refrão]
   Dm   G7              C
Natal! Festa de harmonia
   Dm  G7              C
O amor veio nos libertar
     Gm        C7       F
E Deus na feliz liturgia
                C    G7      C
Nos faz também dons neste altar!
     F          C    G7      C   G7  C
Nos faz também dons neste altar!

[Estrofe 2]
C        G            Am
Repica o sino lá em Belém
           F              G
E gente simples vem adorar
    F      F#º   Em         A7
É o Deus menino, salvar-nos vem
Dm         G          F     C
Do mal, da morte, vem nos livrar

[Refrão]
   Dm   G7              C
Natal! Festa de harmonia
   Dm  G7              C
O amor veio nos libertar
     Gm        C7       F
E Deus na feliz liturgia
                C    G7      C
Nos faz também dons neste altar!
     F          C    G7      C   G7  C
Nos faz também dons neste altar!

[Estrofe 3]
C      G                Am
Mãe oferente, mãe tão feliz
           F             G
Que tudo guarda no coração
    F         F#º   Em       A7
Assim, por todos o céu bendiz
Dm       G        F   C
E dá seu filho em oblação

[Refrão]
   Dm   G7              C
Natal! Festa de harmonia
   Dm  G7              C
O amor veio nos libertar
     Gm        C7       F
E Deus na feliz liturgia
                C    G7      C
Nos faz também dons neste altar!
     F          C    G7      C   G7  C
Nos faz também dons neste altar!', 'https://www.youtube.com/watch?v=fBZ-wFG0Wgg', 'Cifra Club', 'https://www.cifraclub.com.br/joao-de-araujo/a-festa-dos-dons-part-andre-zamur-e-coral-imaculada-conceicao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6c7a7f4f-7227-5a42-83a1-71a09d499cda', '8433a540-031b-5cbb-a337-26d4287b89a1', 'oferendas', 5, '84958598-df46-50d0-8da7-60c4dcba3ace', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9e1606b8-4cad-5392-885e-6aaceac5e17b', '8433a540-031b-5cbb-a337-26d4287b89a1', 'oferendas', 6, 'cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('20a16134-9b16-512c-83a1-077d6faee2c8', 'Ofertas Singelas', 'Pe. Silvino Turco', 'D', 'Tom: D

[Estrofe 1]
D D#º
Ofertas singelas, pão e vinho
Em
Sobre a mesa colocamos
A
Sinais do trabalho que fizemos
D
E aqui depositamos
G A
É teu também nosso coração

[Refrão]
G
Aceita, Senhor, a nossa oferta
A/G
Que será depois, na certa
F#m7(11) Bm7
O teu próprio ser
B7 Em7
Aceita, Senhor, a nossa oferta
A
Que será depois, na certa
A7 D
O teu próprio ser

[Estrofe 2]
D D#º
Recebe, Senhor, da natureza
Em
Todo fruto que colhemos
A
Recebe o louvor de nossas obras
D
E o progresso que fizemos
G A
É teu também nosso coração

[Refrão]

[Estrofe 3]
D D#º
Sabemos que tudo tem valor
Em
Depois que a terra visitaste
A
Embora tivéssemos pecado
D
Foi bem mais o que pagaste
G A
É teu também nosso coração

[Refrão]', 'https://www.youtube.com/watch?v=1qqsZr-PTsk', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/05/sugestao-de-musica-liturgica-ofertorio.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('68234154-d5bd-5859-964a-6deab40bbb3f', '8433a540-031b-5cbb-a337-26d4287b89a1', 'oferendas', 7, '20a16134-9b16-512c-83a1-077d6faee2c8', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('413a96be-a9f1-524d-a47d-1331c7bb5e58', '8433a540-031b-5cbb-a337-26d4287b89a1', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7e58163f-a33f-52c7-a1b5-b3eafed63944', '8433a540-031b-5cbb-a337-26d4287b89a1', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('291b47e4-e5a7-50ad-8119-3057e55543e2', 'Noite Feliz', 'Franz Xaver Gruber (música) / Joseph Mohr (letra); versão brasileira tradicional', 'G', 'Tom: G
Intro: D7  Em  Em/C#  G  D7  G

G
Noite feliz, noite feliz
D7             G
Ó Senhor, Deus de amor
C              G
Pobrezinho nasceu em Belém
C              G
Eis na lapa Jesus, nosso bem
D7        Em       Em/C#
Dorme em paz, ó Jesus
G         D7       G
Dorme em paz, ó Jesus

G
Noite feliz, noite feliz
D7             G
Ó Jesus, Deus da luz
C              G
Quão afável é teu coração
C              G
Que quiseste nascer nosso irmão
D7        Em       Em/C#
E a nós todos salvar
G         D7       G
E a nós todos salvar

G
Noite feliz, noite feliz
D7             G
Eis que no ar vem cantar
C              G
Aos pastores, seus anjos no céu
C              G
Anunciando a chegada de Deus
D7        Em       Em/C#
De Jesus Salvador
G         D7       G
De Jesus Salvador', 'https://www.youtube.com/watch?v=k-CbWRKvxEg', 'Cifra Club', 'https://www.cifraclub.com.br/borges-da-viola/noite-feliz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('303f1689-88b1-5dd9-955c-6a23d2efe873', '8433a540-031b-5cbb-a337-26d4287b89a1', 'comunhao', 10, '291b47e4-e5a7-50ad-8119-3057e55543e2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'Eu Não Sou Digno', 'Pe. Zezinho, SCJ', 'G', 'Tom: G
Intro: Am7 D7 C#º G
       E7 Am7 C G D7 G

G Am7 D7
EU NÃO SOU DIGNO, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNO
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA,
Dm7 G7 C C#º
PORQUE ÉS TÃO SANTO E EU PECADOR.
G Am D7 G
EU NEM ME ATREVO A TE PEDIR ESTE FAVOR

G Am7 D7
EU NÃO SOU DIGNA, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNA
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA.
Dm7 G7 C C#º
MEU CORAÇÃO É TÃO PECADOR
G Am D7 G
QUE NEM ME ATREVO A TE PEDIR ESTE FAVOR

D7 G
MAS SE DISSERES UMA PALAVRA,
D Am7 D7 G
A MINHA CASA SE TRANSFOR..MA....RÁ
D7 G
UMA PALAVRA É SUFICIENTE,
Am D7 G
SUAVEMENTE ELA NOS SALVARÁ.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Conexão+', 'https://conexao-catolica.vercel.app/musicas/eu-nao-sou-digno', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('52510f44-2fb9-57a3-b067-a34a6df858fa', '8433a540-031b-5cbb-a337-26d4287b89a1', 'comunhao', 11, '6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7667c828-dcd8-54c4-942e-3ea4aa2d566e', 'Vem Senhor Jesus / Canto Comunhão (pot-pourri)', 'Pe. Rafael, Wenderson Marques e Andreza Marques (letra); Banda Capella (intérprete)', 'D', 'Tom: D
Intro: D  A  Bm  A  G

D        F#m     Bm                 D
A espera aqui estou  Cheio de esperança
G        D         E                    A
O amor vence o mal  Se faz Eterna aliança
G        D         Em    A           D
O amor vence o mal  Se faz Eterna aliança

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[Estrofe 1]
 D        F#m     Bm                 A
Ficai atentos  Vigiai pois não sabeis
G        D                E                          A
A hora que o dono da casa vem Atento quer te encontrar
G       D           Em        A                   D
A hora que o dono da casa vem  Atento quer te encontrar

[Estrofe 2]
D     F#m              Bm              A
João Batista é a voz que Clama no deserto
G         D             E                        A
Preparai o caminho do senhor  Endireitai suas veredas
G       D                     Em    A               D
Preparai o caminho do senhor  Endireitai suas veredas

[Estrofe 3]
D       F#m          Bm                D
Joao enviado por Deus  Ele não era a luz
G       D         E                     A
Mas veio para dar, sim testemunho da luz
G       D            Em  A             D
Mas veio para dar, sim testemunho da luz

[Estrofe 4]
D         F#m           Bm                  A
O anjo anuncia a Maria  De ti virá o Salvador
G        D       E                        A
Será chamado de Jesus Deus conosco Emanuel
G        D         Em      A           D    Am
Será chamado de Jesus Deus conosco Emanuel', 'https://www.youtube.com/watch?v=_yNSxQYbARE', 'Cifras.com.br', 'https://www.cifras.com.br/teclado/banda-capella/vem-senhor-jesus-canto-comunhao-pot-pourri', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('489308e2-80aa-5ff5-8392-2f29eb43be19', '8433a540-031b-5cbb-a337-26d4287b89a1', 'comunhao', 12, '7667c828-dcd8-54c4-942e-3ea4aa2d566e', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('794e154a-5101-5c96-bd7c-e83c6d959db4', 'Tudo Posso', 'Celina Borges', 'G', 'Tom: G
Intro: Em  D  C  Am  G  D4  D
       C  G/B  Am  D  C  G/B  Am  Am/G  D

G           D/F#     C                Em  D
Posso, tudo posso Naquele que me fortalece
C                 G/B                Am   D
Nada e ninguém no mundo vai me fazer desistir

G             D/F#     C                     Em   D
Quero, tudo quero sem medo entregar meus projetos
C                  G/B
Deixar-me guiar nos caminhos
Am      D
Que Deus desejou pra mim e ali está

G          D/F#                  C/E        D
Vou perseguir tudo aquilo que Deus já escolheu pra mim
G     D/F#                C
Vou persistir e mesmo nas marcas daquela dor
G/B                  Am  D
Do que ficou, vou me lembrar
G     D/F#                  C/E        D
E realizar o sonho mais lindo que Deus sonhou
Eb°       Em             Bm                  C
Em meu lugar estar na espera de um novo que vai chegar
G/B           Am           D  Em7  D/F#  D
Vou persistir, continuar a esperar e crer
C           G/B         Am        D/F#  D       C
Mesmo quando a visão se turva e o coração só chora
G/B          Am        D
Mas na alma, há certeza da vitória

G           D/F#     C                Em  D
Posso, tudo posso Naquele que me fortalece
C                 G/B                Am   D
Nada e ninguém no mundo vai me fazer desistir
G          D/F#                  C/E        D
Vou perseguir tudo aquilo que Deus já escolheu pra mim
G     D/F#                C
Vou persistir e mesmo nas marcas daquela dor
G/B                  Am  D
Do que ficou, vou me lembrar
G     D/F#                  C/E        D
E realizar o sonho mais lindo que Deus sonhou
Eb°       Em             Bm                  C
Em meu lugar estar na espera de um novo que vai chegar
G/B           Am           D  Em7  D/F#  D
Vou persistir, continuar a esperar e crer
C           G/B         Am        D/F#  D       C
E mesmo quando a visão se turva e o coração só chora
G/B          Am        D
Mas na alma, há certeza da vitória

(Eb  F  G)
(Eb  F  D4  D)

C           G/B         Am        D/F#  D       C
Mesmo quando a visão se turva e o coração só chora
G/B          Am        D
Mas na alma, há certeza da vitória

C             G/B            Am
Eu vou sofrendo, mas seguindo enquanto tantos
D/F#   D      C
Não entendem vou cantando
G/B          Am            D
Minha história profetizando, que eu posso
C    G/B  Am
Eu tudo posso
D     C  G/B  Am  D/F#  G
Em Jesus', 'https://www.youtube.com/watch?v=nTTeSKlR_ew', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/10/tudo-posso-celina-borges.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e8f1f7dc-f318-5d0b-8317-2e2ee4eb2066', '8433a540-031b-5cbb-a337-26d4287b89a1', 'pos-comunhao', 13, '794e154a-5101-5c96-bd7c-e83c6d959db4', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('22903931-8956-5475-bc22-00aee0f4ebae', 'Sacrário Teu', 'Ministério Eterna Aliança (letra: Rita Cristine Volcan)', 'E', 'Tom: E
Intro: A  E/G#  F#m7  B4  B

E9             G#             C#m7  Bm7  E/G#
Vem Jesus morar em meu coração
A9                    B9/A          G#m7     B
Desce do alto do Trono do céu em forma de Pão
E9              G#            C#m7
Oh hóstia consagrada, fonte de ternura
A9                   A#°           B     B9   B
Tu dás força a minha alma, És meu escudo e fortaleza

E9                A9             B9       C#m7      B9
Óh Deus Eterno, encerrado em meu peito dou-te glória
A9                  B9          C#m7     B9
Hóstia Santa em Ti encontro a vitória
A9                E/G#    F#m7         B
Faça em mim tua morada, sacrário teu Senhor

( E9  G#  C#m7  A9  B/A  G#m7 )
( F#m7  G#m7  A9  F#/A#  B )
( C )

[Modulação para F]
F9            A7   Bb9          C9          Dm7     C9
Óh Deus Eterno, encerrado em meu peito dou-te glória
Bb9                 C9          Dm7     C9
Hóstia Santa em Ti encontro a vitória
Bb9                F/A   Gm7          (Csus)
Faça em mim tua morada, sacrário teu Senhor
Bb9                F/A   Gm7          (Csus)
Faça em mim tua morada, sacrário teu Senhor', 'https://www.youtube.com/watch?v=NwrjxMKVZxE', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/01/sacrario-teu-eterna-alianca.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6f0a8f6f-ccde-50bf-9882-c8cd31c98e14', '8433a540-031b-5cbb-a337-26d4287b89a1', 'pos-comunhao', 14, '22903931-8956-5475-bc22-00aee0f4ebae', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4af2d712-3ff0-57c7-8537-ead986df326d', 'Amar-Te Mais', 'Nicodemos Costa (intérprete: Davidson Silva)', 'G', 'Tom: G
Intro: G  D9/F#  Em7  C9

G          D9/F#  C9
Amar-te mais, que a mim mesmo
G          D9/F#  C9
Amar-te mais, que tudo que há aqui
G          D9/F#  C9
Amar-te mais, que aos mais queridos
Am         D9             C9
Amar-te, e dar a vida só por Ti

G          D9/F#  C9
Amar-te mais, que a mim mesmo
G          D9/F#  C9
Amar-te mais, que tudo que há aqui
G          D9/F#  C9
Amar-te mais, que aos mais queridos
Am         D9             C9  G
Amar-te, e dar a vida só por Ti

G           D9/F#  C9          G/B
Com minhas forças, com minha alma
C9          G  D9/F#    Em
De todo coração, viverei eu, só pra Te amar
C9          G
Amar-te... Amar-Te
C9             D9           G
Amar-te, e dar a vida só por Ti

(G  D9/F#  Em7  C9)
(G  D9/F#  Em7  C9)

G          D9/F#  C9
Amar-te mais, que a mim mesmo
G          D9/F#  C9
Amar-te mais, que tudo que há aqui
G          D9/F#  C9
Amar-te mais, que aos mais queridos
Am         D9              C9  G
Amar-te, e dar a vida só por Ti

G           D9/F#  C9          G/B
Com minhas forças, com minha alma
C9          G  D9/F#    Em
De todo coração, viverei eu, só pra Te amar
C9          D9           G
Amar-te, e dar a vida só por Ti

G           D9/F#  C9          G/B
Com minhas forças, com minha alma
C9          G  D9/F#    Em
De todo coração, viverei eu, só pra Te amar
C9          G/B
Amar-te... Amar-Te
C9             D9           G
Amar-te, e dar a vida só por Ti

[Final]
G  D9/F#  Em7  C9', 'https://www.youtube.com/watch?v=GoI8gCk7cv4', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/07/amar-te-mais-nicodemos-costa.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1aedfd95-31b4-5b15-b7ac-87a1a25a4824', '8433a540-031b-5cbb-a337-26d4287b89a1', 'pos-comunhao', 15, '4af2d712-3ff0-57c7-8537-ead986df326d', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a6caf120-eb5d-5bff-a206-9e92f940f5ca', 'Bate o Sino', 'James Lord Pierpont (música); versão brasileira de Evaldo Rui', 'D', 'Tom: D

[Refrão]
 D
Bate o sino pequenino
Sino de Belém
 G           D
Já nasceu o Deus menino
 E7          A
Para o nosso bem
 D
Paz na Terra pede o sino
Alegre a cantar
G        D
Abençoe Deus menino
A             D
Este o nosso lar

[Primeira Parte]
Hoje a noite é bela
            G
Juntos eu e ela
         A
Vamos à capela
            D
Felizes a rezar
D
Ao soar o sino
           G
Sino pequenino
              A
Vai o Deus menino
          D
Nos abençoar', 'https://www.youtube.com/watch?v=jiS7Zq9qtXI', 'Cifra Club', 'https://www.cifraclub.com.br/natal/bate-sino/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('113f75f4-cc3e-5112-9d34-ea1fe81f9c1d', '8433a540-031b-5cbb-a337-26d4287b89a1', 'final', 16, 'a6caf120-eb5d-5bff-a206-9e92f940f5ca', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('48328afc-86c6-5f9b-a3f3-0421574b5e6d', 'É Natal', 'Renato Borges Neto (Comunidade Católica Shalom)', 'E', 'Tom: E
Intro: E  A  E  A  E  A  F#m  D  Bsus
       E  A  E  A  E  A  Bsus  E  A

[Primeira Parte]
     E        A                                E
É Natal!      Um menino nos foi dado
A                    E            A                        D       Bsus
   E a nós foi revelado o plano de amor    do Pai.
     E      A                      E
É Natal!      E Jesus se faz criança,
A                             E            A             Bsus       E            A
   E em nós nasce a esperança de reaprender        a amar. (bis)

[Segunda Parte]
      E        A                   C#m
É Jesus,        o Príncipe da Paz,
 A                         E        A                           D     Bsus
Sinal para os perdidos,      astro que brilha mais.
            E    A                   C#m
É Jesus,         mão forte do Senhor,
A                E          A        B          E      A
Consolo e ternura do Pai, olhar de amor. (bis)

[Última parte]
E       A
Ha, ha, iê-iê, iê-iê
E       A
Ha, ha, iê-iê, iê-iê
E       A
Ha, ha, iê-iê, iê-iê
    D    B  E
Ha, ha, Ha', 'https://www.youtube.com/watch?v=pOxmjCJsfGw', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/e-natal/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('78b63f39-bbfb-59aa-8f35-e44d14a83fe8', '8433a540-031b-5cbb-a337-26d4287b89a1', 'final', 17, '48328afc-86c6-5f9b-a3f3-0421574b5e6d', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('408412a1-4bc3-5bd5-9254-b61a1e189fd7', 'Cristãos, Vinde Todos (Adeste Fideles)', 'Melodia tradicional Adeste Fideles (séc. XVIII); adaptação da letra em português: Frei Emílio Scheid, OFM; versão cifrada: Eliana Ribeiro / Maikel Marques', 'G', 'Tom: G
Intro: G  C  D

[Primeira Parte]
G               D     G              D
Cristãos, vinde todos com alegres cantos
Em        A   D     A      D
Ó, vinde, ó, vinde até Belém
G    C    G
Vede nascido
D        Em   D
Vosso Rei eterno

[Refrão]
G
Ó, vinde, adoremos
                 D
Ó, vinde, adoremos
     C  G/B Am  D Em   G   D  G
Ó, vinde, adoremos o Salvador

[Segunda Parte]
G          D      G             D
Humildes pastores deixam seu rebanho
Em   A    D          A       D
E alegres acorrem ao Rei do céu
G     C     G
Nós, igualmente
D     Em       D
Cheios de alegria

[Refrão]
G
Ó, vinde, adoremos
                 D
Ó, vinde, adoremos
     C    Am     D   Em   G   D
Ó, vinde, adoremos o Salvador

[Interlúdio]
Am  Em  D
Am  Em  D
Am  G  C

[Terceira Parte]
G         D   G                   D
O Deus invisível de eterna grandeza
Em     A     D         A          D
Sob o véu de humildade, podemos ver
G    C    G
Deus pequenino
D     Em   D
Deus envolto em faixas

[Refrão]
G
Ó, vinde, adoremos
                 D
Ó, vinde, adoremos
     C  Am  D  Em  G  D  G
Ó, vinde, adoremos o Salvador

[Final]
C  D  G
O Salvador
O Salvador
Vinde e adoremos, ohh ohhhh ohhhh
Ele chegou
O Salvador

[Quarta estrofe — letra verificada, acordes não verificados]
Nasceu em pobreza, repousando em palhas.
O nosso afeto lhe vamos dar.
Tanto amou-nos! Quem não há de amá-lo?', 'https://www.youtube.com/watch?v=jc4_w2yIUqc', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro-maikel-marques/cristaos-vinde-todos-adeste-fideles/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('82b180dd-db9b-5d08-a2f0-c0d7d29e45fb', '8433a540-031b-5cbb-a337-26d4287b89a1', 'final', 18, '408412a1-4bc3-5bd5-9254-b61a1e189fd7', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '8433a540-031b-5cbb-a337-26d4287b89a1'; -- deve dar 19

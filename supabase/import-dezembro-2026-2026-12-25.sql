-- Repertório 2026-12-25 — Natal do Senhor (branco) — 28 músicas
-- Gerado de repertorio-dezembro/2026-12-25.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', '2026-12-25', '19:00', 'Natal do Senhor', 'branco', '1ª leitura: Is 52,7-10; Salmo 97 (98) — refrão: ''Os confins do universo contemplaram a salvação do nosso Deus''; 2ª leitura: Hb 1,1-6; Evangelho: Jo 1,1-18. Antífona de entrada: ''Nasceu para nós um menino, foi nos dado um filho...'' (Is 9,5); Antífona de comunhão: ''Os confins do universo contemplaram a salvação do nosso Deus'' (Sl 97,3).') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('cc73b1f9-f907-5b7f-97ff-7ba182b0fc6c', 'Ó Vinde, Adoremos', 'John Francis Wade (Adeste Fideles); versão em português tradicional', 'G', 'Tom: G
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
G  C  Em  C', 'https://www.youtube.com/watch?v=zPApR0lvIXE', 'Cifra Club', 'https://www.cifraclub.com.br/projeto-sola/o-vinde-adoremos/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c33e293b-3e50-576a-a7ad-c7cdc3acae26', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'entrada', 0, 'cc73b1f9-f907-5b7f-97ff-7ba182b0fc6c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('732c3263-754f-584a-9d8a-31959e84e366', 'Nasceu-nos hoje um menino', 'Reginaldo Veloso (letra) / Silvio Milanez (música)', 'Bm', 'Tom: Bm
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

[Refrão]', 'https://www.youtube.com/watch?v=ICZ4zkwoneg', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/nasceu-nos-hoje-um-menino/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7cf41a33-5830-5655-aa32-0cdf2ac8177f', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'entrada', 1, '732c3263-754f-584a-9d8a-31959e84e366', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('ff622940-666e-5e76-b676-3f36e48e1ee0', 'Hoje a Luz visita o mundo', 'Fr. Telles Ramon, O. de M. (letra) / Daniel De Angeles (música)', 'D', 'Tom: D
Intro: Bm  F#m  G  D  G  Em  A  /  Bm  F#m  G  D  G  A  D

[Estrofe 1]
D  A  D  G  A  G/A  A  D  G  A
Hoje a Luz visita o mundo. É a luz que traz alegria.
F#7  Bm  A/C#  D  G  D  Em7  A  D
Tudo por ela reviverá, ó noite, que hoje é dia!

[Refrão]
Bm  F#m  G  D
Eis o Filho de Deus.
G  A  D  Em7  A
Eis o Verbo encarnado.
Bm  F#m  G  A
O Filho muito amado.
G  D  Bm  G7+  A  D
Senhor da Luz: Cristo Jesus!

[Estrofe 2]
D  A  D  G  A  G/A  A  D  G  A
Hoje, as trevas fogem pra longe ao contemplar a Luz radiante.
F#7  Bm  A/C#  D  G  D  Em7  A  D
Numa só voz a criação entoa um canto exultante.

[Refrão]

[Estrofe 3]
D  A  D  G  A  G/A  A  D  G  A
Hoje, o Verbo, a Luz verdadeira, o mundo inteiro ele recria.
F#7  Bm  A/C#  D  G  D  Em7  A  D
Vinde, cantemos ao grande Sol que vindo a nós se inclina.

[Refrão]

[Estrofe 4]
D  A  D  G  A  G/A  A  D  G  A
Hoje se cumpre a grande promessa: "Enfim, chegou a Luz-Redenção!"
F#7  Bm  A/C#  D  G  D  Em7  A  D
Entre acordes, cantos e festa fazemos a louvação!

[Refrão]

[Estrofe 5]
D  A  D  G  A  G/A  A  D  G  A
Hoje nasceu Jesus de Maria, o Clarão que envolve o Universo.
F#7  Bm  A/C#  D  G  D  Em7  A  D
Vinde, prostremo-nos a adorar o Senhor que se faz servo.

[Refrão]

[Estrofe 6]
D  A  D  G  A  G/A  A  D  G  A
Hoje os céus se unem à terra cantando à Luz que brilha e fulgura.
F#7  Bm  A/C#  D  G  D  Em7  A  D
E nós cantamos ao que nos vem: Glória a Deus nas alturas.

[Refrão]

[Interlúdio]
Bm  F#m  G  A7  D', 'https://www.youtube.com/watch?v=6sM8ga5ahzI', 'Arquidiocese de Goiânia — folheto Comunhão e Participação, Natal, Missa do Dia, 25/12/2022', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/25-dez-2022-natal-missa-do-dia-04537461.pdf') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a1a30209-044b-54c3-a646-8c72cd05a868', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'entrada', 2, 'ff622940-666e-5e76-b676-3f36e48e1ee0', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('4869637c-b012-5626-a5a3-8ccc3446504c', 'Nas Terras do Oriente', 'Maria de Fátima de Oliveira e Pe. José Weber, SVD', 'E', 'Tom: E
Intro: A  E  B7  E  E7
       A  E  B7  E

[Primeira parte]
      E             A
Nas terras do oriente
    F#m      B7       E
Surgiu dos céus uma luz
     A                 E
Que vem brilhar sobre o mundo
   B7                E  E7
E para Deus nos conduz
     A                 E
Que vem brilhar sobre o mundo
   B7                E
E para Deus nos conduz

[Refrão]
    A              E
Nasceu Jesus salvador
    B7         E  E7
Aleluia, aleluia!
  A                 E
É ele o Cristo Senhor
    B7         E
Aleluia, aleluia!
(A  B7  E)

[Segunda parte]
    E                  A
Nasceu-nos hoje um menino
    F#m     B7         E
Um filho que nos foi dado
    A                E
É grande e tão pequenino
      B7             E  E7
Deus forte é ele chamado
    A                E
É grande e tão pequenino
      B7             E
Deus forte é ele chamado

[Refrão]

[Terceira parte]
    E                  A
Cantai com muita alegria
      F#m     B7          E
Que grande amor Deus nos tem!
    A                 E
Pequeno, pobre, escondido
    B7                E  E7
Nasceu por nós em Belém
    A                 E
Pequeno, pobre, escondido
    B7                E
Nasceu por nós em Belém

[Refrão]

[Final]
A  B7  E', 'https://www.youtube.com/watch?v=pRHRBWwi4yk', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2012/01/nas-terras-do-oriente.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2fa2fb4f-f26d-5624-8396-0219dc25e891', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'entrada', 3, '4869637c-b012-5626-a5a3-8ccc3446504c', 'E', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('a398f0d1-24b8-53d8-bfec-5e7669529230', 'Nasceu o Salvador', 'Marcus Lima', 'F#', 'Tom: F#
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
Nasceu o Salvador, o Messias e Senhor!', 'https://www.youtube.com/watch?v=nfH6XhsSRl4', 'Som e Liturgia', 'https://www.someliturgia.com.br/marcus-lima/nasceu-o-salvador/1439/cifra/imprimir') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('34bb8c7a-6343-5e97-808c-c50f6206a36d', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'entrada', 4, 'a398f0d1-24b8-53d8-bfec-5e7669529230', 'F#', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'Glória a Deus nas Alturas', 'Pe. Lindomar Lopes Silva', 'G', 'Tom: G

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
Amém.', 'https://www.youtube.com/watch?v=ToKDUSKmwY8', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2026/09/gloria-pe-lindomar-lopes-silva.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('08b010ce-7376-57ba-bc50-26b1fca3f326', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'gloria', 5, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('84958598-df46-50d0-8da7-60c4dcba3ace', 'A Festa dos Dons', 'João de Araújo (letra) / André J. Zamur (música)', 'C', 'Tom: C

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
Nos faz também dons neste altar!', 'https://www.youtube.com/watch?v=fBZ-wFG0Wgg', 'Cifra Club', 'https://www.cifraclub.com.br/joao-de-araujo/a-festa-dos-dons-part-andre-zamur-e-coral-imaculada-conceicao/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('90a31e39-ce64-5fdd-9399-e127cdf30ccf', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'oferendas', 6, '84958598-df46-50d0-8da7-60c4dcba3ace', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'Senhor, Aceita Nosso Vinho e Nosso Pão', 'José Acácio Santana', 'C', 'Tom: C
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
B  C', 'https://www.youtube.com/watch?v=IvqaG4xs3T4', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/12/senhor-aceita-nosso-vinho-e-nosso-pao.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4b0cfd28-dc69-5a0b-ac2f-7970e946fbc6', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'oferendas', 7, 'cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('20a16134-9b16-512c-83a1-077d6faee2c8', 'Ofertas Singelas', 'Pe. Silvino Turco', 'D', 'Tom: D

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

[Refrão]', 'https://www.youtube.com/watch?v=1qqsZr-PTsk', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/05/sugestao-de-musica-liturgica-ofertorio.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba12d38c-b1d0-5e77-85ab-eba03af723eb', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'oferendas', 8, '20a16134-9b16-512c-83a1-077d6faee2c8', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'Muitos Grãos de Trigo', 'José Acácio Santana', 'C', 'Tom: C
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

[Refrão]', 'https://www.youtube.com/watch?v=RD6UG3Mlg64', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/muitos-graos-de-trigo/principal.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eef27b55-cac0-5296-b1e8-0b6231d7357a', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'oferendas', 9, '3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'C', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('259ced2d-622f-5550-9738-1a394234dc49', 'Pão e Vinho', 'Carlos Tocco e Thiago Tomé', 'A', 'Tom: A
Intro: D9  C#m7  Bm7

[Primeira Parte]
A9             E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
     C#m7        D9            C#m7
Como sinal que Tu recolhes nossa oferta
          Bm7      Bm7/A   E
Tudo o que somos deixamos aqui
A9             E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
     C#m7        D9            C#m7
Como sinal que Tu recolhes nossa oferta
          Bm7                  E
Tudo o que somos deixamos aqui

[Refrão]
A/C#       D9          A/C#
É um milagre que se dá
          D9       F°       F#m7
O pão e o vinho em corpo e sangue
        Bm         E
Vão se transformar
A/C#        D9           A/C#
Não há limites para o amor
          D9                 F#m7
Vem transformar também minha vida
      Bm7    E                  A4  A9
Oh Senhor, é Teu esse milagre de amor

[Segunda Parte — em D]
D9             A             Bm7
Pão e vinho Te apresentamos nesse altar
     F#m7        G9            F#m7
Como sinal que Tu recolhes nossa oferta
          Em7                  A
Tudo o que somos deixamos aqui
D9             A             Bm7
Pão e vinho Te apresentamos nesse altar
     F#m7        G9            F#m7
Como sinal que Tu recolhes nossa oferta
          Em7                  A
Tudo o que somos deixamos aqui

[Refrão — em D]
D/F#       G9          F#m7
É um milagre que se dá
          G9                 Bm7
O pão e o vinho em corpo e sangue
        Em7       A
Vão se transformar
D/F#        G9           F#m7
Não há limites para o amor
          G9                 Bm7
Vem transformar também minha vida
      Em7    A                  D9  Bm7  Em7
Oh Senhor, é Teu esse milagre de amor

[Final]
A                         D9  Bm7  Em7
É Teu esse milagre de amor
A                         D9
É Teu esse milagre de amor', 'https://www.youtube.com/watch?v=m_piMLNVbVE', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-amor-e-adoracao/pao-e-vinho/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2e034a79-9192-54d0-8900-b6381f8e33de', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'oferendas', 10, '259ced2d-622f-5550-9738-1a394234dc49', 'A', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('ad344872-5a07-5991-a4a1-c927d24ace30', 'Santo, Santo, Santo, Senhor Deus do Universo', 'Missal Romano (texto litúrgico)', 'C', 'Tom: C

C       Am      Dm      G7
Santo, Santo, Santo, Senhor Deus do universo,
C       Am      F       G
O céu e a terra proclamam a vossa glória.
C       F       C       F       G
Hosana nas alturas!
C       Am      Dm      G7
Bendito o que vem em nome do Senhor.
C       Am      F       G
Hosana nas alturas!', 'https://www.youtube.com/watch?v=ysj8Sub2q2A', 'Cantai ao Senhor', 'https://www.cantaiaosenhor.com.br/cifra/santo-santo-santo-senhor-deus-do-universo') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('99251c3c-7b36-5d2a-a757-9ea4708e27e2', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'santo', 11, 'ad344872-5a07-5991-a4a1-c927d24ace30', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('076db5d9-5bc1-5bd8-bdb1-e05b9b9182ca', 'Cordeiro de Deus', 'Marcelo Oliveira', 'G', 'Tom: G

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
Dai-nos a paz, a vossa paz', 'https://www.youtube.com/watch?v=_TGGrAo7DPI', 'Cifra Club', 'https://www.cifraclub.com/catolicas/cordeiro-de-deus/missa.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba9cfb09-84f5-5445-93c6-ff5b5a65fd7d', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'cordeiro', 12, '076db5d9-5bc1-5bd8-bdb1-e05b9b9182ca', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('291b47e4-e5a7-50ad-8119-3057e55543e2', 'Noite Feliz', 'Franz Xaver Gruber (música) / Joseph Mohr (letra); versão brasileira tradicional', 'G', 'Tom: G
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
De Jesus Salvador', 'https://www.youtube.com/watch?v=k-CbWRKvxEg', 'Cifra Club', 'https://www.cifraclub.com.br/borges-da-viola/noite-feliz/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b87ef468-16bc-58f4-a14e-7ed4d37f21ec', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'comunhao', 13, '291b47e4-e5a7-50ad-8119-3057e55543e2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('6cd9a794-c975-569a-aab1-d8c03a841822', 'Pão da Vida', 'Não confirmado', 'G', 'Tom: G

G        C9     G           C9
Na comunhão, Jesus Se dá no pão
     G          C9        D  (C  D)
O Cordeiro imolado é refeição
G           C9      G          C9
Nosso alimento de amor e salvação
   G              C9           D  (C  D)
Em torno deste altar somos irmãos

          G           C9             G  (C  D)
O pão da vida és Tu Jesus, o Pão do Céu
    G            C9           G
O Caminho, a Verdade, via de amor
         F     D          G  (C  D)
Dom de Deus, nosso Redentor

G       C9        G         C9
Toma e come, isto é o meu Corpo
        G            C9         D   (C  D)
Que do trigo se faz pão, é refeição
G          C9     G              C9
Na Eucaristia, o vinho se torna Sangue
      G      C9                D  (C  D)
Verdadeira bebida, nossa alegria

          G           C9             G  (C  D)
O pão da vida és Tu Jesus, o Pão do Céu
    G            C9           G
O Caminho, a Verdade, via de amor
         F      D         G  (C  D)
Dom de Deus, nosso Redentor', 'https://www.youtube.com/watch?v=268BLTGA-ZA', 'Cantar a Missa', 'https://www.cantaramissa.com.br/cantos-missa/ver/o-pao-da-vida/cifra/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ae6f0756-2e46-5dd8-9a83-95ec4f2ffd79', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'comunhao', 14, '6cd9a794-c975-569a-aab1-d8c03a841822', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'Eu Não Sou Digno', 'Pe. Zezinho, SCJ', 'G', 'Tom: G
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
SUAVEMENTE ELA NOS SALVARÁ.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Conexão+', 'https://conexao-catolica.vercel.app/musicas/eu-nao-sou-digno') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f0bc9d0e-4c68-533f-b4b1-d73a0dee873c', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'comunhao', 15, '6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('7667c828-dcd8-54c4-942e-3ea4aa2d566e', 'Vem Senhor Jesus / Canto Comunhão (pot-pourri)', 'Pe. Rafael, Wenderson Marques e Andreza Marques (letra); Banda Capella (intérprete)', 'D', 'Tom: D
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
Será chamado de Jesus Deus conosco Emanuel', 'https://www.youtube.com/watch?v=_yNSxQYbARE', 'Cifras.com.br', 'https://www.cifras.com.br/teclado/banda-capella/vem-senhor-jesus-canto-comunhao-pot-pourri') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bd6b216e-b904-535c-a0a9-ef1851711b31', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'comunhao', 16, '7667c828-dcd8-54c4-942e-3ea4aa2d566e', 'D', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('cc7da70e-5549-5583-90c8-402b4e02bf36', 'Nasceu o Salvador', 'Não confirmado', 'D', 'Tom: D
Intro: Bm - D/A - G - D/F# - Em9 - D/F# - Gm6

D       D7M   G           Bm               F#m7
O meu Senhor hoje nasceu, veio para nos salvar
G            D/F#
Fez este dia especial,
C9               G/A
Que alegria! É Natal!
D       D7M   G               Bm                A
Foi visitado pelos Três Reis, uma estrela os guiou
G        G#°      D      Bm
E aos pastores o anjo anunciou:
E/G#                G/A
"Hoje nasceu o Salvador!"

[Refrão]
     D D7M             A/B Bm
É Natal!     Noite tão linda!
      G       A        D
Recordamos o sim de Maria!
D/F# G            A/B  Bm
É Natal! Tudo se iluminou!
        C7M                 G/A
O Nosso Rei veio a nós por amor

Solo Sax: ( G7M - D/F# - Bm - Em79 - Gm6/A )

D       D7M   G           Bm              F#m7
O meu Senhor hoje nasceu, veio para nos salvar
G            D/F#
Fez este dia especial,
C7M              G/A
Que alegria! É Natal!
D            D/F#  G               Bm                A
Foi visitado      pelos Três Reis, uma estrela os guiou
G        G#°     D      Bm
E aos pastores o anjo anunciou:
E/G#                G/A
"Hoje nasceu o Salvador!"

[Refrão]
   D   D7M         A/B Bm
É Natal! Noite tão linda!
      G       A       D
Recordamos o sim de Maria!
D/F# G            A/B  Bm
É Natal! Tudo se iluminou!
        C7M                 G/A
O Nosso Rei veio a nós por amor

   D D7M           A/B Bm
É Natal! Noite tão linda!
      G       A        D
Recordamos o sim de Maria!
G#m7 5b Gm6       F#m7 Bm7
É Natal! Tudo se iluminou!
        C7M                G/A
O Nosso Rei veio a nós por amor

Final: ( G7M - D/F# - Em9 - G/A - A7 - D7M )', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/aline-venturi/nasceu-o-salvador/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c76c2af9-0f72-5862-89e1-ea56dca4bd30', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'comunhao', 17, 'cc7da70e-5549-5583-90c8-402b4e02bf36', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('5ec7d1af-bd14-5475-bdd5-4bb025cc4aec', 'Obrigado, Senhor', 'Eugênio Jorge', 'C', 'Tom: C
Intro: C  Dm7  C/E  F (bis)

    C       C/E
Obrigado, Senhor
           F       Dm
Porque és meu amigo
            G       G/B
Porque sempre comigo
         C   C/E  F
Tu estás a falar
           C       C/E
No perfume das flores
           F       Dm
Na harmonia das cores
           G       G/B
E no mar que murmura
         C   C/E  F
O teu nome a rezar

C        C7
Escondido tu estás
F           G
No verde das florestas
Em          Am
Nas aves em festa
Dm          G7
E no sol a brilhar
C           F
Na sombra que abriga
    G7
Na brisa amiga
Em          Am
Na fonte que corre
Dm          G7
Ligeira a cantar

C           F       C
Te agradeço ainda
C           F       C
Porque na alegria
Dm
Ou na dor de cada dia
G
Eu posso te encontrar
C           F
Quando a dor me consome
    G
Murmuro teu nome
Dm
E mesmo sofrendo
G
Eu posso cantar
C
Obrigado, meu Senhor
Obrigado, meu Senhor
Obrigado, meu Senhor', 'https://www.youtube.com/watch?v=u_Zes9EW4m4', 'Tom Católico', 'https://www.tomcatolico.com.br/cifra/obrigado-senhor-eugenio-jorge-57180ba6/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7c3e40ac-c3e5-5f8b-bba6-82fb2819d026', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'pos-comunhao', 18, '5ec7d1af-bd14-5475-bdd5-4bb025cc4aec', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('d7327488-7229-521f-aa38-b8c4a823a56d', 'Nasceu o Salvador', 'Marcus Lima', 'F#', 'Tom: F#
Intro: F#  G#  A#m  F#  C#/F  D#m  A#m  F#  G#

F#        G#       A#m     F#     C#/F
Em meio à escuridão, nos veio a grande luz
D#m       A#m      F#      G#     C#/F
A morte não será o fim!

F#       C#/F
Se perdemos a esperança,
G/B      A#m      A#m/G#
o horizonte se findou:
F#       C#/F     D#m      B      C#
Do alto, um novo amanhecer enfim nos visitou!

[Refrão]
C#       F#       A#m      G#/C    C#/F
É Natal, Deus conosco aqui está
F#       C#/F     A#m      G#      C#/F
O Grande Emanuel nos trouxe a Salvação!
F#       C#/F     F/A      A#m      A#m/G#
Uma grande alegria para todos nós:
F#       C#/F     C#/G#    G#      A#m
Nasceu o Salvador, o Messias e Senhor!

Solo: D#m  G#

F#        G#       A#m     F#     C#/F
A paz será caminho, o perdão será anúncio:
D#m       A#m      F#      G#     C#/F
Nosso Deus misericórdia é amor!

F#       C#/F
A tristeza enxugará,
G/B      A#m      A#m/G#
o amor vem renovar
F#       C#/F     D#m      B      C#
Onde as trevas existiam, o sol irá brilhar!

[Refrão]
C#       F#       A#m      G#/C    C#/F
É Natal, Deus conosco aqui está
F#       C#/F     A#m      G#      C#/F
O Grande Emanuel nos trouxe a Salvação!
F#       C#/F     G/B      Cm
Uma grande alegria para todos nós:
F#       C#/F     C#/G#    G#      C#      Eb
Nasceu o Salvador, o Messias e Senhor!

[Refrão final — modulação]
Eb       Ab       Cm       Bb/D     Eb/G
É Natal, Deus conosco aqui está
Ab       Eb/G     Cm       Bb       Eb/G
O Grande Emanuel nos trouxe a Salvação!
Ab       Eb/G     G/B      Cm
Uma grande alegria para todos nós:
Ab       Eb/G     Eb/G     Bb       Cm
Nasceu o Salvador, o Messias e Senhor!

Ab       Eb/G     G/B      Cm       Cm/Bb   Aº7
Uma grande alegria para todos nós:
Ab       Eb/G     Eb/G     Bb       B       Db      Eb
Nasceu o Salvador, o Messias e Senhor!', 'https://www.youtube.com/watch?v=nfH6XhsSRl4', 'Som e Liturgia', 'https://www.someliturgia.com.br/marcus-lima/nasceu-o-salvador/1439/cifra') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bb86eb45-ed6b-5992-ad07-7891bd216fdb', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'pos-comunhao', 19, 'd7327488-7229-521f-aa38-b8c4a823a56d', 'F#', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('794e154a-5101-5c96-bd7c-e83c6d959db4', 'Tudo Posso', 'Celina Borges', 'G', 'Tom: G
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
Em Jesus', 'https://www.youtube.com/watch?v=nTTeSKlR_ew', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/10/tudo-posso-celina-borges.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e67b229a-a3af-5cf9-825d-ccbed63310fd', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'pos-comunhao', 20, '794e154a-5101-5c96-bd7c-e83c6d959db4', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('22903931-8956-5475-bc22-00aee0f4ebae', 'Sacrário Teu', 'Ministério Eterna Aliança (letra: Rita Cristine Volcan)', 'E', 'Tom: E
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
Faça em mim tua morada, sacrário teu Senhor', 'https://www.youtube.com/watch?v=NwrjxMKVZxE', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/01/sacrario-teu-eterna-alianca.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aa65c80d-76b1-5e09-b845-b9aeca7098db', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'pos-comunhao', 21, '22903931-8956-5475-bc22-00aee0f4ebae', 'E', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('4af2d712-3ff0-57c7-8537-ead986df326d', 'Amar-Te Mais', 'Nicodemos Costa (intérprete: Davidson Silva)', 'G', 'Tom: G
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
G  D9/F#  Em7  C9', 'https://www.youtube.com/watch?v=GoI8gCk7cv4', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/07/amar-te-mais-nicodemos-costa.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0290c394-202a-54a1-9a34-00e63da0564e', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'pos-comunhao', 22, '4af2d712-3ff0-57c7-8537-ead986df326d', 'G', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('a6caf120-eb5d-5bff-a206-9e92f940f5ca', 'Bate o Sino', 'James Lord Pierpont (música); versão brasileira de Evaldo Rui', 'D', 'Tom: D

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
Nos abençoar', 'https://www.youtube.com/watch?v=jiS7Zq9qtXI', 'Cifra Club', 'https://www.cifraclub.com.br/natal/bate-sino/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ea342bf-f7a2-5938-9ba5-093e2a5f1874', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'final', 23, 'a6caf120-eb5d-5bff-a206-9e92f940f5ca', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('a0845d6c-2858-548f-8c3b-e908a5917771', 'Nasceu o Salvador', 'Ernani Luís', 'G', 'Tom: G

[Primeira Parte]
G  Em        G        A      D     G
Na noite distante em que nasceu Jesus
   Em     G        A            D
Um coro celeste encheu o céu de luz
                               G
A sua melodia de paz se revestia
                     D               G
Trazendo à noite fria, calor e alegria

[Refrão]
     C        D          G
É Natal, nasceu o Salvador
    Em           D                G
E Deus se fez amor no berço de Belém
          C    D            G
Que ele faça com minha canção
     Em       D                   G
Em cada coração nascer a paz também

[Segunda Parte]
   Em       G        A     D      G
Estou recordando o tempo que passou
   Em       G        A            D
Relembro o Natal que tanto me marcou
G               E
E nesta noite mansa tão cheia de esperança
D               G
Retoma a confiança e eu volto a ser criança

[Refrão]
     C        D          G
É Natal, nasceu o Salvador
    Em           D                G
E Deus se fez amor no berço de Belém
          C    D            G
Que ele faça com minha canção
     Em       D                   G
Em cada coração nascer a paz também', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/ernani-luis/nasceu-o-salvador/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('97931a59-f927-53a4-a75e-ca119e466892', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'final', 24, 'a0845d6c-2858-548f-8c3b-e908a5917771', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('48328afc-86c6-5f9b-a3f3-0421574b5e6d', 'É Natal', 'Renato Borges Neto (Comunidade Católica Shalom)', 'E', 'Tom: E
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
Ha, ha, Ha', 'https://www.youtube.com/watch?v=pOxmjCJsfGw', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/e-natal/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bb8a0b48-7b6d-5a33-b611-2eb9ee6bad1d', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'final', 25, '48328afc-86c6-5f9b-a3f3-0421574b5e6d', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('408412a1-4bc3-5bd5-9254-b61a1e189fd7', 'Cristãos, Vinde Todos (Adeste Fideles)', 'Melodia tradicional Adeste Fideles (séc. XVIII); adaptação da letra em português: Frei Emílio Scheid, OFM; versão cifrada: Eliana Ribeiro / Maikel Marques', 'G', 'Tom: G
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
Tanto amou-nos! Quem não há de amá-lo?', 'https://www.youtube.com/watch?v=jc4_w2yIUqc', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro-maikel-marques/cristaos-vinde-todos-adeste-fideles/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('56753c15-3c88-54f5-a3f1-c37d63ea8d0c', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'final', 26, '408412a1-4bc3-5bd5-9254-b61a1e189fd7', 'G', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('4925c505-d344-5ba4-ad31-a482b1f513aa', 'É Natal de Jesus', 'Pe. Sílvio Mori', 'D', 'Tom: D

[Refrão]
D   F#m Bm   F#m   G           D/F#    Em           D
É Natal de Jesus! Festa de alegria, de esperança e luz!
D   F#m Bm   F#m   G           D/F#    Em           D
É Natal de Jesus! Festa de alegria, de esperança e luz!

[1ª estrofe]
F#m                    Bm         G          A
1. Toda terra canta um hino bendizendo o salvador,
F#m                   Bm    G                 A
Que em Belém se fez menino dando exemplo de amor.

[Refrão]
D   F#m Bm   F#m   G           D/F#    Em           D
É Natal de Jesus! Festa de alegria, de esperança e luz!

[2ª estrofe]
F#m                    Bm         G          A
2. Uma estrela diferente toda a terra iluminou:
F#m                   Bm    G                 A
Foi Jesus que humanamente a nós todos se igualou.

[Refrão]
D   F#m Bm   F#m   G           D/F#    Em           D
É Natal de Jesus! Festa de alegria, de esperança e luz!

[3ª estrofe]
F#m                    Bm         G          A
3. Nasceu pobre e sem palácio este rei que trouxe o bem,
F#m             Bm            G         A
Quis apenas ensinar-nos a mensagem de Belém.

[Refrão]
D   F#m Bm   F#m   G           D/F#    Em           D
É Natal de Jesus! Festa de alegria, de esperança e luz!', 'https://www.youtube.com/watch?v=5sNwUM4uBao', 'Cifra Club', 'https://www.cifraclub.com.br/silvio-mori/e-natal-de-jesus/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('86f1e400-a344-5d6e-863c-49ac44867176', '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834', 'final', 27, '4925c505-d344-5ba4-ad31-a482b1f513aa', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '2ec54acb-f4a1-51e9-b8f9-0f09d63a8834'; -- deve dar 28

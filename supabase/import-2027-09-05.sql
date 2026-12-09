-- Repertório 2027-09-05 — 23º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/setembro/2027-09-05.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('b469afc6-0af4-5a1e-a7a0-f15f1c89350e', '2027-09-05', '19:00', '23º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 35,4-7a · Salmo: Sl 145 — refrão: Bendize, ó minha alma, ao Senhor. Bendirei ao Senhor toda a vida! · 2ª Leitura: Tg 2,1-5 · Evangelho: Mc 7,31-37') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6af70d53-bb67-5abf-a74b-9e64f7505f53', 'Vida e Bíblia', 'Fr. Luiz Turra', 'F#', 'Tom: F#

[Intro] F#  F#5+  F6  F#5+
        F#  F#5+  F6  F#5+
      F#   F#5+  F6  F#5+
Como fonte ao sedento
         F#    D#m     C#
Junto a nós a Bíblia está
      G#m  E/G#  C#7
Ao alcance no momento
      G#m   C#7(9-)  F E9/F#
Na Palavra, Deus se dá

[Refrão]
          B        C#/B
Quando a vida e a Bíblia
     Bbm7 D#m
Se encontram
   C#    G#m    F# F#7/E
O povo começa andar
    B/D#    C#/F#  F# G°
Em rumos de liberdade
     G#m       C#7      F#
Que fazem a história mudar

     F#     F#5+     F6  F#5+
Como luz em meio às trevas
     F#   D#m     C#
A Palavra vem clarear
       G#m    E/G#  C#7
Nossa mente, nossa vida
      G#m   C#7(9-) F E9/F#
Toda a gente a caminhar

[Refrão]
          B        C#/B
Quando a vida e a Bíblia
     Bbm7 D#m
Se encontram
   C#    G#m    F# F#7/E
O povo começa andar
    B/D#    C#/F#  F# G°
Em rumos de liberdade
     G#m       C#7      F#
Que fazem a história mudar

          F#   F#5+   F6  F#5+
Para os grupos que se unem
       F#   D#m     C#
E com fé querem vencer
       G#m   E/G#  C#7
Deus orienta na Palavra
      G#m  C#7(9-) F  E9/F#
Como devem proceder

[Refrão]
          B        C#/B
Quando a vida e a Bíblia
     Bbm7 D#m
Se encontram
   C#    G#m    F# F#7/E
O povo começa andar
    B/D#    C#/F#  F# G°
Em rumos de liberdade
     G#m       C#7      F#5+ B/F# D/F# F#
Que fazem a história mudar', '', 'Cifra Club', 'https://www.cifraclub.com.br/coro-edipaul/vida-e-biblia/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c9de741f-2166-5cbe-9d99-44d67e7273d5', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'entrada', 0, '6af70d53-bb67-5abf-a74b-9e64f7505f53', 'F#', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Senhor, vem salvar teu povo', 'Pe. José Weber', 'Em', 'Tom: Em
[Intro] Em  Am  D7  G
        C  Am  Bm7  Em

[Primeira Parte]
    Em          Am      G
Senhor, vem salvar teu povo
                  Am  Em
Das trevas da escravidão!
    C               D
Só tu és nossa esperança
    B7           Em
És nossa libertação!

[Refrão]
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar

[Interlúdio] Em  Am  D7  G
             C  Am  Bm7  Em

[Segunda Parte]
    Em       Am      G
Contigo o deserto é fértil
           Am        Em
A terra se abre em flor
    C                D
Da rocha brota água viva
     B7               Em
Da treva nasce esplendor!

[Refrão]
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar

(Fm  Bbm7  Eb7  Ab)
(Db  Gm7(5-)  C  Fm)

[Terceira Parte]
    Fm        Bbm    Ab
Tu marchas à nossa frente
             Bbm     Fm
És força, caminho e luz
     Db              Eb
Vem logo salvar teu povo
     Cm               Fm
Não tardes, Senhor Jesus!

[Refrão Final]
 Fm      Bbm  Eb         Ab
Vem, Senhor, vem nos salvar
 Fm      Bbm  C        Fm
Com teu povo vem caminhar
 Fm7     Bbm  Eb         Ab
Vem, Senhor, vem nos salvar
 Fm      Bbm  C        Fm
Com teu povo vem caminhar', 'https://www.youtube.com/watch?v=UWNlyTpqOhQ', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/senhor-vem-salvar-teu-povo/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('31a51526-ab3b-511b-aa4a-f55b26077d40', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'entrada', 1, 'b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0278f711-89a8-5393-92e0-44e5c415e2cc', 'Cantai ao Senhor um Cântico Novo', 'Pe. Jonas Abib', 'Gm', 'Tom: Gm
[Intro] Gm  Dm  A7  Dm

[Estrofe 1]
Dm             A7
Cantai ao Senhor um cântico novo
Dm
Cantai ao Senhor um cântico novo
D7             Gm
Cantai ao Senhor um cântico novo
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 2]
Dm             A7
Porque Ele fez, Ele faz maravilhas
Dm
Porque Ele fez, Ele faz maravilhas
D7             Gm
Porque Ele fez, Ele faz maravilhas
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 3]
Dm             A7
É Ele quem dá o Espírito Santo!
Dm
É Ele quem dá o Espírito Santo!
D7             Gm
É Ele quem dá o Espírito Santo!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 4]
Dm             A7
Jesus é o Senhor! Amém Aleluia!
Dm
Jesus é o Senhor! Amém Aleluia!
D7             Gm
Jesus é o Senhor! Amém Aleluia!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 5]
Dm             A7
Louvai o Senhor! Amém Aleluia!
Dm
Louvai o Senhor! Amém Aleluia!
D7             Gm
Louvai o Senhor! Amém Aleluia!
Dm             A7        Dm
Louvai o Senhor! Louvai o Senhor!
Dm             A7        Dm        A7        Dm
Louvai o Senhor! Louvai o Senhor!', 'https://www.youtube.com/watch?v=R1_smH9qX7o', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1560-cantai-ao-senhor-um-cantico-novo-pe-jonas-abib', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff61a947-9ac0-5ed2-97e0-45ea673bd53e', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'entrada', 2, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('31e0a1e6-b110-5dbd-976f-3b28cee6e5c7', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('203fe4c6-ed64-5f89-b9ff-cef1bfb0196e', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('00152014-fb58-5c06-aa26-718e57333542', 'De Mãos Estendidas', 'Coral Palestrina', 'Dm', 'Tom: Dm
Forma de execução: Dm com capotraste na 1ª casa (soa Ebm)

[Refrão]
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos

[Estrofe 1]
D7             Gm        C         F
A natureza tão bela, que é louvor, que é serviço
Bb             Gm        A7        Dm
O sol que ilumina as trevas, transformando-as em luz
D7             Gm        C         F
O dia que nos traz o pão e a noite que nos dá repouso
Bb             Gm        A         Dm
Ofertemos ao Senhor o louvor da criação

[Estrofe 2]
D7             Gm        C         F
Nossa vida toda inteira ofertamos ao Senhor
Bb             Gm        A         Dm
Como prova de amizade, como prova de amor
D7             Gm        C         F
Com o vinho e com o pão ofertemos ao Senhor
Bb             Gm        A         Dm
Nossa vida toda inteira, o louvor da criação', 'https://www.youtube.com/watch?v=wwgrRppuuP0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/de-maos-estendidas-liturgicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c9ce10dc-a9e6-5999-a533-6a5c9fcf1060', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'oferendas', 5, '00152014-fb58-5c06-aa26-718e57333542', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4a2238ec-f448-5952-967f-94c20c6bccb4', 'Nossa Oferta de Amor', 'Comunidade Católica Shalom', 'D', 'Tom: D

[Intro] Bm G/B   D A/C#   Bm G/B   D A/C#   Em   D/F#   G

 D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A     Em   D/F#   G
Como o grão de trigo cai e morre para frutificar

 D              A              G
Dons que se consagram neste altar
    D           A       G
O Eterno vem o tempo tocar
     Bm         G       D         A    Em
Sacrifício de amor que sempre se renovará
          D/F#              G                  A   A#°
Como no Altar da Cruz, o milagre da vida se fará

[Refrão]
     Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G         D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)

    Bm   G   D    A      Bm   G   D  A/C#   Em   D/F#   G
De amo...o...o...or, de amo...o...o...or

[Refrão]
     Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G         D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)

    Bm  G   D  A/C#    Bm  G    D   A
De amor (Ô...Ô...Ô) de amor (Ô....Ô...Ô)
     Bm G   D  A/C#     Bm G   D   A   Em   D/F#   G
De amor (Ô...Ô...Ô) de amor (Ô...Ô...Ô)

[Final] Em   D/F#   G', 'https://www.youtube.com/watch?v=JRq3SiX2yt0', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/missionario-shalom-nossa-oferta-de-amor.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8571d9ed-4557-563a-a98f-ab7c1ad4d744', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'oferendas', 6, '4a2238ec-f448-5952-967f-94c20c6bccb4', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'Tudo é Teu, Senhor', 'Fr. Luiz Turra', 'G', 'Tom: G

G        D        G
Com o sinal do pão, com o sinal do vinho;
        D        G
vamos apresentar: conquistas do caminho.
G7       C        D        G
Tudo é teu, Senhor, acolhe nosso amor. (2x)

G        D        G
Conosco o mundo está, com seu progresso novo;
        D        G
com sua dor também, e a vida do teu povo.
G7       C        D        G
Tudo é teu, Senhor, acolhe nosso amor. (2x)', '', 'Hinário da Paróquia Catedral São João Batista', 'https://cantos.psjb.org.br/home?pagina=4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('502a83b8-a282-577d-a8f9-51dffcb8f1ed', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'oferendas', 7, 'f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('955d5a46-411d-5418-b805-1c6c89a83406', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ee368dd-6c44-5d9c-9a65-3cf228e01f7b', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('373cc6a4-636f-5c5e-afa1-a6b35c2128d8', 'Na Mesa da Eucaristia', 'Pe. Vanildo', 'G', 'Tom: G

       G               C Am    D7         G D7
1. Na mesa da Eucaristia, o amor se faz doação
        G G7               C      Am     D7               G D7
A um povo que vive e partilha, trabalha e constrói mundo irmão

[Refrão]
  G        Am      D7          G     Em          B7  C          G
Comigo irá cear, o Pão da Vida ter, quem até o fim fiel permanecer!
           Am   D7          G Am D7
Quem até o fim fiel permanecer!

       G              C Am D7                    G  D7
2. Na mesa da Eucaristia, lugar do encontro de iguais
        G G7               C       Am       D7            G D7
Há um povo que quer a justiça, que sonha com um mundo de paz

       G             C Am D7                 G  D7
3. Na mesa da Eucaristia, a festa fazemos por crer
        G G7           C     Am       D7              G D7
Que o povo alegre anuncia que a vida vai a morte vencer

       G              C   Am  D7           G D7
4. Na mesa da Eucaristia, divina lição de amar
         G G7                C     Am       D7         G D7
Há um povo que sofre e caminha, pra vida com alegria gerar

       G              C Am     D7            G D7
5. Na mesa da Eucaristia, não deve haver divisão
       G G7                   C Am        D7               G D7
Um povo que exclui outro povo, irmão que abandona outro irmão

       G              C     Am   D7          G D7
6. Na mesa da Eucaristia, miséria não pode existir
       G G7                  C   Am   D7            G D7
Pois povo que aqui se alimenta, quer pão e amor dividir

      G                C   Am   D7     D        G D7
7. Na mesa da Eucaristia, é Cristo, o Deus-comunhão
           G G7             C  Am      D      D7            G D7
De um povo que quer nova terra, e unido construir novos céus!', 'https://www.youtube.com/watch?v=rT9E_UQOY9w', 'Cifra Club', 'https://www.cifraclub.com.br/padre-vanildo/na-mesa-da-eucaristia/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('500754d3-a2aa-573f-8024-0d6d9afa81b4', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'comunhao', 10, '373cc6a4-636f-5c5e-afa1-a6b35c2128d8', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a235f508-0742-55d7-b6af-8118671d8cb3', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'comunhao', 11, 'c9a42c55-c8a4-527c-9d40-d659f702404c', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Eu Sou o Pão que Vem do Céu', 'Pe. José Cândido da Silva', 'Bm', 'Tom: Bm

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 1]
F#7            Bm        A         D
Nós reconhecemos o Senhor, partindo o pão
C#7            F#m       D         Bm        F#7
Mistério de amor a nossa refeição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 2]
F#7            Bm        A         D
O Senhor Jesus no sacramento nos deixou
C#7            F#m       D         Bm        F#7
Memorial da cruz morte e ressurreição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 3]
F#7            Bm        A         D
Tão grande mistério adoramos, neste altar
C#7            F#m       D         Bm        F#7
Que nossa fé sustente o nosso caminhar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 4]
F#7            Bm        A         D
Ao povo de Deus lá no deserto, sem pão, sem lar
C#7            F#m       D         Bm        F#7
Deus fez cair do céu comida salutar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 5]
F#7            Bm        A         D
Todos se assentaram todos comeram, até fartar
C#7            F#m       D         Bm        F#7
Glória e louvor a Deus que vem nos saciar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 6]
F#7            Bm        A         D
Corpo do Senhor é o pão que temos no altar
C#7            F#m       D         Bm        F#7
E o vinho consagrado é o Sangue Redentor

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver', 'https://www.youtube.com/watch?v=1DuIcBxTSY0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-sou-o-pao-que-vem-do-ceu/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('408f4125-5ba8-5db4-9850-5b654b56c505', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'comunhao', 12, 'e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d69bc9cf-9a2b-5ffd-b113-d9992200e85f', 'Bendize, Ó Minha Alma, ao Senhor', 'Cantando a Santa Missa', 'C', 'Tom: C

C      F      G      C
Bendize, ó minha alma ao Senhor; bendirei ao Senhor toda a vida
C      F
O Senhor é fiel para sempre
C      G
Faz justiça aos que são oprimidos
C      C7     F
Ele dá alimento aos famintos
G      C
É o Senhor quem liberta os cativos
C      F
O Senhor abre os olhos dos cegos
C      G
O Senhor faz erguer-se o caído
C      C7     F
O Senhor ama aquele que é justo
G      C
É o Senhor quem protege os estrangeiros
C      F
Ele ampara a viúva e o órfão
C      G
Mas confunde os caminhos dos maus
C      C7     F
O Senhor reinará para sempre!
C      C7     F
Ó Sião, o teu Deus reinará
G      C
Para sempre e por todos os séculos!', '', 'Uke Cifras', 'https://ukecifras.com.br/cantando-a-santa-missa/bendize-o-minha-alma-ao-senhor-bendirei-ao-senhor-toda-a-vida', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3395e23e-5b70-5e2a-b2cc-cb31d1499e33', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'pos-comunhao', 13, 'd69bc9cf-9a2b-5ffd-b113-d9992200e85f', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c0ac2dc3-dd5c-591b-907f-d08cc0f4be5b', 'Bem-aventurados', 'Ocimar de Paula', 'C', 'Tom: C

C
Bem aventurados
       C7M        C     F
Os que tem um coração humilde
       Dm                 G
Porque deles é o reino do céus
C
Felizes também
       C7M        C       F
Os que tem um coração bem puro
         Dm          G
Porque verão o nosso deus
F       G
Bem aventurados
     C      G/B    Am   Am/G
São aqueles que perdoam
F             G      C        C7
Porque sentirão o amor de jesus
F     G    C    G/B   Am   Am/G  F
Sim jesus agora compreendo seu amor
 G                 C      G/B
Agora sei que o meu nome está
   Am      Am/G  F
Gravado em suas mãos
       G             C
Pois você morreu por mim
     C             C7M       C
Ei você que não sentiu esse amor
    F           Dm                G
Que pensa que jesus esqueceu de você
        C       C7M     C
Basta você entregar sua vida
   F         Dm         G
E ele invadirá seu coração
F          G       C        G/B
Porque ele diz são bem aventurados
Am    Am/G   F        G        C     C7
Os que choram porque serão consolados
F     G    C    G/B   Am   Am/G  F
Sim jesus agora compreendo seu amor
 G                 C      G/B
Agora sei que o meu nome está
   Am      Am/G  F
Gravado em suas mãos
       G             C
Pois você morreu por mim
F      G             C   E7  Am
Pois você morreu por mim
       F    G        C
Pois você morreu por mim', 'https://www.youtube.com/watch?v=g5c1Sii-P5s', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/11/bem-aventurados-adoremos.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0d060c24-0591-5e62-a9a5-34c91186e1e6', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'pos-comunhao', 14, 'c0ac2dc3-dd5c-591b-907f-d08cc0f4be5b', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'Em Tudo Dai Graças', 'Ministério Santo Sopro', 'G', 'Tom: G
[Intro] G  D9  Em  C

[Primeira Parte]
G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia
G              D
Em tudo daí graças
Em             C9
Daí graças!

G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Segunda Parte]
G              D
Vou esperar com paciência
Em
E humilhar meu coração
C9
Vou aprender a sofrer
Em             D9
As demoras do Senhor
G              D
Sustenta a minha decisão
Em
Pois é na minha fraqueza
C9
Que Tua força manifesta
G              D         Em        C9
Em minha vida

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Terceira Parte]
Em             D9        C9
Conheces as minhas vontades
Em             D9        C9
Sondas o meu interior
Em             D9        C9
Sei que sou quem mais preciso
Em             D9        C9
Permaneço em Teu amor

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9        E
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças, dai graças

[Final] A  E  F#m7  D9', '', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-santo-sopro/em-tudo-dai-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dff6f2d8-eaa3-5c68-bbc3-df462490d33b', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'pos-comunhao', 15, 'a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e0382da4-482d-50fb-a1cc-c56092c008c4', 'Toda Bíblia é Comunicação', 'Pe. José Cândido', 'D', 'Tom: D

[Intro] D Bm Em
         A7 D

[Refrão]
D Bm Em
Toda bíblia é comunicação
A7 D
De um Deus amor, de um Deus irmão
D7 G
É feliz quem crê na revelação
D A7 D
Quem tem Deus no coração

[Primeira Parte]
F# Bm
Jesus Cristo é a palavra
E A
Pura imagem de Deus pai
G Gm D Bm
Ele é vida e verdade
Em A7 D
A suprema caridade

[Refrão]
D Bm Em
Toda bíblia é comunicação
A7 D
De um Deus amor, de um Deus irmão
D7 G
É feliz quem crê na revelação
D A7 D
Quem tem Deus no coração

[Segunda Parte]
F# Bm
Os profetas sempre mostram
E A
A vontade do Senhor
G Gm D Bm
Precisamos ser profetas
Em A7 D
Para o mundo ser melhor

[Refrão]
D Bm Em
Toda bíblia é comunicação
A7 D
De um Deus amor, de um Deus irmão
D7 G
É feliz quem crê na revelação
D A7 D
Quem tem Deus no coração

[Terceira Parte]
F# Bm
Nossa fé se fundamenta
E A
Na palavra dos apóstolos
G D Bm
João, Mateus, Marcos e Lucas
Em A7 D
Transmitiam essa fé

[Refrão]
D Bm Em
Toda bíblia é comunicação
A7 D
De um Deus amor, de um Deus irmão
D7 G
É feliz quem crê na revelação
D A7 D
Quem tem Deus no coração

[Quarta Parte]
F# Bm
Vinde a nós, ó Santo Espírito
E A
Vinde nos iluminar
G Gm D Bm
A palavra que nos salva
Em A7 D
Nós queremos conservar

[Refrão]
D Bm Em
Toda bíblia é comunicação
A7 D
De um Deus amor, de um Deus irmão
D7 G
É feliz quem crê na revelação
D A7 D
Quem tem Deus no coração', '', 'Canarinho Gospel', 'https://canarinho-gospel.com.br/padre-zezinho/toda-biblia-e-comunicacao-cifra/imprimir', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8df9ef07-5581-511e-b854-c7df50d5dcf2', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'final', 16, 'e0382da4-482d-50fb-a1cc-c56092c008c4', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7878ff72-15bc-53bc-bcd4-ea210017cd61', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'final', 17, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fd34fa14-8bbe-5bf6-b962-4084f70b7323', 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e', 'final', 18, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'b469afc6-0af4-5a1e-a7a0-f15f1c89350e'; -- deve dar 19

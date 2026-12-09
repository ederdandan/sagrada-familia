-- Repertório 2029-11-25 — Nosso Senhor Jesus Cristo, Rei do Universo (branco) — 19 músicas
-- Gerado de repertorio-2029/novembro/2029-11-25.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('1969e705-0696-5047-bd39-904cbad663a4', '2029-11-25', '19:00', 'Nosso Senhor Jesus Cristo, Rei do Universo', 'branco', '1ª Leitura: Ez 34,11-12.15-17 · Salmo: Sl 22(23) — refrão: O Senhor é o pastor que me conduz; não me falta coisa alguma. · 2ª Leitura: 1Cor 15,20-26.28 · Evangelho: Mt 25,31-46') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6f77a517-cfe1-5a10-a6a3-e81ee20b6c1f', 'Glória, Louvor, Honra a Ti (Hino a Cristo Rei)', 'Pe. José Ximenes', 'D', 'Tom: D

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 1:
G    A     A7           D    Bm
De Israel, rei esperado: de Davi, ilustre filho
Em  A                     A7
O Senhor é que te envia, ouve, pois, nosso estribilho.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 2:
G     A        A7              D    Bm
Todos juntos te celebram, quer na terra ou nas alturas
Em    A                   A7
Cantam todos teus louvores, anjos, homens, criaturas.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 3:
G   A         A7          D      Bm
Veio a ti o povo hebreu, com seus ramos, suas palmas
Em   A                    A7
Também hoje te trazemos nossos hinos, nossas almas.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 4:
G    A         A7          D      Bm
Festejam a tua entrada, que ao Calvário conduzia
Em   A                 A7
Mas agora que tu reinas maior é nossa alegria.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 5:
G     A       A7        D      Bm
Agradaram-te os seus hinos, nossos hinos igualmente
Em    A                     A7
O que é bom tu sempre acolhes, Rei bondoso, Rei clemente.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!', 'https://www.youtube.com/watch?v=A87lLBxBBhE', 'Cifra Club', 'https://www.cifraclub.com.br/frei-luiz-carlos-suzin/gloria-louvor-honra-a-ti-hino-a-cristo-rei/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('798dcecb-a1d2-56f0-918a-03fbde13aaf6', '1969e705-0696-5047-bd39-904cbad663a4', 'entrada', 0, '6f77a517-cfe1-5a10-a6a3-e81ee20b6c1f', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c19bf6ed-7607-5e26-b2af-99a58623a6a2', 'Hosana ao Filho de Davi', 'José Alves', 'E', 'Tom: E

[Intro] E  C7M  A5  F7M
D  E  A/E  E

Refrão:
E   E/G#  A/C#  A    E
Hosana ao Filho de Davi
E/G#  A/C#  A    E
Hosana ao Filho de Davi

Estrofe 1:
E          A/C#  E/G#  A          B
Bendito o que vem em nome do Senhor

Refrão:
E   E/G#  A/C#  A    E
Hosana ao Filho de Davi

Estrofe 2:
E         A/C#  E/G#    A          B
Rei de Israel, hosana nas alturas

Refrão:
E   E/G#  A/C#  A    E
Hosana ao Filho de Davi', 'https://www.youtube.com/watch?v=s8-LpbQ9bCo', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/hosana-ao-filho-de-davi/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('599c9d84-65bd-559f-b165-da44fae5776a', '1969e705-0696-5047-bd39-904cbad663a4', 'entrada', 1, 'c19bf6ed-7607-5e26-b2af-99a58623a6a2', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bf673894-80d4-5e25-9363-19ec5b35b634', 'Servir É Reinar', 'Gen Verde', 'Dm', 'Tom: Dm

[Intro] Dm  Bb  F  C

[Primeira Parte]
  Dm           Bb  F           C
Sabemos que Tu és Mestre e Senhor
   Dm             Bb
Baixado à terra estás
      F              C
Nos mostras que o amor
     Dm             Bb
É vestir-se com avental
   F        C
Saber ajoelhar-se
   Dm            Bb  C     Dm  C
Ensina-nos que amar é servir

[Refrão]
  F            C
Faz que aprendamos
   Gm      Dm
Senhor, de Ti
        Bb          Gm7     A4  A
Que o maior é o que sabe servir
         Dm         Bb    F       C
Que se abaixa e que sabe se inclinar
        Bb         C       Dm  Bb  F  C
Porque grande é somente o amor

[Segunda Parte]
     Dm       Bb
Nós vemos-Te agora
   F           C
Mestre e Senhor
      Dm           Bb
Que lava-nos os pés
     F              C
Que somos Tuas criaturas
     Dm           Bb
E vestido com avental
             F      C
Que é o Teu manto real
  Dm           Bb  C     Dm  C
Ensinas que servir é reinar

[Refrão]
  F            C
Faz que aprendamos
   Gm      Dm
Senhor, de Ti
        Bb          Gm7     A4  A
Que o maior é o que sabe servir
         Dm         Bb    F       C
Que se abaixa e que sabe se inclinar
        Bb         C       Dm  Bb  F  C
Porque grande é somente o amor', 'https://www.youtube.com/watch?v=NVcF9BR2WbY', 'Cifra Club', 'https://www.cifraclub.com.br/gen-verde/servir-e-reinar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a1d50076-7ace-58a9-8d6e-50502715c3c0', '1969e705-0696-5047-bd39-904cbad663a4', 'entrada', 2, 'bf673894-80d4-5e25-9363-19ec5b35b634', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d7b5e36f-c932-51b3-a051-0c441bcf08a9', '1969e705-0696-5047-bd39-904cbad663a4', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('07209c15-989c-5519-8b5c-c367f5273739', '1969e705-0696-5047-bd39-904cbad663a4', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Bendito Sejas, Ó Rei da Glória', 'Pe. José Cândido da Silva', 'Fm', 'Tom: Fm

[Intro] Fm  C7  Db  C7

[Primeira Parte]
 Fm      C7
Bendito sejas
Fm         C7
Ó Rei da glória
 Fm      Bbm
Ressuscitado
 Eb          C7
Senhor da Igreja
Fm       C7
Aqui trazemos as
 Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Segunda Parte]
 Fm         C7
Vidas se encontram
   Fm        C7
No altar de Deus
 Fm       Bbm
Gente se doa
 Eb          C7
Dom que se imola
Fm       C7
Aqui trazemos as
 Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Terceira Parte]
 Fm      C7
Maior motivo
Fm    C7
De oferenda
Fm         Bbm
Pois, o Senhor
Eb      C7
Ressuscitou
Fm       C7
Para que todos
   Fm     C7  F
Tivessem vida

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Quarta Parte]
Fm         C7
Irmãos da terra
Fm         C7
Irmãos do céu
Fm        Bbm
Juntos cantemos
  Eb       C7
Glória ao Senhor
Fm       C7
Aqui trazemos as
Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor', 'https://www.youtube.com/watch?v=BPXOO7gPx4Y', 'Cifra Club', 'https://www.cifraclub.com.br/pe-jose-candido-da-silva/bendito-sejas-o-rei-da-gloria/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7accb23a-4992-5288-a081-20c14d9eb4a3', '1969e705-0696-5047-bd39-904cbad663a4', 'oferendas', 5, 'f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Fm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'Bendito Seja Deus Pai', 'Pe. José Cândido da Silva', 'E', 'Tom: E

[Estrofe 1]
E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo pão que nós recebemos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

[Estrofe 2]
E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo vinho que nós recebemos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

[Estrofe 3]
E             G#   C#m     F#m       B          E
E nós participamos da construção do mundo novo
B7    E              G#   C#m     F#m       B7        E   E7
Com Deus que jamais despreza nossa imensa pequenez
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir', 'https://www.youtube.com/watch?v=QPXjXRkyW6Y', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/09/bendito-sejas-deus-pai-catolicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a4d24aed-0f31-565c-8516-573d1c47b041', '1969e705-0696-5047-bd39-904cbad663a4', 'oferendas', 6, 'c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dbb465b2-19c0-5888-8491-5b6a064a84d1', 'Nossa Oferta', 'Comunidade Católica Shalom', 'A', 'Tom: A

[Intro] A  E/G#  D  D7M(9)
        F#m  E  D  D7M(9)

   A             A7M(9)
É teu tudo o que somos
         D        D7M(9)
Todo o nosso coração
      A/C#                          D  D7M(9)
Nossa vida, pão e vinho neste altar
   A            A(9)
O trigo que trazemos
      D                 D/C#
Do labor de nossas mãos
       F#m             E    E/C#      D
Nossa oferta em novo pão transformará
A/C#        Bm7  F#m                  E
Se transformará      em Teu Corpo e Sangue
   A/C#           D         F#m  E
Para ti o nosso pobre coração
     A/C#        D              F#4  F#
Livremente ofertamos em Tuas mãos
       D         Bm7             C#m  F#m
Nossa vida entregamos, neste altar
         D        A/C#  Dm6
Hoje e sempre um novo sim
( A  D  D7M(9) )

     A            A7M(9)
Da videira vem o fruto
        D          D7M(9)
Por bondade tu nos dás
     F#m            E                D
Odres novos, vinho novo transformará
A/C#        Bm7  F#m                  E
Se transformará      em Teu Corpo e Sangue
Bm     C#m  F#m            E   F#m  E/G#
Purificará      a nossa oferta
A/C#          D          F#m  E
Para ti o nosso pobre coração
     A/C#        D              F#4  F#
Livremente ofertamos em Tuas mãos
       D         Bm7             C#m  F#m
Nossa vida entregamos, neste altar
         D        A/C#    E  E/G#
Hoje e sempre um novo sim
   A/C#           D         F#m  E
Para ti o nosso pobre coração
     A/C#        D              F#4  F#
Livremente ofertamos em Tuas mãos
       D         Bm7             C#m  F#m
Nossa vida entregamos, neste altar
         D        A/C#  Dm6
Hoje e sempre um novo sim

[Final] A  D', 'https://www.youtube.com/watch?v=vXYw7juDkb4', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/nossa-oferta/principal.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b21fddd9-6726-52ed-8824-6624cffdd471', '1969e705-0696-5047-bd39-904cbad663a4', 'oferendas', 7, 'dbb465b2-19c0-5888-8491-5b6a064a84d1', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a2fa6e5f-bb32-517a-baa2-eb6a773a7b35', '1969e705-0696-5047-bd39-904cbad663a4', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d1374bf4-3c8d-5c8b-90fb-99363c0930b1', '1969e705-0696-5047-bd39-904cbad663a4', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e5106bf5-89ff-5879-8137-05e76a644eb6', 'Vem Senhor Jesus', 'Pe. Rafael, Wenderson Marques e Andreza Marques (Banda Capella)', 'D', 'Tom: D

[Intro] D  A  Bm  A  G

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

[1º Domingo do Advento - Ano B]
D        F#m     Bm                 A
Ficai atentos  Vigiai pois não sabeis
G        D                E                          A
A hora que o dono da casa vem Atento quer te encontrar
G       D           Em        A                   D
A hora que o dono da casa vem  Atento quer te encontrar

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[2º Domingo do Advento - Ano B]
D     F#m              Bm              A
João Batista é a voz que Clama no deserto
G         D             E                        A
Preparai o caminho do senhor  Endireitai suas veredas
G       D                     Em    A               D
Preparai o caminho do senhor  Endireitai suas veredas

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[3º Domingo do Advento - Ano B]
D       F#m          Bm                D
Joao enviado por Deus  Ele não era a luz
G       D         E                     A
Mas veio para dar, sim testemunho da luz
G       D            Em  A             D
Mas veio para dar, sim testemunho da luz

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[4º Domingo do Advento - Ano B]
D         F#m           Bm                  A
O anjo anuncia a Maria  De ti virá o Salvador
G        D       E                        A
Será chamado de Jesus Deus conosco Emanuel
G        D         Em      A           D    Am
Será chamado de Jesus Deus conosco Emanuel', 'https://www.youtube.com/watch?v=_yNSxQYbARE', 'Cifra Club', 'https://www.cifraclub.com.br/banda-capella/vem-senhor-jesus-canto-comunhao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('57207ba4-19e6-5624-97c6-19a9e7d726d3', '1969e705-0696-5047-bd39-904cbad663a4', 'comunhao', 10, 'e5106bf5-89ff-5879-8137-05e76a644eb6', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8dbced01-be52-57c1-ad1b-b4fc2a8fb022', '1969e705-0696-5047-bd39-904cbad663a4', 'comunhao', 11, 'd856c829-6158-52b7-8c10-7efe5e1a565b', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cecd101f-80ff-5465-bba6-e28c4d34df47', '1969e705-0696-5047-bd39-904cbad663a4', 'comunhao', 12, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('46d04874-e0fb-5eed-af33-a34d8ca46c92', 'Diante do Rei', 'Walmir Alencar', 'A', 'Tom: A

[Primeira Parte]
  A9         E/G#      F#m7                     C#m7
Vem Senhor Jesus! O coração já bate forte ao te ver,
      D7+           Bm7      C#m7        Bm7                 E4/7
A tua graça hoje eu quero receber, sem a benção do Senhor não sei viver.
A9           E/G#         F#m7                        C#m7
Vem Senhor Jesus! Olhar o povo ao teu redor me faz lembrar
       D7+        Bm7           C#m7
A multidão lá no caminho a te esperar
       Bm7             E4/7
Vem ó Santo de Israel passar também neste lugar.

[Refrão]
    D7+            E/D           C#m7          F#m7
É o Rei! A nossa frente está! É feliz quem o adorar.
    D7+           E/D              C#m7               F#m7
É Jesus, o nosso Mestre e Rei! Bem aqui, tão perto se deixa encontrar.
       D7+             A/C#  Bm7      E4/7 A9
Diante do Rei dos reis todo joelho se dobrará.

[Refrão]
    D7+          E/D             C#m7          F#m7
É o Rei! A nossa frente está! É feliz quem o adorar.
    D7+          E/D               C#m7               F#m7
É Jesus, o nosso Mestre e Rei! Bem aqui, tão perto se deixa encontrar.
       D7+             A/C# Bm7       E4/7 A9  F#m7
Diante do Rei dos reis todo joelho se dobrará.
       D7+             A/C# Bm7       E4/7 F#  F#/A#
Diante do Rei dos reis todo joelho se dobrará.
       D7+                  D/E            A9  D7+ ( A9 D7+)
Diante do Rei dos reis todo joelho se dobrará.', 'https://www.youtube.com/watch?v=XUabXix-sls', 'Música Católica', 'https://www.musicacatolica.com.br/vidareluz/cifra/vida-reluz-diante-do-rei/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('71ce0304-8824-5897-b34f-43cd9ef24764', '1969e705-0696-5047-bd39-904cbad663a4', 'pos-comunhao', 13, '46d04874-e0fb-5eed-af33-a34d8ca46c92', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'O Cristo Venceu, Aleluia!', 'Pe. José Cândido da Silva', 'C', 'Tom: C

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 1]
            C              F     C              B7              Em
1. Este é o dia em que o Amor venceu brilhante luz iluminou as trevas
          D            G     F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 2]
            C          F     C           B7            Em
2. Suave aurora veio anunciando que nova era foi inaugurada
            D          G     F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 3]
            C            F     C           B7              Em
3. No coração de todos nós renasce a esperança de um novo tempo
            D          G      F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!', 'https://www.youtube.com/watch?v=IhvoT3DCTvA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/o-cristo-venceu-aleluia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15144f3f-9e73-57ba-b16b-3a9d76973ede', '1969e705-0696-5047-bd39-904cbad663a4', 'pos-comunhao', 14, 'ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8238ca89-0330-5c81-bfb6-d8c00ac6d944', '1969e705-0696-5047-bd39-904cbad663a4', 'pos-comunhao', 15, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('35131334-ac8b-5819-a57c-89731a33f703', 'Anunciamos o Rei', 'Comunidade Palavra Viva', 'F#', 'Tom: F#

[Intro] F#  B  B  F#  B  F#  C#  B

F# C# B
Das montanhas e dos vales,
F# C# B
Dos nosso campos e cidades
F# C# Bmaj7
O povo novo se une,
Abm7 C#
Louvando a Deus e proclamando seu Nome ôôô

F# C# B
Ele é o criador,
F# C# Bmaj7
Que em meio a nós faz Sua Morada
F# C# B
Para ser sal e luz,
Abm7 C#
Deus nos chama a anunciá-Lo ao mundo

[Refrão]
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, Ab B C#
Vivendo os dons do Santo Espírito
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, C# F#
Elevamos o Nome de Jesus

[Solo] B  F#  C#  B

F# C# B
Nós somos o Seu Exército
F# C# B, Preparados pra Batalha, F# C# Bmaj7, Se contigo estivermos, Abm C# F#
Não temeremos certo é a Vitória ôôô
C# B
A fé é nosso escudo
F# C# B
a nossa espada é a Palavra
F# C# B
Reveste-nos da Tua Força
Ab7 C# Fm C#
E nos ajuda tudo superar

[Refrão]
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, Ab B C#
Vivendo os dons do Santo Espírito
F# C#
Anunciamos o Rei, Aleluia
Ebm C# F#
Proclamamos o Seu Nome sobre este país
B, Celebramos Sua Glória, F#, Cantamos Sua Vitória, C#
Elevamos o Nome de Jesus

[Solo] D  E  F#  D  E  C#  D

[Modulação para G]
G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D
Vivendo os dons do Santo Espírito
G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D G
Elevamos o Nome de Jesus

G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D
Vivendo os dons do Santo Espírito
G D
Anunciamos o Rei, Aleluia
Em D G
Proclamamos o Seu Nome sobre este país
C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D G
Elevamos o Nome de Jesus

C, Celebramos Sua Glória, G, Cantamos Sua Vitória, Am D G
Elevamos o Nome de Jesus', '', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/anunciamos-o-rei-com-palavra-viva.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff371db5-e07c-561e-8c2d-27053079a9dc', '1969e705-0696-5047-bd39-904cbad663a4', 'final', 16, '35131334-ac8b-5819-a57c-89731a33f703', 'F#', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('53d750eb-f095-5b38-9689-14302566ed01', 'Cristo Vence', 'Tradicional (D.R.)', 'F', 'Tom: F

Refrão:
F C Dm Am Bb6 C F Bb G9 C F
/:Cristo vence, Cristo reina, Cristo, Cristo impera:/

Estrofe 1:
Dm Gm
Com os anjos e as crianças, fiéis sejamos achados,
Dm Gm A
"Hosana nas alturas!" clamando ao vencedor da morte.

Estrofe 2:
Dm Gm
A imensa multidão que viera para a festa,
Dm Gm A
clamava, então, ao Senhor:

Estrofe 3:
Dm Gm
Com flores e palmas acorre a turba ao Redentor,
Dm Gm A
prestando homenagem ao vencedor triunfante.

Estrofe 4:
Dm Gm
Proclamam as nações o Filho de Deus
Dm Gm A
e em louvor de Cristo cantam vozes "Hosana!"

Estrofe 5:
Dm Gm
Bendito o que em nome do Senhor,
Dm Gm A
hosana nas alturas!

Estrofe 6:
Dm Gm
A multidão pôs-se a louvar a Deus, pelos milagres que vira, dizendo alegre e alto:

Estrofe 7:
Dm Gm
Bendito o que vem como Rei,
Dm Gm A
em nome do Senhor!', 'https://www.youtube.com/watch?v=JeiYKkHLhio', 'Hinário Catedral São João Batista', 'http://cantos.psjb.org.br/uploads/audios/319/293-CRISTO-VENCE.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2933847c-ea17-5b88-811f-7d64244d8977', '1969e705-0696-5047-bd39-904cbad663a4', 'final', 17, '53d750eb-f095-5b38-9689-14302566ed01', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d1429642-6b86-5ae8-a7b1-ae5d5ca53c15', 'Glória ao Pai Criador', 'Músicas Católicas', 'G', 'Tom: G

[Intro] C (C C C C C)  G (G G)

       Em  Am  D  G
 G C  G   C D  G
Glóória, glóória
    C       D
Ao Pai criador
    G          Em
Ao Filho redentor
       Am      D   G
E ao Espírito glória
    G       C      G
Ao Pai criador do mundo
    C          D       G
Ao Filho redentor dos homens
        C   D      G
E ao Espírito de Amor
         Em     Am D G
Demos sempre glóri-a', '', 'Som e Liturgia', 'https://www.someliturgia.com.br/som-e-liturgia/gloria-ao-pai-criador/102/cifra', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d73f69df-da86-5a20-99b9-c743a7bbd45f', '1969e705-0696-5047-bd39-904cbad663a4', 'final', 18, 'd1429642-6b86-5ae8-a7b1-ae5d5ca53c15', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1969e705-0696-5047-bd39-904cbad663a4'; -- deve dar 19

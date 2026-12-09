-- Repertório 2027-10-24 — 30º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/outubro/2027-10-24.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('1d84ec40-2318-51f4-92db-2c6155306c19', '2027-10-24', '19:00', '30º Domingo do Tempo Comum', 'verde', '1ª Leitura: Jr 31,7-9 · Salmo: Sl 125 — refrão: Maravilhas fez conosco o Senhor, exultemos de alegria! · 2ª Leitura: Hb 5,1-6 · Evangelho: Mc 10,46-52') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c033e8a9-501c-5b23-b3f4-b406f55d2d8a', 'Aclamai a Deus', 'Marcelo Oliveira', 'G', 'Tom: G

[Refrão]
G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

[Estrofe 1]
 F                  C           G
1. TODA A TERRA VOS ADORE COM RESPEITO
 F                   C           D
   E PROCLAME O LOUVOR DE VOSSO NOME!
 F                    C          G
   VINDE VER TODAS AS OBRAS DO SENHOR:
 F                    C               D
   SEUS PRODÍGIOS ESTUPENDOS ENTRE OS HOMENS!

[Refrão]
G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

[Estrofe 2]
 F                C            G
2. NAÇÕES, GLORIFICAI AO NOSSO DEUS,
 F                  C            D
   ANUNCIAI EM ALTA VOZ O SEU LOUVOR!
 F               C            G
   É ELE QUEM DÁ VIDA À NOSSA VIDA,
 F                     C            D
   E NÃO PERMITE QUE VACILEM NOSSOS PÉS.

[Refrão]
G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!', 'https://www.youtube.com/watch?v=iVY-52HPHjo', 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/aclamai-a-deus-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('29072a16-08c0-5ae0-a5cb-ff54ac6cdf0c', '1d84ec40-2318-51f4-92db-2c6155306c19', 'entrada', 0, 'c033e8a9-501c-5b23-b3f4-b406f55d2d8a', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('47b30f1c-4c4d-5556-a43f-10f9a892fb93', 'Exulte de Alegria Quem Busca a Deus', 'Frei Joaquim Fonseca', 'Bm', 'Tom: Bm

[Refrão]
 Bm           E               F#m
Exulte de alegria Quem busca a Deus
  D           E                 F#
Quem busca a Deus Quem busca a Deus
    Bm     F#m              Bm    F#7  Bm
Sua face é tudo o que eu queria!

[Estrofe 1]
                      E
1. Que se abram seus ouvidos
                      Bm
Ao clamor dos meus pedidos
                      E
Se dos erros vais lembrar
          C#m          F#m
Quem, Senhor, vai aguentar?
       Bm           E
Porque há em ti perdão
      Bm
Todos te respeitarão!

[Refrão]
 Bm           E               F#m
Exulte de alegria Quem busca a Deus
  D           E                 F#
Quem busca a Deus Quem busca a Deus
    Bm     F#m              Bm    F#7  Bm
Sua face é tudo o que eu queria!

[Estrofe 2]
2. No Senhor minh''alma espera
Eu confio em sua Palavra
O vigia espera o sol
Eu espero o meu Senhor
Seu amor, sua piedade
Nos libertam da maldade!

[Refrão]
 Bm           E               F#m
Exulte de alegria Quem busca a Deus
  D           E                 F#
Quem busca a Deus Quem busca a Deus
    Bm     F#m              Bm    F#7  Bm
Sua face é tudo o que eu queria!

[Estrofe 3]
3. Ao bondoso Pai cantemos
A Jesus nos confiemos
No Espírito cantemos
Uns aos outros consolemos
Ao Deus vivo celebremos
E um louvor, contrito, demos!

[Refrão]
 Bm           E               F#m
Exulte de alegria Quem busca a Deus
  D           E                 F#
Quem busca a Deus Quem busca a Deus
    Bm     F#m              Bm    F#7  Bm
Sua face é tudo o que eu queria!', 'https://www.youtube.com/watch?v=mFgy-R8-3mk', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/exulte-de-alegria-quem-busca-a-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('53b2eb27-a860-5438-b6e1-a845aef76ea5', '1d84ec40-2318-51f4-92db-2c6155306c19', 'entrada', 1, '47b30f1c-4c4d-5556-a43f-10f9a892fb93', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e81d3b69-85e3-5ae1-bd5d-eee3ba7d962d', '1d84ec40-2318-51f4-92db-2c6155306c19', 'entrada', 2, 'ccf0e160-e041-5d39-80a3-5c860df89ae2', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b1f852be-1547-5185-8df3-8012a9239ed7', '1d84ec40-2318-51f4-92db-2c6155306c19', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9ad76820-59e3-549f-8b39-aee7b02bb7c7', '1d84ec40-2318-51f4-92db-2c6155306c19', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'As Sementes que Me Deste', 'José Acácio Santana', 'D', 'Tom: D

[Intro] D  Em  A7  D

[Estrofe 1]
     D             Bm              Em   A7      D
As sementes que me deste e que não eram pra guardar
       D             Bm           Em     A7      D D7
Pus no chão da minha vida, quis fazer frutificar

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D
Trago os frutos que colhi e em Tua mesa quero pôr

( D  Em  A7  D )

[Estrofe 2]
      D            Bm          Em     A7     D
Pelos campos deste mundo quero sempre semear
     D             Bm            Em    A7      D D7
Os talentos que me deste para eu mesmo cultivar

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D
Trago os frutos que colhi e em Tua mesa quero pôr

( D  Em  A7  D )

[Estrofe 3]
       D               Bm            Em    A7       D
Quanto mais eu for plantando, mais terei para colher
       D             Bm             Em     A      D D7
Quanto mais eu for colhendo, mais terei a oferecer

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D   D2
Trago os frutos que colhi e em Tua mesa quero pôr', 'https://www.youtube.com/watch?v=9bVZUpdbNr4', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/as-sementes-que-me-deste/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6d0c8737-f91a-5c8c-8062-70322f65ea33', '1d84ec40-2318-51f4-92db-2c6155306c19', 'oferendas', 5, '58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2393a537-213b-5cdd-94b7-275320378dfd', '1d84ec40-2318-51f4-92db-2c6155306c19', 'oferendas', 6, 'c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9d82c9a6-9f0b-5457-a2af-68bee9a03b47', '1d84ec40-2318-51f4-92db-2c6155306c19', 'oferendas', 7, 'ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bf790cf3-a6b1-5d7e-a042-c1d86afe965c', '1d84ec40-2318-51f4-92db-2c6155306c19', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('adb2e7a0-dffe-51d5-920e-e335764a0062', '1d84ec40-2318-51f4-92db-2c6155306c19', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('adbd5602-5565-5f3c-bebe-f9f45d642a16', 'O Senhor é a minha luz e salvação', 'Católicas', 'F', 'Tom: F

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)

[Estrofe 1]
Dm                     Am
O Senhor é minha luz e salvação
Bb              C  C#º
De quem eu terei medo?
Dm                        C/E
O Senhor é a proteção da minha vida
Bb   Gm       C7
Perante quem eu tremerei?

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F
O Senhor é minha luz e salvação

[Estrofe 2]
Dm                      Am
Ao Senhor eu peço apenas uma coisa
Bb              C
E é só isto que eu desejo
Dm                      Am
Habitar no santuário do Senhor
Bb              C  C#º
Por toda a minha vida
Dm                   C/E
Saborear a suavidade do Senhor
Bb   Gm       C7
E contemplá-lo no seu templo

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F
O Senhor é minha luz e salvação

[Estrofe 3]
Dm                      Am
Sei que a bondade do Senhor eu hei de ver
Bb          C  C#º
Na terra dos viventes
Dm                   C/E
Espera no Senhor e tem coragem,
Bb   Gm       C7
Espera no Senhor!

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas-2/salmo-26-27-o-senhor-e-minha-luz-e-salvacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5f3ec083-c196-530b-9c7a-2f325ecfcba8', '1d84ec40-2318-51f4-92db-2c6155306c19', 'comunhao', 10, 'adbd5602-5565-5f3c-bebe-f9f45d642a16', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3c81baae-826b-5bd0-b625-d23e6b304df0', 'Fica Conosco, Senhor', 'Pe. João Carlos', 'G', 'Tom: G

[Intro] G7M  C9/G  G7M  C9/G

[Primeira Parte]
   G                    G7M
Andavam pensando, tão tristes
    G6            Am  Am7M
De Jerusalém a Emaús
    Am7                 D
Os dois seguidores de Cristo
                C         G/B  D7/A
Logo após o episódio da cruz
    G                     G7M
Enquanto assim vão conversando
   G7                C
Jesus se chegou devagar
     Am                 D
De que vocês vão palestrando
         C         D          G  D7
E ao Senhor não puderam enxergar

[Refrão]
 G      G7M    G6    G
Fica conosco, Senhor
   Em                 Am  Dm/F
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Segunda Parte]
     G                 G7M
Não sabes então, forasteiro
   G6             Am  Am7M
Aquilo que aconteceu
      Am7            D
Foi preso Jesus nazareno
                  C      G/B  D7/A
Redentor que esperou Israel
     G                G7M
Os chefes a morte tramaram
    G7               C
Do Santo Profeta de Deus
   Am               D
O justo foi crucificado
       C        D       G  D
A esperança do povo morreu

[Refrão]
 G      G7M    G6    G
Fica conosco, Senhor
   Em                 Am  Dm/F
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Terceira Parte]
      G                G7M
Três dias enfim se passaram
     G6               Am  Am7M
Foi tudo uma doce ilusão
    Am7                   D
Um susto, as mulheres pregaram
                     C           G/B
Não encontraram Seu corpo mais, não
D7/A     G                  G7M
     Disseram que Ele está vivo
     G7                  C
Que disso souberam em visão
   Am                D
Estava o sepulcro vazio
        C          D         G  D
Mas do Mestre ninguém sabe, não

[Refrão]
 G      G7M    G6    G
Fica conosco, Senhor
   Em                 Am  Dm/F
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Interlúdio] G  C/G  A2  D6/A

[Quarta Parte]
   A                   A7M
Jesus foi então relembrando
      F#m                Bm  Bm7M
Pro Cristo na glória entrar
    Bm7               E7
Profetas já tinham falado
               D         A  E
Sofrimentos devia enfrentar
   A             A7M
E pelo caminho afora
   A7             D
Ardia-lhes o coração
   Bm                 E7
Falava-lhes das escrituras
    D         E      A  E
Explicando a Sua missão

[Refrão]
 A      A7M    A6    A
Fica conosco, Senhor
   F#m                Bm  Em/F#
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        A  D  E
Somos Teus seguidores também

[Quinta Parte]
    A                  A7M
Chegando afinal ao destino
   F#m/A             Bm  Bm7M
Jesus fez que ia passar
    Bm7               E7
Mas eles demais insistiram
                    D       A/C#  E7/B
Vem, Senhor, vem conosco ficar
    A               A7M
Sentado com eles à mesa
      A7                 D
Deu graças e o pão repartiu
     Bm                        E7
Dos dois foi tão grande a surpresa
        D           E          A  E
Jesus Cristo, o Senhor, ressurgiu

[Refrão]
 A      A7M    A6    A
Fica conosco, Senhor
   F#m                Bm  Em/F#
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       D         E        A  E
Somos Teus seguidores também

 A
Fica conosco, Senhor
   F#m                Bm  F#
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        F  G  A9
Somos Teus seguidores também', 'https://www.youtube.com/watch?v=tliXqsPJ6sM', 'Cifra Club', 'https://www.cifraclub.com.br/padre-joao-carlos/fica-conosco-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e8673977-bc53-56ae-b544-fc8ac0317f96', '1d84ec40-2318-51f4-92db-2c6155306c19', 'comunhao', 11, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('54031b47-1e1a-592f-ab6c-ea5b63c6c09b', '1d84ec40-2318-51f4-92db-2c6155306c19', 'comunhao', 12, '7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c03df182-a4d6-588b-a4d2-d9a905fba904', '1d84ec40-2318-51f4-92db-2c6155306c19', 'pos-comunhao', 13, '2ab83ec7-fd02-5403-a73c-5934a64ee00a', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Cantai ao Senhor', 'Vaninha', 'Em', 'Tom: Em

[Intro] Am  D/F#  G  Em
        Am7  B7  Em

    B7       Em              Am7
Cantai ao Senhor um cântico novo
             B7               Em
Cantai ao Senhor um cântico novo
                    E7      Am7
Cantai ao Senhor um cântico novo
            Em        B7     Em
Cantai ao Senhor, cantai ao Senhor

    B7      Em                  Am7
Porque Ele fez, Ele fará maravilhas
            B7               Em
Porque Ele fez, Ele fará maravilhas
                      E7      Am7
Porque Ele fez, Ele fará maravilhas
            Em        B7     Em
Cantai ao Senhor, cantai ao Senhor', 'https://www.youtube.com/watch?v=R7xTy_KzIGM', 'Cifra Club', 'https://www.cifraclub.com.br/vaninha/cantai-ao-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1b4fbb39-b4d9-56b6-84e6-532c5759ff84', '1d84ec40-2318-51f4-92db-2c6155306c19', 'pos-comunhao', 14, 'dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('03951817-aff6-549f-aa69-c1fd75867490', 'As Misericórdias do Senhor', 'Irmã Kelly Patrícia', 'C', 'Tom: C

[Intro] C  G  Dm  Am  C  G  F  G

[Refrão]
C        G     Dm     Am             F
As misericórdias do Senhor eternamente
       C                  F                   G
 eu cantarei, eu cantarei, eu cantarei (2x)

[Estrofe 1]
Em   Am          F                           G
Celebrai o Senhor porque Ele é bom,
Em          Am       F           G
Porque o seu amor é para sempre.

[Refrão]
C        G     Dm     Am             F
As misericórdias do Senhor eternamente
       C                  F                   G
 eu cantarei, eu cantarei, eu cantarei (2x)

[Estrofe 2]
F          G      C      Am   F            G              Am
A casa de Israel repita: "o seu amor é para sempre"
F          G       C      Am   F           G                Am
A casa de Aarão repita: "o seu amor é para sempre"
F          G                C       Am        F       G     Am    Am  G  G
Os que temem o Senhor repitam: "o seu amor é para sempre"', 'https://www.youtube.com/watch?v=7x7j2W-kpH4', 'Música Católica', 'https://www.musicacatolica.com.br/kellypatricia/cifra/kelly-patricia-as-misericordias-do-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b4c2f760-71c3-50b0-bb53-de808a499f75', '1d84ec40-2318-51f4-92db-2c6155306c19', 'pos-comunhao', 15, '03951817-aff6-549f-aa69-c1fd75867490', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('194be78d-62b7-5e94-bf97-73dd269e81a8', 'Tu És a Razão da Jornada', 'José Acácio Santana', 'D', 'Tom: D

[Intro] D7  G  A7  G  D
        D7  G  D  A7  D

[Estrofe 1]
    D              A7
Um dia escutei teu chamado
        Bm                A G D
Divino recado batendo no coração
      G                  D
Deixei deste mundo as promessas e
          A7                 G A D
Fui bem depressa no rumo da Tua mão!

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 2]
   D             A7
Os anos passaram ligeiro
          Bm                  A  G  D
Me fiz um obreiro do reino de paz e amor
    G                 D
Nos mares do mundo navego
                 A7                   G A D
E às redes me entrego, tornei-me teu pescador

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 3]
  D                A7
Embora tão fraco e pequeno
         Bm                     A    G  D
Caminho sereno com a força que vem de ti
    G                D
E a cada momento que passa
             A7                G A7 D
Revivo esta graça de ser teu sinal aqui

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim', 'https://www.youtube.com/watch?v=Cck20G-xgdI', 'Cifra Club', 'https://www.cifraclub.com.br/jose-acacio-santana/tu-es-razao-da-jornada/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f91a4c62-9afe-52f7-b5ff-6cd1d0ee8222', '1d84ec40-2318-51f4-92db-2c6155306c19', 'final', 16, '194be78d-62b7-5e94-bf97-73dd269e81a8', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('94060a0f-c82a-5864-8c17-08fb13476c31', 'Anunciaremos Teu Reino', 'Pe. José Weber / Cristóbal Halffter', 'G', 'Tom: G

[Refrão]
G      Em        Am       D
Anunciaremos teu reino Senhor!
    Bm       Em        Am  D   G
Teu Reino, Senhor! Teu reino!

[Estrofe 1]
G        Em          D       G        G7        C D
Reino de paz e de justiça! Reino de vida e verdade!
    Bm       Em          Am D G
Teu Reino, Senhor! Teu reino

[Estrofe 2]
G         Em       D        G           G7
Reino de amor e de graça! Reino que habita em nós
     C D         Bm       Em          Am D  G
Teus filhos! Teu reino, Senhor! Teu reino

[Estrofe 3]
G         Em       D         G         G7
Reino que sofre violência! Reino que não é deste
 C D         Bm       Em          Am D G
Mundo! Teu reino, Senhor! Teu reino

[Estrofe 4]
G         Em       D         G         G7
Reino que já começou! Reino que não terá fim!
     C D         Bm       Em          Am D  G
Teu Reino, Senhor! Teu reino', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/anunciaremos-teu-reino/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1e3274fc-2ed3-5d45-b7e2-e948e086babc', '1d84ec40-2318-51f4-92db-2c6155306c19', 'final', 17, '94060a0f-c82a-5864-8c17-08fb13476c31', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f9b50427-b27c-5258-bee0-c3698dcbd0b0', 'Ave Maria, Cheia de Graça', 'CNBB (Hinário Litúrgico)', 'Cm', 'Tom: Cm

[Intro]
Cm  F  Bb  Cm
Cm  F  Ab  Bb  Cm

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 1]
Cm        Gm     Cm
LOUVAI, É BOM CANTAR
         Gm    Cm
MERECE O NOSSO DEUS
      Gm    Cm
JERUSALÉM RENOVA
Eb         F      Gm
E JUNTA OS FILHOS SEUS
Cm       F     Cm
DOS CORAÇÕES FERIDOS
Fm           Gm       Cm
QUEM CUIDA É DEUS DOS CÉUS!

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 2]
Cm        Gm     Cm
SÃO QUANTAS AS ESTRELAS
         Gm    Cm
QUEM É QUE VAI SABER
      Gm    Cm
QUEM SABE O NOME DELAS
Eb         F      Gm
SÓ ELE TEM PODER
Cm       F     Cm
LEVANTA OS HUMILHADOS
Fm           Gm       Cm
OS MAUS VAI ABATER.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 3]
Cm        Gm     Cm
CANTAI A NOSSO DEUS
         Gm    Cm
AO SOM DE VIOLÕES
      Gm    Cm
COM NUVENS COBRE O CÉUS
Eb         F      Gm
E DESFAZ OS TORRÕES
Cm       F     Cm
E FAZ BROTAR NOS CAMPOS
Fm           Gm       Cm
AS ERVAS E OS FEIJÕES.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 4]
Cm        Gm     Cm
FORNECE O ALIMENTO
         Gm    Cm
ÀS AVES E ANIMAIS
      Gm    Cm
NA FORÇA DOS GUERREIROS
Eb         F      Gm
MEU DEUS NÃO SE COMPRAZ
Cm       F     Cm
QUEM TEME E NELE ESPERA
Fm           Gm       Cm
LHE AGRADA MUITO MAIS.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 5]
Cm        Gm     Cm
AO DEUS DO CÉU LOUVEMOS
         Gm    Cm
E AO QUE VEM CANTEMOS
      Gm    Cm
E AO DIVINO, ENTÃO
Eb         F      Gm
A NOSSA LOUVAÇÃO
Cm       F     Cm
OS TRÊS QUE SÃO UM DEUS
Fm           Gm       Cm
EXALTE O POVO SEU.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.', '', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1690-ave-maria-cheia-de-graca', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('921c94d3-c645-5fe6-9502-dadf674ee4fc', '1d84ec40-2318-51f4-92db-2c6155306c19', 'final', 18, 'f9b50427-b27c-5258-bee0-c3698dcbd0b0', 'Cm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1d84ec40-2318-51f4-92db-2c6155306c19'; -- deve dar 19

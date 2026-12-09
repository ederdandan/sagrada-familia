-- Repertório 2028-10-15 — 28º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/outubro/2028-10-15.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('41545870-52a7-5bcf-8166-9cce915abd87', '2028-10-15', '19:00', '28º Domingo do Tempo Comum', 'verde', '1ª Leitura: 2Rs 5,14-17 · Salmo: Sl 97(98),1.2-3ab.3cd-4 — refrão: O Senhor fez conhecer a salvação e às nações revelou sua justiça. · 2ª Leitura: 2Tm 2,8-13 · Evangelho: Lc 17,11-19') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3f5e0594-45a9-5145-8b7d-0ca833ba2aec', '41545870-52a7-5bcf-8166-9cce915abd87', 'entrada', 0, 'c033e8a9-501c-5b23-b3f4-b406f55d2d8a', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e913b134-093b-5767-bbf6-b52daec9cc8f', '41545870-52a7-5bcf-8166-9cce915abd87', 'entrada', 1, '47b30f1c-4c4d-5556-a43f-10f9a892fb93', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('38073e87-d832-5154-af2d-1c8f0fcb7d1a', '41545870-52a7-5bcf-8166-9cce915abd87', 'entrada', 2, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0327448f-6c47-5eb0-8de1-a8c2d095a2d0', '41545870-52a7-5bcf-8166-9cce915abd87', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cc94ccca-3304-54ff-85c8-f93129d8fc70', '41545870-52a7-5bcf-8166-9cce915abd87', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6ad29d7e-fbf1-5512-9f98-5c6316e86882', '41545870-52a7-5bcf-8166-9cce915abd87', 'oferendas', 5, '58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a8ac9c09-53fc-5867-87f4-59098bb1c1d1', '41545870-52a7-5bcf-8166-9cce915abd87', 'oferendas', 6, 'c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e73eb8d2-01ec-5d16-b563-6392d0703fb7', '41545870-52a7-5bcf-8166-9cce915abd87', 'oferendas', 7, 'ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9c83b247-1af4-563e-93f2-5c2c5b21ce03', '41545870-52a7-5bcf-8166-9cce915abd87', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('01873c0f-6871-5c8f-a4ca-a8fa3a08733f', '41545870-52a7-5bcf-8166-9cce915abd87', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d9e15839-8de0-50a3-a940-b7157220dbec', '41545870-52a7-5bcf-8166-9cce915abd87', 'comunhao', 10, 'adbd5602-5565-5f3c-bebe-f9f45d642a16', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('77770172-69b3-50ec-9d46-5d7fafae0e97', 'Com Amor Eterno Eu Te Amei', 'Irmã Míria T. Kolling', 'Em', 'Tom: Em

Refrão:
Em              G                 B7    Em               C              B7
Com amor eterno eu te amei, dei a minha vida por amor
E7      Am               B7               Em
Agora, vai, também ama o teu irmão
Am     Em                 B7               Em
Agora, vai, também ama o teu irmão

Estrofe 1:
D7                                                    G
Já não somos servos, mas os teus amigos
Am                          Em              F#7        B7  Em
à tua mesa nos sentamos pra comermos deste pão

Estrofe 2:
D7                                                 G
Que nossa amizade se estenda a todos
Am                        Em              F#7     B7   Em
pois o Cristo nos ensina que o amor é dom total

Estrofe 3:
D7                                                G
Terá recompensa até um copo d''água
Am                        Em           F#7         B7  Em
O amor que é verdadeiro se traduz em gesto e vida

Estrofe 4:
D7                                             G
Cristo, partilhando sua graça e vida
Am                           Em          F#7      B7        Em
quer que, unidos, a vivamos sempre entre os irmãos

Estrofe 5:
D7                                                G
Se permanecermos no amor de Cristo
Am                        Em               F#7        B7 Em
viveremos sua mensagem de esperança e alegria

Estrofe 6:
D7                                      G
O pão da alegria nos alimentou
Am                          Em              F#7        B7    Em
que ele seja nossa força e nos sustente a caminhada', 'https://www.youtube.com/watch?v=S2VqnBbQ9Is', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/com-amor-eterno-eu-te-amei/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('77fced74-f604-53c3-8194-e8bd00302356', '41545870-52a7-5bcf-8166-9cce915abd87', 'comunhao', 11, '77770172-69b3-50ec-9d46-5d7fafae0e97', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'Pão da Vida', 'Eliana Ribeiro', 'D', 'Tom: D

[Intro] D  G/D  Gm/D

D       A/D     G/D
Na comunhão, Jesus
         D
Se dá no pão
      G/D     D/F#         C/G  G/A  A/C#
O cordeiro imolado e refeição
D         A/D
Nosso alimento
    G/D        D
De amor e salvação
    G/D          D/F#         C/G  G/A  A/C#
Em torno deste altar somos irmãos

         D            G/D      A/D   D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C# D            G/D      A/D   D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A    A7  D
Dom de Deus, nosso redentor

[Solo] D  G/D  Gm/D

D        A/D
Toma e come
     G/D       D
Isto é o meu corpo
          G         D/F#         C/G  G/A  A/C#
Que do trigo se faz pão, é refeição
D          A/D
Na Eucaristia
   G/D              D
O Vinho de torna Sangue
      A/D G/D  D/F#      C/G  G/A
Verdadeira bebida, nossa alegria

  A/C#   D             G/D    A/D    D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D          G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C#    D          G/D    A/D    D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A   A7   D
Dom de Deus, nosso redentor

[Final] D  G/D  Gm/D', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5b469feb-9c4b-57a1-b6b8-c7e7ad66b529', '41545870-52a7-5bcf-8166-9cce915abd87', 'comunhao', 12, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9c89fef-154b-5ed5-9424-a00a48eb5930', '41545870-52a7-5bcf-8166-9cce915abd87', 'pos-comunhao', 13, 'dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1d513b2d-8d88-59e5-a486-737579cc955a', '41545870-52a7-5bcf-8166-9cce915abd87', 'pos-comunhao', 14, '03951817-aff6-549f-aa69-c1fd75867490', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('717fe022-0d9d-542a-bdbb-ca7e69301b01', 'Magnificat', 'Irmã Míria T. Kolling', 'D', 'Tom: D

[Refrão]
D           A/E     D/F# D
O Senhor fez em mim maravi---lhas,
  Am7   B7      Em Gm    D     A7      D
E santo é o seu no-me, e santo é o seu nome!
   G A7 D   Bm7   Em7 A7 D
Magnifi-cat!   Magnifi-cat!

[Estrofe 1]
       Bm         F#m       G   B7
Glorifica minha alma ao Senhor,
      Em       E7       G#º A7
De alegria eu exulto em Deus,
D          Am7 D7        G        Gm
Pois sobre mim quis derramar seu amor:
D        E7       A
Canto os louvores seus!

[Estrofe 2]
        Bm        F#m     G  B7
De sua serva ele viu a pobreza,
     Em     E7        G#º A7
E chamada serei de bendita,
D        Am7  D7    G      Gm
Feliz eu sou, amada pelo Senhor,
D          E7       A
Meu Deus e meu Salvador.

[Estrofe 3]
       Bm       F#m         G  B7
Seu amor para sempre se estende
      Em     E7           G#º A7
Sobre todos aqueles que o temem;
D       Am7  D7    G          Gm
É compaixão, misericórdia sem fim,
D        E7     A
Para com o povo seu!

[Estrofe 4]
     Bm        F#m        G  B7
Manifesta o poder do seu braço,
    Em        E7         G#º-A7
Orgulhosos, soberbos, dispersa,
D          Am7   D7         G        Gm
Derruba os maus, o humilde eleva aos céus:
D            E7      A
Senhor da história é Deus!

[Estrofe 5]
        Bm     F#m       G  B7
Deus sacia de bens os famintos,
       Em      E7        G#º A7
Mas despede os ricos sem nada;
D      Am7 D7       G        Gm
De coração acolhe o seu servidor,
D       E7          A
Fiel ao seu grande amor!

[Estrofe 6]
           Bm         F#m      G B7
Glória ao Deus dos pequenos e pobres,
       Em     E7      G#º A7
Que confiam a ele sua vida,
D          Am7 D7     G        Gm
Pois cumprirá sua promessa de paz,
D         E7     A
Por todas as gerações!

[Refrão]
D           A/E     D/F# D
O Senhor fez em mim maravi---lhas,
  Am7   B7      Em Gm    D     A7      D
E santo é o seu no-me, e santo é o seu nome!
   G A7 D   Bm7   Em7 A7 D
Magnifi-cat!   Magnifi-cat!', '', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/554-magnificat-irma-miria-kolling', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7f603863-9666-5b41-b3a5-7b569256e526', '41545870-52a7-5bcf-8166-9cce915abd87', 'pos-comunhao', 15, '717fe022-0d9d-542a-bdbb-ca7e69301b01', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('293491e8-04b0-502d-804c-0d33a700ea26', '41545870-52a7-5bcf-8166-9cce915abd87', 'final', 16, '194be78d-62b7-5e94-bf97-73dd269e81a8', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2b785d76-f206-5e76-b618-361fd68f1684', '41545870-52a7-5bcf-8166-9cce915abd87', 'final', 17, '94060a0f-c82a-5864-8c17-08fb13476c31', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('70fbd133-4058-5eea-ab46-53bd84fc8b32', '41545870-52a7-5bcf-8166-9cce915abd87', 'final', 18, 'f9b50427-b27c-5258-bee0-c3698dcbd0b0', 'Cm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '41545870-52a7-5bcf-8166-9cce915abd87'; -- deve dar 19

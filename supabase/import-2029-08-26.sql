-- Repertório 2029-08-26 — 21º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/agosto/2029-08-26.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('1995fd39-e181-5845-b46a-551b922d086f', '2029-08-26', '19:00', '21º Domingo do Tempo Comum', 'verde', '1ª Leitura: Js 24,1-2a.15-17.18b · Salmo: Sl 33(34) (R. 9a) — refrão: Provai e vede quão suave é o Senhor! · 2ª Leitura: Ef 5,21-32 · Evangelho: Jo 6,60-69') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ca6f8884-516a-5d24-ac6f-ce6373382cee', 'Vem e Segue-me', 'Gen Rosso', 'G', 'Tom: G

G           C                 G
Deixa que o mundo siga pela sua estrada,
         Bm           C           D/C
Deixa que o Homem retorne a sua casa.
        Em               C               G
Deixa que os outros conservem a sua riqueza.
      D   C          G         D  C          G
Mas tu, vem, vem e segue-me. Tuuu vem e segue-me.

         G            C             G
Deixa que o barco abra velas ao vento.
         Bm7           C           D/C
Deixa que encontre afeto quem segue o coração.
        Em               C               G
Deixa que da árvore caiam os frutos maduros.
      D   C          G         D  C          G
Mas tu vem, vem e segue-me. Tuuu vem e segue-me.

E                     A9       E               Bm    A9
E serás luz para os homens, e serás como sal da terra,
E                     A         E
no mundo deserto abrirás uma nova estrada. ( bis)

E           D/F#    E/G#     D/F#                  E
E por esta estrada vai.... vai...., e não te voltes para trás,
D/F#                  E/G#     D/F#                  E
e não te voltes para trás, e não te voltes para trás.', 'https://www.youtube.com/watch?v=wejieTO2_kE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-e-segue-me/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('61cbc35d-8c55-5d5d-b730-3633909d785c', '1995fd39-e181-5845-b46a-551b922d086f', 'entrada', 0, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c198f8a8-44b1-5b85-8fb2-99c20f367204', 'Tua Palavra', 'Pe. Zezinho, SCJ', 'F', 'Tom: F

   Dm       A   Dm
Eu vim para escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm       A   Dm
Eu gosto de escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm         A      Dm
Eu quero entender melhor
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm          A     Dm
O mundo ainda vai viver
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.', 'https://www.youtube.com/watch?v=orXD8NT0SUE', 'Cifra Club', 'https://www.cifraclub.com.br/liturgia-em-cancao/tua-palavra-senhor-eu-vim-para-escutar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9d6016c5-1997-550a-aeb5-4af03af2d58c', '1995fd39-e181-5845-b46a-551b922d086f', 'entrada', 1, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d9bebc86-f63f-5ce8-b028-36ea6d73da1f', '1995fd39-e181-5845-b46a-551b922d086f', 'entrada', 2, 'bf673894-80d4-5e25-9363-19ec5b35b634', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dcaa78b3-e537-55da-8477-813ddaabde89', '1995fd39-e181-5845-b46a-551b922d086f', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ccb85d28-b6d5-52e2-bc14-7ae8627c1537', '1995fd39-e181-5845-b46a-551b922d086f', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e79b76ff-c24d-5a01-a6af-29dbe9f86efe', '1995fd39-e181-5845-b46a-551b922d086f', 'oferendas', 5, 'ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6c3c7ea8-9b4a-5506-9302-b4d6d87c7d73', 'Ofertório', 'Maria do Rosário', 'Em', 'Tom: Em

[Primeira Parte]
Em                D    Em                        D
Venho, Senhor, oferecer   com esse vinho e esse pão
 C                       Em  Am        B7         Em.     C B7 Em
  Tudo que existe em meu ser   tudo que há em meu coração
                     D    Em                 Bm
Vejo agora em Teu altar     essa oferta de amor
  C                     Em   Am      B7           Em  A  B7
  Quero também Te consagrar    toda minha vida Senhor

[Refrão]
  E           G#m          C#m
E quando este pão for levantado
  F#m         A           B
E junto com o vinho consagrado
    E            E7      A          Am
Também as minhas mãos a Ti levantarei
  Em         B7           Em A B7
Entoarei louvores ao meu rei
  E           G#m          C#m
E quando este pão for levantado
  F#m         A           B
E junto com o vinho consagrado
    E            E7      A          Am
Também as minhas mãos a Ti levantarei
  Em         B7           Em C B7 Em
Entoarei louvores ao meu rei', 'https://www.youtube.com/watch?v=s2sLrx9JX78', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/venho-senhor-oferecer/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('86acc6cf-a61f-56a4-bbe2-19a952569efe', '1995fd39-e181-5845-b46a-551b922d086f', 'oferendas', 6, '6c3c7ea8-9b4a-5506-9302-b4d6d87c7d73', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'Recebe, Senhor, Nossa Vida', 'Eliana Ribeiro (Ofertório JMJ Rio 2013)', 'C', 'Tom: C
Intro: C  Am7  Dm7  G7

[Estrofe 1]
  C
É teu o que somos
                  Am7
E tudo que temos, ó Senhor
    Dm7
Pra reconhecer
               G7
Que só tu és o Salvador
C                   Am7
Pra retribuir e ofertar
Dm7
Com o pão e o vinho
      G                F
Nossa vida em teu altar

[Refrão]
C
Recebe Senhor nossa vida,
Am7         F
Palavras e ações
C
Seguimos fazendo discípulos
   Am7        F
Em todas as nações
  Dm7
Recebe Senhor nossa oferta
F
É de coração
Dm7
E com todo amor,
      Fm        C   Am7 C Am7
Somos teus, ó Senhor

[Estrofe 2]
C
Nós somos teus,
                 Am7
Somos milhões de mil lugares
Dm7
Jovens na igreja
              G7
Uma só fé nos corações
C
Recebe nosso sim
        Am7
E compromisso
Dm7
De fazer discípulos
      G              F
Entre todas as nações
[Refrão]

[Estrofe 3]
C
A alegria
                    Am7
Nos nossos sonhos e atitudes
Dm7
Toda energia
               G7
Do nosso ser e nosso amor
C
Recebe nossa fé
       Am7
E juventude
Dm7
Oferendas vivas
         G         F
Do teu altar Senhor
[Refrão]

[Estrofe 4]
C
Nessa jornada
           Am7
Buscando a tua vontade
Dm7
No santuário
              G7
Do nosso Cristo Redentor
C
Recebe a tua igreja
      Am7
Em unidade
Dm7
Culturas tão diversas,
    G            F
Uma só identidade
[Refrão]

[Estrofe 5]
C
Todos os frutos
                 Am7
De nosso esforço e trabalho
Dm7
Oferecemos com o vinho
  G7
E com o pão
C
Juntos de mãos dadas
       Am7
Com a igreja
Dm7
Plantamos semente
     G7          F
Pra evangelização
[Refrão]', 'https://www.youtube.com/watch?v=aTItDWL3xBU', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/191-recebe-senhor-nossa-vida-eliana-ribeiro', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('12bbd67f-49bc-5a27-b09b-3802e0d5ddcf', '1995fd39-e181-5845-b46a-551b922d086f', 'oferendas', 7, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a6c51cba-c550-5579-a4bf-5bc365af9e78', '1995fd39-e181-5845-b46a-551b922d086f', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e10630ba-ef7d-5088-8a1a-839237ee3d3b', '1995fd39-e181-5845-b46a-551b922d086f', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d5a2ecd5-7308-5eef-b9e4-0332d130b8d3', 'A Quem Iremos, Senhor?', 'Pe. José Weber', 'E', 'Tom: E

[Refrão]
  E     C#m      A
A QUEM IREMOS, SENHOR?
  F#m   B        B7
A QUEM IREMOS, SENHOR?
   E         C#7             F#m
SÓ TU TENS PALAVRAS DE VIDA ETERNA!
   B7         F#m7     B7    E
SÓ TU TENS PALAVRAS DE VIDA ETERNA! (BIS)

[Estrofe 1]
        E            B            F#m
1. BENDIREI O SENHOR DEUS EM TODO TEMPO,
       F#m6       B               E
SEU LOUVOR ESTARÁ SEMPRE EM MINHA BOCA.
      E          B        F#m
MINHA ALMA SE GLORIA NO SENHOR,
    A          B7           E
QUE OUÇAM OS HUMILDES E SE ALEGREM!

[Estrofe 2]
     E            B             F#m
2. COMIGO ENGRANDECEI AO SENHOR DEUS,
    F#m6        B            E
EXALTEMOS TODOS JUNTOS O SEU NOME!
         E              B              F#m
TODAS AS VEZES QUE O BUSQUEI, ELE ME OUVIU,
     A          B7         E
E DE TODOS OS TEMORES ME LIVROU.

[Estrofe 3]
         E          B         F#m
3. CONTEMPLAI A SUA FACE E ALEGRAI-VOS,
        F#m6         B           E
E VOSSO ROSTO NÃO SE CUBRA DE VERGONHA!
         E            B             F#m
ESTE INFELIZ GRITOU A DEUS, E FOI OUVIDO,
      A           B7            E
E O SENHOR O LIBERTOU DE TODA ANGÚSTIA.

[Estrofe 4]
          E             B       F#m
4. QUAL O HOMEM QUE NÃO AMA SUA VIDA,
     F#m6        B            E
PROCURANDO SER FELIZ TODOS OS DIAS?
 E           B            F#m
AFASTA-TE DO MAL E FAZE O BEM!
          A             B7           E
PROCURA A PAZ E VAI COM ELA EM SEU CAMINHO!', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/a-quem-iremos-senhor-jose-weber/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2222c1f9-920a-5180-b5c0-d67bd904688a', '1995fd39-e181-5845-b46a-551b922d086f', 'comunhao', 10, 'd5a2ecd5-7308-5eef-b9e4-0332d130b8d3', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('07d9e7f1-648e-5217-8d11-1a852ac5a307', '1995fd39-e181-5845-b46a-551b922d086f', 'comunhao', 11, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'Eu Sou a Videira', 'Marcelo Oliveira', 'D', 'Tom: D

[Intro] D9  F#m  G  A4  A

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 1]
Bm        A
Arrancastes do Egito esta videira,
   G           D
E expulsastes as nações para plantá-la;
Bm        A
Diante dela preparastes o terreno,
   G        A4      A
Lançou raízes e encheu a terra inteira.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 2]
Bm        A
Os montes recobriu com sua sombra,
   G           D
E os cedros do Senhor com os seus ramos;
Bm        A
Até o mar se estenderam seus sarmentos,
   G        A4      A
Até o rio os seus rebentos se espalharam.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 3]
Bm        A
Foi a vossa mão direita que a plantou;
   G           D
Protegei-a e ao rebento que firmastes!
Bm        A
E aqueles que a cortaram e a queimaram,
   G        A4      A
Vão perecer ante o furor de vossa face.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 4]
Bm        A
Pousai a mão por sobre o vosso protegido,
   G           D
O filho do homem que escolhestes para vós!
Bm        A
E nunca mais vos deixaremos, Senhor Deus!
   G        A4      A
Dai-nos vida, e louvaremos vosso nome!

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!', 'https://www.youtube.com/watch?v=9kTyK2YwqiM', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/eu-sou-a-videira-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c360b506-101c-5f3b-ade5-4b9f4bfc295c', '1995fd39-e181-5845-b46a-551b922d086f', 'comunhao', 12, 'fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bb9b25ff-b48c-5d07-95a8-602126832be5', 'A Voz do Meu Senhor', 'Pe. Zezinho', 'C', 'Tom: C

C                   F     E7      Am    F             C   F     Dm       G7    C
A voz do meu Senhor feriu meu coração / E me fez inquieto por meu povo e minha fé

C             F             E7     Am     F          C     F   G7      C G7 C
Vesti sorriso e dor e me tornei cristão / Dividi meu teto com Jesus de Nazaré

Refrão:
E7          Am   G7           C     E7       Am        G7            C
Nesta santa mesa vim partir o pão / Corpo de Jesus meu Deus e meu irmão /
F        C     F           C G7 C
Na eucaristia vivo a minha vocação.

Nós somos por amor o povo de Jesus / Vamos todos juntos carregar a nossa cruz
Leigos no Senhor, padres ou irmãos / Ou religiosas a cumprir nossa missão
Se Cristo nos chamou, melhor é não fugir / A felicidade é salário do servir
E quem disser um não à voz interior / Vai sentir saudade dos carinhos do Senhor', 'https://www.youtube.com/watch?v=_7ea6l0nRnw', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/a-voz-do-meu-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f6358764-2c3d-5c5d-be51-5190c706af28', '1995fd39-e181-5845-b46a-551b922d086f', 'pos-comunhao', 13, 'bb9b25ff-b48c-5d07-95a8-602126832be5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b4bd9d9-934b-5636-93d6-f76eb1d885ef', '1995fd39-e181-5845-b46a-551b922d086f', 'pos-comunhao', 14, '6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c6a519e0-899f-5dc8-95b5-818ee9e64f80', '1995fd39-e181-5845-b46a-551b922d086f', 'pos-comunhao', 15, 'dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3d8e9e61-779f-5ed0-b055-c5962238fc26', '1995fd39-e181-5845-b46a-551b922d086f', 'final', 16, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('049b1990-8989-5e01-b6df-e7db96cb39f7', 'Eu Confio em Vós', 'Pe. Reginaldo Manzotti', 'G', 'Tom: G

Intro: Am7 D Bm E D/F# E/G# C7+ Cm7+ F#º G C/D

G
Ó sangue e água
    C/G             C/D   D/C  Bm
Que jorra do peito aberto de Jesus
     Am             C/D    D/C   G   C/E D
Como fonte de misericórdia para nós
G            Em
Eu em Vós confio
Am    D       G     C/D D
Eu confio em Vós

G
Ó sangue e água
    Am              C/D   D/C  Bm Esus4 Em
Que jorra do peito aberto de Jesus
     Am             C/D    D/C   G   Am9 D
Como fonte de misericórdia para nós
G            Em
Eu em Vós confio
Am    D      G     C/E D/F#
Eu confio em Vós

      G          G/B        C           Cm
Lá no alto do calvário Este Deus crucificado
       G/D        Em       Am   D Ebº
Já nos tinha resgatado no amor
     Em       G/D      C            Cm
O cordeiro imolado, no peito transpassado
  G     Em         Am   D Ebº
A Misericórdia jorrou.

1ª VEZ:
----------
      Em         Eb5+       G/D      A/C#
Nesta fonte buscarei e água viva beberei
         G               Am  D   G	 Ebº
Em vosso santo sangue me purificarei
      Em         G/D        C        Cm
Nesta fonte buscarei e água viva beberei
         G/D             C/D D   G	 C/D
Em vosso santo sangue me purificarei

2ª VEZ:
----------
      Em         Eb5+       G/D      A/C#
Nesta fonte buscarei e água viva beberei
         G               Am  D   G	 Ebº
Em vosso santo sangue me purificarei
      Em         G/D      C        Cm
Nesta fonte buscarei água viva beberei
         G               C/D  D/C Bm  Esus4 E/D
Em vosso santo sangue me purificarei
         C7+             Am   D  G/B     Am7  C/D  G
Em vosso santo sangue me purificarei

  G    C            Bm Em
Jesus, eu confio em Vós.
  G    C     C/D    G   C/D D
Jesus, eu confio em Vós.
  G    C            Bm Em
Jesus, eu confio em Vós.
  G    C     C/D    G  C/E D/F#
Jesus, eu confio em Vós.

  G                     Bm        Am      D   G
Derrama sobre todos os jovens	A vossa misericórdia
  Em               Bm       C7+     D    G
Derrama sobre as famílias A vossa misericórdia
  G                    Bm     Am      D    G
Derrama sobre toda a Igreja A vossa misericórdia
  Em          Bm          Am      D   G	      Ebº
Derrama sobre todos nós A vossa misericórdia', 'https://www.youtube.com/watch?v=jGFYuas42FU', 'Música Católica', 'https://www.musicacatolica.com.br/padrereginaldomanzotti/cifra/padre-reginaldo-manzotti-eu-confio-em-vos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bd86ca44-a654-59fd-bee9-1b6b839161a2', '1995fd39-e181-5845-b46a-551b922d086f', 'final', 17, '049b1990-8989-5e01-b6df-e7db96cb39f7', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('926a760c-fa44-518c-bf2c-2f2f7fa69841', 'Vem, Vem, Vem, Espírito Santo', 'Lara Gaya', 'G', 'Tom: G

[Primeira Parte]
 G         Em7           C
Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
D7  G         Em7           C
   Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
 G         Em7           C
Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
D7  G         Em7           C
   Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer

( G7 )

[Refrão]
             C              D/C
Quero abandonar-me em seu amor
       B7                      Em
Encharcar-me em seus rios, Senhor
      C            D              Dm7
Derrubar as barreiras em meu coração
G7              C              D/C
   Quero abandonar-me em seu amor
       B7                      Em
Encharcar-me em seus rios, Senhor
      C            D7             G  D7
Derrubar as barreiras em meu coração', 'https://www.youtube.com/watch?v=GCSBX4PDTAA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-vem-vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6aa715b7-1033-5ade-9b5e-c4798b2bf6ba', '1995fd39-e181-5845-b46a-551b922d086f', 'final', 18, '926a760c-fa44-518c-bf2c-2f2f7fa69841', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1995fd39-e181-5845-b46a-551b922d086f'; -- deve dar 19

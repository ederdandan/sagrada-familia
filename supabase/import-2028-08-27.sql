-- Repertório 2028-08-27 — 21º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/agosto/2028-08-27.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('2f17a01f-2940-535c-9060-8635ec6455b8', '2028-08-27', '19:00', '21º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 66,18-21 · Salmo: Sl 116(117) — refrão: Proclamai o evangelho a toda criatura! · 2ª Leitura: Hb 12,5-7.11-13 · Evangelho: Lc 13,22-30') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43f567b4-0826-5ec3-8743-f79539cca6a8', '2f17a01f-2940-535c-9060-8635ec6455b8', 'entrada', 0, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'Eis-me aqui, Senhor', 'Pe. Pedro Brito Guimarães / Frei Fabreti', 'E', 'Tom: E

Refrão:
E
Eis-me aqui Senhor!
A            E B
Eis-me aqui Senhor!
E              A            B7           E
Pra fazer Tua Vontade pra viver do Teu Amor
               A                         B7
Pra fazer Tua Vontade pra viver do Teu amor
                E
Eis-me aqui Senhor!

E                A             B7
O Senhor é o Pastor que me conduz
                   E      G#m  C#m
Por caminhos nunca vistos me enviou
                    F#m           B7
Sou chamado a ser fermento sal e luz
                  E    A     B7
E por isso respondi: aqui estou!
(refrão)

E                A             B7
Ele pôs em minha boca uma canção
              E         G#m   C#m
Me ungiu como profeta e trovador
                    F#m           B7
Da história e da vida do meu povo
                  E   A     B7
E por isso respondi: aqui estou!
(refrão)

E                A             B7
Ponho a minha confiança no Senhor
                 E        G#m   C#m
Da esperança sou chamado a ser sinal
                    F#m           B7
Seu ouvido se inclinou ao meu clamor
                  E   A     B7
E por isso respondi: aqui estou!
(refrão)

Variação nas estrofes (opcional):
                 C           D
E por isso respondi: aqui estou!', 'https://www.youtube.com/watch?v=ksHn2iZwlkY', 'Música Católica', 'https://www.musicacatolica.com.br/cantosmissa/cifra/eis-me-aqui-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9b8ff3e2-6e0d-5a0f-8857-a28ac44d64d5', '2f17a01f-2940-535c-9060-8635ec6455b8', 'entrada', 1, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0cca96c5-3a68-574b-a263-390cabc17a80', '2f17a01f-2940-535c-9060-8635ec6455b8', 'entrada', 2, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('244a5e61-83c8-52ae-bedb-e49b5b2a8a4d', '2f17a01f-2940-535c-9060-8635ec6455b8', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('256b0ac9-14c3-567f-b8f3-d0aa933f1fb0', '2f17a01f-2940-535c-9060-8635ec6455b8', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('38d37ad9-eeda-5c9d-9d08-141de7845361', '2f17a01f-2940-535c-9060-8635ec6455b8', 'oferendas', 5, 'ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e5fcaf76-aa78-51ed-ab13-3d03cfc7b3d6', '2f17a01f-2940-535c-9060-8635ec6455b8', 'oferendas', 6, '6c3c7ea8-9b4a-5506-9302-b4d6d87c7d73', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a67aab21-41c9-59ec-b260-d7bf9203fd47', '2f17a01f-2940-535c-9060-8635ec6455b8', 'oferendas', 7, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6d025a5c-ada5-5455-a06b-83ef4eb443a0', '2f17a01f-2940-535c-9060-8635ec6455b8', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b38d5cfc-54fa-5d9f-923b-eb9e0c0fba0a', '2f17a01f-2940-535c-9060-8635ec6455b8', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0f951dc-8ca5-5e1f-bcad-85e2b7159388', '2f17a01f-2940-535c-9060-8635ec6455b8', 'comunhao', 10, 'd5a2ecd5-7308-5eef-b9e4-0332d130b8d3', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('99cfbe05-31a1-5c1c-ba04-079a6acd8148', 'É Bom Estarmos Juntos', 'Ir. Míria T. Kolling', 'Bb', 'Tom: Bb

Bb        A7    Dm      Eb   F        Bb
1. É bom estarmos juntos à mesa do Senhor
    C7          F      C7    C7/G    F
E unidos na alegria, partir o Pão do Amor
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

   Bb      A7     Dm        Eb    F     Bb
2. Embora sendo muitos, é um o nosso Deus
    C7           F         C7              F
Com Ele, vamos juntos, seguindo os passos seus
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

    Bb       A7 Dm       Eb    F      Bb
3. Formamos a Igreja, o Corpo do Senhor
       C7          F      C7          F
Que em nós o mundo veja a luz do seu amor
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

       Bb          A7  Dm       Eb      F       Bb
4. Foi Deus quem deu outrora ao povo o pão do céu
  C7          F    C7            F
Porém, nos dá agora o próprio Filho seu
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

    Bb       A7      Dm        Eb        F    Bb
5. Será bem mais profundo o encontro: a comunhão
    C7          F     C7            F
Se formos para o mundo sinal de salvação
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

     Bb       Am  Dm   Eb     F      Bb
6. Nossa Eucaristia ajude a sustentar
     C7           F     C7            F
Quem quer no dia-a-dia o amor testemunhar
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão', 'https://www.youtube.com/watch?v=aM1wWNKjt3Q', 'Cifras.com.br', 'https://www.cifras.com.br/cifra/irma-miria-t-kolling/e-bom-estarmos-juntos', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8e26f6fa-dce2-5de0-a6dd-9bd651283f8c', '2f17a01f-2940-535c-9060-8635ec6455b8', 'comunhao', 11, '99cfbe05-31a1-5c1c-ba04-079a6acd8148', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d8fbff59-ca44-597d-a772-834157d75969', 'Vós Sois o Caminho, a Verdade e a Vida', 'Pe. Arcanjo Vigne', 'C', 'Tom: C

[Intro] Am  Em  F  C
        Dm  C/G  G7  C4  C

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Primeira Parte]
     Am         Em
Nós somos caminheiros
     F               C
Que marcham para os céus
   F         C         Dm           G
Jesus é o caminho que nos conduz a Deus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Segunda Parte]
    Am          Em
Da noite da mentira
      F            C
Das trevas para a luz
     F          C        Dm          G
Busquemos a verdade, verdade é só Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Terceira Parte]
   Am        Em
Pecar é não ter vida
   F             C
Pecar é não ter luz
     F            C
Tem vida só quem segue
    Dm          G
Os passos de Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Quarta Parte]
   Am             Em
Jesus, verdade e vida
    F           C
Caminho que conduz
   F            C
As Igreja peregrina
     Dm            G
Que marcha para a luz

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Final] F  G7  C', 'https://www.youtube.com/watch?v=qxXb6sMiF3Q', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vos-sois-caminho/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a05801b2-6391-507b-99fe-05324c1e7d80', '2f17a01f-2940-535c-9060-8635ec6455b8', 'comunhao', 12, 'd8fbff59-ca44-597d-a772-834157d75969', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4499ffb7-5880-5336-b22f-9f356ba7d891', '2f17a01f-2940-535c-9060-8635ec6455b8', 'pos-comunhao', 13, 'bb9b25ff-b48c-5d07-95a8-602126832be5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8f1531d1-90a9-5ab1-9b7c-5de56fb91aef', '2f17a01f-2940-535c-9060-8635ec6455b8', 'pos-comunhao', 14, '6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c3cd3e8e-4892-5cb3-ad4f-b7b8c7721523', '2f17a01f-2940-535c-9060-8635ec6455b8', 'pos-comunhao', 15, 'dbb0fac3-0918-59c7-9605-9acb188b51d2', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8b7ac9c7-c458-50d7-afa6-7aaa2bc09ee4', '2f17a01f-2940-535c-9060-8635ec6455b8', 'final', 16, '926a760c-fa44-518c-bf2c-2f2f7fa69841', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'Ide por Todo o Mundo', 'Renato Caron', 'C', 'Tom: C
[Estrofe 1]
   C                 Em        Am          G
1. Ide por todo o universo meu Reino anunciar
C                Em           Am          F
Dizei a todos os povos que eu vim pra salvar
F                  G                 C
Quero que todos conheçam a luz da verdade
Dm                   G7             C
Possam trilhar os caminhos da felicidade

[Refrão]
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G         C
Estarei convosco e serei vossa luz na missão

[Estrofe 2]
    C                 Em        Am            G
2. Vós sois os meus mensageiros e meus missionários
C               Em        Am        F
Ide salvar o meu povo de tantos calvários
F               G                  C
Minha verdade liberta e a vida promove
Dm              G7                   C
Meu Evangelho ilumina e as trevas remove

[Refrão]
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G       C
Estarei convosco e serei vossa luz na missão

[Estrofe 3]
      C             Em        Am         G
3. Eu anunciei o meu Reino na cruz e no templo
C                 Em        Am          F
Dei minha vida por todos, deixei meu exemplo
F                    G                C    Am
Quem por amor der a vida, será meu amigo
Dm              G7               C
E na riqueza do Pai terá parte comigo

[Refrão]
C7        F             G               C       C9
Ide anunciar minha paz, ide sem olhar para trás
Am          Dm                  G       C
Estarei convosco e serei vossa luz na missão', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/ide-por-todo-o-mundo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('017d98fc-d085-53d7-bc52-acf9fcc31aa9', '2f17a01f-2940-535c-9060-8635ec6455b8', 'final', 17, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8704f379-152e-501d-8889-7ddcef422c33', 'Eu Creio Num Mundo Novo', 'Pe. Geraldo Pennock', 'E', 'Tom: E

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 1]
    B7             E           B7       E
Em toda pequena oferta,  na força da união
        A                E    F#           B7
No  pobre  que  se  liberta Eu  vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 2]
     B7              E         B7            E
Na mão que foi estendida, no dom da libertação
A               E         F#         B7
Nascendo uma nova vida, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 3]
      B7         E         B7            E     B7
Nas flores oferecidas e quando se dá perdão
      A           E           F#         B7
Nas dores compadecidas, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 4]
      B7               E          B7                 E
Nos homens que estão unidos/ com outros, partindo o pão
    A         E
Nos fracos fortalecidos
     F#         B7
Eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!', 'https://www.youtube.com/watch?v=8SwkZ_1DYJ4', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-creio-num-mundo-novo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05e06e55-2bdf-5fd7-be3c-cfec9a334c83', '2f17a01f-2940-535c-9060-8635ec6455b8', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '2f17a01f-2940-535c-9060-8635ec6455b8'; -- deve dar 19

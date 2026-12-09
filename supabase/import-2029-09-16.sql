-- Repertório 2029-09-16 — 24º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/setembro/2029-09-16.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('7c7eb62c-3a88-5955-8370-89f548998d01', '2029-09-16', '19:00', '24º Domingo do Tempo Comum', 'verde', '1ª Leitura: Eclo 27,33-28,9 · Salmo: Sl 102(103) — refrão: O Senhor é bondoso, compassivo e carinhoso. · 2ª Leitura: Rm 14,7-9 · Evangelho: Mt 18,21-35') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('daf32ec9-b60b-5c7a-b1dc-2f2fe36d7cbc', 'Convertei-vos, Voltai a Mim!', 'Pe. Ney Brasil Pereira', 'D', 'Tom: D

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!

[Verso 1]
   Bm           A              D
A morte do pecador não me compraz
      Bm         Em             F#m
Mas a sua conversão traz-me alegria
     D           Bm           F#m
Afastai-vos do caminho que seguis
 D6     G         Em7        A    Am A7
Porque hás de perecer, ó Israel!

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!

[Verso 2]
     Bm            A           D
Não mais te mostrarei o meu furor
    Bm         Em            F#m
Israel não é eterno o meu rancor
     D           Bm         F#m
Reconhece tão somente a tua falta:
D6  G              Em7            A     Am A7
Infiel foste ao Senhor que é teu Deus!

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!

[Verso 3]
    Bm           A        D
Eu vos reconduzirei até Sião
          Bm              Em      F#m
Tereis pastores segundo o meu coração
      D           Bm         F#m
E, então, derramarei o meu espírito
D6     G         Em7           A    Am A7
Sobre cada um de vós o infundirei!

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!', 'https://www.youtube.com/watch?v=8DPnjnaQPec', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/convertei-vos-voltai-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('da5b2fce-8cf6-5516-bf4b-1c4a0a0cd384', '7c7eb62c-3a88-5955-8370-89f548998d01', 'entrada', 0, 'daf32ec9-b60b-5c7a-b1dc-2f2fe36d7cbc', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c5aae7e7-4488-57e9-9da5-0457c9d4343b', 'Volta, meu povo, ao teu Senhor', 'Pe. José Weber', 'C', 'Tom: C
[Intro] Am  Dm  G  C  Am  Dm  G

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)
( Dm  G7  C )

[Estrofe 1]
Am        Em Am
1. Se confessas teu pecado
G            Am
Ele é justo e compassivo
F
Cantarás purificado
Dm                 G7
Os louvores do Deus vivo

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)

[Estrofe 2]
Am           Em  Am
2. Nossas vidas tão dispersas
G            Am
Nosso Deus as juntará
F
E seremos novo povo
Dm                 G7
Ele nos renovará

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)

[Estrofe 3]
Am           Em  Am
3. Se voltares ao Senhor
G            Am
Ele a ti se voltará
F
Pois imenso é seu amor
Dm                 G7
E jamais se acabará

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)', 'https://www.youtube.com/watch?v=f2UU8uceGQo', 'Cifra Club', 'https://www.cifraclub.com.br/cf-2014/volta-meu-povo-ao-teu-senhor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('736afda3-302d-5910-9f22-7f9a0d4f2e4f', '7c7eb62c-3a88-5955-8370-89f548998d01', 'entrada', 1, 'c5aae7e7-4488-57e9-9da5-0457c9d4343b', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f93ccb3b-9f10-5fda-b287-605f9ab19281', '7c7eb62c-3a88-5955-8370-89f548998d01', 'entrada', 2, 'b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7277eda4-4dea-5637-82f3-135ffa7f341a', '7c7eb62c-3a88-5955-8370-89f548998d01', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('216a6059-83cf-55e3-8837-d7999c215886', '7c7eb62c-3a88-5955-8370-89f548998d01', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9d3015fe-9f64-5f3f-ac11-fd017a707adc', 'Purifica-me, Senhor', 'Pe. João Carlos', 'C', 'Tom: C
[Intro] C  F

C           Am
Purifica-me, Senhor
Dm
Nas tuas águas
G       G7
Purifica-me, Senhor
C    G7
Com o fogo santo
C
Para então cantar
Am       Dm
Para proclamar o teu louvor
G          G7          C
Para bendizer e engrandecer o teu amor
C       C7         F
Para publicar as tuas maravilhas
G/C
Com teu espírito
G7        C
Purifica-me, Senhor

C           Am
Renova-me, Senhor
Dm
Nas tuas águas
G       G7
Renova-me, Senhor
C    G7
Com o fogo santo
C           C7    F       G/C
Para então cantar, com teu espírito
G7        C
Renova-me, Senhor

( G/A  A7 )
D           Bm
Consagra-me, Senhor
Em
Nas tuas águas
A      A7
Consagra-me, Senhor
D    A7
Com o fogo santo
D
Para então cantar
Bm         Em
Para proclamar o teu louvor
A             A7       D
Para bendizer e engrandecer o teu amor
D7           G
Para publicar as tuas maravilhas
A/D       A       D    D/F#   G
Com teu espírito   Consagra-me, Senhor
A/D       A       D
Com teu espírito   Consagra-me, Senhor', 'https://www.youtube.com/watch?v=LM9gl_SXO0M', 'Cifra Club', 'https://www.cifraclub.com/pe-joao-carlos/purifica-me/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ea70c5f9-6565-5f87-a050-ee3b47813e26', '7c7eb62c-3a88-5955-8370-89f548998d01', 'oferendas', 5, '9d3015fe-9f64-5f3f-ac11-fd017a707adc', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7ed72517-3265-59d6-9345-6cb0a60b2a77', '7c7eb62c-3a88-5955-8370-89f548998d01', 'oferendas', 6, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('472943a5-ef5b-57b3-945e-8c4fcb553543', '7c7eb62c-3a88-5955-8370-89f548998d01', 'oferendas', 7, '00152014-fb58-5c06-aa26-718e57333542', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a771fc41-332d-5167-bd91-aaa9cf5e5316', '7c7eb62c-3a88-5955-8370-89f548998d01', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0f059fc9-f128-5af5-b151-acd6f2ccb29c', '7c7eb62c-3a88-5955-8370-89f548998d01', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('149bd36a-4b54-5ec8-a0fa-559fabbe5f19', 'Deus É Rico em Misericórdia', 'Frei Telles Ramon / Adenor Leonardo Terra', 'Bm', 'Tom: Bm
[Estrofe 1]
      Bm    E     Bm             E         F#  B7
1. Deus é rico em misericórdia. Seu amor é grande, sim, por nós
    Em  A       Em          Am     C       F#
Das amarras da antiga morte / Nos livrou, pois ouve nossa voz
    Bm   E         Bm           E       F#  B7
Este amor está em Jesus Cristo / Que por nós morreu e ressurgiu
   Em    A          Em        Am    C        F#
À direita de Deus Pai se encontra / E do céu as portas nos abriu

[Refrão]
   B       C#m      F#
Este é o amor de Deus por nós
E    D#m    C#m           G#m
Caminha conosco!   Visita seu povo!
 E    F#    B
Amor de Deus por nós!

[Estrofe 2]
       Bm     E       Bm         E    F#     B7
2. Quando o povo andou em maus caminhos / Praticando a infidelidade
   Em   A       Em        Am   C       F#
Deus envia os seus mensageiros / Para conduzi-los à verdade
    Bm   E      Bm          E    F#   B7
Mas em nada adianta o envio / E vem logo a escravidão
   Em    A       Em        Am   C   F#
O amor de Deus nunca se cansa / Promovendo a libertação

[Refrão]

[Estrofe 3]
      Bm      E        Bm             E    F#  B7
3. "Qual serpente no deserto, um dia, / Que Moisés ao povo levantou
   Em    A      Em            Am  C       F#
É preciso que o Filho d'' Homem / Mostre ao mundo todo o seu amor
    Bm     E        Bm           E       F#    B7
Os que creem terão a vida eterna / Pois é esta a minha missão
    Em     A       Em       Am    C       F#
Dar a vida em abundância a todos / E livrá-los da condenação"

[Refrão]

[Estrofe 4]
    Bm   E        Bm            E     F#   B7
4. Ó Jerusalém, cidade santa / És perfeita em tudo, na unidade
   Em    A       Em         Am    C          F#
Para lá acorre toda gente; / Que o Senhor de seu louvor se agrade
     Bm    E       Bm            E     F#   B7
E este canto se repita sempre / A Deus que nos dá a salvação
    Em      A        Em        Am    C       F#
Que nos deu seu Filho, Jesus Cristo, / Nossa vida e ressurreição', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/deus--rico-em-misericordia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('343970bf-b40a-5f37-bd8f-30122abbdc25', '7c7eb62c-3a88-5955-8370-89f548998d01', 'comunhao', 10, '149bd36a-4b54-5ec8-a0fa-559fabbe5f19', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('57e76463-b3c7-597d-a049-7ade2bba8c19', 'Provai e vede quão suave é o Senhor', 'Flávio Cardoso Matias', 'C', 'Tom: C

[Refrão]
         C           F          C (C4 C)
Provai e vede quão suave é o Senhor!
         F            G          C F/G
Provai e vede quão suave é o Senhor!

[Estrofe 1]
      C           C/E            F   (F4 F)
Bendirei o Senhor Deus em todo o tempo
       C           F               G
Seu louvor estará sempre em minha boca
       F         E7       Am  Am/G
Minha alma se gloria no Senhor
    D7         C/E   D/F#   G7
Que ouçam os humildes e se alegrem!
( G/F  Em7  G/D )

[Estrofe 2]
  C            C/E           F  (F4 F)
Comigo engrandecei ao Senhor Deus
     C           F           G
Exaltemos todos juntos o seu nome!
          F              E7            Am Am/G
Todas às vezes que o busquei, ele me ouviu
     D7         C/E  D/F#   G7
E de todos os temores me livrou
( G/F  Em7  G/D )

[Estrofe 3]
       C         C/E       F    (F4 F)
Contemplai a sua face e alegrai-vos
        C              F          G
E vosso rosto não se cubra de vergonha!
         F            E7            Am  Am/G
Este infeliz gritou a Deus, e foi ouvido
       D7         C/E    D/F#   G7
E o Senhor o libertou de toda angústia
( G/F  Em7  G/D )

[Estrofe 4]
  C         C/E           F (F4 F)
O anjo do Senhor vem acampar
     C              F         G
Ao redor dos que o temem, e os salva
         F            E7         Am Am/G
Provai e vede quão suave é o Senhor!
        D7            C/E   D/F#  G7
Feliz o homem que tem nele o seu refúgio!
( G/F  Em7  G/D )', '', 'Cifra Club', 'https://www.cifraclub.com.br/flavio-cardoso-matias/provai-e-vede-quao-suave-e-o-senhor-salmo-33-34-melodia-flavio-cardoso/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d040c3f9-29e8-5224-a242-2de494b236c4', '7c7eb62c-3a88-5955-8370-89f548998d01', 'comunhao', 11, '57e76463-b3c7-597d-a049-7ade2bba8c19', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a14be5f2-fdc2-5ffd-b472-2f1603c32b4e', 'Eu Não Sou Digno', 'Pe. Zezinho', 'G', 'Tom: G

G                Am7                     D7
Eu não sou digno, ó meu Senhor.
                   Gº  G                   Am7                    D7
Eu não sou digno de que Tu entres, ó meu Senhor.
        Gº     G                Dm7    G7                      C     C#º
Na minha casa, porque és tão Santo e eu pecador.
                     G       Em   Am    D7   G
Eu nem me atrevo até pedir este favor
G                  Am7                    D7
Eu não sou digna, ó meu Senhor.
                   Gº  G                    Am7                   D7
Eu não sou digna de que tu entres, ó meu Senhor.
         Gº    G                  Dm7 G7            C     C#º
Na minha casa. Meu coração é tão pecador
                       G       Em   Am    D7   G
que nem me atrevo a te pedir este favor
                  D7             G                        D              Am7   D7(9)    G
Mas se disseres uma palavra, a minha casa se transfor.....ma........rá
             D7             G      E7        Am             D7      G
Uma palavra é suficiente, suavemente ela nos salvará.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Música Católica', 'https://www.musicacatolica.com.br/padrezezinho/cifra/padre-zezinho-eu-nao-sou-digno/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f37e43d3-396c-52e3-ba9a-e7696d4a2bbb', '7c7eb62c-3a88-5955-8370-89f548998d01', 'comunhao', 12, 'a14be5f2-fdc2-5ffd-b472-2f1603c32b4e', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5e212bbf-a33a-5bd6-8d75-418addc567ff', 'Salmo 102 (103) – O Senhor É Indulgente e Favorável', 'Marcela Buback', 'C', 'Tom: C
[Intro] C  F  Gm  C  Am / Dm  Gm  C

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável
F              Gm        C         F
O Senhor é indulgente e favorável.

[Estrofe 1]
Am             Dm
Bendize, ó minha alma, ao Senhor,
Gm             C
E todo o meu ser, seu santo nome!
Am             Dm
Bendize, ó minha alma, ao Senhor,
Gm             C
Não te esqueças de nenhum de seus favores!

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 2]
Am             Dm
Pois Ele te perdoa toda culpa,
Gm             C
E cura toda a tua enfermidade;
Am             Dm
Da sepultura Ele salva a tua vida
Gm             C
E te cerca de ternura e compaixão.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 3]
Am             Dm
Não fica sempre repetindo as suas queixas
Gm             C
Nem guarda eternamente o seu rancor
Am             Dm
Não nos trata como exigem nossas faltas
Gm             C
Nem nos pune em proporções às nossas culpas.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 4]
Am             Dm
Quanto os céus por sobre a terra se elevam,
Gm             C
Tanto é grande o seu amor aos que o temem
Am             Dm
Quanto dista o nascente do poente
Gm             C
Tanto afasta para longe nossos crimes.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável
F              Gm        C         F
O Senhor é indulgente e favorável.', 'https://www.youtube.com/watch?v=LNtLXZ64f7w', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/2008-salmo-102-103-o-senhor-e-indulgente-e-favoravel-pocket-terco-marcela-buback', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4501773d-d1f2-5afa-b407-f56f8f2bc1c1', '7c7eb62c-3a88-5955-8370-89f548998d01', 'pos-comunhao', 13, '5e212bbf-a33a-5bd6-8d75-418addc567ff', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c01bd4d3-f9cd-5a3c-8765-6ea5814b7440', 'Perdoa-me', 'Comunidade Católica Shalom', 'E', 'Tom: E

[Intro] E  B/D#  F#m7  E
        B/D#  E  B/D#  C#m
        B/D#  F#m7  E9

[Primeira Parte]
E9             B/D#       E9
Senhor, que Te deixaste ferir
E/G#    A      A/C#      E9
Do Teu sangue vem a paz!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 1]
C#m7    B/D#    E4  E
Kyrie eleison
E       B/D#  C#m  B  A
Kyrie eleison
B/D#  E  F#m7  E/G#  A9
Kyrie eleison
C#m7  B  E9
Ooooo

[Segunda Parte]
E9             B/D#       E9
Oh Cristo, elevado na cruz
E/G#    A9     A/C#      E9
És amigo do pecador!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 2]
C#m7    B/D#    E4  E
Christe eleison
E       B/D#  C#m  B  A
Christe eleison
B/D#  E  F#m7  E/G#  A9
Christe eleison
C#m7  B  E9
Ooooo

[Terceira Parte]
E9             B/D#       E9
Senhor, da morte, vencedor
E/G#    A9     A/C#      E9
Verdadeiro Filho de Deus!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 1]
C#m7    B/D#    E4  E
Kyrie eleison
E       B/D#  C#m  B  A
Kyrie eleison
B/D#  E  F#m7  E/G#  A9
Kyrie eleison
C#m7  B  E9
Ooooo

[Final]
C#m7  B  E9
C#m7  B  E9', 'https://www.youtube.com/watch?v=pIN2AxACA5E', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2013/09/perdoa-me-comunidade-shalom.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5616afe4-3f70-5dca-b57a-75f983d7e5f9', '7c7eb62c-3a88-5955-8370-89f548998d01', 'pos-comunhao', 14, 'c01bd4d3-f9cd-5a3c-8765-6ea5814b7440', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4efe8dcf-5915-5227-83c9-6ec606335f5d', 'Misericórdia, ó Senhor, pois pecamos', 'Salmodiai ao nosso Deus', 'C', 'Tom: C

[Intro]
C9  G/B  Am  A7
Dm  F  G

[Refrão]
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 1]
Gm                     Dm
TENDE PIEDADE, Ó MEU DEUS, MISERICÓRDIA!
G                       C9             G/B
NA IMENSIDÃO DE VOSSO AMOR, PURIFICAI-ME!
Am7              Dm
LAVAI-ME TODO INTEIRO DO PECADO,
G                 F             C9    G
E APAGAI COMPLETAMENTE A MINHA CULPA!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 2]
Gm                    Dm
EU RECONHEÇO TODA A MINHA INIQÜIDADE,
G                  C9                  G/B
O MEU PECADO ESTÁ SEMPRE À MINHA FRENTE.
Am7                        Dm
FOI CONTRA VÓS, SÓ CONTRA VÓS, QUE EU PEQUEI,
G                  F              C9    G
PRATIQUEI O QUE É MAU AOS VOSSOS OLHOS!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 3]
Gm                    Dm
CRIAI EM MIM UM CORAÇÃO QUE SEJA PURO,
G                    C9            G/B
DAI-ME DE NOVO UM ESPÍRITO DECIDIDO.
Am7                   Dm
Ó SENHOR, NÃO ME AFASTEIS DE VOSSA FACE,
G                      F             C9     G
NEM RETIREIS DE MIM O VOSSO SANTO ESPÍRITO!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 4]
Gm                    Dm
DAI-ME DE NOVO A ALEGRIA DE SER SALVO
G                     C9             G/B
E CONFIRMAI-ME COM ESPÍRITO GENEROSO!
Am7                    Dm
ABRI MEUS LÁBIOS, Ó SENHOR, PARA CANTAR,
G                    F           C9  G
E MINHA BOCA ANUNCIARÁ VOSSO LOUVOR!

[Refrão]
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!', 'https://www.youtube.com/watch?v=wKxwgzvnvvM', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1957-salmo-50-51-misericordia-o-senhor-pois-pecamos-salmodiai-ao-nosso-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2135851a-75f4-5564-ad01-0884c145211e', '7c7eb62c-3a88-5955-8370-89f548998d01', 'pos-comunhao', 15, '4efe8dcf-5915-5227-83c9-6ec606335f5d', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d2c6b4d5-9f2f-54b1-81e6-439223bd8da3', 'Senhor Fazei de Mim (Um Instrumento de Tua Paz)', 'Marcelo Falcão', 'Dm', 'Tom: Dm

Dm                 A7                 Dm
Senhor, fazei-me instrumento de vossa paz
Gm              Dm
Onde houver ódio que eu leve o amor
A7                          Dm
Onde houver ofensa que eu leve o perdão
A7                          Dm
Onde houver discórdia que eu leve a união
A7                           Dm
Onde houver dúvidas que eu leve a fé
Gm              Dm
Onde houver erro que eu leve a verdade
A7                          Dm
Onde houver desespero que eu leve a esperança
A7                          Dm
Onde houver tristeza que eu leve a alegria
Gm        A7
Onde houver trevas que eu leve a luz

Dm
Ó mestre
                  A7
Fazei que eu procure mais
Dm
Consolar que ser consolado
Gm
Compreender que ser compreendido
Dm
Amar que ser amado
A7                          Dm
Pois é dando que se recebe
A7                         Dm
É perdoando que se é perdoado
A7                          Dm
É morrendo que se vive
A7                          Dm
Para a vida eterna', 'https://www.youtube.com/watch?v=caNTxDag1Vg', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-falcao/senhor-fazei-de-mim-um-instrumento-de-tua-paz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('006a8567-0fc0-5938-aba3-276516d1fae2', '7c7eb62c-3a88-5955-8370-89f548998d01', 'final', 16, 'd2c6b4d5-9f2f-54b1-81e6-439223bd8da3', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ed3f5406-8393-5aa9-8c5e-f0927d10a586', '7c7eb62c-3a88-5955-8370-89f548998d01', 'final', 17, '02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b9c6662f-eb67-5137-be48-96fea26416c9', '7c7eb62c-3a88-5955-8370-89f548998d01', 'final', 18, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7c7eb62c-3a88-5955-8370-89f548998d01'; -- deve dar 19

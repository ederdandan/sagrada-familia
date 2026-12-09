-- Repertório 2028-09-17 — 24º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/setembro/2028-09-17.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('22a93758-52af-5a8c-ac8e-803bac997e2e', '2028-09-17', '19:00', '24º Domingo do Tempo Comum', 'verde', '1ª Leitura: Ex 32,7-11.13-14 · Salmo: Sl 50(51) — refrão: Vou agora, levantar-me, volto à casa do meu pai. · 2ª Leitura: 1Tm 1,12-17 · Evangelho: Lc 15,1-32 ou 1-10') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('880ab475-6921-563c-abae-e3a6b7af9450', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'entrada', 0, 'c5aae7e7-4488-57e9-9da5-0457c9d4343b', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fb8c4d8a-2948-5b31-8020-d97017c136e6', 'Convertei-vos e Crede no Evangelho', 'Fr. Luiz Turra', 'D', 'Tom: D

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A D
Eis o tempo favorável

[Verso 1]
     F#m           Bm         Em
Tirarei de vós um coração de pedra
     G             A7         D
E porei em vós um coração de carne!

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A  D
Eis o tempo favorável

[Verso 2]
        F#m         Bm        Em
Dar-vos-ei o meu espírito de vida
     G            A7          D
Mudarei a escravidão em liberdade!

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A  D
Eis o tempo favorável

[Verso 3]
     F#m        Bm         Em
Retomai de coração arrependido
        G            A7          D
Porque Deus é compassivo e indulgente!

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A  D
Eis o tempo favorável', 'https://www.youtube.com/watch?v=HoNai8K4jGE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/convertei-vos-e-crede-no-evangelho/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fee0ecb0-a9da-5515-af8d-e3de0fc3ebe4', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'entrada', 1, 'fb8c4d8a-2948-5b31-8020-d97017c136e6', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'O Senhor É Minha Luz', 'Pe. Jocy Rodrigues', 'Bm', 'Tom: Bm

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 1]
                    Em
1. O Senhor é minha luz,
      A          D
ele é minha salvação.
Bm                   F#
O que é que eu vou temer?
                  Bm
Deus é minha proteção.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 2]
                       Em
2. Quando os maus vêm avançando,
     A           D
procurando me acuar,
Bm                F#
desejando ver meu fim,
              Bm
querendo me matar,
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 3]
                       Em
3. Se um exército se armar
       A            D
contra mim, não temerei.
Bm               F#
Meu coração está firme,
            Bm
e firme ficarei.
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 4]
                     Em
4. Sei que eu hei de ver,
             A         D
um dia, a bondade do Senhor:
Bm                 F#
lá, na terra dos viventes,
               Bm
viverei no seu amor.
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!', 'https://www.youtube.com/watch?v=4As0uVJO1-o', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/o-senhor-e-minha-luz-10-domingo-do-tempo-comum/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7d8c0e6-0917-5595-bb39-5c1b5a8b5579', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'entrada', 2, 'c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4f344401-f1a3-5988-b179-e84ed20b4739', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e66291e9-cc7e-5672-9d21-e4383e8c77e2', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('210f3b93-f0ca-5193-83c6-15feb9713a7c', 'Um Coração para Amar', 'Pe. Zezinho', 'G', 'Tom: G

[Estrofe 1]
G              Am
Um coração para amar,
D7             C         G
Pra perdoar e sentir
G7             C
Para chorar e sorrir
D              E
Ao me criar tu me destes
Em             Am
Um coração pra sonhar,
D7             G
Inquieto e sempre a bater
G7             C
Ansioso por entender
D              E
As coisas que tu me deste

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)

[Estrofe 2]
G              Am
Quero que o meu coração,
D7             C         G
Seja tão cheio de paz
G7             C
Que não se sinta capaz,
D              E
De sentir ódio ou rancor
Em             Am
Quero que a minha oração,
D7             G
Possa me amadurecer
G7             C
Leve-me a compreender
D              E
As consequências do amor

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)', 'https://www.youtube.com/watch?v=LadrZqwfq3A', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/157-um-coracao-para-amar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('88d7b3df-3e61-566a-b470-32b0bd9aad25', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'oferendas', 5, '210f3b93-f0ca-5193-83c6-15feb9713a7c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bbee4e18-145c-51ef-bd77-8a72fdca742a', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'oferendas', 6, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('70565008-0796-5634-b4dd-4fdc982fe952', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'oferendas', 7, '9d3015fe-9f64-5f3f-ac11-fd017a707adc', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ab1593b5-7815-5125-980d-9e7933495fc1', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('273804ce-6858-5f5d-9ad3-379f7a022fbf', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('caf83a3f-28a6-59d1-a842-7b545df3dc1d', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'comunhao', 10, '149bd36a-4b54-5ec8-a0fa-559fabbe5f19', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('18c6ba47-09c9-5dbe-abbc-d66f9cf22650', 'Vinde a Mim Todos Vós', 'Marcus Vinícius Lima', 'E', 'Tom: E

[Estrofe 1]
E             C#m
1. Eu te louvo, ó Pai, Senhor do Céu, da terra
A        E/G#     F#m     B
Porque escondeste os mistérios do teu Reino
C#m       G#m      A       E/G#
Aos sábios e entendidos, mas não aos pequeninos,
F#m       C#m      E/B     B     A     E
Pois assim foi do teu agrado, ó Pai.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!

[Estrofe 2]
E             C#m
2. Não devemos semear em terreno pedregoso
A        E/G#     F#m     B
Nem em meio a espinhos, mas em terra boa.
C#m       G#m      A       E/G#
Quem ouve a palavra e a compreende,
F#m       C#m      E/B     B     A     E
Este sim fruto irá produzir.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!

[Estrofe 3]
E             C#m
3. Como uma semente de mostarda
A        E/G#     F#m     B
Como fermento, assim é o teu Reino
C#m       G#m      A       E/G#
Que cresce e fermenta, gera nova vida.
F#m       C#m      E/B     B     A     E
Que ao seu Reino nós queiramos pertencer.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!

[Estrofe 4]
E             C#m
4. O Reino dos Céus é como um tesouro
A        E/G#     F#m     B
Que um homem encontra no campo escondido.
C#m       G#m      A       E/G#
Cheio de alegria, vai e vende tudo.
F#m       C#m      E/B     B     A     E
Compra aquele campo e encontra o seu tesouro.

[Refrão]
E     F#m     G#m
Vinde a mim todos vós
A      C#m     B     E     B
Que estais cansados e fatigados!
E     F#m     G#m     C#m
Em meu manso e humilde coração,
F#m     B     E
Descanso vós encontrareis!', 'https://www.youtube.com/watch?v=E1vX-9RV2sU', 'Som e Liturgia', 'https://www.someliturgia.com.br/marcus-lima/vinde-a-mim-todos-vos/1046/cifra', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5678390e-34c6-5499-a7f9-53bdfc916e36', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'comunhao', 11, '18c6ba47-09c9-5dbe-abbc-d66f9cf22650', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9998937d-2fac-5192-ad8f-81c85a569aa5', 'Eu Vim Para Que Todos Tenham Vida', 'Pe. José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9
        F#m7(5-)  B7  Em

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
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=Cku2pdusoSE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-vim-para-que-todos-tenham-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fc0f766a-bd6c-5238-9e7c-5d3581553f8c', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'comunhao', 12, '9998937d-2fac-5192-ad8f-81c85a569aa5', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15bf1e8b-926a-5209-b3c3-469f19d6b69e', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'pos-comunhao', 13, '4efe8dcf-5915-5227-83c9-6ec606335f5d', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'Perdão, Senhor', 'Pe. Zezinho', 'C', 'Tom: C
[Intro] F  G  C  Am
         F  G  C

[Primeira Parte]
C           F      G   C
Perdão, Senhor, tantos erros cometi
C           Dm       G   C C7
Perdão, Senhor, tantas vezes me omiti
F          G           Em
Perdão, Senhor, pelos males que causei
Am           F           G             C    C7
Pelas coisas que falei, pelo irmão que eu julguei
F          G           Em
Perdão, Senhor, pelos males que causei
Am           F           G             C    C7
Pelas coisas que falei, pelo irmão que eu julguei

[Refrão]
F        G          Em       Am
Piedade, Senhor, tem piedade, Senhor,
F          G            C   C7
Meu pecado vem lavar com teu amor
F        G           Em        Am
Piedade, Senhor, tem piedade, Senhor,
F           G            C
E liberta minha alma para o amor

[Segunda Parte]
C           F       G      C
Perdão, Senhor, por que sou tão pecador
Em         F       G      C  C7
Perdão, Senhor, sou pequeno e sem valor
F         G
Mas mesmo assim tu me amas
C           Am          F
Quero então te entregar meu coração
G            C   C7
Suplicar o teu perdão
F         G
Mas mesmo assim tu me amas
( C  Am  F )
Quero então te entregar meu coração
G            C   C7
Suplicar o teu perdão

[Refrão]
F        G           C        Am
Piedade, Senhor, tem piedade, Senhor,
F          G            C   C7
Meu pecado vem lavar com teu amor
F        G           C        Am
Piedade, Senhor, tem piedade, Senhor,
F           G            C
E liberta minha alma para o amor

[Final] C  F', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/perdao-senhor/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2b04222a-dcaa-5066-b7c8-e61cbfbd63b6', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'pos-comunhao', 14, 'f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e005a9b4-6be9-5007-87e4-d14b43f456e8', 'Criai em Mim um Coração que Seja Puro', 'Carlos Tocco e Paulinho de Jesus (Canção Nova)', 'C', 'Tom: C
[Intro] A9  Am  A4  Am  Dm7  D9(7)  A4/D  Am/D  G4  G5  Dm/G  C5  C  Bm7  E7

A9            Am               Dm7             Dm7/C
Criai em mim um coração que seja puro
G4              G                C     Bm7  E7
Dai-me de novo um espírito  decidido
A9            Am               Dm7             Dm7/C
Ó Senhor, não me afasteis de Vossa face
G4          G                    C       G4          G
Nem retireis de mim o vosso Santo Espírito

   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro
   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro

A9              Am           Dm7          Dm7/C
Dai-me de novo a alegria de ser salvo
G4           G                         C     Bm7  E7
E confirmai-me com um espírito generoso
A9        Am             Dm7                 Dm7/C
Ensinarei vosso caminho aos transviados
G4        G                C        G4    G
E para vós se voltarão os pecadores

   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro
   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro

       Am              A4          Bm7  E7
Da morte como pena libertai-me
    G4                   G               C         C5
E minha língua exaltará vossa justiça
F9               F                   C/E
Abre meus lábios, ó Senhor
               Dm               Dm7/C        G4  G  E
E minha boca anunciará vosso louvor!

[Solo] A9  Am  A4  Am  Dm7  D9(7)  A4/D  Am/D  G4  G5  Dm/G  C5  C  Bm7  E7
A9  D4  Dm  D5(9)  D5  Am/D  G4  G  G6  G7 C5  C  G  G9  G

  C5           Em             Dm7              G4  G
Criai em mim um coração que seja  puro
  C5           Em             Dm7              G4  G
Criai em mim um coração que seja  puro

[Final] C5  C  C9  C  C5', 'https://www.youtube.com/watch?v=3OcXKArnJJ4', 'YouTube — descrição do vídeo (Canção Nova)', 'https://www.youtube.com/watch?v=3OcXKArnJJ4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('29b1046e-cd89-50a9-9082-f5d9dafe7389', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'pos-comunhao', 15, 'e005a9b4-6be9-5007-87e4-d14b43f456e8', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7346366-94a6-540a-a8d9-37c6f5aa7d8c', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'final', 16, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8f5cc482-4621-5b54-84b5-91744795f2ee', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'final', 17, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e1f437ff-4fa3-5974-afa1-cf65cbd1fcba', '22a93758-52af-5a8c-ac8e-803bac997e2e', 'final', 18, 'd2c6b4d5-9f2f-54b1-81e6-439223bd8da3', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '22a93758-52af-5a8c-ac8e-803bac997e2e'; -- deve dar 19

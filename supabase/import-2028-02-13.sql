-- Repertório 2028-02-13 — 6º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/fevereiro/2028-02-13.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('d4ad861e-663b-50d3-85aa-7d7f234a3038', '2028-02-13', '19:00', '6º Domingo do Tempo Comum', 'verde', '1ª Leitura: Jr 17, 5-8 · Salmo: Sl 1 — refrão: É feliz quem a Deus se confia! · 2ª Leitura: 1Cor 15,12.16-20 · Evangelho: Lc 6,17.20-26') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('04e5e038-ba07-5d4a-9884-3243dbcb0b89', 'Bem-Aventurados', 'Marcos da Matta e Cristiane da Matta', 'C', 'Tom: C

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 1]
                             Am                          Dm              G7
Os pobres de espírito. Quem constrói comunidade
              F                         C              Dm          C
para quem seu Deus é tudo. É valor  absoluto.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 2]
                          Am                  Dm                        G7
Aquele que é aflito. Com as dores do desprezado.
                 F                  C                       Dm                    C
Todo aquele que é manso. Quer os povos apaziguados.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 3]
                               Am                  Dm                  G7
Quem tem misericórdia Compreende os limitados.
                    F                       C                   Dm                C
Quem perdoa sempre e sempre e consola os cansados.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 4]
                           Am                Dm                        G7
O puro de coração Que no bem sempre acredita.
                F                     C           Dm                         C
Quem é reto na intenção e sincero com seu irmão.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.', 'https://www.youtube.com/watch?v=wUnb-eKhdjQ', 'YouTube — descrição do vídeo (Joelma Datovo)', 'https://www.youtube.com/watch?v=wUnb-eKhdjQ', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f78cd797-3580-5222-8479-163fade1ec32', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'entrada', 0, '04e5e038-ba07-5d4a-9884-3243dbcb0b89', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b4dc4530-cedb-5bfb-beb3-c50a5341649f', 'Alegrai-vos Sempre no Senhor', 'Pe. Joãozinho', 'C', 'Tom: C

[Refrão]
C            F            C  G
Alegrai-vos sempre no Senhor
C            F      G     C   G
Alegrai-vos sempre no Senhor     (2x)

[Estrofe]
C              F
Não vos inquieteis com nada
C        F              G
em toda circunstância, orai ao Senhor
Am      Em       Am              Em          F
Apresentai a Deus as vossas preocupações com orações
Dm              Bb      G
Suplicas e louvor

[Final]
C           F         C                  F          G
E a paz do nosso Deus, maior que toda inteligência, há de guardar
Am     Em       Am       Em              F             Dm
Vossos corações, vossos pensamentos, em Jesus Cristo, Nosso
 Bb   G
Senhor...', 'https://www.youtube.com/watch?v=0UWPYgQR63w', 'Cifra Club', 'https://www.cifraclub.com.br/agnus-dei/alegrai-vos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b577ff47-0812-5190-abb9-8727277adb59', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'entrada', 1, 'b4dc4530-cedb-5bfb-beb3-c50a5341649f', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b2fa8bc1-36cc-5889-8871-ab7e612bca94', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'entrada', 2, 'c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0dbd195-54b4-5c0b-940d-6f0242156028', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6ef7ec13-b8da-5b29-b015-c116bb5f90b2', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b14755f0-48a3-539e-a08b-4fa6e7a30037', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'oferendas', 5, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'É Dom de Amor', 'João de Araújo (letra) / Ir. Míria T. Kolling (música)', 'Am', 'Tom: Am

[Intro] Dm  Am  E7  Am  A7

      Am                  Dm
1. Do céu vai descer o cordeiro!
  E         E7        Am
É dom, puro dom, salvação!
     Am       A7        Dm
No altar do penhor verdadeiro
   Am        E7      A   E7
Também vamos ser oblação

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

      Am                   Dm
2. Na terra já brota a esperança
    E        E7         Am
E a graça de deus vem dizer
      Am      A7      Dm
Que o povo da nova aliança
   Am     E7        A    E7
Também oferenda vai ser

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

     Am                  Dm
3. Irmãos na fé viva exultante
   E        E7         Am
Partilham o pão sempre mais
   Am        A7        Dm
E campos já mais verdejantes
   Am        E7        A    E7
Também já se tornam trigais!

[Refrão]
A       F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am
Mais que fruto é dom de amor!', 'https://www.youtube.com/watch?v=UR4RUO7ez-8', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/e-dom-de-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c0e5ef5e-a0a5-5ac6-af7e-68a6bb733ceb', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'oferendas', 6, 'b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('269a3488-d480-5f49-9c0b-b79b210ef658', 'Pão e Vinho Apresentamos com Louvor', 'Pe. José Weber', 'C', 'Tom: C

[Intro] C  F  G  C

[Refrão] (2x)
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
1. Pão e vinho, repartidos entre irmãos,
   Dm       G       C     C7
são o laço da unidade do teu povo.
F        G       C       Am
Nossas vidas são também pequenos grãos,
   Dm       G       C
que contigo vão formar o homem novo.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
2. Eis aqui a nossa luta, dia a dia,
   Dm       G       C     C7
pra ganhar com o trabalho nosso pão.
F        G       C       Am
Mas Tu és o alimento da alegria,
   Dm       G       C
que dos pobres fortalece o coração.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
3. Vem, Senhor, vem caminhar à nossa frente,
   Dm       G       C     C7
vem conosco toda a terra transformar.
F        G       C       Am
E no mundo libertado e transparente,
   Dm       G       C
os irmãos à mesma mesa vão sentar.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!', 'https://www.youtube.com/watch?v=JtKWIxq5VO8', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/P%C3%A3o+e+vinho+apresentamos+com+louvor-1732/t=-1', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9a7f3aac-b41f-50f3-924e-108edfaabbee', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'oferendas', 7, '269a3488-d480-5f49-9c0b-b79b210ef658', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ecacd77-12fb-540b-baeb-b3b5a5962b81', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('29b6681f-b6d3-59ce-a834-7422cf9f4928', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('25de38a9-6404-5139-a781-824b928b46fb', 'Bem-Aventurados os que têm um coração de pobre', 'Frei Joel Postma', 'E', 'Tom: E

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 1]
                    E                                        B
1 - Senhor Deus, a vós elevo minha alma
                    C#m                  G#m               C#m
Em vós confio: Que eu não seja envergonhado!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 2]
                E                                              B
2 - Mostrai-me, ó Senhor, vossos caminhos
       C#m               G#m                C#m
E fazei-me conhecer a vossa estrada!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 3]
                        E                                             B
3 - Vossa verdade me oriente e me conduza
       C#m                  G#m            C#m
Porque sois o Deus da minha salvação!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 4]
                  E                                                     B
4 - Recordai, Senhor meu Deus, vossa ternura
      C#m               G#m                 C#m
E a vossa compaixão que são eternas!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 5]
                 E                                  B
5 - O Senhor é piedade e retidão
             C#m                G#m                  C#m
E reconduz ao bom caminho os pecadores

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 6]
                E                                       B
6 - Ele dirige os humildes na justiça
          C#m                G#m               C#m
E aos pobres ele ensina o seu caminho

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 7]
                 E                                                  B
7 - O Senhor se torna íntimo aos que o temem
          C#m           G#m           C#m
E lhes dá a conhecer sua Aliança

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!', 'https://www.youtube.com/watch?v=T2VRRCw3LjU', 'YouTube — descrição do vídeo (Priscila Souza)', 'https://www.youtube.com/watch?v=T2VRRCw3LjU', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e5735a77-ec9f-590e-90e8-313b7f976e12', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'comunhao', 10, '25de38a9-6404-5139-a781-824b928b46fb', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('807018a5-456d-5c95-90d5-7dbd62b6e940', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'comunhao', 11, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e78cacba-7559-5479-b81b-9a627705a958', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'comunhao', 12, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d616fd3e-bbd5-5e0e-aab3-388d4e5172b9', 'Vou Cantar Teu Amor', 'Pe. Fábio de Melo', 'E', 'Tom: E

[Estrofe 1]
E        G#m
Vou cantar teu amor,
       A          B
ser no mundo um farol.
       G#m    C#m
Eis-me aqui Senhor,
     F#m                B7       E   B7
vem abrir as janelas do meu coração.
     E       G#m
E então falarei,
    A         B
imitando tua voz.
         G#m    C#m
Creio em ti Senhor,
      F#m                B7       E   B7
nas pegadas deixadas por ti vou andar.
      E
Vou falar do teu coração,
       F#m                B7
com ternura nas mãos e na voz
      G#m                  C#m
proclamar que a vida é bem mais
        F#m
do que aquilo que o mundo
  B         B7 A G#m F#m
ensina e cantar

[Refrão]
E                   B
Cantar um canto ensinado por Deus,
C#m            G#m
com poesia ensinar nossa fé,
A                    E
plantar o chão, cultivar o amor,
F#m             B7
como poetas que querem sonhar.
E                    B
Pra realizar o que o Mestre ensinou,
C#m              G#m
viemos cear, restaurar o coração,
A                  E
fonte de vida no altar a brotar,
F#m    B7    E  B7
a nos alimentar.

[Estrofe 2]
    E          G#m
Celebrar meu viver
       A         B
pra no mundo ser mais.
       G#m   C#m
Faz de mim Senhor,
     F#m                B7        E   B7
aprendiz da verdade, justiça e da paz.
     E         G#m
Comungar teu viver
      A            B
neste vinho, neste pão.
      G#m    C#m
Quero ser, Senhor,
     F#m              B7       E   B7
novo homem nascido do teu coração.

[Refrão]
E                   B
Cantar um canto ensinado por Deus,
C#m            G#m
com poesia ensinar nossa fé,
A                    E
plantar o chão, cultivar o amor,
F#m             B7
como poetas que querem sonhar.
E                    B
Pra realizar o que o Mestre ensinou,
C#m              G#m
viemos cear, restaurar o coração,
A                  E
fonte de vida no altar a brotar,
F#m    B7    E  B7
a nos alimentar.', 'https://www.youtube.com/watch?v=JDDF4s561PA', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/221-vou-cantar-teu-amor', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cd345b47-03d3-58f8-ba9a-1984cac3a5c2', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'pos-comunhao', 13, 'd616fd3e-bbd5-5e0e-aab3-388d4e5172b9', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('831fb9f0-8307-587f-b0c2-b6c54f487398', 'Graças, Pai', 'Pe. Fábio de Melo', 'E', 'Tom: E

E                         B/Eb              Bm/D
Graças Pai, hoje venho te dar e prostra-me aos Teus pés
               C#          B/Eb    C#/F F#m9
Somente para agradecer-te, somente para dar-te graças,
                   E                     B/Eb B9
pois não encontro outras palavras em meu ser.

E                           B/Eb                    Bm/D
Graças Pai, sei que te fiz chorar por ser um mal-agradecido
                    C#       B/Eb C#/F     F#m9
Por não haver te obedecido, mesmo assim me tens amado
             F#m/E                        Bm/D              B9   Esus4
Não me tens abandonado, permaneces ao meu lado, venho agradecer.

 A9                    C#4/7       C#/F
Graças Pai por amar-me numa cruz,
         F#m    F#m/E                Bm7 D D/E
com amor incomparável em teu filho Jesus.
  A9                    C#4/7          C#/F          F#m   F#m/E
Graças Pai por teu amor e tua bondade, tua força e amizade
                Bm7          D7+      D/E A/B A/C# B/Eb E
Por ser um Pai leal, sempre leal.

E                             B/Eb
Graças Pai pelos pequenos e belos detalhes
               Bm/D                          C#
Por cada coisa que me deste, por cada coisa que me negaste
B/Eb     C#/F   F#m9                        F#m/E
Mais que isso, graças Pai, por ti mesmo e pelo que és
                Bm/D     B9          Esus4
Por ti mesmo e como és, venho agradecer!

A9                    C#4/7       C#/F
Graças Pai por amar-me numa cruz,
         F#m    F#m/E                Bm7 D D/E
com amor incomparável em teu filho Jesus.
  A9                    C#4/7          C#/F          F#m   F#m/E
Graças Pai por teu amor e tua bondade, tua força e amizade
                Bm7          D7+      D/E A/B A/C# B/Eb E
Por ser um Pai leal, sempre leal.

A9                       C#4/7    C#/F
Graças Pai pelas dores e alegrias
                   F#m9       F#m/E           Bm7          D7+ D/E
Por estar sempre ao meu lado, por teu grande amor, Meu Senhor.

A9     C#4/7 F#m9 F#m/E   Bm7  D7+ D/E
Graças Pai...Graças Pai...
A9 A/G   D/F# E   A9 A/G   D/F# E
Graças...Graças...Graças...Graças', 'https://www.youtube.com/watch?v=iTivp_CiiY8', 'Palco Católico', 'https://www.palcocatolico.com.br/letra/pe-fabio-de-melo-gracas-pai.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dff5492e-47e5-551f-8dc9-80881f8b7aa6', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'pos-comunhao', 14, '831fb9f0-8307-587f-b0c2-b6c54f487398', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('33be9652-cbce-53ef-a1dc-2b33fb68c9e5', 'Muito Obrigado, Senhor', 'Pe. José Freitas Campos', 'G', 'Tom: G

[Refrão]
G                 Am
Muito obrigado, Senhor
D7                  G
Pelos bens da criação
C          C#dim     G
Vimos com amor ofertar
Em          Am    D7         G   G7
Os dons partilhar, doar ao irmão
C          C#dim     G
Vimos com amor ofertar
Em          Am    D7         G   D7
Os dons partilhar, doar ao irmão

1.
G                  Am
Senhor, aqui ofertamos
D7                  G
Vidas sofridas que temos
C                   G
Fadiga, tempo e trabalho
D7                 G   G7
Graças de ti recebemos
C                   G
Fadiga, tempo e trabalho
D7                 G   D7
Graças de ti recebemos

2.
G                  Am
Senhor, aqui ofertamos
D7                 G
Vinho unido ao pão
C                  G
Semente de esperança
D7                 G   G7
Fruto de paz neste chão
C                  G
Semente de esperança
D7                 G   G7
Fruto de paz neste chão

3.
G                  Am
Senhor, aqui ofertamos
D7                 G
Nosso clamor de justiça
C                  G
Queremos ser solidários
D7                 G   G7
Livres de toda cobiça
C                  G
Queremos ser solidários
D7                 G   G7
Livres de toda cobiça', 'https://www.youtube.com/watch?v=Pkusy8f4cEg', 'Universo Litúrgico — Muito Obrigado, Senhor (Coral Palestrina)', 'https://www.universoliturgico.com.br/2010/11/muito-obrigado-senhor-coral-palestrina.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('68275c24-061f-5837-adaa-6dd84c0d22a8', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'pos-comunhao', 15, '33be9652-cbce-53ef-a1dc-2b33fb68c9e5', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fe348950-5bed-5045-9ff4-ac599bac8663', 'Estrela da Manhã', 'Melissa e Mateus', 'A', 'Tom: A
Intro: F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#  A
       F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A      D(add9)  F#m  E     A Bm7 D(add9) E
Mãe do meu Senhor, Mãe do Amor
A      D(add9)   F#m  E    A   Bm7 D(add9) E
Mãe Rainha do Céu, Mãe da Igreja
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A       D(add9)  F#m   E    A   Bm7   D(add9) E
Mãe, senhora da Paz, consolo dos pobres
A       D(add9)    F#m   E    A   Bm7 D(add9) E
Mãe, primeiro sacrário, Ó Imaculada
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor
     E              D
Em ti resplandece o Sol da Justiça
    E              F#m  E   D  F#m E D
Bem-Aventurada pra sempre Maria, Maria
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7   A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   D    A', 'https://www.youtube.com/watch?v=nbymKQN3F7U', 'Cifra Club', 'https://www.cifraclub.com.br/melissa-e-mateus/estrela-da-manha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('effb0ee0-1288-5199-8da3-103453e25fbf', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'final', 16, 'fe348950-5bed-5045-9ff4-ac599bac8663', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4c9cb027-ab12-514e-bda3-26a6d322bec1', 'Maria de Nazaré', 'Padre Zezinho', 'E', 'Tom: E

    E        A       B7        E
1-Maria de Nazaré, Maria me cativou.
                       A    B7               E
Fez mais forte a minha fé, e por filho me adotou
 E7                 A
Às vezes eu paro e fico a pensar.
 B7                E
E sem perceber me vejo a rezar
  C#m            F#m
E meu coração se põe a cantar.
B7                 E
Para a virgem de Nazaré
  E7             A
Menina que Deus amou e escolheu.
   B                        E
Pra mãe de Jesus o filho de Deus
  C#m               F#m
Maria que o povo inteiro elegeu.
   B              E
Senhora e mãe do céu.
 E    B     B7   E    E7     A    B       E
Ave Maria, Ave Maria, Ave Maria, Mãe de Jesus
    E                 A     B7            E
2- Maria que eu quero bem, Maria do puro amor.
               A         B7             E
Igual a você ninguém Mãe pura do meu Senhor
   E7                  A
Em cada mulher que a terra criou
    B7            E
Um traço de Deus Maria deixou.
   C#m           F#m
Um sonho de mãe Maria plantou,
   B7                E
Pro mundo encontrar a paz.
  E7              A           B7             E
Maria que fez o Cristo falar Maria que fez Jesus caminhar
 C#m         F#m                  B7           E
Maria que só viveu pra seu Deus  Maria do povo meu', 'https://www.youtube.com/watch?v=odo3QEDVCFA', 'O Canto na Missa – Blog do Jura (folhetosdecanto.com)', 'https://www.folhetosdecanto.com/2014/10/maria-nazare-cativou-forte-fe.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c3ba01c4-3a0d-5b85-80d2-9fcdfe59cbdb', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'final', 17, '4c9cb027-ab12-514e-bda3-26a6d322bec1', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('030fe572-7fb0-5a6d-b2c2-528607a0022a', 'Virgem do silêncio', 'Pe. Jonas Abib', 'C', 'Tom: C

          C    Em       Dm           G
Vivias sempre silenciosa, ó Maria
         C       Em       Dm               G
Guardavas tudo meditando com muito amor
      C        Em         Dm          G
Jesus que veio nos trazer a Boa Nova
         C Em      Dm                  G
Geraste silenciosamente em teu coração
C   Em                    F      G
No Natal nos trouxestes, entre cantos
      C      Em      F       G     Em       Dm
A alegria de Cristo, Verbo Eterno
C           G    C        Em   Dm G7
Que veio a nós, Teu Jesus
C            Em             F         G
Virgem silenciosa, tu me ensinas silenciar também
C          Em             F        G
Para, no silêncio, Teu menino eu gerar também
C            Em            F            C         Am
Quero só contigo meditar tudo o que a vida me trouxer
Dm             E   Am        Dm    G7   C
Para em meus atos proclamar Cristo Jesus', 'https://www.youtube.com/watch?v=UKG09enKKyA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/virgem-do-silencio/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('326885dc-7c15-51c6-80e3-59e7c60c9f15', 'd4ad861e-663b-50d3-85aa-7d7f234a3038', 'final', 18, '030fe572-7fb0-5a6d-b2c2-528607a0022a', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd4ad861e-663b-50d3-85aa-7d7f234a3038'; -- deve dar 19

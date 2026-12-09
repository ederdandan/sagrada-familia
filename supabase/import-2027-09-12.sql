-- Repertório 2027-09-12 — 24º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/setembro/2027-09-12.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', '2027-09-12', '19:00', '24º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 50,5-9a · Salmo: Sl 114 — refrão: Andarei na presença de Deus, junto a ele, na terra dos vivos. · 2ª Leitura: Tg 2,14-18 · Evangelho: Mc 8,27-35') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6e36b179-3673-5238-963d-f80d7c8f6fdf', 'Tu És o Messias', 'Pe. José Weber', 'D', 'Tom: D

[Intro] D  Bm7  G
        Em  A7  D

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 1]
      D            Bm              A
1. Ó Senhor, de coração eu vos dou graças
          D          G               Em
Porque ouvistes as palavras dos meus lábios!
  G               A            Em
Perante os vossos anjos vou cantar-vos
               A              D
E ante o vosso templo vou prostrar-me

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 2]
          D           Bm            A
2. Eu agradeço vosso amor, vossa verdade
         D            G             Em
Porque fizestes muito mais que prometestes
        G             A               Em
Naquele dia em que gritei, vós me escutastes
                  A            D
E aumentastes o vigor da minha alma

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 3]
      D              Bm              A
3. Os reis de toda a terra hão de louvar-vos
         D          G              Em
Quando ouvirem, ó Senhor, vossa promessa
          G            A          Em
Hão de cantar vossos caminhos e dirão
                    A            D
"Como a glória do Senhor é grandiosa!"

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 4]
     D             Bm                A
4. Altíssimo é o Senhor, mas olha os pobres
     D         G            Em
E de longe reconhece os orgulhosos
      G          A            Em
Se no meio da desgraça eu caminhar
                       A        D
Vós me fazeis tornar à vida novamente

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 5]
         D            Bm       A
5. Completai em mim a obra começada
    D              G           Em
Ó Senhor, vossa bondade é para sempre!
       G            A         Em
Eu vos peço: não deixeis inacabada
                A            D
Esta obra que fizeram vossas mãos

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo', 'https://www.youtube.com/watch?v=ThYMJhxOKEU', 'Cifra Club', 'https://www.cifraclub.com.br/padre-jose-weber/tu-es-o-messias/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0a41a565-58bf-5df5-a8d8-21176887798b', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'entrada', 0, '6e36b179-3673-5238-963d-f80d7c8f6fdf', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('714bf2e6-8d14-57ed-abfc-a4f8128c9fa4', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'entrada', 1, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3f014955-8f7b-5016-a2fb-a3d4756a0b6d', 'Ele É o Filho de Deus', 'Marcus Vinícius Lima', 'E', 'Tom: E

[Primeira Parte]
      E            B
"Quem dizes que eu sou?"
  C#m            G#
Jesus lhes perguntou
      A        E          B
Simão Pedro, então, respondeu
      E        B     C#m  G#
Com a graça de Deus, pela fé
    A      E        C#m           B
"Tu és o Messias, o filho do Deus vivo"
      C#m             G#m
O meu pai que está no céu
     A              E       B
Revelou quem sou a ti, ó Simão
     C#m   G#m          A    E
Digo tu és Pedro, sobre esta pedra
       F#m    B          E
Minha igreja irei construir

[Segunda Parte]
   E           B         C#m      G#
Eu te darei as chaves do reino do céus
    A        E          B
O inferno vencê-la não irá!
   E              B
Na terra, o que ligares
C#m         G#
Ou também desligares
  A        E         C#m      B
Em unidade estará com a igreja do céu!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/ele-e-o-filho-de-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('32ae3a5d-2406-5ade-ab7f-bf653599dac3', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'entrada', 2, '3f014955-8f7b-5016-a2fb-a3d4756a0b6d', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eddcd634-1335-5078-a299-a59bc7c2957b', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5bd06141-0520-5d0f-83e3-c605b73625a1', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2d96107e-b683-54b9-83d6-e04e74ff0235', 'Tomaste nos Ombros a Cruz', 'Dom André Martins (Abadia da Ressurreição)', 'Em', 'Tom: Em

[Intro] Em  Am  Em  E  C
Cm  Am  B7  B

Refrão:
Em                    D Em
Tomaste nos ombros a cruz
D         Bm       Em
Seguindo o caminho da dor
Em                     D  G
Tomamos também nossa cruz
G  D         Bm    Em
E vamos contigo, senhor

Estrofe 1:
Em                D  Em
No dia supremo da dor
D                  Bm    Em
Na hora em que ao pai se entregou
Em                    D G
Culpas de todos os tempos
D                Bm   Em
Nos braços da cruz expiou

Estrofe 2:
Em                   D  Em
Senhor, tua santa paixão
D              Bm    Em
As portas do céu veio abrir
Em                    D G
Queremos contigo, na cruz
D             Bm    Em
Morrer e depois ressurgir

Estrofe 3:
Em                   D  Em
É duro seguir-te, senhor
D        B   Bm      Em
Pois teu caminho é a cruz
Em                   D G
Pedimos que nos conserves
D                       Bm    Em
Na estrada que ao céu nos conduz

Estrofe final (doxologia):
Em                       D Em
Louvor e glória a ti, senhor
D             Bm    Em
Pois nos salvastes pela cruz
Em                     D  G
Igual honra também ao pai
D                   Bm Em
E ao espírito consolador

[Final] Am  C  Em', '', 'Cifra Club', 'https://www.cifraclub.com.br/monges-da-abadia-da-ressurreicao/hino-para-a-semana-santa/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ee20a29e-19fc-5a50-9e20-aa5b86848fe2', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'oferendas', 5, '2d96107e-b683-54b9-83d6-e04e74ff0235', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('94b44318-4e18-5991-ab22-8f75bff71a69', 'Toma, Senhor, Minha Vida', 'Glaucio Luiz e Marcia Valéria', 'E', 'Tom: E

E       F#m7          G#m7  C#m7
Toma, Senhor, minha vida
A            A#°      B7
Tudo  o que tenho e sou
       A       Am6           G#m7  C#m7
Te entrego os meus sonhos e planos
         F#m7         B7(4)    E
Meus projetos são teus, Senhor

A                   E/G#
Te entrego a minha família
A                  B7
Consagro a Ti o meu lar
A        Am6     G#m7     C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)    Bm6    C#7(9-)
Pra que eu possa servir e amar... amar
A       Am6     G#m7       C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)    E
Pra que eu possa servir e amar

A                      E/G#
É Teu o fruto do meu trabalho
    A                     B7
Te honro com os dons que me deste
A       Am6     G#m7      C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)   Bm6     C#7(9-)
Pra que eu possa servir e amar... amar
A       Am6     G#m7      C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)    E
Pra que eu possa servir e amar

  C                   G
O pão e o vinho serão transformados
 D              C
No Teu corpo e no Teu sangue
    D
Da mesma forma Te peço
       C               G     D
Transforma-me, transforma-me
C         D           E
Toma, Senhor, minha vida', '', 'Cifra Club', 'https://www.cifraclub.com.br/glaucio-luiz/toma-senhor-minha-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5e08aa5b-2094-5e6e-a399-b09557b457b3', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'oferendas', 6, '94b44318-4e18-5991-ab22-8f75bff71a69', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('362e7a2b-35ba-5216-97cc-25debae6e2a8', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'oferendas', 7, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9815473c-4045-5e5c-b795-495c06edcceb', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a932cede-87d4-54f9-a7af-99020bc841cf', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3b6a9804-ffa4-5071-92c4-42be953a5e65', 'Eu Sou o Pão da Vida', 'Padre Cícero Roberto Vieira', 'G', 'Tom: G
[Intro]
 G  Em  C9  D
 C9  D  G  C9

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G C9
Quem come deste pão, não morrerá
G    Em                   C9   D
Eu sou o amor de Deus revelado
            C9 D        G    Am Bm
Dou-me para que sejas curado

[Primeira Parte]
C9     D             G  Bm Em
Todo aquele que come deste pão
C9       D          G     Am Bm
E o que bebe deste cálice
C9   D      G  Bm  Em
Viverá para sempre
  C9    D         G   C9
E eu o ressuscitarei

[Refrão]
G    Em         C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G     Em                  C9   D
Eu sou o amor de Deus revelado
            C9 D        G     Am Bm
Dou-me para que sejas curado

[Segunda Parte]
C9     D             G   Bm Em
Todo aquele a qual o Pai atrair
  C9       D
Virá até mim
           G     D      Em  Em7
E eu me darei a ele no pão

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G     Em                  C9   D
Eu sou o amor de Deus revelado
            C9 D        G     Am Bm
Dou-me para que sejas curado

[Terceira Parte]
C9     D                G Bm Em
Todo aquele que vem até mim
C9      D        G    Am Bm
Não sentirá mais fome
C9     D               G Bm Em
Todo aquele que crê em mim
C9      D         G    C9
Não sentirá mais sede

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G    Em                   C9   D
Eu sou o amor de Deus revelado
            C9 D        G   C9  G
Dou-me para que sejas curado', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-cicero-roberto-vieira/eu-sou-o-pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2bfcfb0e-b6eb-5a14-946c-3bd6b74444a0', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'comunhao', 10, '3b6a9804-ffa4-5071-92c4-42be953a5e65', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d5c71ab0-80fe-521f-a60c-b56f0587be18', 'Eis Jesus, o Pão da Vida', 'Músicas Católicas', 'Em', 'Tom: Em

Em                      Am
Eis Jesus, o Pão da vida
B7               Em
Imolado neste altar
                    B7
Nosso pão de cada dia
                   Em
Para o nosso caminhar!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em              Am
Nesta santa Eucaristia
B7                      Em
Deus nos mostra o seu caminho
                  B7
Quer à nossa comunhão
                      Em
Neste pão e neste vinho

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em                 Am
Vem, Jesus, ser alimento
B7                 Em
Pra vivermos teu amor!
                    B7
Nossa força e sustento
                   Em
És somente tu, Senhor!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em               Am
Precisamos de tua força
B7                  Em
Vem, Jesus, nos redimir
                   B7
Vem, inspira os que têm tanto
                   Em
Que eles saibam repartir!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!

Em               Am
Obrigado, meu Senhor
B7                 Em
Pela santa comunhão!
                   B7
Nesta mesa da partilha
                   Em
Quero amar o meu irmão!

[Refrão]
E7         Am
Tomai, comei
D7                          G
Meu Corpo e Sangue que vos dou
C                Am
Eu sou o pão da vida
B7                 Em
Deus fiel, Deus Amor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eis-jesus-o-pao-da-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('970df70e-66ed-5921-8df0-de23f20771b9', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'comunhao', 11, 'd5c71ab0-80fe-521f-a60c-b56f0587be18', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('763a3642-bb0e-5436-b8d3-b224791e2043', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'comunhao', 12, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('87146657-6ae1-5890-a34a-7af5dad06944', 'Santa Cruz', 'Irmã Kelly Patrícia', 'Em', 'Tom: Em
Intro. ( Em D/E )

Em                                              D/E
Clarão que resplandece a eterna Luz
Em                              D/E
Arma da alma amante guerreira (2x)

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

Em                              D/E
Este sinal santo estará
Em                                  D/E
No céu quando o glorioso
Em
Rei vier julgar.  (2x)

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

[Refrão]
Em              C       D       Em
Ó Santa Cruz adorável
Am         Bm   Em
De onde a vida brotou
C D             Em
Nós, por ti redimidos
Am Bm      Em
A ti cantamos louvor (2x)

[Solo]
Em, C, D, Em, Am, Bm, Em

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

[Refrão]
Em              C       D       Em
Ó Santa Cruz adorável
Am         Bm   Em
De onde a vida brotou
C D             Em
Nós, por ti redimidos
Am Bm      Em
A ti cantamos louvor', '', 'Música Católica', 'https://www.musicacatolica.com.br/kellypatricia/cifra/kelly-patricia-santa-cruz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f54a66b4-cacd-5a61-8154-65a922046f2e', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'pos-comunhao', 13, '87146657-6ae1-5890-a34a-7af5dad06944', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('28ac643a-e6d3-5b23-9e5e-d7c490704eba', 'O Senhor É Meu Pastor (Salmo 23)', 'Chamados a Viver', 'D', 'Tom: D

Refrão:
D            G
O Senhor é meu pastor
A             D
Nada me faltará
Bm           Em
Me dá descanso junto as águas
A
Refrigera a alma
D            G
E me leva a repousar
A            D
Em pastos verdejantes
Bm         Em
E mantém na justiça
A              D
Por amor do seu nome
(Refrão 2x)

Estrofe 1:
G                                     A
E ainda que eu ande pelo vale da escuridão
D
Da morte
G                D
Eu não temerei mal nenhum
E                 A
Pois sempre estas comigo
D                  G
Bondade e misericórdia
A              D
Certamente me segurião
Bm         Em
E habitarei no Senhor
A           D
Para Sempre Amém', '', 'Cifra Club', 'https://www.cifraclub.com.br/chamados-a-viver/o-senhor--meu-pastor-salmo-23/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('763046c1-3a4e-535f-b208-dbd302572ba3', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'pos-comunhao', 14, '28ac643a-e6d3-5b23-9e5e-d7c490704eba', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('96dc710b-b147-5903-8e46-ee479d6d41a7', 'Oração de São Francisco', 'Pe. Irala', 'Am', 'Tom: Am

Am
Senhor
C             Dm             Am
Fazei-me um instrumento de vossa paz!
Dm                 F      Am
Onde houver ódio, que eu leve o Amor
Dm             F       Am
Onde houver ofensas, que eu leve o perdão
C               G      Am
Onde houver discórdia, que eu leve a união
C             Dm      Am
Onde houver dúvidas, que eu leve a fé
Dm              F     Am
Onde houver erros, que eu leve a verdade
Dm             F      Am
Onde houver desespero, que eu leve esperança
C           G        Am
Onde houver tristeza, que eu leve alegria
C              Dm       E
Onde houver trevas, que eu leve a luz

Am
Ó Mestre
C            Am    Dm
Fazei que eu procure mais
Am          E     Am     A7
Consolar, que ser consolado
Dm         C             G
Compreender, que ser compreendido
C               Am
Amar, que ser Amado
E                Am    A7
Pois é dando, que se recebe
Dm           C         G
É perdoando, que se é perdoado
C       E    Am
E é morrendo que se vive
F     E7           Am
Para a vida eterna', 'https://www.youtube.com/watch?v=7QVlNsODVkY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('59b8f50c-2f8a-5bf4-ad3e-d7722c7fb845', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'pos-comunhao', 15, '96dc710b-b147-5903-8e46-ee479d6d41a7', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5527bd6e-919c-5dc1-91fb-d5be8f8a6aef', 'Nossa Glória é a Cruz', 'Pe. José Weber', 'Am', 'Tom: Am

[Intro] Am  Dm  E

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus

Estrofe 1:
Dm        Am
Nós devemos gloriarmos
G           C
Nesta cruz de salvação
F           C
Traz-nos vida e liberdade
Dm          E
E nos dá ressurreição

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus

Estrofe 2:
Dm         Am
Foi preciso ao senhor
G           C
Para entrar na sua glória
F          C
Ser na cruz crucificado
Dm         E
É o caminho da vitória

[Solo] Am  Dm  E

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus

Estrofe 3:
Dm         Am
E quem quer viver unida
G           C
Sua vida à de Jesus
F          C
Não terá outro caminho
Dm             E
Pela cruz se chega à luz!

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus', 'https://www.youtube.com/watch?v=QNlIZ8dcYuU', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/nossa-gloria-e-a-cruz/simplificada/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ab3f5208-2bbe-56be-9957-7cdcb1fd8841', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'final', 16, '5527bd6e-919c-5dc1-91fb-d5be8f8a6aef', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f96f2a61-694f-5b7a-9156-5d1b819858e5', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'final', 17, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('453c9e1f-cf35-5ddf-995a-c80cbcc1ac19', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'final', 18, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d'; -- deve dar 19

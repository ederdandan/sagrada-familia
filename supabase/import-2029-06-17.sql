-- Repertório 2029-06-17 — 11º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/junho/2029-06-17.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', '2029-06-17', '19:00', '11º Domingo do Tempo Comum', 'verde', '1ª Leitura: Ex 19,2-6 · Salmo: Sl 99(100) — refrão: Nós somos o povo e o rebanho do Senhor. · 2ª Leitura: Rm 5,6-11 · Evangelho: Mt 9,36-10,8') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4316333d-c63c-5fea-aecc-6cc967140705', 'Povos, Batei Palmas', 'C. Silva', 'Eb', 'Tom: Eb

[Refrão]
Eb         Ab     Cm       Gm     Ab   Fm   Bb
Povos, batei palmas, aclamai a Deus com júbilo.
Ab   Eb   Gm   Cm   Eb   Bb   Eb
Aleluia, Aleluia, Aleluia!

[Estrofe 1]
Eb
Povos todos, batei palmas,
Cm      Gm
aclamai o Senhor com brados de alegria.
Ab  Cm  Fm  (Bb)

[Estrofe 2]
Eb
Cantai hinos a Deus, cantai,
Cm      Gm
cantai hinos ao nosso Rei, cantai.
Ab  Cm  Fm  (Bb)

[Estrofe 3]
Eb
Deus é Rei do universo:
Cm      Gm
cantai os hinos mais belos.
Ab  Cm  Fm  (Bb)

[Estrofe 4]
Eb
Deus reina sobre os povos.
Cm      Gm
Deus está sentado no trono sagrado.
Ab  Cm  Fm  (Bb)

[Estrofe 5]
Eb
Porque a Deus pertencem os poderes da terra,
Cm      Gm
Ele está acima de todas as coisas.
Ab  Cm  Fm  (Bb)', 'https://www.youtube.com/watch?v=cNBc_5_H_g4', 'MusiCristo', 'https://musicristo.pt/canticos/ver/povos-batei-palmas/pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8de5c3df-4bb8-58da-a214-9a672f716255', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'entrada', 0, '4316333d-c63c-5fea-aecc-6cc967140705', 'Eb', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c057018c-d6f3-58c6-b903-b3944c97ed0c', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'entrada', 1, '47b30f1c-4c4d-5556-a43f-10f9a892fb93', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a1297769-51b6-5203-be5a-c2163cb2d32e', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'entrada', 2, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6e5caad8-bcc9-577b-a4da-8c0ae226bf9e', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('192ef619-796f-5568-84ad-4fece7adc5af', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('39d35fc2-d570-55ca-b3ac-81dfd11477c7', 'A Vós, Senhor, Apresentamos', 'Elvira Dordlom', 'Bm', 'Tom: Bm

[Refrão]
Bm      G      D/F#     Em      Bm
A vós, Senhor, apresentamos estes dons
Bm      D      G      Bm
O pão e o vinho, aleluia!

[Estrofe 1]
D        Em       G     D/F#     Em     A     Bm
Que poderei retribuir ao Senhor Deus
por tudo aquilo que ele fez em meu favor?

[Refrão]
Bm      G      D/F#     Em      Bm
A vós, Senhor, apresentamos estes dons
Bm      D      G      Bm
O pão e o vinho, aleluia!

[Estrofe 2]
Bm      Em       G     D/F#     Em     A     Bm
Elevo o cálice da minha salvação
invocando o nome santo do Senhor

[Refrão]
Bm      G      D/F#     Em      Bm
A vós, Senhor, apresentamos estes dons
Bm      D      G      Bm
O pão e o vinho, aleluia!

[Estrofe 3]
D        Em       G     D/F#     Em     A     Bm
Vou cumprir minha promessa ao Senhor
na presença de seu povo reunido

[Refrão]
Bm      G      D/F#     Em      Bm
A vós, Senhor, apresentamos estes dons
Bm      D      G      Bm
O pão e o vinho, aleluia!

[Estrofe 4]
Bm      Em       G     D/F#     Em     A     Bm
Por isso oferto um sacrifício de louvor
invocando o nome santo do Senhor

[Refrão]
Bm      G      D/F#     Em      Bm
A vós, Senhor, apresentamos estes dons
Bm      D      G      Bm
O pão e o vinho, aleluia!', 'https://www.youtube.com/watch?v=7o5vVug5FNw', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/A+V%C3%B3s%2C+Senhor%2C+apresentamos+estes+dons-2679/t=-6', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7105a020-c6a3-575c-b4e1-41ff0c345504', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'oferendas', 5, '39d35fc2-d570-55ca-b3ac-81dfd11477c7', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('afd60f03-d3f0-56b7-9c5f-70181d681bc5', 'Pão e Vinho', 'Ministério Amor e Adoração', 'A', 'Tom: A

[Intro] D9  C#m7  Bm7

[Primeira Parte]
       A9              E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
        C#m7         D9            C#m7
Como sinal que Tu recolhes nossa oferta
            Bm7      Bm7/A   E
Tudo o que somos deixamos aqui
       A9              E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
        C#m7         D9            C#m7
Como sinal que Tu recolhes nossa oferta
            Bm7              E
Tudo o que somos deixamos aqui

[Refrão]
A/C#         D9           A/C#
     É um milagre que se dá
           D9       F°      F#m7
O pão e o vinho em corpo e sangue
         Bm        E
Vão se transformar
A/C#           D9            A/C#
     Não há limites para o amor
             D9               F#m7
Vem transformar também minha vida
       Bm7    E                    A4  A9
Oh Senhor, é Teu esse milagre de amor

[Segunda Parte]
       D9              A             Bm7
Pão e vinho Te apresentamos nesse altar
        F#m7         G9            F#m7
Como sinal que Tu recolhes nossa oferta
            Em7              A
Tudo o que somos deixamos aqui
       D9              A             Bm7
Pão e vinho Te apresentamos nesse altar
        F#m7         G9            F#m7
Como sinal que Tu recolhes nossa oferta
            Em7              A
Tudo o que somos deixamos aqui

[Refrão]
D/F#         G9           F#m7
     É um milagre que se dá
           G9               Bm7
O pão e o vinho em corpo e sangue
         Em7       A
Vão se transformar
D/F#           G9            F#m7
     Não há limites para o amor
             G9               Bm7
Vem transformar também minha vida
       Em7    A                    D9  Bm7  Em7
Oh Senhor, é Teu esse milagre de amor

[Final]
   A                    D9  Bm7  Em7
É Teu esse milagre de amor
   A                    D9
É Teu esse milagre de amor', 'https://www.youtube.com/watch?v=m_piMLNVbVE', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-amor-e-adoracao/pao-e-vinho/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('83cb1be4-cfc5-5cdb-93e7-3069fc01fc97', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'oferendas', 6, 'afd60f03-d3f0-56b7-9c5f-70181d681bc5', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('84958598-df46-50d0-8da7-60c4dcba3ace', 'A Festa dos Dons', 'João de Araújo (letra) / André J. Zamur (música)', 'C', 'Tom: C

[Estrofe 1]
C         G               Am
No templo santo, a te ofertar
           F                 G
Um dom sublime, ó Deus de amor
    F       F#º   Em       A7
Teu filho infante a nos salvar
Dm        G        F    C
Da vida escrava, libertador!

[Refrão]
   Dm   G7              C
Natal! Festa de harmonia
   Dm  G7              C
O amor veio nos libertar
     Gm        C7       F
E Deus na feliz liturgia
                C    G7      C
Nos faz também dons neste altar!
     F          C    G7      C   G7  C
Nos faz também dons neste altar!

[Estrofe 2]
C        G            Am
Repica o sino lá em Belém
           F              G
E gente simples vem adorar
    F      F#º   Em         A7
É o Deus menino, salvar-nos vem
Dm         G          F     C
Do mal, da morte, vem nos livrar

[Refrão]
   Dm   G7              C
Natal! Festa de harmonia
   Dm  G7              C
O amor veio nos libertar
     Gm        C7       F
E Deus na feliz liturgia
                C    G7      C
Nos faz também dons neste altar!
     F          C    G7      C   G7  C
Nos faz também dons neste altar!

[Estrofe 3]
C      G                Am
Mãe oferente, mãe tão feliz
           F             G
Que tudo guarda no coração
    F         F#º   Em       A7
Assim, por todos o céu bendiz
Dm       G        F   C
E dá seu filho em oblação

[Refrão]
   Dm   G7              C
Natal! Festa de harmonia
   Dm  G7              C
O amor veio nos libertar
     Gm        C7       F
E Deus na feliz liturgia
                C    G7      C
Nos faz também dons neste altar!
     F          C    G7      C   G7  C
Nos faz também dons neste altar!', 'https://www.youtube.com/watch?v=fBZ-wFG0Wgg', 'Cifra Club', 'https://www.cifraclub.com.br/joao-de-araujo/a-festa-dos-dons-part-andre-zamur-e-coral-imaculada-conceicao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('90dc1675-391d-5fd2-8c0c-0179d7035207', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'oferendas', 7, '84958598-df46-50d0-8da7-60c4dcba3ace', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('062f5fe9-fe53-52c8-8a64-14bfd6ddb4a9', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d3e0fde8-b86d-592b-bd19-b0fab3459ae3', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7befbf1a-3a00-5cc6-921e-9bc28c6bf7de', 'O Reino de Deus é Como a Semente', 'Joaquim Fonseca de Souza', 'Em', 'Tom: Em

[Refrão]
Em       C     Am    B
O Reino de Deus, qual grão de mostarda
Em
Se faz grande arbusto das aves pousadas.
C     Am    B
O Reino de Deus, qual grão de mostarda
Em
Se faz grande arbusto das aves pousadas.

[Estrofe 1]
Em     Bm    Em
1. Vamos juntos dar glória ao Senhor
G      D     G
E a seu nome fazer louvação
Em     Bm    Em
Procurei o Senhor, me atendeu
Am     C     Em
Me livrou de uma grande aflição

[Estrofe 2]
Em     Bm    Em
2. Olhem todos pra ele e se alegrem
G      D     G
Todo tempo sua boca sorria!
Em     Bm    Em
Este pobre gritou e ele ouviu
Am     C     Em
Fiquei livre de minha agonia

[Estrofe 3]
Em     Bm    Em
3. Acampou na batalha seu anjo
G      D     G
Defendendo seu povo e o livrando
Em     Bm    Em
Provem todos, pra ver como é bom
Am     C     Em
O Senhor que nos vai abrigando.

[Estrofe 4]
Em     Bm    Em
4. Santos todos, adorem o Senhor
G      D     G
Aos que o amam, nenhum mal assalta
Em     Bm    Em
Quem é rico, empobrece e tem fome
Am     C     Em
Mas, a quem busca a Deus, nada falta.

[Estrofe 5]
Em     Bm    Em
5. Ó meus filhos, escutem o que eu digo,
G      D     G
Pra aprender o temor do Senhor.
Em     Bm    Em
Qual o homem que ama sua vida,
Am     C     Em
Pra viver os seus dias com amor?

[Refrão]
Em       C     Am    B
O Reino de Deus, qual grão de mostarda
Em
Se faz grande arbusto das aves pousadas.
C     Am    B
O Reino de Deus, qual grão de mostarda
Em
Se faz grande arbusto das aves pousadas.

[Estrofe 6]
Em     Bm    Em
6. Tua língua preserva do mal
G      D     G
E não deixes tua boca mentir.
Em     Bm    Em
Ama o bem e detesta a maldade,
Am     C     Em
Vem a paz procurar e seguir!

[Estrofe 7]
Em     Bm    Em
7. Sobre o justo o Senhor olha sempre
G      D     G
Seu ouvido se põe a escutar
Em     Bm    Em
Que teus olhos se afastem dos maus
Am     C     Em
Pois, ninguém deles vai se lembrar.

[Estrofe 8]
Em     Bm    Em
8. Deus ouviu, quando os justos chamaram
G      D     G
E livrou-os de sua aflição.
Em     Bm    Em
Está perto de quem se arrepende
Am     C     Em
Ao pequeno ele dá salvação.

[Estrofe 9]
Em     Bm    Em
9. Para o justo há momentos amargos,
G      D     G
Mas vem Deus pra lhe dar proteção.
Em     Bm    Em
Ele guarda com amor os seus ossos:
Am     C     Em
Nenhum deles terá perdição.

[Estrofe 10]
Em     Bm    Em
10. A malícia do ímpio o liquida,
G      D     G
Quem persegue o inocente é arrasado.
Em     Bm    Em
O Senhor a seus servos liberta,
Am     C     Em
Quem o abraça, não é castigado.

[Refrão]
Em       C     Am    B
O Reino de Deus, qual grão de mostarda
Em
Se faz grande arbusto das aves pousadas.
C     Am    B
O Reino de Deus, qual grão de mostarda
Em
Se faz grande arbusto das aves pousadas.', '', 'Acorde Santo', 'https://acordesanto.com.br/musica/o-reino-de-deus-e-como-a-semente-joaquim-fonseca/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c7f81b13-8651-5663-a33d-a7fa41cca4e2', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'comunhao', 10, '7befbf1a-3a00-5cc6-921e-9bc28c6bf7de', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c50dbd91-2d7c-5921-a312-93d8c3f3b867', 'Como o Pai Me Amou', 'José Miguel Cubeles', 'D', 'Tom: D

[Refrão]
C        Em       Am
Como o Pai me amou,
F        Dm       G
eu vos tenho amado.
C        G        Am
Permanecei no meu amor,
F        G        C
permanecei no meu amor.

[Estrofe 1]
Am       Em
Se guardarem minhas palavras
F        G        C
e se amarem como irmãos,
Em       Am
partilharão com alegria
F        Dm       G
o dom da fraternidade.

[Estrofe 2]
Se fizerem o que vos mando
e se amarem a verdade,
frutos dareis em abundância,
meu amor manifestar-se-á.

[Estrofe 3]
Não vereis amor tão grande
como aquele que vos dei.
Por vós darei a minha vida,
amai-vos como Eu vos amei.

[Estrofe 4]
Se forem firmes no caminho,
seguindo sempre a verdade,
partilharão meu pleno gozo,
de amar como o Pai me amou.

[Refrão]
C        Em       Am
Como o Pai me amou,
F        Dm       G
eu vos tenho amado.
C        G        Am
Permanecei no meu amor,
F        G        C
permanecei no meu amor.', '', 'Cancioneiro MMaría (Yumpu)', 'https://www.yumpu.com/pt/document/view/12723298/mmaria-musicas-maravilhas-missao-mariamusicasinfo/43', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dac7e814-1723-5e0a-8b99-ee8d1e3742e9', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'comunhao', 11, 'c50dbd91-2d7c-5921-a312-93d8c3f3b867', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cf27a8ab-b7fa-5c54-b2e9-901d6a632080', 'A Força da Eucaristia', 'Irmã Míria T. Kolling', 'G', 'Tom: G

[Estrofe 1]
  G             Eº        Am  D7
1. Quando te domina o cansaço
G            Em         Am    B7
E já não puderes dar um passo
         Em             G7
Quando o bem ao mal ceder
      C              E7
E tua vida não quiser
        Am       D7
Ver um novo amanhecer
G          G7      C         Cm
Levanta-te e come! Levanta-te e come
G                A7   D         G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!

[Estrofe 2]
  G         Eº              Am   D7
2. Quando te perderes no deserto
G           Em          Am   B7
E a morte então sentires perto
           Em           G7
Sem mais força pra subir
      C              E7
Sem coragem de assumir
        Am         D7
O que Deus de ti pedir
 G          G7       C         Cm
Levanta-te e come! Levanta-te e come
G                A7   D         G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!

[Estrofe 3]
  G              Eº           Am    D7
3. Quando a dor, o medo, a incerteza
G         Em            Am   B7
Tentam apagar tua chama acesa
    Em          G7
E tirar do coração
      C             E7
A alegria e a paixão
          Am           D7
De lutar, não ser em vão
G            G7        C         Cm
Levanta-te e come! Levanta-te e come
G          A7   D          G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!

[Estrofe 4]
  G            Eº        Am   D7
4. Quando não achares o caminho
G          Em           Am   B7
Triste e abatido, vais sozinho
    Em                G7
O olhar sem brilho e luz
        C             E7
Sob o peso de tua cruz
        Am           D7
Que a lugar nenhum conduz
G            G7      C         Cm
Levanta-te e come! Levanta-te e come
G                A7   D          G
Que o caminho é longo, caminho longo!

[Refrão]
G              Em            Am    D7
Eu sou teu alimento, ó caminheiro!
     G           Em        A7   D7
Eu sou o pão da vida verdadeiro!
   G           G7
Te faço caminhar
         C          Cm
Vale e monte atravessar
G          A7  D7       G
Pela Eucaristia, Eucaristia!', 'https://www.youtube.com/watch?v=1RrG0ztKHUY', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/a-forca-da-eucaristia/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('62f93548-21f4-5580-914e-186b69c1656e', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'comunhao', 12, 'cf27a8ab-b7fa-5c54-b2e9-901d6a632080', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0d7e032-bf8b-54d0-b4cc-522d8c1d9c2b', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'pos-comunhao', 13, '717fe022-0d9d-542a-bdbb-ca7e69301b01', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('75c6657f-cc43-5726-94d2-09ed3bf9703b', 'Cantarei Eternamente', 'Comunidade Católica Shalom', 'G', 'Tom: G

[Intro] G  Bm7  C9  C/D

G        Bm7      C       C/D      G
Cantarei eternamente as bondades do Senhor,
Bm7      C        C#°      D9
pois Ele resgatou-me, rendo graças pelas
D#°      Em7      E7
maravilhas que Ele fez
Am7      Bm7      C9       D       Em7      Bm7
Viverei eternamente a serviço do meu Rei
C9       D9       Em7      Bm7
Cantarei eternamente júbilos ao Senhor
C9             D
Ao Senhor meu Rei

Em7      Bm7      C9       D9       Em7
Louvores sejam dados àquele que é o Senhor,
Bm7      C9       D9       Em7
Glórias sejam dadas sempre com fervor
Bm7      C9       D9       G
Pois Ele nos libertou

Am7      Bm7      C9       D       Em7      Bm7
Viverei eternamente a serviço do meu Rei
C9       D9       Em7      Bm7
Cantarei eternamente júbilos ao Senhor
C9             D
Ao Senhor meu Rei

[Modulação para Bb]
A#       Dm7      Eb9      F9
Viverei eternamente a serviço do meu Rei
A#       Dm7      Eb9      F9
Cantarei eternamente júbilos ao Senhor
Cm7      Dm7      Eb9      F9
Ao Senhor meu Rei', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/cantarei-eternamente/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('173f3ccb-d98c-58d8-9a99-7f48ffd34215', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'pos-comunhao', 14, '75c6657f-cc43-5726-94d2-09ed3bf9703b', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a1725f53-59bf-5cd8-95e7-b9f3af3203ef', 'O Senhor É Bom', 'Comunidade Católica Colo de Deus', 'C', 'Tom: C

[Intro] F/A  C  G7/4

F/A      C    G7/4
O Senhor é bom
      F/A C G7/4
Ele é bom
F/A   C       G7/4
O Senhor é bom
      F/A C G7/4
Ele é bom

  F    C   Am7       G7/4
Eterna é a sua misericórdia
  F    C   Am7        G7/4
Eterna é a sua misericórdia
  F    C   Am7      G7/4
Eterna é a sua misericórdia
      F/A C  G7/4
Ele é bom', 'https://www.youtube.com/watch?v=5uE5S-fYjD0', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-colo-de-deus/o-senhor--bom/acustico-2018.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eb6dae53-9bc3-5ff6-b8d5-e57b7095d5ac', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'pos-comunhao', 15, 'a1725f53-59bf-5cd8-95e7-b9f3af3203ef', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('22a27226-daa3-5fe1-b136-7986f5b81103', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'final', 16, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0d1a6af5-f511-56ab-b3c0-d11de32935c6', 'Ide Pelo Mundo', 'Pe. José Cândido da Silva', 'A', 'Tom: A

[Refrão]
A   E       A  E    A E       A  A7
  Ide  pelo mundo,  ide pelo mundo
        D   E         C#m  F#7
E anunciai,    e anunciai
      Bm       E        A
O Evangelho a toda criatura
A   E       A  E    A E       A  A7
  Ide  pelo mundo,  ide pelo mundo
        D   E         C#m  F#7
E anunciai,    e anunciai
      Bm       E        A
O Evangelho a toda criatura

[Estrofe 1]
 (E7)        A                   C#m  (F#7)
 1. Eu vós envio, servidores do Reino
         Bm      E                 A
Onde estiverdes    eu convosco estarei
(E7)          A                  C#m  (F#7)
     Eu vos envio, despojados de tudo
       Bm    E                A
Só levareis     a bagagem do amor

[Estrofe 2]
(E7)         A                 C#m  (F#7)
2.  Eu vos envio, promotores da paz
           Bm  E               A
Ministros sois   da reconciliação
(E7)          A                C#m   (F#7)
    Eu vos envio, mensageiros alegres
           Bm     E                 A
Quem encontrardes    tratareis com amor

[Estrofe 3]
 (E7)          A                  C#m  (F#7)
3.   Eu vos envio, testemunhas da vida
          Bm   E                A
Clamor supremo,  vocação universal
(E7)          A                   C#m   (F#7)
    Eu dou a todos vida plena e fecunda
          Bm    E                A
Sinais de morte   combatei, é o mal

[Estrofe 4]
 (E7)          A                   C#m  (F#7)
4.   Eu vos envio, construtores do amor
        Bm    E                   A
Fazei irmãos,   Deus é o Pai, proclamai
(E7)        A                 C#m  (F#7)
    Cidade viva, um só povo formai
        Bm     E                 A
Um só batismo,   só um Senhor adorai', '', 'Cifra Club', 'https://www.cifraclub.com.br/pe-jose-candido-da-silva/ide-pelo-mundo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('087ddfa6-8887-5b2f-8980-e8c398acf0c9', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'final', 17, '0d1a6af5-f511-56ab-b3c0-d11de32935c6', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('44b0775d-3348-5166-86d1-f702147727da', 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e', 'final', 18, '049b1990-8989-5e01-b6df-e7db96cb39f7', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c6ae4a1c-e0b0-5c99-9cc6-7f049cc90d9e'; -- deve dar 19

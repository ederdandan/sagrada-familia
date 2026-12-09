-- Repertório 2027-06-13 — 11º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/junho/2027-06-13.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('37965d2d-75b3-5be2-b0a6-856a1a444bc0', '2027-06-13', '19:00', '11º Domingo do Tempo Comum', 'verde', '1ª Leitura: Ez 17,22-24 · Salmo: Sl 91 — refrão: Como é bom agradecermos ao Senhor · 2ª Leitura: 2Cor 5,6-10 · Evangelho: Mc 4,26-34') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bca067db-7be9-5f6a-ab3f-5f7981575aa3', 'O Povo de Deus', 'Pe. Zezinho', 'Bb', 'Tom: Bb

[Estrofe 1]
           Bb                F7              Cm   F7           Bb   F7
O povo de Deus no deserto andava, mas à sua frente alguém caminhava
           Bb               F7                Cm   F7            Bb
O povo de Deus era rico em nada, só tinha esperança e o pó da estrada

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm                 Cm   F7         Bb
Somente a tua graça me basta e mais nada

[Estrofe 2]
           Bb              F7             Cm     F7          Bb     F7
O Povo de Deus também vacilava, e às vezes custava a crer no amor
           Bb               F7             Cm    F7      Bb
O Povo de Deus, chorando rezava, pedia perdão e recomeçava

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm               Cm    F7           Bb
Perdoa se às vezes não creio em mais nada

[Estrofe 3]
           Bb               F7            Cm    F7          Bb  F7
O Povo de Deus também teve fome e Tu lhe mandaste o pão lá do céu
           Bb                F7                Cm     F7            Bb
O Povo de Deus, cantando, deu graças, provou teu amor, teu amor que não passa

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm                 Cm   F7         Bb
Tu és alimento na longa jornada!

[Estrofe 4]
           Bb                F7             Cm    F7           Bb   F7
O Povo de Deus ao longe avistou a terra querida que o Amor preparou
           Bb                F7                Cm     F7            Bb
O Povo de Deus corria e cantava e, nos seus louvores, Teu poder proclamava

[Refrão]
Bb7                 Eb         F7                Dm
Também sou teu povo, Senhor, estou nessa estrada
Gm                Cm    F7         Bb
Cada dia mais perto da terra esperada! (3x)', 'https://www.youtube.com/watch?v=CtVUwNdbaKQ', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/o-povo-de-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b25f9432-32cd-578e-b0ad-21d2e84ff4fa', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'entrada', 0, 'bca067db-7be9-5f6a-ab3f-5f7981575aa3', 'Bb', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8d1a82e8-143b-5cb1-a63d-ebe654516e18', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'entrada', 1, '47b30f1c-4c4d-5556-a43f-10f9a892fb93', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'Alegres Vamos à Casa do Pai', 'Irmã Míria T. Kolling', 'E', 'Tom: E

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 1]
      C#m               F#m
A alegria nos vem do Senhor,
      B7        B7/F#  B7/A  G#m
seu amor nos conduz pela mão
       Fº        C#7        F#m
Ele é luz que ilumina o seu povo,
       Bbm5+      F#7       B7
com segurança lhe dá a salvação

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 2]
    C#m                      F#m
O Senhor nos concede os seus bens,
       B7         B7/F#    B7/A    G#m
nos convida à sua mesa sentar
     Fº      C#7         F#m
E partilha conosco o seu pão,
        Bbm5+     F#7         B7
somos irmãos ao redor deste altar

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 3]
     C#m                  F#m
Voltarei sempre à casa do Pai,
        B7       B7/F#  B7/A  G#m
de meu Deus cantarei o louvor
     Fº      C#7      F#m
Só será bem feliz uma vida
              Bbm5+     F#7       B7
que busque em Deus sua fonte de amor

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor', 'https://www.youtube.com/watch?v=vkMUftMaGs8', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/alegres-vamos-a-casa-do-pai/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3a0b66ca-0f38-5f65-9d11-572092536216', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'entrada', 2, '9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('784ea580-b137-5b33-8963-6cc9d3beb4c4', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a62cd48c-de0f-53d0-9631-5dff5ba7a4e3', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e2d5f6c0-6b4c-563d-a69a-8c6c7530c896', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'oferendas', 5, '58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6f54bbb5-f906-5d16-9a1d-c576b64eea82', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'oferendas', 6, 'afd60f03-d3f0-56b7-9c5f-70181d681bc5', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e6fa9e06-2f34-5a97-82ba-58de06620464', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'oferendas', 7, '39d35fc2-d570-55ca-b3ac-81dfd11477c7', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3cac6e9b-1b7f-5e03-8440-c1062f6991d3', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e46ab9e0-0365-565f-aa8a-156fb6d8bdd6', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('adf632e2-721d-5889-bd00-9289aae35d72', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'comunhao', 10, '7befbf1a-3a00-5cc6-921e-9bc28c6bf7de', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1e8c9c95-c2f7-58d1-a71c-374c2dc47a90', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'comunhao', 11, '18c6ba47-09c9-5dbe-abbc-d66f9cf22650', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4551bc61-7e7e-5d98-8eae-337f68db68e0', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'comunhao', 12, 'c50dbd91-2d7c-5921-a312-93d8c3f3b867', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1833f14f-f8da-583b-a4c7-02cfed0a2fe3', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'pos-comunhao', 13, '717fe022-0d9d-542a-bdbb-ca7e69301b01', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d3f8ac21-d2c4-583a-8029-dd6b4278f687', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'pos-comunhao', 14, '75c6657f-cc43-5726-94d2-09ed3bf9703b', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b68bce23-365c-5ecf-bfb6-d141f71d66e8', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'pos-comunhao', 15, '03951817-aff6-549f-aa69-c1fd75867490', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('72946055-a0b5-53da-accc-580e987746c6', 'É Missão de Todos Nós', 'Zé Vicente', 'E', 'Tom: E

E                      A  B7            E
O Deus que me criou, me quis, me consagrou para anunciar o seu amor!
E                      A  B7            E
O Deus que me criou, me quis, me consagrou para anunciar o seu amor!

[Estrofe 1]
 B7               E
Eu sou como a chuva em terra seca
 B7               E   E7
Eu sou como a chuva em terra seca
     A         E    B7               E E7
Pra saciar, fazer brotar eu vivo pra amar e pra servir!
     A         E    B7               E E7
Pra saciar, fazer brotar eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 2]
 B7                  E
Eu sou como a flor por sobre o muro
 B7                  E   E7
Eu sou como a flor por sobre o muro
     A         E    B7              E   E7
Eu tenho mel, sabor do céu, eu vivo pra amar e pra servir!
     A         E    B7              E
Eu tenho mel, sabor do céu, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 3]
 B7                 E
Eu sou como estrela em noite escura
 B7                 E  E7
Eu sou como estrela em noite escura
     A        E     B7               E E7
Eu levo a luz, sigo a Jesus, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 4]
 B7            E
Eu sou como abelha na colméia
 B7            E   E7
Eu sou como abelha na colméia
    A          E     B7              E   E7
Eu vou voar, vou trabalhar, eu vivo pra amar e pra servir!
    A          E     B7              E
Eu vou voar, vou trabalhar, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 5]
  B7              E
Eu sou, sou profeta da verdade
  B7              E    E7
Eu sou, sou profeta da verdade
       A         E      B7              E   E7
Canto a justiça e a liberdade, eu vivo pra amar e pra servir!
      A         E      B7               E
Canto a justiça e a liberdade, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!', 'https://www.youtube.com/watch?v=NUDdJH03-CY', 'Cifra Club', 'https://www.cifraclub.com.br/ze-vicente/e-missao-de-todos-nos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b8c2c0b3-7df5-5afa-a7ce-a43d36f2d20a', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'final', 16, '72946055-a0b5-53da-accc-580e987746c6', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('79b0ebd0-a68f-57d6-bf4d-572e35915294', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'final', 17, '0d1a6af5-f511-56ab-b3c0-d11de32935c6', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a930f526-ae84-59a3-9bf3-0e465430134b', 'Brilhe a Vossa Luz', 'Pe. Ney Brasil', 'C', 'Tom: C

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 1]
                     G7                 C
Vós sois a luz do mundo, a todos aclarai
               G7                    C
Afugentando as trevas, ao pai glorificai!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 2]
                   G7                         C
A vossa luz é o Cristo que dentro em vós está
               G7                C
Via, verdade e vida, ele vos guiará!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 3]
                    G7                   C
Rompendo o jugo iníquo, banindo a opressão
              G7                     C
A vossa luz rebrilha e as trevas fugirão!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 4]
                  G7                       C
Ninguém a luz acende deixando-a se esconder
             G7                   C
Vossa luz ilumine, faça a vida vencer!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!', 'https://www.youtube.com/watch?v=3OGNgZgtELw', 'Cifra Club', 'https://www.cifraclub.com.br/pe-ney-brasil/brilhe-a-vossa-luz/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0896e2ac-61d2-5463-9f30-1ead4db2c4cc', '37965d2d-75b3-5be2-b0a6-856a1a444bc0', 'final', 18, 'a930f526-ae84-59a3-9bf3-0e465430134b', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '37965d2d-75b3-5be2-b0a6-856a1a444bc0'; -- deve dar 19

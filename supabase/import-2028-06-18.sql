-- Repertório 2028-06-18 — 11º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/junho/2028-06-18.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('1c7c3353-2e32-5a18-bd18-831c4777409b', '2028-06-18', '19:00', '11º Domingo do Tempo Comum', 'verde', '1ª Leitura: 2Sm 12,7-10.13 · Salmo: Sl 31(32) — refrão: Eu confessei, afinal, meu pecado e perdoastes, Senhor, minha falta. · 2ª Leitura: Gl 2,16.19-21 · Evangelho: Lc 7,36-8,3') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('af66f35a-43a8-56fe-bb73-c106972c2215', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'entrada', 0, 'bca067db-7be9-5f6a-ab3f-5f7981575aa3', 'Bb', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15c97ceb-aa5d-5cc8-a0f7-8af535781725', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'entrada', 1, '47b30f1c-4c4d-5556-a43f-10f9a892fb93', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('79527145-f748-5958-9099-8224ee7109d1', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'entrada', 2, '9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('74c6b209-1489-5bd0-9f58-9de590195950', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('92b9988a-8670-53c8-a843-cedcb1ebc89b', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8df22432-71b6-50c6-9b59-c7938f93c213', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'oferendas', 5, '58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('64995695-d2c2-5906-839f-e660e94ee807', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'oferendas', 6, 'afd60f03-d3f0-56b7-9c5f-70181d681bc5', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b16deed2-5292-5b6c-8d25-b22c6e7f07c3', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'oferendas', 7, '39d35fc2-d570-55ca-b3ac-81dfd11477c7', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('481044aa-3555-5f98-8cff-f2ef4ff263bd', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6877e1f3-1768-5b7e-a14c-7707f28408c1', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b10b145-a846-5546-9893-0231a44c0b0a', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'comunhao', 10, '18c6ba47-09c9-5dbe-abbc-d66f9cf22650', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('872dc70c-1b60-5df2-bc29-4aee937652f2', 'Eu Não Sou Digno', 'Pe. Zezinho', 'G', 'Tom: G

[Estrofe 1]
G                Am7                     D7
Eu não sou digno, ó meu Senhor.
                   Gº  G                   Am7                    D7
Eu não sou digno de que Tu entres, ó meu Senhor.
        Gº     G                Dm7    G7                      C     C#º
Na minha casa, porque és tão Santo e eu pecador.
                     G       Em   Am    D7   G
Eu nem me atrevo até pedir este favor

[Estrofe 2]
G                  Am7                    D7
Eu não sou digna, ó meu Senhor.
                   Gº  G                    Am7                   D7
Eu não sou digna de que tu entres, ó meu Senhor.
         Gº    G                  Dm7 G7            C     C#º
Na minha casa. Meu coração é tão pecador
                       G       Em   Am    D7   G
que nem me atrevo a te pedir este favor

[Refrão]
                  D7             G                        D              Am7   D7(9)    G
Mas se disseres uma palavra, a minha casa se transformará
             D7             G      E7        Am             D7      G
Uma palavra é suficiente, suavemente ela nos salvará.

[Refrão]
                  D7             G                        D              Am7   D7(9)    G
Mas se disseres uma palavra, a minha casa se transformará
             D7             G      E7        Am             D7      G
Uma palavra é suficiente, suavemente ela nos salvará.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Música Católica', 'https://www.musicacatolica.com.br/padrezezinho/cifra/padre-zezinho-eu-nao-sou-digno/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d74ded40-21fb-543f-ba0c-d122456b6676', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'comunhao', 11, '872dc70c-1b60-5df2-bc29-4aee937652f2', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('310ded60-e50f-502b-95d6-d61ca830fe08', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'comunhao', 12, 'c01bd4d3-f9cd-5a3c-8765-6ea5814b7440', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('834ede50-e0d5-5948-b9ce-8e93f018560e', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'pos-comunhao', 13, '03951817-aff6-549f-aa69-c1fd75867490', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('85a5f995-5a46-580b-b054-f6353acede90', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'pos-comunhao', 14, '75c6657f-cc43-5726-94d2-09ed3bf9703b', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c3901f32-552e-5739-8849-bc93ebef7c64', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'pos-comunhao', 15, '717fe022-0d9d-542a-bdbb-ca7e69301b01', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7d8d1764-3567-5d4d-84e6-67d4bfe9a2ed', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'final', 16, '72946055-a0b5-53da-accc-580e987746c6', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bb4b2ab0-f690-516f-99f4-df6936793516', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'final', 17, '0d1a6af5-f511-56ab-b3c0-d11de32935c6', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1516f912-274b-52d5-9979-f2746dd11a24', 'Mãe do Meu Senhor', 'Comunidade Católica Missão Maria de Nazaré', 'C', 'Tom: C

[Intro] C9  G/B  Am7  Am/G
        F7  C/E  Dm7  G4

  C9   G/B          Am7
Maria mãe do meu Senhor
   Am/G       F  C/E    Dm  G4
A mãe do Salvador, Maria
   C9     G/B        Am
Ensina a amar o Redentor
  Am/G             F
Amar com o mesmo amor
          Dm    G4  G
Com que você amou

 C9    G/B               Am
Amar, amar com o mesmo olhar
   Am/G        F      Dm  G4
Olhar e contemplar o Salvador
      C9        G/B     Am
Pois já que foste escolhida
    Am/G          F  C/E
Por Deus és tu bendita
     Dm     G4   A7
Te peço ó mãe

   D9  A/C#          Bm
Maria mãe do meu Senhor
               G  D/F#   Em  A4
A mãe do Salvador, Maria
   D9      A/C#      Bm
Ensina a amar o Redentor
                   G
Amar com o mesmo amor
          Em    A4  A   B7
Com que você amou

  E    B/D#               C#m
Amar, amar com o mesmo olhar
               A      F#m  B4
Olhar e contemplar o Salvador
      E7M       B/D#    C#m
Pois já que foste escolhida
                  A   E/G#
Por Deus és tu bendita
     F#m11  B4
Te peço ó mãe

[Final] E7M  F#m11  G#m11  A  E7M
        E7M  F#m11  G#m11  A  E7M', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-missao-maria-de-nazare/mae-do-meu-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2baf09f9-d345-5e9d-a4dd-39c2234ca10c', '1c7c3353-2e32-5a18-bd18-831c4777409b', 'final', 18, '1516f912-274b-52d5-9979-f2746dd11a24', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1c7c3353-2e32-5a18-bd18-831c4777409b'; -- deve dar 19

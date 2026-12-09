-- Repertório 2027-06-27 — 13º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/junho/2027-06-27.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('c52aadad-5ee8-596a-9426-b43e32f820f5', '2027-06-27', '19:00', '13º Domingo do Tempo Comum', 'verde', '1ª Leitura: Sb 1,13-15.2,23-24 · Salmo: Sl 29(30) — refrão: Eu vos exalto, ó Senhor, pois me livrastes e preservastes minha vida da morte! · 2ª Leitura: 2Cor 8,7-15 · Evangelho: Mc 5,21-43') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3fdbf0f5-e303-5de1-a943-8925091b4b3e', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'entrada', 0, '9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c24f4f46-6e4c-5b4a-99cd-21ebb02692bc', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'entrada', 1, '4316333d-c63c-5fea-aecc-6cc967140705', 'Eb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2eaac6b7-bcaa-5afd-be17-b41410c719b4', 'Deus Está Aqui', 'Músicas Católicas', 'C', 'Tom: C

[Intro] G7  C  G7  Am  C7  F  G7

[Estrofe 1]
C      G  Am7  C  G
Deus está aqui, sim, Ele está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir

[Estrofe 2]
C      G  Am7  C  G
Jesus está aqui, sim, Ele está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir

[Estrofe 3]
C      G  Am7  C  G
Maria está aqui, sim, ela está aqui, aleluia!
F                G       C
Tão certo como o ar que eu respiro
F               G         Em  Am
Tão certo como o amanhã que se levanta
Dm              G                 C
Tão certo como eu te falo e podes me ouvir', 'https://www.youtube.com/watch?v=HQbOtM6vFJs', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/1169035/letra/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('db92e03b-ccf6-518c-9346-0ae0039a1325', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'entrada', 2, '2eaac6b7-bcaa-5afd-be17-b41410c719b4', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cfcddf54-4db4-5064-8eae-9bbdfd640f54', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1724635-5020-5056-9176-a447da4c954e', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0206ef05-2c8c-502e-ba89-eb0319468ced', 'Graça e Paz', 'Pe. Zezinho', 'G', 'Tom: G

[Intro] G  C

[Estrofe 1]
   G             C
Na terra que me deu o trigo
  D7                 G
No trigo que me deu o pão
 G/B                      C
Contritamente eu me ajoelho
Am                      G
Mostrando a minha gratidão
   G               C
E pelo irmão desconhecido
     D7/F#            G C
Que o trigo esteve a semear
G                         C             G
Sinceramente eu te agradeço, meu Senhor
                    D7    G
Pelo pão que vai me alimentar

[Estrofe 2]
  G              C
No ágape de amor fraterno
D7                  G
Na mesa onde eu me sinto irmão
G/B                    C
Humildemente tomo assento
Am                       G
E sinto alegre o coração
   G                 C
E pelos que se afadigaram
    D7/F#                    G C
Prá dar-me o pão que eu vou comer
G                         C             G
Sinceramente eu te agradeço, meu Senhor
               D7     G
E prometo não vos esquecer', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/graca-e-paz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('69026326-e6c1-5c86-b2ae-0ea54c77af13', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'oferendas', 5, '0206ef05-2c8c-502e-ba89-eb0319468ced', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0bfe60fa-851a-5c4e-81b2-fbf367f8eaf8', 'Oferta de Amor', 'Ministério Koinonya de Louvor', 'G', 'Tom: G

[Primeira Parte]
G                   D        Em
Venho Senhor, minha vida oferecer
C           G      Am     D
Como oferta de amor e sacrifício
G         D      Em
Quero minha vida a Ti entregar
 C           D             G  D
Como oferta viva em teu altar
G                   D         Em
Venho Senhor, minha vida oferecer
C           G       Am      D
Como oferta de amor e sacrifício
G          D       Em
Quero minha vida a Ti entregar
 C           D      G        D
Como oferta viva em teu altar

[Segunda Parte]
C    D          Bm  Em
Pois pra te adorar
 C    D      Em
Foi que eu nasci
Bm               C
Cumpre em mim o teu querer
 Am            D             G  Am Bm
Faça o que está em teu coração
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am           D       G
Estar  ao  teu lado, Senhor
C    D          Bm  Em
Pois pra te adorar
 C    D      Em
Foi que eu nasci
Bm               C
Cumpre em mim o teu querer
 Am            D             G  Am Bm
Faça o que está em teu coração
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am           D       G   D
Estar  ao  teu lado, Senhor

[Final]
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am    C   G     D
Estar   ao  teu lado
   Am    C   G   Em
Estar   ao  teu lado
   Am    C   G   D        G
Estar   ao  teu lado, Senhor
( Bm  C  D )
   G
Senhor', 'https://www.youtube.com/watch?v=37NTtPilj0A', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-koinonya-de-louvor/oferta-de-amor/simplificada-2/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('78ecfb49-7208-5ac4-8f63-35bb9bd15a8f', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'oferendas', 6, '0bfe60fa-851a-5c4e-81b2-fbf367f8eaf8', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1bcdec0f-2d59-59dd-9939-8a0975b54a36', 'Nossa Oferta de Amor', 'Comunidade Católica Shalom', 'D', 'Tom: D

[Intro] Bm  G  D  A/C#  Bm  G/B  D  A/C#  Em  D/F#  G

[Estrofe 1]
D            A         G
Vidas que se ofertam neste altar
D            A     G
Para novas vidas gerar
Bm                  G       D            A     Em   D/F#   G
Como o grão de trigo cai e morre para frutificar

[Estrofe 2]
D             A           G
Dons que se consagram neste altar
D                A     G
O eterno vem o tempo tocar
Bm             G         D        A     Em
Sacrifício de amor que sempre se renovará
          D/F#              G                A
Como no altar da cruz, o milagre da vida se fará

[Refrão]
Bm            G          D          A
Hoje nossa pobreza se encontra no altar
Bm            G        D    A
Com a tua grandeza, senhor!
Bm            G          D        A
Nossa vida perdida no vinho e no pão
Bm            G        D    A
Eis a nossa oferta de amor!
Bm  G  D  A/C#
De amor!
Bm  G  D  A
De amor!
( Em  D/F#  G )
Bm  G  D  A/C#
De amor!
Bm  G  D  A
De amor!

[Final] Em  D/F#  G', 'https://www.youtube.com/watch?v=N5XfZ_dcm-0', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/nossa-oferta-de-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('040a5fc4-fa08-509b-8fa7-3458b130889c', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'oferendas', 7, '1bcdec0f-2d59-59dd-9939-8a0975b54a36', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9c4bd3c3-cbc4-534d-b013-766b1a7f0e06', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('09bc8d04-a7c9-5209-846f-63ba5ed91ae4', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2ddb6e57-3e66-582f-ba5a-a1885920e59f', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'comunhao', 10, '872dc70c-1b60-5df2-bc29-4aee937652f2', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('235ba6a6-e246-52b1-bf05-bbc7291daace', 'Pão da Vida', 'Pe. Marcelo Rossi', 'G', 'Tom: G

[Estrofe 1]
G       Am     Bm           C
Na comunhão, Jesus Se dá no pão,
      G       Em          F   D7
O cordeiro imolado é refeição.
G        Am        Bm         C
Nosso alimento de amor e salvação,
   G             Em           F   D7
Em torno deste altar somos irmãos.

[Refrão] (2x)
         G            Am            Bm   C
O pão da vida és Tu Jesus, o pão do céu.
    G           Am            Bm
O caminho, a verdade, via de amor
       C     D7         G    D7
Dom de Deus, nosso Redentor.

[Estrofe 2]
G      Am         Bm      C
Toma e come, isto é o meu corpo
       G            Em          F    D7
Que do trigo se faz pão, é refeição.
G         Am     Bm             C
Na Eucaristia, o vinho se torna sangue
     G       Em              F    D7
Verdadeira bebida, nossa alegria

[Refrão] (2x)
         G            Am            Bm   C
O pão da vida és Tu Jesus, o pão do céu.
    G           Am            Bm
O caminho, a verdade, via de amor
       C     D7         G    D7
Dom de Deus, nosso Redentor.', 'https://www.youtube.com/watch?v=vrz9u7Z2PmU', 'Música Católica', 'https://www.musicacatolica.com.br/padremarcelorossi/cifra/padre-marcelo-rossi-pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('de8aef30-7623-5967-8fa0-06e942d6c7a8', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'comunhao', 11, '235ba6a6-e246-52b1-bf05-bbc7291daace', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('93ad5aa9-5678-5efb-b64f-141342b484c0', 'O Pão da Vida, a Comunhão', 'Pe. José Weber', 'D', 'Tom: D

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 1]
           F#           Bm
LÁ NO DESERTO A MULTIDÃO
         B7             Em
COM FOME SEGUE O BOM PASTOR,
         Bm             F#
COM SEDE BUSCA A NOVA PALAVRA:
          G        F#7     Bm  D
JESUS TEM PENA E REPARTE O PÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 2]
             F#           Bm
NA PÁSCOA NOVA DA NOVA LEI,
        B7            Em
QUANDO AMOU-NOS ATÉ O FIM,
         Bm                      F#
PARTIU O PÃO, DISSE: “ISTO É MEU CORPO
          G      F#7    Bm  D
POR VÓS DOADO: TOMAI, COMEI!”

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 3]
            F#             Bm
SE NESTE PÃO, NESTA COMUNHÃO,
           B7                Em
JESUS, POR NÓS, DÁ A PRÓPRIA VIDA,
         Bm              F#
VAMOS TAMBÉM REPARTIR OS DONS,
       G        F#7     Bm
DOAR A VIDA POR NOSSO IRMÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 4]
               F#             Bm
ONDE HOUVER FOME REPARTE O PÃO
       B7                Em
E TUAS TREVAS HÃO DE SER LUZ;
        Bm              F#
ENCONTRARÁS CRISTO NO IRMÃO,
         G        F#7   Bm
SERÁS BENDITO DO ETERNO PAI.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 5]
            F#                Bm
NÃO É FELIZ QUEM NÃO SABE DAR.
          B7                  Em
QUEM NÃO APRENDE A LIÇÃO DO ALTAR
           Bm          F#
DE ABRIR A MÃO E O CORAÇÃO,
       G        F#7     Bm  D
PARA DOAR-SE NO PRÓPRIO ALTAR.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 6]
            F#                 Bm
ABRI, SENHOR, ESTAS MINHAS MÃOS,
          B7               Em
QUE, PARA TUDO GUARDAR, SE FECHAR!
          Bm            F#
ABRI MINH''ALMA, MEU CORAÇÃO,
       G        F#7    Bm   D
PARA DOAR-ME NO ETERNO DOM!

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO', 'https://www.youtube.com/watch?v=sq91NWbCivU', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/509-o-pao-da-vida-a-comunhao-18-domingo-ano-a-e-b-corpus-christi', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ae9787fa-a156-5487-9408-16642c615a93', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'comunhao', 12, '93ad5aa9-5678-5efb-b64f-141342b484c0', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a55e3c25-2860-5886-8fce-304e5f3e884e', 'Salmo 29 – Eu Vos Exalto, Ó Senhor', 'Léo Mantovani', 'G', 'Tom: G

[Intro] G  D  Em  C  D  G

[Refrão]
G       D           Em7         C         D  G
Eu vos exalto, ó Senhor, porque vós me livrastes!

[Estrofe 1]
        G                            C
Eu vos exalto, ó Senhor, pois me livrastes
           Am                      D
E não deixastes rir de mim meus inimigos!
      Bm7          B7        Em7
Vós tirastes minha alma dos abismos
      C                          D
Me salvastes, quando estava já morrendo!

[Estrofe 2]
       G                        C
Cantai salmos ao Senhor, povo fiel
        Am                          D
Dai-lhe graças e invocai seu santo nome!
        G                     C
Pois sua ira dura apenas um momento
           Am                       D
Mas sua bondade permanece a vida inteira
     Bm7         B7        Em7
Se à tarde vem o pranto visitar-nos
      C                      D
De manhã vem saudar-nos a alegria

[Estrofe 3]
    G                             C
Escutai-me, Senhor Deus, tende piedade!
         Am                     D
Sede, Senhor, o meu abrigo protetor!
        Bm7           B7            Em7
Transformastes o meu pranto em uma festa
            C                           D
Senhor, meu Deus, eternamente hei de louvar-vos!', 'https://www.youtube.com/watch?v=6hFvubs090A', 'Cifra Club', 'https://www.cifraclub.com.br/leo-mantovani/salmo-29-eu-vos-exalto-o-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('10282bf0-b9cf-5766-9a26-52466107a7da', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'pos-comunhao', 13, 'a55e3c25-2860-5886-8fce-304e5f3e884e', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('87783831-47b3-5507-b40c-61cb569d4ec8', 'Posso Cantar', 'Missionário Shalom', 'A', 'Tom: A

[Estrofe 1]
A
Bendito seja Deus, que me criou
F#m
Bendito seja Deus, que me libertou
D           C#m   F#m
Mudou minha sorte
Bm                    E7
Livrou minha vida da morte

[Estrofe 2]
A
Bendito seja Deus, que me curou
F#m
Bendito seja Deus, que me perdoou
   D    C#m  F#m      Bm            E    D
Eu quero amar à todos como Ele ama

[Refrão]
A
Posso cantar, Deus é bom pra mim
F#m
Posso louvar, seu amor é sem fim
D       A/C#     Bm                  E           D  E
A minha força é Deus, em quem posso confiar', '', 'Acorde Santo', 'https://acordesanto.com.br/musica/posso-cantar-missionario-shalom/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9d50ce94-debb-505c-b3ef-9fb3eab14a8c', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'pos-comunhao', 14, '87783831-47b3-5507-b40c-61cb569d4ec8', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4479e1c1-05b4-526a-a71c-3499574596a2', 'Bendito Seja Deus Pai', 'Frei Wanderson Luiz Freitas', 'G', 'Tom: G

[Refrão]
G       D7        G  G7
BENDITO SEJA DEUS PAI,
          C     A7 D
BENDITO O FILHO UNIGÊNITO
     B7              Em B7 C
E BENDITO O ESPÍRITO SANTO.
Bbº        E7       Am  D7     G
DEUS FOI MISERICORDIOSO PARA CONOSCO.

[Verso 1]
   Eb              Cm7          G/B
1. Ó SENHOR, NOSSO DEUS, COMO É GRANDE
Am                       D7
VOSSO NOME POR TODO O UNIVERSO!

[Refrão]
G       D7        G  G7
BENDITO SEJA DEUS PAI,
          C     A7 D
BENDITO O FILHO UNIGÊNITO
     B7              Em B7 C
E BENDITO O ESPÍRITO SANTO.
Bbº        E7       Am  D7     G
DEUS FOI MISERICORDIOSO PARA CONOSCO.

[Verso 2]
   Eb              Cm7          G/B
2. DESDOBRASTES NOS CÉUS VOSSA GLÓRIA
Am                       D7
COM GRANDEZA, ESPLENDOR, MAJESTADE.

[Refrão]
G       D7        G  G7
BENDITO SEJA DEUS PAI,
          C     A7 D
BENDITO O FILHO UNIGÊNITO
     B7              Em B7 C
E BENDITO O ESPÍRITO SANTO.
Bbº        E7       Am  D7     G
DEUS FOI MISERICORDIOSO PARA CONOSCO.

[Verso 3]
   Eb              Cm7          G/B
3. O PERFEITO LOUVOR VOS É DADO
Am                       D7
PELOS LÁBIOS DOS MAIS PEQUENINOS.

[Refrão]
G       D7        G  G7
BENDITO SEJA DEUS PAI,
          C     A7 D
BENDITO O FILHO UNIGÊNITO
     B7              Em B7 C
E BENDITO O ESPÍRITO SANTO.
Bbº        E7       Am  D7     G
DEUS FOI MISERICORDIOSO PARA CONOSCO.', 'https://www.youtube.com/watch?v=ARhRE9EgYeI', 'Acorde Santo', 'https://acordesanto.com.br/musica/bendito-seja-deus-pai-frei-wanderson-luiz-freitas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('69ec5c2d-92b8-5ff2-89e6-8101a23430c0', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'pos-comunhao', 15, '4479e1c1-05b4-526a-a71c-3499574596a2', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('98a8a193-4c01-505b-8be2-d2609fccc2d5', 'Que o Senhor Te Abençoe e Te Guarde', 'Ernani Luís', 'E', 'Tom: E

E                    A        E
Que o Senhor te abençoe e te guarde
         G#m           A              B7
Que Ele faça resplandecer seu rosto sobre ti
      C#m               G#m
Que o Senhor te conceda graça
    C#m         G#m
Ilumine o teu caminho
A    B7    E
E te dê a paz', '', 'Cifra Club', 'https://www.cifraclub.com.br/ernani-luis/que-o-senhor-te-abencoe-e-te-guarde/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('827f0dde-8fff-537f-b913-e5747500420b', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'final', 16, '98a8a193-4c01-505b-8be2-d2609fccc2d5', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a9a185c7-aba7-5846-ba82-4e4a195f8821', 'Maria, Mãe dos Caminhantes', 'Pe. Geraldo Pennock', 'F', 'Tom: F

[Refrão]
C7  F  C7            F     F7   Bb    D7         Gm   C7
Maria, mãe dos caminhantes, / ensina-nos a caminhar
     F     C7         F                  Gm   C7       F
Nós somos todos viandantes, / mas não é fácil sempre andar

[Estrofe 1]
                      C7                       F
1. Fizeste longa caminhada / para servir a Isabel,
                     C7                         F
   Sabendo-te de Deus morada, / após teu sim a Gabriel.

[Estrofe 2]
                      C7                          F
2. Depois de dura caminhada, / para a cidade de Belém
                      C7                       F
   Não encontraste lá pousada, / mandaram-te passar além.

[Estrofe 3]
                        C7                              F
3. Com fé fizeste a caminhada / levando ao templo teu Jesus,
                      C7                          F
   Mas lá ouviste da espada / da longa estrada para a cruz.

[Estrofe 4]
                     C7                          F
4. De medo foi a caminhada / que para longe te levou,
                      C7                         F
   Para escapar à vil cilada / que um rei atroz preparou.

[Estrofe 5]
                         C7                       F
5. Quão triste foi a caminhada / de volta a Jerusalém,
                     C7                       F
   Sentindo-te angustiada / na longa busca do teu bem.

[Estrofe 6]
                     C7                        F
6. Humilde foi a caminhada / em companhia de Jesus,
                      C7                            F
   Quando pregava, sem parada, / levando aos homens sua luz!

[Estrofe 7]
                      C7                          F
7. De dores foi a caminhada / no fim da vida de Jesus!
                      C7                        F
   Mas o seguiste conformada, / com ele foste até a cruz!

[Estrofe 8]
                 C7                           F
8. Vitoriosa caminhada / fez finalmente te chegar
                      C7                       F
   Ao céu, a meta da jornada / dos que caminham sem parar!', 'https://www.youtube.com/watch?v=FZFmN5SfR2w', 'CIFRAS', 'https://www.cifras.com.br/cifra/catolicas/maria-mae-dos-caminhantes', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ec6b4259-84e5-5163-9005-c007bb144210', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'final', 17, 'a9a185c7-aba7-5846-ba82-4e4a195f8821', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7c1e4d8c-a04e-588c-a43c-d353fe87d94b', 'Magnificat', 'Comunidade Católica Shalom', 'A', 'Tom: A

A                         C#m
A minh''alma engrandece o Senhor
        F#m           E       D          E
E se alegrou meu espírito em Deus meu Salvador
 A                              C#m
Pois Ele viu a pequenez de sua serva
        F#m      E               D           E  A
Desde agora as gerações hão de chamar-me bendita
      D          G       A       D   G        A
O poderoso fez em mim maravilhas e Santo é o Seu nome
      G        A     D  Bm
Seu amor de geração em geração
        G             Em              A
Chega a todos que o respeitam, que o respeitam
      D       G          A          D     G    A
E mostrou o poder de seu braço.  Dispensou os orgulhosos
     G        A        D  Bm           G     Em           A
Derrubou os poderosos dos tronos.  E os humildes exaltou, exaltou
    D      G        A          D       G      A
De bens saciou os famintos. Despediu sem nada os ricos
    G      A      D  Bm     G           Em           A
Acolheu Israel Seu servidor,  fiel ao seu amor, ao seu amor
      D       G               A
Como havia prometido aos nossos pais
      D       G            A           G            A
Em favor de Abraão e de seus filhos, para sempre,  para sempre
      D       G               A
Como havia prometido aos nossos pais
      D       G            A           G            A      D
Em favor de Abraão e de seus filhos, para sempre,  para sempre', 'https://www.youtube.com/watch?v=XMs5jqJGUCQ', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/magnificat-lc-146-55/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0cfa3d74-f5cf-57a2-b39f-d3a5c91fbd89', 'c52aadad-5ee8-596a-9426-b43e32f820f5', 'final', 18, '7c1e4d8c-a04e-588c-a43c-d353fe87d94b', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c52aadad-5ee8-596a-9426-b43e32f820f5'; -- deve dar 19

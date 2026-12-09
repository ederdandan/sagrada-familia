-- Repertório 2028-04-16 — Domingo da Páscoa na Ressurreição do Senhor (branco) — 19 músicas
-- Gerado de repertorio-2028/abril/2028-04-16.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('685dd3a6-2f21-52a4-8a82-29c6b457ebe9', '2028-04-16', '19:00', 'Domingo da Páscoa na Ressurreição do Senhor', 'branco', '1ª Leitura: At 10,34a.37-43 · Salmo: Sl 117(118) — refrão: Este é o dia que o Senhor fez para nós: alegremo-nos e nele exultemos! · 2ª Leitura: 1Cor 5,6b-8 · Evangelho: Jo 20,1-9') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a4379b1f-1b37-5839-ae98-c2406f49dcb7', 'Cristo Ressuscitou', 'Mirna Lopez', 'Dm', 'Tom: Dm

[Intro] Dm/A  Dm  Dm/A
        C  C/G
        Dm  Dm/A  Dm

[Refrão]
  Dm            C
Cristo ressuscitou, aleluia
 Bb                  A7
Venceu a morte com amor
  Dm            C
Cristo ressuscitou, aleluia
 Bb                  A7        Dm
Venceu a morte com amor, aleluia!

[Primeira Parte]
 C               Dm
Tendo vencido a morte
              Bb                   A7
O Senhor ficará para sempre entre nós
 C                   Dm
Para manter viva a chama de amor
       Bb               A7
Que reside em cada cristão
              Dm  C
A caminho do pai

[Refrão]
  Dm            C
Cristo ressuscitou, aleluia
 Bb                  A7
Venceu a morte com amor
  Dm            C
Cristo ressuscitou, aleluia
 Bb                  A7        Dm
Venceu a morte com amor, aleluia!

[Segunda Parte]
 C               Dm
Tendo vencido a morte
                Bb              A7
O Senhor nos abriu horizonte feliz
 C                 Dm               Bb
Pois nosso peregrinar pela face do mundo
            A7                Dm  C
Terá seu final lá na casa do pai

[Refrão]
  Dm            C
Cristo ressuscitou, aleluia
 Bb                  A7
Venceu a morte com amor
  Dm            C
Cristo ressuscitou, aleluia
 Bb                  A7
Venceu a morte com amor
     Dm  C
Aleluia
Dm     A7
   Aleluia

[Final] Dm  C  Dm', 'https://www.youtube.com/watch?v=1MJbgk3_SCI', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/cristo-ressuscitou/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ca40a54f-cebb-5995-afbb-1a65be9c123b', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'entrada', 0, 'a4379b1f-1b37-5839-ae98-c2406f49dcb7', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f42e18db-02f9-5c5d-8bc5-957edab95038', 'O Senhor Ressurgiu', 'Pe. Ney Brasil', 'Eb', 'Tom: Eb

[Intro] Eb  Gm  Ab  Gm  Fm  Bb  Eb4  Eb

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!

[Primeira Parte]
  Cm        Dm           Gm
O Cristo, Senhor ressuscitou
  Fm        Eb         Bb
A nossa esperança realizou
   Eb     Eb7        Fm
Vencida a morte para sempre
   F      F7         Bb
Triunfa a vida eternamente!

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!

[Segunda Parte]
  Cm       Dm           Gm
O Cristo remiu a seus irmãos
   Fm          Eb          Bb
Ao Pai os conduziu por sua mão
     Eb     Eb7           Fm
No Espírito Santo unida esteja
    F        F7             Bb
A família de Deus, que é a Igreja!

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!

[Terceira Parte]
  Cm            Dm            Gm
O Cristo, nossa Páscoa, se imolou
    Fm        Eb          Bb
Seu sangue da morte nos livrou
    Eb         Eb7        Fm
Incólumes, o mar atravessamos
    F          F7       Bb
E à Terra Prometida caminhamos!

[Refrão]
    Eb         Gm Ab            Gm   Ab
O Senhor ressurgiu, aleluia, aleluia!
       Gm       Fm Bb   Ab       Bb  Ab Bb
É o Cordeiro Pascal, aleluia, aleluia!
            Eb Gm   Ab       Gm   Fm
Imolado por nós, aleluia, aleluia!
                Gm        Fm        Gm      Ab Eb
É o Cristo, o Senhor, ele vive e venceu, aleluia!', 'https://www.youtube.com/watch?v=mKb86inKMyA', 'Cifra Club', 'https://www.cifraclub.com/cnbb/o-senhor-ressurgiu/stspzhp.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a1467c9b-3a0f-545e-af72-0b9e18c5a556', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'entrada', 1, 'f42e18db-02f9-5c5d-8bc5-957edab95038', 'Eb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e283b40a-6626-51f2-8bf5-82ee2b0e3971', 'Ressuscitou', 'Músicas Católicas', 'Em', 'Tom: Em

[Intro] Em  Em/D  Em/C  Em/B  Em

[Refrão]
                Em           D           C       B
Ressuscitou, Ressuscitou, Ressuscitou Aleluia,
            Em       D        C           B
      Aleluia, Aleluia, Aleluia Ressuscitou.

[Estrofe 1]
     Em                    D
O morte, onde estás, ó morte?
                 C
Quem és tu ó morte?
                 B
Qual a sua vitória

[Refrão]
                Em           D           C       B
Ressuscitou, Ressuscitou, Ressuscitou Aleluia,
            Em       D        C           B
      Aleluia, Aleluia, Aleluia Ressuscitou.

[Estrofe 2]
     Em               D
Alegria, irmãos alegria.
                C
Nós hoje Cantamos.
                 B
O senhor ressurgiu

[Refrão]
                Em           D           C       B
Ressuscitou, Ressuscitou, Ressuscitou Aleluia,
            Em       D        C           B
      Aleluia, Aleluia, Aleluia Ressuscitou.

[Estrofe 3]
        Em                  D
Com Cristo, nos ressuscitamos.
                 C
Juntos Proclamamos
               B C D Em
O Senhor nos salvou.', 'https://www.youtube.com/watch?v=Rr--7IwKUdk', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/ressuscitou/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c0482130-3ce6-500f-90ed-b1c819d6614c', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'entrada', 2, 'e283b40a-6626-51f2-8bf5-82ee2b0e3971', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05d6462c-47f3-5351-8917-b1bf1bfeb67d', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5dd6ede4-a317-5345-a849-16fbfedaf4f5', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b6a3a636-549e-5b40-a7b6-0a1b67be10f2', 'A Terra, Apavorada, Emudeceu', 'Frei Joel Postma', 'Dm', 'Tom: Dm

[Refrão]
   Dm          F        C           Am            F     Bb     F
A terra apavorada emudeceu
Quando Deus se levantou para julgar
        Gm     C    Am    A7     Dm
E libertar os oprimidos desta terra.

[Estrofe 1]
             F          Dm             C     Dm        Gm7
1- Sede bendito, Senhor Deus de nossos pais
A vós louvor, honra e glória eternamente
        F            Dm          C   Dm         Gm7
Sede bendito, nome santo e glorioso
A vós louvor, honra e glória eternamente.

[Refrão]
   Dm          F        C           Am            F     Bb     F
A terra apavorada emudeceu
Quando Deus se levantou para julgar
        Gm     C    Am    A7     Dm
E libertar os oprimidos desta terra.

[Estrofe 2]
             F          Dm             C     Dm        Gm7
2- No templo santo onde refulge a vossa glória
A vós louvor, honra e glória eternamente
        F            Dm          C   Dm         Gm7
E em vosso trono de poder vitorioso
A vós louvor, honra e glória eternamente.

[Refrão]
   Dm          F        C           Am            F     Bb     F
A terra apavorada emudeceu
Quando Deus se levantou para julgar
        Gm     C    Am    A7     Dm
E libertar os oprimidos desta terra.', 'https://www.youtube.com/watch?v=a9bJxoheE4w', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/a-terra-apavorada-emudeceu-/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a3592fec-c5ed-5ea3-944e-a1f9a4b6398f', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'oferendas', 5, 'b6a3a636-549e-5b40-a7b6-0a1b67be10f2', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('38ace66e-dc7c-5624-acf9-31a0841705b5', 'As Nossas Ofertas de Vinho e de Pão', 'Maria de Fátima de Oliveira / André J. Zamur', 'C', 'Tom: C

[Intro] C

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 1]
      Am                  Em
1. O grão que morrera no seio do chão
   F                  C
Renasce no trigo tornando-se pão
  Dm       G        Em       Am
A uva amassada, pisada, moída
    D                 F        G
Ressurge no vinho, sustento da vida

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 2]
     Am                 Em
2. O pão e o vinho são hoje memória
    F                 C
Do novo Cordeiro na sua vitória
  Dm        G         Em         Am
Sinais da aliança da terra e dos céus
    D                    F         G
No corpo e no sangue do Filho de Deus

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 3]
      Am                 Em
3. Ao Pai ofertamos também nossa vida
    F                   C
O chão que pisamos, a relva florida
    Dm        G          Em       Am
Os frutos da terra, por nós cultivados
    D                  F        G
Se tornem o corpo do Ressuscitado

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição', 'https://www.youtube.com/watch?v=JZkaTIffyK0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/nossa-oferta-de-vinho-e-pao-catolicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('29146224-e92e-5300-9a87-a70f8c35c732', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'oferendas', 6, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Bendito Sejas, Ó Rei da Glória', 'Pe. José Cândido da Silva', 'Fm', 'Tom: Fm

[Intro] Fm  C7  Db  C7

[Primeira Parte]
 Fm      C7
Bendito sejas
Fm         C7
Ó Rei da glória
 Fm      Bbm
Ressuscitado
 Eb          C7
Senhor da Igreja
Fm       C7
Aqui trazemos as
 Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Segunda Parte]
 Fm         C7
Vidas se encontram
   Fm        C7
No altar de Deus
 Fm       Bbm
Gente se doa
 Eb          C7
Dom que se imola
Fm       C7
Aqui trazemos as
 Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Terceira Parte]
 Fm      C7
Maior motivo
Fm    C7
De oferenda
Fm         Bbm
Pois, o Senhor
Eb      C7
Ressuscitou
Fm       C7
Para que todos
   Fm     C7  F
Tivessem vida

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor

[Quarta Parte]
Fm         C7
Irmãos da terra
Fm         C7
Irmãos do céu
Fm        Bbm
Juntos cantemos
  Eb       C7
Glória ao Senhor
Fm       C7
Aqui trazemos as
Fm      C7   F
Nossas ofertas

[Refrão]
 F          Bb
Vê com bons olhos
 F        G7      C
Nossas humildes ofertas
 F          Bb
Tudo o que temos
 F        C        F
Seja pra Ti, ó Senhor', 'https://www.youtube.com/watch?v=BPXOO7gPx4Y', 'Cifra Club', 'https://www.cifraclub.com.br/pe-jose-candido-da-silva/bendito-sejas-o-rei-da-gloria/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('853e7142-1354-5de4-90ed-0f94bb5b5c41', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'oferendas', 7, 'f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Fm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('35a0dc08-d98e-5cd1-9b9c-ee9e7ce5e71c', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4c30b006-b3b2-54d0-93f9-ec25414386ff', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f6cde13f-5a59-5254-b50f-18b639b3bb07', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'comunhao', 10, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3230aa44-d249-55cb-a1d1-2cb579030db0', 'Celebremos Nossa Páscoa', 'Coral Palestrina', 'Cm', 'Tom: Cm

[Intro] Cm  Ab  G4  G7

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 1]
    Cm                           Fm
Dai graças ao Senhor, pois ele é bom!
Ab                Fm  G
"Eterna é a sua misericórdia!"

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 2]
        Cm                      Fm
A mão direita do Senhor fez maravilhas
Ab                         Fm   G
A mão direita do Senhor me levantou!

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 3]
         Cm                          Fm
Não morrerei, mas, ao contrário, viverei
Ab                           Fm   G
Para cantar as grandes obras do Senhor

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 4]
  Cm                          Fm
A pedra que os pedreiros rejeitaram
Ab                      Fm  G
Tornou-se agora a pedra angular

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 5]
         Cm                        Fm
Este é o dia que o Senhor fez para nós
Ab                  Fm  G
Alegremo-nos e nele exultemos

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!', 'https://www.youtube.com/watch?v=HP11pCoaKOQ', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/celebremos-nossa-pascoa-comunhao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('de6de204-3d45-50a2-a34a-ec3c24585b85', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'comunhao', 11, '3230aa44-d249-55cb-a1d1-2cb579030db0', 'Cm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bec9da26-a110-5696-abcd-c80b825e72ba', 'Cristo Nossa Páscoa, Foi Imolado', 'M. H. Toigo e Ivaldo Roque', 'E', 'Tom: E

[Intro] E  C#m  A  E  B7

[Refrão]
E         C#m
CRISTO, NOSSA PÁSCOA,
A      E        C#m F#7 B
FOI IMOLADO, ALELU--U---IA!
E            C#m  A       E
GLÓRIA A CRISTO, REI  RESSUSCITADO,
   C#m B E
ALELU--U-IA!

[Estrofe 1]
E        A        B        E
PÁSCOA SAGRADA! Ó FESTA DE LUZ!
   C#m         G#m         D#          G#m B7
PRECISAS DESPERTAR: CRISTO VAI TE ILUMINA--AR!

[Refrão]
E         C#m
CRISTO, NOSSA PÁSCOA,
A      E        C#m F#7 B
FOI IMOLADO, ALELU--U---IA!
E            C#m  A       E
GLÓRIA A CRISTO, REI  RESSUSCITADO,
   C#m B E
ALELU--U-IA!

[Estrofe 2]
E        A        B           E
PÁSCOA SAGRADA! Ó FESTA UNIVERSAL!
   C#m       G#m      D#         G#m B7
NO MUNDO RENOVADO É JESUS GLORIFICA--DO!

[Refrão]
E         C#m
CRISTO, NOSSA PÁSCOA,
A      E        C#m F#7 B
FOI IMOLADO, ALELU--U---IA!
E            C#m  A       E
GLÓRIA A CRISTO, REI  RESSUSCITADO,
   C#m B E
ALELU--U-IA!

[Estrofe 3]
E        A        B          E
PÁSCOA SAGRADA! VITÓRIA SEM IGUAL!
  C#m          G#m         D#         G#m B7
A CRUZ FOI EXALTADA, FOI A MORTE DERROTA--DA!

[Refrão]
E         C#m
CRISTO, NOSSA PÁSCOA,
A      E        C#m F#7 B
FOI IMOLADO, ALELU--U---IA!
E            C#m  A       E
GLÓRIA A CRISTO, REI  RESSUSCITADO,
   C#m B E
ALELU--U-IA!

[Estrofe 4]
E        A        B          E
PÁSCOA SAGRADA! Ó NOITE BATISMAL!
   C#m        G#m          D#        G#m B7
DE TUAS ÁGUAS PURAS NASCEM NOVAS CRIATU--RAS!

[Refrão]
E         C#m
CRISTO, NOSSA PÁSCOA,
A      E        C#m F#7 B
FOI IMOLADO, ALELU--U---IA!
E            C#m  A       E
GLÓRIA A CRISTO, REI  RESSUSCITADO,
   C#m B E
ALELU--U-IA!

[Estrofe 5]
E        A         B          E
PÁSCOA SAGRADA! BANQUETE DO SENHOR!
  C#m          G#m         D#           G#m B7
FELIZ A QUEM É DADO SER ÀS NÚPCIAS CONVIDA--DO!

[Refrão]
E         C#m
CRISTO, NOSSA PÁSCOA,
A      E        C#m F#7 B
FOI IMOLADO, ALELU--U---IA!
E            C#m  A       E
GLÓRIA A CRISTO, REI  RESSUSCITADO,
   C#m B E
ALELU--U-IA!', '', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/2328-cristo-nossa-pascoa-foi-imolado', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b27a008e-8425-5176-8b7c-91b86d6834ca', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'comunhao', 12, 'bec9da26-a110-5696-abcd-c80b825e72ba', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2b276b84-294f-5102-9457-18541750e3b0', 'Procurais a Jesus de Nazaré?', 'Paulo Neto', 'E', 'Tom: E

[Intro] E  C#m  A  B
        E  G#m  A  F#m
        E  B  E

     E
Procurais a
  C#m    A   B  E
Jesus de Nazaré
    G#m   A   F#m
Ele não está aqui
    E  B    E
Ele ressuscitou

     E
Procurais a
  C#m    A   B  E
Jesus de Nazaré
    G#m   A   F#m
Ele não está aqui
    E  B    E
Ele ressuscitou (bis)', 'https://www.youtube.com/watch?v=ZwhKHu6dhJI', 'Cifra Club', 'https://www.cifraclub.com.br/pn-liturgia-catolica/pos-comunhao-para-vigilia-pascal-e-domingo-de-pascoa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('23b450e3-1d59-58e8-9d79-add10d3842e4', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'pos-comunhao', 13, '2b276b84-294f-5102-9457-18541750e3b0', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'Na Verdade o Cristo Ressuscitou', 'Marcelo Oliveira', 'C', 'Tom: C

[Intro] C  D  Em
        C  D  G

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 1]
      D
1. DESDOBRA-SE NO CÉU
         Em
RESPLANDECENTE AURORA.
      D               D/F#
ALEGRE, EXULTA O MUNDO;
         G
GEMENDO, O INFERNO CHORA.
         Am
POIS EIS QUE O REI, DESCIDO
         Em
À REGIÃO DA MORTE,
         F
ÀQUELES QUE O ESPERAVAM
         B7(4)        B7
CONDUZ À NOVA SORTE.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 2]
      D
2. POR SOB A PEDRA POSTO,
         Em
POR GUARDAS VIGIADO,
      D               D/F#
SEPULTA A PRÓPRIA MORTE
         G
JESUS RESSUSCITADO.
         Am
DA REGIÃO DA MORTE
         Em
ENCERRE O APELO INGENTE:
         F
RESSUSCITOU! EXCLAMA
         B7(4)        B7
O ANJO REFULGENTE.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 3]
      D
3. JESUS, PERENE PÁSCOA,
         Em
A TODOS ALEGRAI-NOS.
      D            D/F#
NASCIDOS PARA A VIDA,
         G
DA MORTE LIBERTAI-NOS.
         Am
LOUVOR AO QUE DA MORTE
         Em
RESSUSCITADO VEM,
         F
AO PAI E AO PARÁCLITO
         B7(4)            B7
ETERNAMENTE. AMÉM.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.', '', 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/perene-pascoa-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e74d678e-37ea-5a0c-aca2-377d83594843', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'pos-comunhao', 14, '3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'O Cristo Venceu, Aleluia!', 'Pe. José Cândido da Silva', 'C', 'Tom: C

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 1]
            C              F     C              B7              Em
1. Este é o dia em que o Amor venceu brilhante luz iluminou as trevas
          D            G     F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 2]
            C          F     C           B7            Em
2. Suave aurora veio anunciando que nova era foi inaugurada
            D          G     F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 3]
            C            F     C           B7              Em
3. No coração de todos nós renasce a esperança de um novo tempo
            D          G      F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!', 'https://www.youtube.com/watch?v=IhvoT3DCTvA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/o-cristo-venceu-aleluia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('73629358-d04d-5a96-b259-193f06648958', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'pos-comunhao', 15, 'ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('584afeb6-3fe6-5a0d-a9f9-8c6dc3572f33', 'Este é o Dia do Senhor', 'Pe. Geraldo Pennock', 'F', 'Tom: F

          F   C      F
Este é o dia do Senhor
           C         F
Dia de festa e de alegria
F7      Bb   C7         F
Cristo Jesus ressuscitou
    Dm    Gm  C7          F
Venceu a morte, nos libertou
F7      Bb   C7        F
Cristo Jesus, ressuscitou
    Dm    Gm  C7          F
Venceu a morte, nos libertou
Bb  C7      F  Dm    Gm  C  F  F7
Aleluia, aleluia, aleluia
Bb  C7     F  Dm     Gm  C7  F
Aleluia, aleluia, aleluia!', 'https://www.youtube.com/watch?v=n8BgbAX0IYI', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/este-e-o-dia-do-senhor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2bdcc476-56b3-5b37-a7fc-6992c1f08aad', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'final', 16, '584afeb6-3fe6-5a0d-a9f9-8c6dc3572f33', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4814953b-42cd-5832-8988-36fb0fe4dd60', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'final', 17, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8063ef55-7d9e-5f26-8f1b-c43edcdc4afa', '685dd3a6-2f21-52a4-8a82-29c6b457ebe9', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '685dd3a6-2f21-52a4-8a82-29c6b457ebe9'; -- deve dar 19

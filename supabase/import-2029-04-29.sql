-- Repertório 2029-04-29 — 5º Domingo da Páscoa (branco) — 19 músicas
-- Gerado de repertorio-2029/abril/2029-04-29.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('509a0d82-f59e-5cab-a775-93bb1e34ce77', '2029-04-29', '19:00', '5º Domingo da Páscoa', 'branco', '1ª Leitura: At 6,1-7 · Salmo: Sl 32(33) — refrão: Sobre nós venha, Senhor, a vossa graça, da mesma forma que em vós nós esperamos! · 2ª Leitura: 1Pd 2,4-9 · Evangelho: Jo 14,1-12') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0278f711-89a8-5393-92e0-44e5c415e2cc', 'Cantai ao Senhor um Cântico Novo', 'Pe. Jonas Abib', 'Gm', 'Tom: Gm
[Intro] Gm  Dm  A7  Dm

[Estrofe 1]
Dm             A7
Cantai ao Senhor um cântico novo
Dm
Cantai ao Senhor um cântico novo
D7             Gm
Cantai ao Senhor um cântico novo
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 2]
Dm             A7
Porque Ele fez, Ele faz maravilhas
Dm
Porque Ele fez, Ele faz maravilhas
D7             Gm
Porque Ele fez, Ele faz maravilhas
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 3]
Dm             A7
É Ele quem dá o Espírito Santo!
Dm
É Ele quem dá o Espírito Santo!
D7             Gm
É Ele quem dá o Espírito Santo!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 4]
Dm             A7
Jesus é o Senhor! Amém Aleluia!
Dm
Jesus é o Senhor! Amém Aleluia!
D7             Gm
Jesus é o Senhor! Amém Aleluia!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 5]
Dm             A7
Louvai o Senhor! Amém Aleluia!
Dm
Louvai o Senhor! Amém Aleluia!
D7             Gm
Louvai o Senhor! Amém Aleluia!
Dm             A7        Dm
Louvai o Senhor! Louvai o Senhor!
Dm             A7        Dm        A7        Dm
Louvai o Senhor! Louvai o Senhor!', 'https://www.youtube.com/watch?v=R1_smH9qX7o', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1560-cantai-ao-senhor-um-cantico-novo-pe-jonas-abib', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5911f7dd-45a4-50d1-93aa-67d9ffc64de8', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'entrada', 0, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5babf459-cbbc-5797-9e0b-a8244e09f87a', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'entrada', 1, 'a4379b1f-1b37-5839-ae98-c2406f49dcb7', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('09caf8f0-ba2d-5e59-83cc-cf2b8fdc45b2', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'entrada', 2, 'f42e18db-02f9-5c5d-8bc5-957edab95038', 'Eb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('53ec7549-ae8e-5b04-91ed-5654f2023e18', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('04e78a09-a19b-52fc-b307-b0b94cf3ed59', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1475c9dd-fd10-52f2-9871-aa15c808a948', 'De mãos estendidas', 'Coral Palestrina', 'Dm', 'Tom: Dm
[Intro] Dm  Gm  A7  Dm  Gm  Dm

   Dm        Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos
             Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos

D7              Gm
 A natureza tão bela
C                       F
 Que é louvor, que é serviço
Bb                    Em7(5-)
 O sol que ilumina as trevas
A7                   Dm
Transformando-as em luz
D7                    Gm
 O dia que nos traz o pão
C                       F
 E a noite que nos dá repouso
Bb              Em7(5-)
 Ofertemos ao Senhor
A                Dm
 O louvor da criação

   Dm        Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos
             Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos

D7                 Gm
 Nossa vida toda inteira
C               F
 Ofertamos ao Senhor
Bb                Em7(5-)
 Como prova de amizade
A               Dm
 Como prova de amor
D7                   Gm
 Com o vinho e com o pão
C               F
 Ofertemos ao Senhor
Bb                 Em7(5-)
 Nossa vida toda inteira
A                Dm
 O louvor da criação

   Dm        Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos
             Gm     A7  Dm
De mãos estendidas, ofertamos
         Gm    A7  Dm
O que de graça recebemos', 'https://www.youtube.com/watch?v=wwgrRppuuP0', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/de-maos-estendidas-oferendas/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d8ba3454-8308-56ec-bdc3-eb13b66473e5', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'oferendas', 5, '1475c9dd-fd10-52f2-9871-aa15c808a948', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('95ae5168-6d5e-5d83-8745-ab2bc862643d', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'oferendas', 6, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5d0f67f1-dff9-5df0-ba6e-b4319e1fe8e6', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'oferendas', 7, 'f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Fm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ccf8098f-63a5-5c01-9c30-60449dde71f0', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aaaaac9f-97be-5f33-8b08-520a6b6408c9', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d1d31303-3c83-5894-b5d0-643884f79f20', 'Prova de Amor Maior Não Há', 'Pe. José Weber', 'Dm', 'Tom: Dm

[Intro] Gm  C  A7
Dm  Gm  A7

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 1:
Gm             C      F        Dm
Eis que eu vos dou um novo mandamento
Gm                C         F             A7
Amai-vos uns aos outros como eu vos tenho amado

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 2:
Gm                  C             F            Dm
Vós sereis os meus amigos se seguirdes meu preceito
Gm               C           F             A7
Amai-vos uns aos outros como eu vos tenho amado

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 3:
Gm           C       F            Dm
Permanecei em meu amor e segui meu mandamento
Gm                C           F             A7
"Amai-vos uns aos outros como eu vos tenho amado"

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 4:
Gm                    C          F        Dm
E chegando a minha páscoa, vos amei até o fim
Gm               C           F             A7
Amai-vos uns aos outros como eu vos tenho amado

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!

Estrofe 5:
Gm        C            F              Dm
Nisto todos saberão que vós sois os meus discípulos
Gm                C         F             A7
Amai-vos uns aos outros como eu vos tenho amado"

Refrão:
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!
Dm                      Gm
Prova de amor maior não há
A7                     Dm
Que doar a vida pelo irmão!', 'https://www.youtube.com/watch?v=Y0aX1eYbIFA', 'Cifra Club', 'https://www.cifraclub.com.br/padre-jose-weber/prova-de-amor-maior-nao-ha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ae358b6c-550f-5e9b-997a-3fac94be3a4c', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'comunhao', 10, 'd1d31303-3c83-5894-b5d0-643884f79f20', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('861924fc-5421-5f7b-8a38-fd491ec34a7d', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'comunhao', 11, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'Eu Sou a Videira', 'Marcelo Oliveira', 'D', 'Tom: D

[Intro] D9  F#m  G  A4  A

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 1]
Bm        A
Arrancastes do Egito esta videira,
   G           D
E expulsastes as nações para plantá-la;
Bm        A
Diante dela preparastes o terreno,
   G        A4      A
Lançou raízes e encheu a terra inteira.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 2]
Bm        A
Os montes recobriu com sua sombra,
   G           D
E os cedros do Senhor com os seus ramos;
Bm        A
Até o mar se estenderam seus sarmentos,
   G        A4      A
Até o rio os seus rebentos se espalharam.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 3]
Bm        A
Foi a vossa mão direita que a plantou;
   G           D
Protegei-a e ao rebento que firmastes!
Bm        A
E aqueles que a cortaram e a queimaram,
   G        A4      A
Vão perecer ante o furor de vossa face.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 4]
Bm        A
Pousai a mão por sobre o vosso protegido,
   G           D
O filho do homem que escolhestes para vós!
Bm        A
E nunca mais vos deixaremos, Senhor Deus!
   G        A4      A
Dai-nos vida, e louvaremos vosso nome!

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!', 'https://www.youtube.com/watch?v=9kTyK2YwqiM', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/eu-sou-a-videira-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2daf994a-7f84-5dbc-a257-58b6432aaf74', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'comunhao', 12, 'fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('74f28bdb-467f-56a5-8220-4ede59e13e6f', 'Permanecei em Mim', 'Pe. Ney Brasil', 'D', 'Tom: D

[Intro] G  A  D

[Refrão]
              D
Permanecei em mim
               A   Em
É teu pedido Senhor
                A
E eu ficarei em vós
                 D
Tua promessa de amor.

              D  D7
Permanecei em mim
                 G
É o teu pedido Senhor
                D
E eu ficarei em vós
       A         D
Tua promessa de amor.

[Estrofe]
      D           G
Minha vida em tua vida
      D              A
Teu desejo é transformar
      Bm              G
Meu sorriso em teu sorriso
     E            A
Meu olhar em teu olhar.

[Refrão]
              D
Permanecei em mim
               A   Em
É teu pedido Senhor
                A
E eu ficarei em vós
                 D
Tua promessa de amor.

              D  D7
Permanecei em mim
                 G
É o teu pedido Senhor
                D
E eu ficarei em vós
       A         D  G
Tua promessa de amor.

[Final]
                D
E eu ficarei em vós
       A         D  G
Tua promessa de amor.

                D
E eu ficarei em vós
       A         D
Tua promessa de amor.', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/permanecei-em-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1a08a2c0-3c7f-5d1d-92a5-8b41e2f95c5c', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'pos-comunhao', 13, '74f28bdb-467f-56a5-8220-4ede59e13e6f', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('09f900df-1b79-5a89-9cc6-4e0de61e09f2', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'pos-comunhao', 14, '3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('73528b04-d554-505d-95bc-874f3ccf06ef', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'pos-comunhao', 15, 'ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8a7b302a-d6de-5d35-8e4e-dad2288d7eac', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'final', 16, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f2370643-ad5d-57a7-aa16-5299eba3341b', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'final', 17, '584afeb6-3fe6-5a0d-a9f9-8c6dc3572f33', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('25577e5b-d5d9-5d10-a4e6-33414f9bb1b4', '509a0d82-f59e-5cab-a775-93bb1e34ce77', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '509a0d82-f59e-5cab-a775-93bb1e34ce77'; -- deve dar 19

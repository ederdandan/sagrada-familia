-- Repertório 2028-05-07 — 4º Domingo da Páscoa (branco) — 19 músicas
-- Gerado de repertorio-2028/maio/2028-05-07.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('13c00b34-ba5e-5059-844a-415ecba99c57', '2028-05-07', '19:00', '4º Domingo da Páscoa', 'branco', '1ª Leitura: At 13,14.43-52 · Salmo: Sl 99(100) — refrão: Sabei que o Senhor, só ele, é Deus, nós somos seu povo e seu rebanho. · 2ª Leitura: Ap 7,9.14-17 · Evangelho: Jo 10,27-30') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('08bee5bc-6e4e-51ee-b468-b5c484debbc4', '13c00b34-ba5e-5059-844a-415ecba99c57', 'entrada', 0, 'a4379b1f-1b37-5839-ae98-c2406f49dcb7', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a7bf9a2f-3d3d-54a4-aa22-398553636e54', '13c00b34-ba5e-5059-844a-415ecba99c57', 'entrada', 1, 'f42e18db-02f9-5c5d-8bc5-957edab95038', 'Eb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c5c86b39-8ff6-5d20-847d-e25f1c4e698c', '13c00b34-ba5e-5059-844a-415ecba99c57', 'entrada', 2, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3768e962-a6d5-5b18-87cb-4352543dc2b1', '13c00b34-ba5e-5059-844a-415ecba99c57', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('928ad2e8-619c-52d3-9074-a58976963121', '13c00b34-ba5e-5059-844a-415ecba99c57', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9f2ec7e5-af72-5919-8b3c-2cbe51e60f80', '13c00b34-ba5e-5059-844a-415ecba99c57', 'oferendas', 5, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3f14f14b-3c65-5d4f-83a4-f13c5b7eb7d7', '13c00b34-ba5e-5059-844a-415ecba99c57', 'oferendas', 6, 'b6a3a636-549e-5b40-a7b6-0a1b67be10f2', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('60c35067-7bf4-5a16-bf2c-c5069b7b0207', '13c00b34-ba5e-5059-844a-415ecba99c57', 'oferendas', 7, 'f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Fm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9e3d292d-8fb2-5a69-a093-5fa5254e3835', '13c00b34-ba5e-5059-844a-415ecba99c57', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7f9439d7-27db-5cfd-a9ca-d64484bc0039', '13c00b34-ba5e-5059-844a-415ecba99c57', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b77108bc-7a17-54f3-820c-463f0e7b467e', 'Eu Sou o Bom Pastor', 'Frei Wanderson Luiz Freitas', 'G', 'Tom: G


[Refrão] (2x)

   G     D/F#   Em  G7/D
EU SOU O BOM PASTOR.
     C9 C     G#º     Am    B4 B7
EU CONHEÇO AS MINHAS OVELHAS
   Em   Em/D  Am/C D7 G
E ELAS ME  CONHE-----CEM.

[Estrofe 1]

   Cm                            G
1. O SENHOR É O PASTOR QUE ME CONDUZ;
C/G          Em/G    G/D D7
NÃO ME FALTA COISA ALGU--MA.

[Refrão] (2x)

[Estrofe 2]

   Cm                           G
2. PELOS PRADOS E CAMPINAS VERDEJANTES
C/G           Em/G   G/D D7
ELE ME LEVA A DESCANSA---AR.

[Refrão] (2x)

[Estrofe 3]

   Cm                               G
3. PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA,
C/G           Em/G   G/D D7
E RESTAURA AS MINHAS FOR-ÇAS.

[Refrão] (2x)

[Estrofe 4]

   Cm                            G
4. ELE ME GUIA NO CAMINHO MAIS SEGURO,
C/G        Em/G   G/D D7
PELA HONRA DO SEU NO--ME.

[Refrão] (2x)

[Estrofe 5]

   Cm                               G
5. MESMO QUE EU PASSE PELO VALE TENEBROSO,
C/G           Em/G  G/D D7
NENHUM MAL EU TEME--RE--I;

[Refrão] (2x)

[Estrofe 6]

   Cm                               G
6. ESTAIS COMIGO COM BASTÃO E COM CAJADO;
C/G            Em/G  G/D D7
ELES ME DÃO A SEGU---RAN-ÇA!

[Refrão] (2x)

[Estrofe 7]

   Cm                           G
7. PREPARAIS À MINHA FRENTE UMA MESA,
C/G         Em/G    G/D D7
BEM À VISTA DO   INIMI--GO,

[Refrão] (2x)

[Estrofe 8]

   Cm                           G
8. E COM ÓLEO VÓS UNGIS MINHA CABEÇA;
C/G          Em/G G/D D7
O MEU CÁLICE TRANSBOR-DA.

[Refrão] (2x)

[Estrofe 9]

   Cm                             G
9. FELICIDADE E TODO BEM HÃO DE SEGUIR-ME
C/G          Em/G  G/D D7
POR TODA A MINHA   VI--DA;

[Refrão] (2x)

[Estrofe 10]

   Cm                          G
10. E, NA CASA DO SENHOR, HABITAREI
C/G          Em/G  G/D D7
PELOS TEMPOS INFI--NI--TOS.

[Refrão] (2x)', '', 'Cifras Católicas', 'https://cifrascatolicas.com.br/frei-wanderson/eu-sou-o-bom-pastor-oficina-da-musica-liturgica', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0edef5eb-5ade-5a5d-b232-be1b3e8f29bc', '13c00b34-ba5e-5059-844a-415ecba99c57', 'comunhao', 10, 'b77108bc-7a17-54f3-820c-463f0e7b467e', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('22903bba-b482-581f-8ca9-c3d714f15931', 'O Senhor é o meu pastor', 'Daiana Máximo — letra: Lecionário', 'G', 'Tom: G

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)

G                        Em
 O SENHOR É O PASTOR QUE ME CONDUZ;
       C9            D
NÃO ME FALTA COISA ALGUMA.
G                        Em
 PELOS PRADOS E CAMPINAS VERDEJANTES
       C9        D
ELE ME LEVA A DESCANSAR.
G                          Em
 PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA,
     C9              D
E RESTAURA AS MINHAS FORÇAS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                       Em
 ELE ME GUIA NO CAMINHO MAIS SEGURO,
      C9           D
PELA HONRA DO SEU NOME.
G                             Em
 MESMO QUE EU PASSE PELO VALE TENEBROSO,
       C9         D
NENHUM MAL EU TEMEREI;
G                           Em
ESTAIS COMIGO COM BASTÃO E COM CAJADO;
        C9        D
ELES ME DÃO A SEGURANÇA!

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                         Em
 PREPARAIS À MINHA FRENTE UMA MESA,
      C9          D
BEM À VISTA DO INIMIGO,
G                     Em
 E COM ÓLEO VÓS UNGIS MINHA CABEÇA;
      C9          D
O MEU CÁLICE TRANSBORDA.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                          Em
 FELICIDADE E TODO BEM HÃO DE SEGUIR-ME
    C9           D
POR TODA A MINHA VIDA;
G                       Em
E, NA CASA DO SENHOR, HABITAREI
      C9         D
PELOS TEMPOS INFINITOS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/salmo-22-o-senhor-e-o-pastor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d33761e8-2a26-59e6-98e7-472e413fd9c7', '13c00b34-ba5e-5059-844a-415ecba99c57', 'comunhao', 11, '22903bba-b482-581f-8ca9-c3d714f15931', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8d9b11f2-ebbb-5b6f-bae8-b866aa70eab5', '13c00b34-ba5e-5059-844a-415ecba99c57', 'comunhao', 12, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d40d3eae-0fdd-5012-92fa-1b7c0cb53c13', '13c00b34-ba5e-5059-844a-415ecba99c57', 'pos-comunhao', 13, '28ac643a-e6d3-5b23-9e5e-d7c490704eba', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('73b06b8c-2cc5-525e-9ac4-ed2a3d5bf309', '13c00b34-ba5e-5059-844a-415ecba99c57', 'pos-comunhao', 14, '3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a161994e-4f71-5481-a213-119b20aeccfd', '13c00b34-ba5e-5059-844a-415ecba99c57', 'pos-comunhao', 15, 'ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('992b7060-4c79-5362-ab94-8135d90cb990', '13c00b34-ba5e-5059-844a-415ecba99c57', 'final', 16, '584afeb6-3fe6-5a0d-a9f9-8c6dc3572f33', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1bf8aff4-d445-5dd7-a35e-e2a6dbee6e7a', '13c00b34-ba5e-5059-844a-415ecba99c57', 'final', 17, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a02c6c4c-4d94-55ae-aadf-f337f3d282af', '13c00b34-ba5e-5059-844a-415ecba99c57', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '13c00b34-ba5e-5059-844a-415ecba99c57'; -- deve dar 19

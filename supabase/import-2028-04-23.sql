-- Repertório 2028-04-23 — 2º Domingo da Páscoa (branco) — 19 músicas
-- Gerado de repertorio-2028/abril/2028-04-23.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('7bd50bf6-6855-56c5-9d89-e5cb323e3f23', '2028-04-23', '19:00', '2º Domingo da Páscoa', 'branco', '1ª Leitura: At 5,12-16 · Salmo: Sl 117(118) — refrão: Dai graças ao Senhor porque ele é bom! “Eterna é a sua misericórdia!” · 2ª Leitura: Ap 1,9-11a.12-13.17-19 · Evangelho: Jo 20,19-31') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('796a39ec-51c9-594e-a462-0ae52f31d40d', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'entrada', 0, 'f42e18db-02f9-5c5d-8bc5-957edab95038', 'Eb', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ee085b50-86fe-5b4a-86b0-c6f32aab0930', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'entrada', 1, 'a4379b1f-1b37-5839-ae98-c2406f49dcb7', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5f074044-c1b7-5a50-a74b-a3dc9c4df2fc', 'Cristo Vive', 'Músicas Católicas', 'C', 'Tom: C

C               G/B
Cristo vive em mim, Aleluia
Am              Em
Cristo vive em mim, Aleluia
F           C     Am
Oh! Que maravilha é
Dm       G7         C
Que Cristo vive em mim.

Cristo vive em Ti...
Cristo vive em nós...

C               G/B
Cristo vive em mim, Aleluia
Am            Em
Cristo vive em Ti, Aleluia
F           C     Am
Oh! Que maravilha é
Dm       G7         C
Que Cristo vive em Nós.', 'https://www.youtube.com/watch?v=gjD_O7XFxtU', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/cristo-vive/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('90872417-f273-5161-bb5b-26add09fdf81', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'entrada', 2, '5f074044-c1b7-5a50-a74b-a3dc9c4df2fc', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('199338a6-414a-590b-b8d5-0dc59b6b452c', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9673832-3ae3-5f91-8165-b63cfd538d53', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a01960d4-9ca1-519e-a956-fafdd957c3ac', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'oferendas', 5, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('653ca8fd-2db2-5506-9297-cf641f8209ef', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'oferendas', 6, 'f8981fa8-4b1d-5e9a-88a7-68ce615fb7f6', 'Fm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b08a23c4-b927-59e5-9001-a99ff9855e23', 'Recebe, Senhor, nossos dons', 'Leandro Dim', 'E', 'Tom: E
[Intro] E  F#m7  G#m7
        A9  C#m  B  E
        F#m7  G#m7  A  Am

E9            B         C#m     G#m7
Novo dia a surgir, nova vida a viver
           A9            E/G#        F#m7    B
Ofertar a Deus, cada amanhecer, tudo entregar
              E9         B              C#m         G#m7
Na terra a semente, morrerá, da morte a vida, brotará
            A9          E/G#         F#m7  E/G#   B
Do nosso trabalho, se colherá, dons a ofertar!

  E     F#m7         G#m7
Recebe Senhor nossos dons
       A9       C#m   B
Pão e Vinho te oferecemos
  E     F#m7         G#m7
Recebe Senhor nossos dons
     A9             C#m   B
Com tudo que somos e temos
        F#m7     G#m7
Nossos frutos ofertamos a ti
        F#m7     G#m7
Nossas vidas ofertamos no altar
        A9       E/G#   F#m7
Nossa oferta se transformará
        A9       E/G#     B
Nossa oferta se transformará

[Solo] A9  E/G#  F#m7
       A9  E/G#  F#m7
       C#m7  B  A9
       C#m7  B  A9  Am

   E    F#m7         G#m7
Recebe Senhor nossos dons
     A9          C#m   B
Pão e Vinho te oferecemos
   E   F#m7          G#m7
Recebe Senhor nossos dons
     A9            C#m   B
Com tudo que somos e temos
       F#m7     G#m7
Nossos frutos ofertamos a ti
       F#m7     G#m7
Nossas vidas ofertamos no altar
        A9       E/G#    F#m7
Nossa oferta se transformará
        A9       E/G#     B
Nossa oferta se transformará', '', 'Cifra Club', 'https://www.cifraclub.com.br/leandro-dim/recebe-senhor-nossos-dons/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d8cfeabf-405a-59e6-bdbc-e4956cd07dff', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'oferendas', 7, 'b08a23c4-b927-59e5-9001-a99ff9855e23', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3893b96c-e3dc-5932-b579-ac86bb4d4173', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('55ff30cf-6367-5a3c-9152-24c37a98ee81', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9307c568-05f5-5312-af43-c175b7440a40', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'comunhao', 10, '3230aa44-d249-55cb-a1d1-2cb579030db0', 'Cm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2f14074b-0f59-55e8-b311-d9c184b6a50b', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'comunhao', 11, 'bec9da26-a110-5696-abcd-c80b825e72ba', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6eb03a66-93db-5a9b-94b6-b58bf60f2f93', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'comunhao', 12, 'd5c71ab0-80fe-521f-a60c-b56f0587be18', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2eefa6e3-eb9d-50a4-bd1d-5ec40b8b4fad', 'Meu Senhor e Meu Deus', 'Eugênio Jorge', 'D', 'Tom: D

D          G7+        A/B     Em7       A7
Meu Senhor e meu Deus (3x)
F#m7       Bm7        Em7       A7
Eu creio, mas aumenta a minha fé (2x)
G          D/F#       G         D/F#
Dá-me uma fé viva, dá-me uma fé nova
G          D/F#       Em7       A7
Traduzida na vida, testemunhada no amor pelos irmãos (2x)', '', 'Caderno de Cifras 445 — Cantos e Louvores (Magnificat)', 'https://pt.scribd.com/doc/62639665/Caderno-de-Cifras-445-Cantos-e-Louvores-Para-Grupos-de-Oracao-MAGNIFICAT-2008', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('747c2fda-b12e-59c8-a453-cd7a37c3ac94', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'pos-comunhao', 13, '2eefa6e3-eb9d-50a4-bd1d-5ec40b8b4fad', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('77325c40-5f22-5bec-96c6-781027071b26', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'pos-comunhao', 14, '2b276b84-294f-5102-9457-18541750e3b0', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d0cc580a-19ad-5785-b241-7316fa61118c', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'pos-comunhao', 15, 'ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('83273664-176f-5d90-89ac-5392290b9bac', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'final', 16, '049b1990-8989-5e01-b6df-e7db96cb39f7', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('12ba4d4d-f404-5bf3-bd3b-e565ff77773e', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'final', 17, '584afeb6-3fe6-5a0d-a9f9-8c6dc3572f33', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b47de4f3-1556-5870-b5a9-833e68ea408f', '7bd50bf6-6855-56c5-9d89-e5cb323e3f23', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7bd50bf6-6855-56c5-9d89-e5cb323e3f23'; -- deve dar 19

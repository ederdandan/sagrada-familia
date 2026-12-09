-- Repertório 2028-07-02 — São Pedro e São Paulo, Apóstolos (vermelho) — 19 músicas
-- Gerado de repertorio-2028/julho/2028-07-02.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', '2028-07-02', '19:00', 'São Pedro e São Paulo, Apóstolos', 'vermelho', '1ª Leitura: At 12, 1-11 · Salmo: Sl 33 — refrão: De todos os temores me livrou o Senhor Deus. · 2ª Leitura: 2Tm 4, 6-8. 17-18 · Evangelho: Mt 16, 13-19') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3158c4e8-0b33-5d30-a6cf-b8fe3d29d7b0', 'Com Pedro e Com Paulo', 'Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil Pereira (música)', 'D', 'Tom: D

[Intro] D  G  D  A
        D  G  D  A

[Refrão]
          D     G      D
Toda a Igreja unida celebra
     Em       D/F#      E/G#  A
A memória pascal do Cordeiro
     D        G           D
Irmanada com Pedro e com Paulo
        Em       G  A         D    D7
Que seguiram a Cristo por primeiro

[Primeira Parte]
      G           D
Publicai em toda terra
       G            D
Os prodígios do Senhor
    E             E7
Reuniu seu povo amado
                    A
Para o canto do louvor

[Refrão]
          D     G      D
Toda a Igreja unida celebra
     Em       D/F#      E/G#  A
A memória pascal do Cordeiro
     D        G           D
Irmanada com Pedro e com Paulo
        Em       G  A         D    D7
Que seguiram a Cristo por primeiro

[Segunda Parte]
      G               D
Bendizei, louvai por Pedro
       G            D
Pela fé que professou
      E            E7
Essa fé é a rocha firme
                 A
Da Igreja do Senhor

( D  G  D  A )
( D  G  D  A )

[Refrão]
          D     G      D
Toda a Igreja unida celebra
     Em       D/F#      E/G#  A
A memória pascal do Cordeiro
     D        G           D
Irmanada com Pedro e com Paulo
        Em       G  A         D    D7
Que seguiram a Cristo por primeiro

[Terceira Parte]
      G               D
Bendizei, louvai por Paulo
        G           D
Pelo empenho da missão
       E
O seu zelo do Evangelho
         E7           A
Leva ao mundo a salvação

[Refrão]
          D     G      D
Toda a Igreja unida celebra
     Em       D/F#      E/G#  A
A memória pascal do Cordeiro
     D        G           D
Irmanada com Pedro e com Paulo
        Em       G  A         D    D7
Que seguiram a Cristo por primeiro

[Quarta Parte]
     G             D
Alegrai-vos neste dia
          G          D
Que o martírio iluminou
     E
O triunfo destes santos
        E7        A
Nos confirme no amor

[Refrão]
          D     G      D
Toda a Igreja unida celebra
     Em       D/F#      E/G#  A
A memória pascal do Cordeiro
     D        G           D
Irmanada com Pedro e com Paulo
        Em       G  A         D    D7
Que seguiram a Cristo por primeiro', 'https://www.youtube.com/watch?v=_MaedUxcmoU', 'Cifra Club', 'https://www.cifraclub.com.br/jose-cadenassi/com-pedro-e-com-paulo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('79d8d5a9-9519-58a5-9bae-9f34785cfd1e', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'entrada', 0, '3158c4e8-0b33-5d30-a6cf-b8fe3d29d7b0', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'A Barca (Pescador de Homens)', 'Cesáreo Gabarain', 'C', 'Tom: C

 C   F/G         G/B     Am   Gm6      Bb/C   F7M    Dm7
 Tu,      te abeiraste da praia,      não buscaste   nem sábios
 G  F/G
nem ricos
 G/B  C    F/G   G/B  Am
Somente queres que eu te siga
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G       G/B     Am Gm6   Bb/C   F7M      Dm7         G
Tu,      sabes bem que em meu barco,       eu não tenho espadas nem
F/G
ouro
 G/B  C   F/G  G/B  Am
Somente redes e o meu trabalho
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G       G/B     Am     Gm6    Bb/C  F7M     Dm7         G
Tu,      minhas mãos solicitas, meu cansaço que a outros descanse, amor
  F/G
 que
G/B   C    F/G  G/B   Am
Almejas, seguir  te amando
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar

 C  F/G      G/B     Am   Gm6    Bb/C   F7M    Dm7         G  F/G
Tu,      pescador de outros lagos, Ância eterna de almas que esperam
    G/B   C   F/G G/B   Am
Bondoso amigo que assim  me chamas
( Gm6  Bb/C )
 F7M  G/F             Em   A7(9-)   Dm   F/G      G/B     C
Senhor,    Tu me olhaste nos olhos,   a sorrir,  pronunciaste meu nome,
Gm6   Bb/C
     lá na
 F7M   G/F          Eº    A7(9-)Fº   F/G   G/B     C9   F/G G9
Praia,  eu deixei o meu barco,junto a Ti,  buscarei outro mar', 'https://www.youtube.com/watch?v=ez7-GTH8Ajk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/a-barca/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7b5457cf-7a88-5aac-a3d8-9fe26fda2ffe', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'entrada', 1, '574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9ab9f231-6649-5c9b-a7aa-4475271ea6d9', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'entrada', 2, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('288497a6-f6b4-5f20-8862-580654ffd565', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2f88efa5-284a-5aeb-b083-227f969f09ef', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e9b83385-c511-58fa-a553-ebe9776ec7c5', 'Quem Nos Separará?', 'Pe. Valmir Neves da Silva', 'G', 'Tom: G

[Refrão]
G
Quem nos separará?
                  Am
Quem vai nos separar?
             D7
Do amor de Cristo
               G
Quem nos separará?
Se ele é por nós
                      G7        C
Quem será, quem será contra nós?
 D7                 G                 D7
Quem vai nos separar do amor de Cristo?
         G
Quem será?

[Estrofe 1]
                          Em          G7/D      G C
Nem a angústia nem a fome, nem nudez ou tribulação
 Am           D     Am        G
Perigo ou espada, toda perseguição

[Refrão]
G
Quem nos separará?
                  Am
Quem vai nos separar?
             D7
Do amor de Cristo
               G
Quem nos separará?
Se ele é por nós
                      G7        C
Quem será, quem será contra nós?
 D7                 G                 D7
Quem vai nos separar do amor de Cristo?
         G
Quem será?

[Estrofe 2]
                          Em          G7/D      G C
Nem a morte nem a vida, nem os anjos, dominações
 Am           D     Am        G
Presente e nem futuro, poderes nem pressões

[Refrão]
G
Quem nos separará?
                  Am
Quem vai nos separar?
             D7
Do amor de Cristo
               G
Quem nos separará?
Se ele é por nós
                      G7        C
Quem será, quem será contra nós?
 D7                 G                 D7
Quem vai nos separar do amor de Cristo?
         G
Quem será?

[Estrofe 3]
                          Em          G7/D      G C
Nem as forças das alturas, nem as forças das profundezas
 Am           D     Am        G
Nenhuma das criaturas, nem toda a natureza

[Refrão]
G
Quem nos separará?
                  Am
Quem vai nos separar?
             D7
Do amor de Cristo
               G
Quem nos separará?
Se ele é por nós
                      G7        C
Quem será, quem será contra nós?
 D7                 G                 D7
Quem vai nos separar do amor de Cristo?
         G
Quem será?', 'https://www.youtube.com/watch?v=dyp56jvudK0', 'Cifra Club', 'https://www.cifraclub.com.br/valmir-neves/quem-nos-separa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('354fb7bd-e81b-5dc3-a7de-486cdac62a8c', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'oferendas', 5, 'e9b83385-c511-58fa-a553-ebe9776ec7c5', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('32e5ccf7-94e1-5baa-82cd-dc25c0e5e5ee', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'oferendas', 6, '1475c9dd-fd10-52f2-9871-aa15c808a948', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e550b7a9-804c-58ab-a479-7be1e8cbd773', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'oferendas', 7, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('48ad8302-6b15-54c2-b257-faa7be7ea46f', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('59f09ee7-c410-52b7-9e0d-2669a9032b70', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e06b4eb1-6e2c-52fe-bb98-c2f2d6277b9c', 'Tu És Pedro', 'Marcelo Oliveira', 'D', 'Tom: D

[Intro] G  D  Bm
        G  A  D  A

[Estrofe 1]
     D
1. Jesus, reunido com os doze
                  Em
Ali resolveu perguntar
     Em                     G
Quem dizem os homens que eu sou?
   A7                   D
De mim, o que estão a falar?
     D
Uns dizem que és o batista
                       Em
Uns dizem que és jeremias
     Em                 G
Ou mesmo algum dos profetas
     A7               D    D7  D/F#
Uns dizem que tu és elias

[Refrão]
G               D   Bm
Pedro disse a Jesus
        Em        A    A#°      Bm   A/B  Bm  A
Tu és o Cristo, o Filho do Deus vivo
  G                   D
Jesus então lhe respondeu
A/C#  Bm      Bm/A       G
Tu és Pedro e sobre esta pedra
         A      A7    G  D  A
A minha Igreja edificarei

[Estrofe 2]
     D
2. Feliz és, meu caro Simão
                       Em
Por isso que estás a falar
     Em                G
Do humano não vem essa voz
    A7                     D
Meu Pai foi quem veio inspirar
  D
A pedra-alicerce serás
                            Em
Da Igreja que eu vou construir
    Em                G
O inferno até pode tentar
    A7                D  D7 D/F#
Mas nunca a irá destruir

[Refrão]
G               D   Bm
Pedro disse a Jesus
        Em        A    A#°      Bm   A/B  Bm  A
Tu és o Cristo, o Filho do Deus vivo
  G                   D
Jesus então lhe respondeu
A/C#  Bm      Bm/A       G
Tu és Pedro e sobre esta pedra
         A      A7    G  D  A
A minha Igreja edificarei

[Estrofe 3]
       D
3. Da Igreja, o primado terás
                    Em
Apascentarás teus irmãos
   Em                  G
As chaves do reino dos céus
  A7                      D
Darei para sempre em tuas mãos
  D
O que tu ligares na terra
                       Em
No céu vai também se ligar
   Em                G
O que desligares na terra
  A7                  D   D7  D/F#
O céu vai também desligar

[Refrão]
G               D   Bm
Pedro disse a Jesus
        Em        A    A#°      Bm   A/B  Bm  A
Tu és o Cristo, o Filho do Deus vivo
  G                   D
Jesus então lhe respondeu
A/C#  Bm      Bm/A       G
Tu és Pedro e sobre esta pedra
         A      A7    G  D  A
A minha Igreja edificarei', 'https://www.youtube.com/watch?v=YeycGqn5gkI', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-oliveira-catolico/tu-es-pedro-marcelo-oliveira/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3854edd3-903a-5877-bdaf-dcb55c5f6d1d', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'comunhao', 10, 'e06b4eb1-6e2c-52fe-bb98-c2f2d6277b9c', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ee031d8e-76d4-5b48-bae2-ddef3c64f030', 'Eu sou o pão vivo descido do céu', 'Carlos Silva', 'F', 'Tom: F

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 1]
F                           C      Dm
1. O PÃO DE DEUS É O QUE DESCEU DO CÉU,
Bb           Dm      F  C
  PARA DAR A VIDA AO MUNDO.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 2]
F                          C       Dm
2. ISTO É O MEU CORPO ENTREGUE POR VÓS.
Bb                        Dm F  C
  ESTE É O CÁLICE DA NOVA ALIAN-ÇA.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 3]
F                          C    Dm
3. SE NÃO COMERDES A CARNE DO FILHO DO HOMEM,
Bb             Dm      F  C
  NÃO TEREIS A VIDA EM VÓ-ÓS.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 4]
F                          C    Dm
4. A MINHA CARNE É VERDADEIRA COMIDA,
Bb                       Dm   F  C
  O MEU SANGUE É VERDADEIRA BEBI-DA.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 5]
F                                 C     Dm
5. QUEM COME A MINHA CARNE E BEBE O MEU SANGUE,
Bb                 Dm   F C
  PERMANECE EM MIM E EU NELE.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 6]
F                          C      Dm
6. MEU PAI É QUEM VOS DÁ O PÃO DO CÉU.
Bb                  Dm      F  C
  SÓ EU POSSO DAR A VIDA AO MUNDO.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!', 'https://www.youtube.com/watch?v=fT-qf_Z2h6c', 'Músicas para Missa', 'https://local.musicasparamissa.com.br/musica/eu-sou-o-pao-vivo-carlos-silva/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('612ec740-81d8-5d80-94e7-17576b4b4126', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'comunhao', 11, 'ee031d8e-76d4-5b48-bae2-ddef3c64f030', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('27244dd1-7123-53c8-910f-9e4aff6ae33c', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'comunhao', 12, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0a80b37b-d5fc-57d2-9a43-e9dea5ae24b7', 'Quem Perde Sua Vida a Encontrará', 'Adriana Arydes', 'D', 'Tom: D

     D           A/C#   Bm       A     G
Quem perde sua vida por mim, a encontrará,
          A            D    A/C# Bm A G A
a encontrará, a encontrará

     D         A/C#    Bm       A        G              A
Quem deixa seu pai por mim, sua mãe por mim, me encontrará, me
               D
encontrará

    A/C#   Bm        A       G                A             D
Não tenhas medo, não tenhas medo, Eu estou aqui, Eu estou aqui
A/C# Bm A G A

     D         A/C#       Bm       A          G
Quem deixa sua terra por mim, seus bens por mim,
                 A               D
seus filhos por mim, Me encontrará

    A/C#   Bm       A      G                A                D
Não tenhas medo, Eu conheço aqueles que elegi, aqueles que elegi

    A/C#   Bm        A       G                A             D
Não tenhas medo, não tenhas medo, Eu estou aqui, Eu estou aqui
A/C# Bm A G A

     D           A/C#   Bm       A     G             A
Quem perde sua vida por mim, a encontrará, a encontrará, a
 D    A/C# Bm A G A
encontrará', 'https://www.youtube.com/watch?v=pdXzQkXibl0', 'Cifra Club', 'https://www.cifraclub.com.br/adriana/quem-perde-sua-vida-encontrara/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b8eaf3c0-4b8a-5a0f-b0d4-1eefe9f11369', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'pos-comunhao', 13, '0a80b37b-d5fc-57d2-9a43-e9dea5ae24b7', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8c7e15c1-0006-528a-a350-b26533b95487', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'pos-comunhao', 14, '831fb9f0-8307-587f-b0c2-b6c54f487398', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'Ação de Graças', 'Marquinho Rossi', 'D', 'Tom: D

D        F#m  A7
Sem entender
          D   D#º
Cheguei aqui
   Em            A7
Eu vim porque disseram
        G#°         D
Que era minha obrigação
          F#   A7
Cumpri, assim,
          D   D#°
Minha missão
        Em              A7
Sem atentar que tu me olhavas,
     Em
Me amavas
  A7        G#°  D
Curavas meu coração

         Am       D     Gm
Somente quando eu me calei
             D/F#       D#°  B7
É que em meu coração falou
       Em  A4
A tua voz
A7      D
Que ressoou:

  Am    D        G
O Sacrifício renovado
       B7         Em    C
Muda a vida, muda tudo.
      Bb°        G
A Esperança esquecida,
        E          A7
Muitas vezes já perdida
      D          G
Ressuscita no Altar.

D        F#m  A7
Sem entender
         D    D#°
Cheguei aqui
   Em            A7
Eu vim porque disseram
        G#°          D
Que era minha obrigação
           F#    A7
Cumpri, assim,
         D    D#º
Minha missão
        Em              A7
Sem atentar que tu me olhavas,
        Em
Me amavas
  A7        G#°  D
Curavas meu coração

         Am        D   Gm
Somente quando eu me calei
             D/F#      D#°  B7
É que em meu coração falou
      Em    A4
A tua voz
A7      D
Que ressoou:

        Am     D    G
O Compromisso comungado
  B7             Em
É Vida, se partilhado.
         Bb°        G
O Pão da Vida só refaz,
      E               A7
Transborda, conduz à Paz
        D             G
A vida que estende a mão.

D      F#m   A7
Eu entendi...
  Bb    Gm   D7+
O teu Amor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/marquinho-rossi/acao-de-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8d06a8e2-26d1-5273-82bb-fa2fd7a82525', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'pos-comunhao', 15, 'e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d698e7c9-5636-56f0-969b-8266e36d34e0', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'final', 16, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('194be78d-62b7-5e94-bf97-73dd269e81a8', 'Tu És a Razão da Jornada', 'José Acácio Santana', 'D', 'Tom: D

[Intro] D7  G  A7  G  D
        D7  G  D  A7  D

[Estrofe 1]
    D              A7
Um dia escutei teu chamado
        Bm                A G D
Divino recado batendo no coração
      G                  D
Deixei deste mundo as promessas e
          A7                 G A D
Fui bem depressa no rumo da Tua mão!

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 2]
   D             A7
Os anos passaram ligeiro
          Bm                  A  G  D
Me fiz um obreiro do reino de paz e amor
    G                 D
Nos mares do mundo navego
                 A7                   G A D
E às redes me entrego, tornei-me teu pescador

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 3]
  D                A7
Embora tão fraco e pequeno
         Bm                     A    G  D
Caminho sereno com a força que vem de ti
    G                D
E a cada momento que passa
             A7                G A7 D
Revivo esta graça de ser teu sinal aqui

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim', 'https://www.youtube.com/watch?v=Cck20G-xgdI', 'Cifra Club', 'https://www.cifraclub.com.br/jose-acacio-santana/tu-es-razao-da-jornada/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0c164643-d062-5d5b-ba24-f38926a09a61', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'final', 17, '194be78d-62b7-5e94-bf97-73dd269e81a8', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('33d41030-c3fc-591d-a31b-4bf7b6d87263', 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b', 'final', 18, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c1f414c9-07ef-5d59-9fa9-851bd6b69e0b'; -- deve dar 19

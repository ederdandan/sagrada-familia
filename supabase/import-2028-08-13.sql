-- Repertório 2028-08-13 — 19º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/agosto/2028-08-13.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('bd8e15a2-11be-54f8-ab0a-6097be6e9326', '2028-08-13', '19:00', '19º Domingo do Tempo Comum', 'verde', '1ª Leitura: Sb 18,6-9 · Salmo: Sl 32(33) — refrão: Feliz o povo que o Senhor escolheu por sua herança! · 2ª Leitura: Hb 11,1-2.8-19 · Evangelho: Lc 12,32-48') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fdf681e1-979e-590b-99c4-19c6a281e09a', 'Senhor, Se Tu Me Chamas', 'Frei Luiz Carlos Susin', 'D', 'Tom: D

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G        A
1. Profetas te ouviram e seguiram tua voz;
  Em          A7                  D
Andaram mundo afora e pregaram sem temor.
     G           Em          A7         D
Seus passos tu firmaste sustentando seu vigor.
Bm          Em          A7               D
Profeta tu me chamas: Vê, Senhor, aqui estou.

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G          A
2. Nos passos do teu Filho toda a Igreja também vai,
  Em          A7                  D
Seguindo teu chamado de ser santo qual Jesus.
     G           Em      A7         D
Apóstolos e mártires se deram sem medir;
Bm          Em        A7               D
Apóstolo me chamas: Vê, Senhor, estou aqui.

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G        A
3. Os séculos passaram, não passou porém tua voz
  Em          A7                  D
Que chama ainda hoje, que convida a te seguir.
     G           Em          A7         D
Há homens e mulheres que se amam mais que a si.
Bm          Em          A7               D
E dizem com firmeza: Vê, Senhor, estou aqui.', 'https://www.youtube.com/watch?v=5KkzmL3x-4g', 'Música Católica', 'https://musicacatolica.com.br/cantosmissa/cifra/senhor-se-tu-me-chamas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('136eb2f3-688b-56e3-b05c-c480c45e949a', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'entrada', 0, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c78d3f80-5c8c-53f3-8e06-7d3004bacc76', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'entrada', 1, '574b008b-4c8a-5bc8-97ef-6d46935b5e20', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e00da649-5c14-57b3-bfc0-e8be15aedac8', 'Fala, Senhor, que Teu Servo Escuta', 'Reinaldo Cordeiro', 'E', 'Tom: E

E
Fala senhor que teu servo escuta

C#m
Na dor ou no amor, na tristeza ou alegria

  A
Fala senhor que teu servo escuta

  F#m            B7             E
Fala senhor que teu servo escuta

  E                             C#m
Se você quer ouvir a palavra do pai

   A
Tem que limpar o seu coração,

     B
renovar o seu ser.

E                         C#m
Transformar sua vida pra poder compreender

A                             B
O que nos fala o senhor é sabedoria

   E
Fala senhor que teu servo escuta

C#m
Na dor ou no amor, na tristeza ou alegria

   A
Fala senhor que teu servo escuta

  F#m            B7             E
Fala senhor que teu servo escuta', '', 'Cifra Club', 'https://www.cifraclub.com.br/reinaldo-cordeiro/fala-senhor-que-teu-servo-escuta/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b75858f3-ef9d-547a-a5d4-6d046a228d9b', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'entrada', 2, 'e00da649-5c14-57b3-bfc0-e8be15aedac8', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('437bcf06-a0a0-5ad9-8f88-463109397750', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cb5f3abc-3b18-5c6f-b281-40029e393988', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9196b215-af60-5ac9-828b-2b4ba4d86585', 'Tomai, Senhor', 'Maria do Rosário', 'E', 'Tom: E

[Intro] E A E A E

E A E C#m
Tomai, Senhor, e recebei toda a minha liberdade
F# B
A minha memória também
A B G# C#m
O meu entendimento e toda a minha vontade
A B E E7
Tudo o que tenho e possuo Vós me destes com amor
A Am E
Todos os dons que me destes, com gratidão vos devolvo
C#m F#m B E
Disponde deles, Senhor, segundo a Vossa vontade
A E B E
Dai-me somente o vosso amor, a vossa graça
A E B E
Isso me basta nada mais quero pedir', 'https://www.youtube.com/watch?v=XEbB9_ydgVQ', 'Cifra Club', 'https://www.cifraclub.com.br/maria-do-rosario/tomai-senhor-oracao-de-santo-inacioi/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('58e0dcd0-96f3-51e0-8fcc-b77da2439a68', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'oferendas', 5, '9196b215-af60-5ac9-828b-2b4ba4d86585', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('39f8b931-12d5-5217-820a-8e889f2a2e97', 'Daqui do Meu Lugar', 'Pe. Zezinho', 'Bb', 'Tom: Bb
[Intro] Bb  F/A  Gm / Eb  Bb/D  Cm / Eb  Bb/D  Cm  F

[Estrofe 1]
Bb             F/A       Gm
Daqui do meu lugar, eu olho teu altar
Eb             Bb/D      Cm
E fico a imaginar aquele pão aquela refeição
Eb             Bb/D      Cm        F
Partiste aquele pão e o deste aos teus irmãos
Bb             F/A       Gm
Criaste a religião do pão do céu, do pão que vem do céu
Eb             Bb/D      Cm        F
Somos a igreja do pão
Bb             Cm        F         Bb
Do pão repartido e do abraço e da paz (2x)

[Estrofe 2]
Bb             F/A       Gm
Daqui do meu lugar, eu olho o teu altar
Eb             Bb/D      Cm
E fico a imaginar aquela paz aquela comunhão
Eb             Bb/D      Cm        F
Viveste aquela paz, e a deste aos teus irmãos
Bb             F/A       Gm
Criaste a religião do pão da paz, da paz que vem do céu
Eb             Bb/D      Cm        F
Somos a igreja da paz
Bb             Cm        F         Bb
Da paz partilhada e do abraço e do pão (2x)', 'https://www.youtube.com/watch?v=XR6xa2zUjRU', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/daqui-do-meu-lugar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('41ee9891-f65b-59b6-bd1b-85fd0c9147fa', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'oferendas', 6, '39f8b931-12d5-5217-820a-8e889f2a2e97', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('00152014-fb58-5c06-aa26-718e57333542', 'De Mãos Estendidas', 'Coral Palestrina', 'Dm', 'Tom: Dm
Forma de execução: Dm com capotraste na 1ª casa (soa Ebm)

[Refrão]
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos

[Estrofe 1]
D7             Gm        C         F
A natureza tão bela, que é louvor, que é serviço
Bb             Gm        A7        Dm
O sol que ilumina as trevas, transformando-as em luz
D7             Gm        C         F
O dia que nos traz o pão e a noite que nos dá repouso
Bb             Gm        A         Dm
Ofertemos ao Senhor o louvor da criação

[Estrofe 2]
D7             Gm        C         F
Nossa vida toda inteira ofertamos ao Senhor
Bb             Gm        A         Dm
Como prova de amizade, como prova de amor
D7             Gm        C         F
Com o vinho e com o pão ofertemos ao Senhor
Bb             Gm        A         Dm
Nossa vida toda inteira, o louvor da criação', 'https://www.youtube.com/watch?v=wwgrRppuuP0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/de-maos-estendidas-liturgicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6a64206c-3d1f-505f-9d83-f47dca6f7ca8', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'oferendas', 7, '00152014-fb58-5c06-aa26-718e57333542', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('25e4b080-eb88-573f-9d14-ef7529cd75bb', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0879fdca-3139-5903-b83b-79850ca5d6e1', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d63efa9e-01da-586c-86bb-cd6a7ccb1684', 'Quem Come a Minha Carne e Bebe o Meu Sangue', 'Frei Wanderson Luiz Freitas, O. Carm.', 'G', 'Tom: G

[Refrão]
      G          D/F#     Em          C
Quem come a minha carne e bebe o meu sangue
     Am      Em        C        G
Permanece em mim e eu permaneço Nele

[Estrofe 1]
           G          D/F#              Em  G
1. Feliz o homem sem pecado em seu caminho
      C                             D
Que na lei do Senhor Deus vai progredindo
          G         D/F#          Em     G
Feliz o homem que observa seus preceitos
      C                      D
E de todo coração procura a Deus

[Estrofe 2]
         G         D/F#            Em     G
2. Conservai no coração vossas palavras
   C                              D
A fim de que eu não peque contra vós
     G            D/F#           Em    G
Lembrai-vos da promessa ao vosso servo
       C                        D
Pela qual me cumulastes de esperança!

[Estrofe 3]
             G          D/F#          Em    G
3. O que me anima na aflição é a certeza
        C                         D
Vossa palavra me dá a vida, ó Senhor
   G           D/F#       Em  G
A lei de vossa boca, para mim
       C                            D
Vale mais do que milhões em ouro e prata

[Estrofe 4]
           G           D/F#       Em     G
4. Como é doce ao paladar vossa palavra
           C                          D
Muito mais doce do que o mel na minha boca
         G           D/F#             Em     G
Vossa palavra é uma luz para os meus passos
        C                        D
É uma lâmpada luzente em meu caminho', 'https://www.youtube.com/watch?v=GRNUS1sxfeA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/quem-come-a-minha-carne-e-bebe-o-meu-sangue/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a206f9be-13a7-539a-abd0-26b2d3905b3a', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'comunhao', 10, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fae2f637-db6c-5408-9ea6-02490b82644d', 'Vem Comigo à Minha Mesa', 'J. Thomaz Filho (letra) / Ir. Míria T. Kolling (música)', 'F', 'Tom: F

F              C7        F
1 - Vem comigo à minha mesa,
D7             Gm
Vem nutrir toda esperança
Bbm            F         Dm
Dar as mãos é descobrir
G7             C7
Que o meu Pai tudo anima e não cansa!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
2 - Vem comigo à minha mesa,
D7             Gm
Vem provar toda a alegria
Bbm            F
De manter a vigilância
Dm             G7        C7
Há surpresa que a vida nos cria!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
3 - Vem comigo à minha mesa,
D7             Gm
Sustentar a persistência
Bbm            F         Dm
Pois não basta dizer sim
G7             C7
E depois não tirar consequência.
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
4 - Vem comigo à minha mesa,
D7             Gm
Vem, aprende a ser pequeno
Bbm            F         Dm
Que o meu Reino é de quem serve,
G7             C7
Mãos à obra! Que fértil terreno!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
5 - Vem comigo à minha mesa,
D7             Gm
Vem buscar força e coragem
Bbm            F         Dm
E acolher e perdoar que o
G7             C7
Meu Pai sabe ouvir tal linguagem!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!', 'https://www.youtube.com/watch?v=QXtW6jmIi8A', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/vem-comigo-a-minha-mesa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('44ea9382-09ae-5e4a-be22-619ea79c9ab0', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'comunhao', 11, 'fae2f637-db6c-5408-9ea6-02490b82644d', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('71e2e144-6a6c-53d2-9bb5-bf3cb29ac9fb', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'comunhao', 12, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b45ae9e6-7863-590f-be6f-c2a7fe62df92', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'pos-comunhao', 13, '831fb9f0-8307-587f-b0c2-b6c54f487398', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('21bf3667-981c-58e0-a1f7-23a829a6f0ee', 'Continua, Senhor', 'Pe. Zezinho', 'F', 'Tom: F

 F   C7    F                           C7
Continua Senhor Teu projeto de amor em mim
                                         F
A criação não terminou Tu continuas Criador

 F   C7     F                          C7
Continua Senhor do Teu jeito a me construir,
                        Gm
Barro que sou, terra que sou,
        C7          F
As Tuas mãos me moldarão.

F        D7        Gm
Sei que serei como queres que eu seja,
        C7                  F
Um dia desses vou ser mais Igreja,
         F              Bb             Gm
Um dia desses me converterei, me converterei
   C7            F
E então profetizarei.

 F   C7    F                            C7
Continua Senhor insistindo em me questionar
                                               F
Meu coração já entendeu mas não consegue ser só Teu.

 F   C7     F                        C7
Continua Senhor não me deixes me acomodar,
                        Gm
Chama outra vez mais uma vez
          C7          F
Já fui vencido pelo amor.', 'https://www.youtube.com/watch?v=Ddyt4guSzyw', 'Música Católica', 'https://www.musicacatolica.com.br/padrezezinho/cifra/padre-zezinho-continua-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c64ab03f-45b2-549b-8131-8152c2ae7914', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'pos-comunhao', 14, '21bf3667-981c-58e0-a1f7-23a829a6f0ee', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('20f517ca-70c1-52d4-a67d-6ffe578cd32e', 'Cântico de Simeão', 'Pe. Zezinho', 'D', 'Tom: D

D              G
Agora, meu Senhor,
     A7          D
Já posso descansar,
     G           D
Já posso descansar.
     D         G
Eu vi o teu amor
     A7         D
Na aurora despontar,
     G          D
Na aurora despontar.

     D
Cumpriu-se a esperança
         F#m        Bm
Que meu povo alimentou.
     A7
Meus olhos contemplaram
                    D
Tua luz que enfim brilhou.
     A7
E os povos sentirão
                    D
Que a história já mudou.
     A7
E os povos sentirão
                    D
Que a história já mudou.

     D
Meu povo alimentava
         F#m        Bm
Um sonho feito de oração
     A7
Que um dia nos darias
                    D
Teu ungido e nosso irmão
     A7                          D
Presente já se faz tua libertação.
     A7                          D
Presente já se faz tua libertação.', 'https://www.youtube.com/watch?v=4HBFgi3lL9w', 'O Canto na Missa — Blog do Jura (folhetosdecanto.com)', 'https://www.folhetosdecanto.com/2019/12/cantico-de-simeao.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e89c3ed3-da24-51e4-85d4-432eec51c003', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'pos-comunhao', 15, '20f517ca-70c1-52d4-a67d-6ffe578cd32e', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1c393dea-5442-5127-8394-e00b9f4d3936', 'Vem, Vem Louvar', 'Arlene Hosea / Karter / Pe. Joãozinho, scj', 'C', 'Tom: C

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor

[Estrofe 1]
C              C7        F
Quando Deus envia o seu Espírito
Fm             G         C         F         G
Nos conduz à fé e nos faz cantar o seu louvor.
C              C7        F
Seu amor em cada coração.
Fm             G         C         F         G         C
Nos garante a paz e nos faz cantar o seu louvor.
F              G
(Cante forte ao Senhor)

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor

[Estrofe 2]
C              C7        F
É tão bom estar neste lugar
Fm             G         C         F         G
De alegria e paz que nos faz cantar o seu louvor.
C              C7        F
Eu também sou templo do Senhor
Fm             G         C         F         G         C
E o meu coração vai cantar pra sempre o seu louvor.
F              G
(Cante a glória do Senhor)

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor', '', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1579-vem-vem-louvar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b61a4a4b-47fb-5940-ac6d-2dfebc6c9eff', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'final', 16, '1c393dea-5442-5127-8394-e00b9f4d3936', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3699b540-85bc-5309-b8ea-8579a67bbee2', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'final', 17, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('65da83b5-8835-5dea-951f-5bd563f8c280', 'bd8e15a2-11be-54f8-ab0a-6097be6e9326', 'final', 18, '049b1990-8989-5e01-b6df-e7db96cb39f7', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bd8e15a2-11be-54f8-ab0a-6097be6e9326'; -- deve dar 19

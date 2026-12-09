-- Repertório 2027-08-08 — 19º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/agosto/2027-08-08.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('d3a26001-d185-5532-80ca-9340873867fb', '2027-08-08', '19:00', '19º Domingo do Tempo Comum', 'verde', '1ª Leitura: 1Rs 19, 4-8 · Salmo: Sl 33 — refrão: Provai e vede quão suave é o Senhor! · 2ª Leitura: Ef 4, 30-5, 2 · Evangelho: Jo 6, 41-51') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c61df57c-84d4-53e7-9e45-b101f56478d3', 'Senhor, Se Tu Me Chamas', 'Frei Luiz Carlos Susin', 'D', 'Tom: D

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b8b74df2-d52e-5743-8e3e-b2af9cc1ced8', 'd3a26001-d185-5532-80ca-9340873867fb', 'entrada', 0, 'c61df57c-84d4-53e7-9e45-b101f56478d3', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6b4cc6c8-c514-5cf4-a1cf-d9701bbb9f4b', 'A Barca (Pescador de Homens)', 'Cesáreo Gabarain', 'C', 'Tom: C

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1e7946f2-2031-5ea3-8db5-8775fd7b6369', 'd3a26001-d185-5532-80ca-9340873867fb', 'entrada', 1, '6b4cc6c8-c514-5cf4-a1cf-d9701bbb9f4b', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('90fa03db-f1ab-59a2-88e6-e13ee3ddd69c', 'Fala, Senhor, que Teu Servo Escuta', 'Reinaldo Cordeiro', 'E', 'Tom: E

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8159622f-31f1-512b-bdc6-b3cb2c15fc50', 'd3a26001-d185-5532-80ca-9340873867fb', 'entrada', 2, '90fa03db-f1ab-59a2-88e6-e13ee3ddd69c', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('754d1598-9ff4-5a04-9e6f-278521e60752', 'd3a26001-d185-5532-80ca-9340873867fb', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8154c046-c5fe-522b-aea1-4ca34e91f1f2', 'd3a26001-d185-5532-80ca-9340873867fb', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4e0db1b8-6360-5466-86cb-526baadc606e', 'Tomai, Senhor', 'Maria do Rosário', 'E', 'Tom: E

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('48e8ebf4-54ab-5132-b6cd-efd77d277399', 'd3a26001-d185-5532-80ca-9340873867fb', 'oferendas', 5, '4e0db1b8-6360-5466-86cb-526baadc606e', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('49aef47d-ff49-5564-93f6-ac8d7444cde5', 'Daqui do Meu Lugar', 'Pe. Zezinho', 'Bb', 'Tom: Bb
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5c20ea26-3da9-5d5c-8ffc-292ac9ca47dd', 'd3a26001-d185-5532-80ca-9340873867fb', 'oferendas', 6, '49aef47d-ff49-5564-93f6-ac8d7444cde5', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2aae7606-9d97-529b-a825-bba076b4027b', 'De Mãos Estendidas', 'Coral Palestrina', 'Dm', 'Tom: Dm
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('74974930-a01c-5319-82ea-a0a1632b7cf4', 'd3a26001-d185-5532-80ca-9340873867fb', 'oferendas', 7, '2aae7606-9d97-529b-a825-bba076b4027b', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('be85bb5b-4289-55ee-b292-7a95d41f5023', 'd3a26001-d185-5532-80ca-9340873867fb', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3853ff6e-77b4-53e7-93ea-2eff1f63d109', 'd3a26001-d185-5532-80ca-9340873867fb', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2784d41a-da07-54af-8aa9-5ccb26448e55', 'd3a26001-d185-5532-80ca-9340873867fb', 'comunhao', 10, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('63d57eff-6aab-5e15-a954-6018ac66681a', 'Vem Comigo à Minha Mesa', 'J. Thomaz Filho (letra) / Ir. Míria T. Kolling (música)', 'F', 'Tom: F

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3292ba29-2e1b-5bbf-963d-b4b698251780', 'd3a26001-d185-5532-80ca-9340873867fb', 'comunhao', 11, '63d57eff-6aab-5e15-a954-6018ac66681a', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7a882bcc-20d9-55c7-af91-4873413e50bb', 'd3a26001-d185-5532-80ca-9340873867fb', 'comunhao', 12, 'd5c71ab0-80fe-521f-a60c-b56f0587be18', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5499ff29-42bf-5dc1-9610-71bc5dd2a317', 'Graças, Pai', 'Pe. Fábio de Melo', 'E', 'Tom: E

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7e7ab86-61e9-57e1-9506-c21d7489f029', 'd3a26001-d185-5532-80ca-9340873867fb', 'pos-comunhao', 13, '5499ff29-42bf-5dc1-9610-71bc5dd2a317', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d05a28e0-f3ed-5cb5-8d6d-b97c70b9d523', 'Continua, Senhor', 'Pe. Zezinho', 'F', 'Tom: F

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d4a04e5e-998f-5efd-a0b3-09fb6720ecca', 'd3a26001-d185-5532-80ca-9340873867fb', 'pos-comunhao', 14, 'd05a28e0-f3ed-5cb5-8d6d-b97c70b9d523', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('46c92c11-6681-5aac-b935-1c772e1d86d9', 'd3a26001-d185-5532-80ca-9340873867fb', 'pos-comunhao', 15, '20f517ca-70c1-52d4-a67d-6ffe578cd32e', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fc2e7177-ebbc-580b-aeae-6751c2e80558', 'Hoje É Tempo de Louvar a Deus', 'Mons. Jonas Abib', 'D', 'Tom: D
[Intro] D  G  A

D              G         A
Hoje é tempo de louvar a Deus
D              G         A
Em nós agora habita o Seu Espírito
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)

D              G         A
No meio dos louvores Deus habita
D              G         A
É seu prazer cumprir o que nos diz
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)
D              G         A
Vem louvar', 'https://www.youtube.com/watch?v=Eh7zSfGxvYI', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/hoje-tempo-de-louvar-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bcee2a94-051a-5145-ab1f-8436f95e550e', 'd3a26001-d185-5532-80ca-9340873867fb', 'final', 16, 'fc2e7177-ebbc-580b-aeae-6751c2e80558', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fcc66a99-fdc9-5d32-95bd-d2e6de0ebf28', 'Quando Jesus Passar', 'Pe. Zezinho', 'D', 'Tom: D

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu telônio ou jogando a rede, sob a figueira ou a caminhar,
D              A7        D         D7        Em        A7        D
Buscando água pra minha sede. Querendo ver meu Senhor passar.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu trabalho e na minha casa, no meu estudo e no meu lazer,
A7             D         D7        Em        A7        D
No compromisso e no meu descanso, no meu direito e no meu dever.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Nos meus projetos olhando em frente, no meu sucesso e na decepção
A7             D         D7        Em        A7        D
No sofrimento que fere a gente, sonhando o sonho de um mundo irmão.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Com meus amigos, com minha gente, com quem da vida já se cansou.
A7             D         D7        Em        A7        D
A semear e a espalhar sementes, na terra onde meu Deus andou.', 'https://www.youtube.com/watch?v=IKt4cNZ_Yl4', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/quando-jesus-passar/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('72e83317-9f66-5122-b1e0-9d5e2c41c6e1', 'd3a26001-d185-5532-80ca-9340873867fb', 'final', 17, 'fcc66a99-fdc9-5d32-95bd-d2e6de0ebf28', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4e522c59-fbe4-55ab-aa1e-2a35f4d130ab', 'Vem, Vem Louvar', 'Arlene Hosea / Karter / Pe. Joãozinho, scj', 'C', 'Tom: C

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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5cec4f21-3f3e-5199-80d3-962d3541eaf1', 'd3a26001-d185-5532-80ca-9340873867fb', 'final', 18, '4e522c59-fbe4-55ab-aa1e-2a35f4d130ab', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd3a26001-d185-5532-80ca-9340873867fb'; -- deve dar 19

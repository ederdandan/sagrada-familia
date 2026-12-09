-- Repertório 2029-07-08 — 14º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/julho/2029-07-08.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('52dbc0b0-da06-5b52-83ad-2f347002b779', '2029-07-08', '19:00', '14º Domingo do Tempo Comum', 'verde', '1ª Leitura: Zc 9,9-10 · Salmo: Sl 144(145) — refrão: Bendirei, eternamente, vosso nome, ó Senhor! · 2ª Leitura: Rm 8,9.11-13 · Evangelho: Mt 11,25-30') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'Eis-me aqui, Senhor', 'Pe. Pedro Brito Guimarães / Frei Fabreti', 'E', 'Tom: E

Refrão:
E
Eis-me aqui Senhor!
A            E B
Eis-me aqui Senhor!
E              A            B7           E
Pra fazer Tua Vontade pra viver do Teu Amor
               A                         B7
Pra fazer Tua Vontade pra viver do Teu amor
                E
Eis-me aqui Senhor!

E                A             B7
O Senhor é o Pastor que me conduz
                   E      G#m  C#m
Por caminhos nunca vistos me enviou
                    F#m           B7
Sou chamado a ser fermento sal e luz
                  E    A     B7
E por isso respondi: aqui estou!
(refrão)

E                A             B7
Ele pôs em minha boca uma canção
              E         G#m   C#m
Me ungiu como profeta e trovador
                    F#m           B7
Da história e da vida do meu povo
                  E   A     B7
E por isso respondi: aqui estou!
(refrão)

E                A             B7
Ponho a minha confiança no Senhor
                 E        G#m   C#m
Da esperança sou chamado a ser sinal
                    F#m           B7
Seu ouvido se inclinou ao meu clamor
                  E   A     B7
E por isso respondi: aqui estou!
(refrão)

Variação nas estrofes (opcional):
                 C           D
E por isso respondi: aqui estou!', 'https://www.youtube.com/watch?v=ksHn2iZwlkY', 'Música Católica', 'https://www.musicacatolica.com.br/cantosmissa/cifra/eis-me-aqui-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('01c24634-93ae-5e26-8019-defb42e9dbf2', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'entrada', 0, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5d135ac8-78b2-585f-8fff-06078aea4796', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'entrada', 1, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1a6db1db-bdf7-508d-82b7-6a68f98fb9a4', 'Alegres vamos à casa do Pai', 'Ir. Míria T. Kolling', 'D', 'Tom: D

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor

[Primeira Parte]
      B7                Em        A7
A alegria nos vem do Senhor, seu amor nos
            D
Conduz pela mão
      B7                    Em
Ele é luz que ilumina o seu povo, com
    A7
Segurança lhe dá a salvação

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor

[Segunda Parte]
    B7                        Em
O Senhor nos concede os seus bens, nos
  A7                  D
Convida à sua mesa sentar
    B7                   Em            A7
E partilha conosco o seu pão, somos irmãos
Ao redor deste altar

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor

[Terceira Parte]
     B7                   Em          A7
Voltarei sempre à casa do Pai, de meu Deus
              D
Cantarei o louvor
     B7               Em
Só será bem feliz uma vida, que busque em
  A7
Deus sua fonte de amor

[Refrão]
A        D      A7      D  D7        G
Alegres vamos à casa do Pai e na alegria
   A7          D  B7
Cantar seu louvor
        Em  A7       D              Em
Em sua casa, somos felizes:  participamos
    A7      D
Da ceia do amor', 'https://www.youtube.com/watch?v=vkMUftMaGs8', 'Cifra Club — Alegres Vamos à Casa do Pai, CNBB', 'https://www.cifraclub.com.br/cnbb/alegres-vamos-casa-do-pai/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eee8de28-3546-5a51-b41e-36b68e6928d2', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'entrada', 2, '1a6db1db-bdf7-508d-82b7-6a68f98fb9a4', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff5b1f8c-8c19-5883-8118-d7c292b4d166', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6f654f15-5768-5649-8c98-f7047b404984', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'A Nossa Oferta Apresentamos no Altar', 'Maria de Fátima de Oliveira / Frei Joel Postma', 'C', 'Tom: C

[Intro] D#º  C/E  F  C  Dm  G4  C

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm   G        C
1. A chuva molhou a terra
   F         C/E     G4
O homem plantou um grão
    D#º       C/E     F C
A planta deu flor e frutos
     Dm      G7    C
Do trigo se fez o pão

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm      G     C
2. O homem plantou videiras
     F         C/E     G
Cercou-as com seu carinho
    D#º     C/E   F G
Da vinha brotou a uva
    Am     Dm    C
Da uva se fez o vinho

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm      G      C
3. Os frutos de nossa terra
      F         C/E     G
E as lutas dos filhos teus
   D#º     C/E   F C
Serão pela tua graça
    Dm         G7    C
Pão vivo que vem do céu

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

    Dm         G      C
4. Recebe, Pai nossas vidas
   F       C/E    G
Unidas ao pão e vinho
   D#º     C/E      F C
E vem conduzir teu povo
   Dm        G7      C
Guiando-o em teu caminho

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar', 'https://www.youtube.com/watch?v=iTc7lodG44s', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/a-nossa-oferta-apresentamos-apresentacao-das-oferendas/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1d89127-93bb-53cc-a627-f45cebf752c5', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'oferendas', 5, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3047805f-afb7-544e-9b1d-caabc1a549db', 'Minha Oferta', 'Elisabete do Prado', 'F', 'Tom: F

 F        Bb       C       F           Dm           Bb         C    F
No Teu altar, eu também farei, com o vinho e com o pão, minha oferta
    F            Bb          C           F
Ofereço a minha vida, trago aqui meu coração
        Dm            Bb               C      F
O que penso, o que sinto, meu louvor e gratidão
 F            Bb          C           F
Ofereço meus amigos para que saibam ouvir
    Dm            Bb               C      F
A Palavra, a boa nova para amar e mais servir
      F            Bb          C           F
Os meus pais eu ofereço, neste altar com muito amor
       Dm            Bb               C      F
A família que me destes, com ternura, ó meu Senhor', 'https://www.youtube.com/watch?v=xc4kY4ud97k', 'Cifra Club', 'https://www.cifraclub.com.br/paulus/minha-oferta/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8c9f7b23-9e28-5885-8963-bdbf5074216c', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'oferendas', 6, '3047805f-afb7-544e-9b1d-caabc1a549db', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('03b225b9-595b-5c64-ace6-2a65dd181f6e', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'oferendas', 7, '1475c9dd-fd10-52f2-9871-aa15c808a948', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c0127ee7-fefe-5bb9-91f1-874cfdc80d10', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9290b375-087c-5eea-80ac-e02910f458bf', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('80f3bb81-f3f2-54d6-9972-31ecbc880260', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'comunhao', 10, '18c6ba47-09c9-5dbe-abbc-d66f9cf22650', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ea0a3bf2-ec3e-5128-b70d-09ac5c9a8b5a', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'comunhao', 11, 'ee031d8e-76d4-5b48-bae2-ddef3c64f030', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bbf8edaa-4c75-5c17-8f9b-24e11dc00df6', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'comunhao', 12, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('28e1cec2-a548-581b-8ffe-e340e7d573ad', 'Obrigado, Senhor', 'Martin Valverde', 'G', 'Tom: G
Intro: Am7  D7/9  Am7  D7/9

Am7          D7/9 F7+         E7/9-  E7/9+
Cada dia que passa, em cada momento.
Am7               D7/9     Bm7/5-    E7/9+
Sei que vai ao meu lado Senhor e que Tu me amas
Am7                  D7/9 B7          Em7          D9 C9         G/B
Em cada coisa que eu faço, em cada problema Senhor Tu vais aí
Am7      G/B C9               C/D  D9 D/F#
Perto de mim dando-me fortaleza.

Refrão:
    G9          B7            Em7          A7
Obrigado Senhor, cada dia obrigado meu Senhor.
  Am7   G/B   C9 G/B       C/D  C/E Am7 C/D
O sol cada manhã brilha mais.
    G9          B7            Em7          A7
Obrigado Senhor, cada dia obrigado meu Senhor.
  Am7   G/B   C9 C/D        ( G9  F7+  C9  C/D )
O sol cada manhã brilha mais.

Am7         D7/9 F7+      E7/9-    E7/9+
Tu és meu refúgio e minha rocha forte
Am7      D7/9 Bm7/5-        E7/9+
Me leva pela mão por todo este longo caminho
Am7           D7/9 B7   Em7             D9          C9
Mesmo que não seja fácil seguir pela estrada Senhor
G/B       Am7    G/B  C9                C/D D9 D/F#
Me guiarás, me usarás como instrumento Teu

Refrão:
    G9
Obrigado Senhor...
         Am7   G/B   C9 C/D       F7+  Cm7        G9
O sol cada manhã brilha mais, brilha mais.', 'https://www.youtube.com/watch?v=tsap8J8mNzI', 'Música Católica (musicacatolica.com.br)', 'https://www.musicacatolica.com.br/martinvalverde/cifra/martin-valverde-obrigado-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5994bef5-eb7e-54f5-b8ce-6d7096c45da9', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'pos-comunhao', 13, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2365df4d-8d97-5bd1-9b4d-79fbaefef423', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'pos-comunhao', 14, '831fb9f0-8307-587f-b0c2-b6c54f487398', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'Em Tudo Dai Graças', 'Ministério Santo Sopro', 'G', 'Tom: G
[Intro] G  D9  Em  C

[Primeira Parte]
G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia
G              D
Em tudo daí graças
Em             C9
Daí graças!

G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Segunda Parte]
G              D
Vou esperar com paciência
Em
E humilhar meu coração
C9
Vou aprender a sofrer
Em             D9
As demoras do Senhor
G              D
Sustenta a minha decisão
Em
Pois é na minha fraqueza
C9
Que Tua força manifesta
G              D         Em        C9
Em minha vida

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Terceira Parte]
Em             D9        C9
Conheces as minhas vontades
Em             D9        C9
Sondas o meu interior
Em             D9        C9
Sei que sou quem mais preciso
Em             D9        C9
Permaneço em Teu amor

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9        E
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças, dai graças

[Final] A  E  F#m7  D9', '', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-santo-sopro/em-tudo-dai-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6b48b4f1-7064-53ff-bf26-322665e97d23', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'pos-comunhao', 15, 'a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('94060a0f-c82a-5864-8c17-08fb13476c31', 'Anunciaremos Teu Reino', 'Pe. José Weber / Cristóbal Halffter', 'G', 'Tom: G

[Refrão]
G      Em        Am       D
Anunciaremos teu reino Senhor!
    Bm       Em        Am  D   G
Teu Reino, Senhor! Teu reino!

[Estrofe 1]
G        Em          D       G        G7        C D
Reino de paz e de justiça! Reino de vida e verdade!
    Bm       Em          Am D G
Teu Reino, Senhor! Teu reino

[Estrofe 2]
G         Em       D        G           G7
Reino de amor e de graça! Reino que habita em nós
     C D         Bm       Em          Am D  G
Teus filhos! Teu reino, Senhor! Teu reino

[Estrofe 3]
G         Em       D         G         G7
Reino que sofre violência! Reino que não é deste
 C D         Bm       Em          Am D G
Mundo! Teu reino, Senhor! Teu reino

[Estrofe 4]
G         Em       D         G         G7
Reino que já começou! Reino que não terá fim!
     C D         Bm       Em          Am D  G
Teu Reino, Senhor! Teu reino', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/anunciaremos-teu-reino/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('78dc2a77-11e1-55bb-b5e6-9a5158e47e21', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'final', 16, '94060a0f-c82a-5864-8c17-08fb13476c31', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e8b8a540-5f3e-5c95-8de1-c68553261f51', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'final', 17, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b676cbfd-a5e5-56bf-b20a-1f8ad7c7379c', '52dbc0b0-da06-5b52-83ad-2f347002b779', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '52dbc0b0-da06-5b52-83ad-2f347002b779'; -- deve dar 19

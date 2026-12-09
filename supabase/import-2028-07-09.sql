-- Repertório 2028-07-09 — 14º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/julho/2028-07-09.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', '2028-07-09', '19:00', '14º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 66,10-14 · Salmo: Sl 65(66) — refrão: Aclamai o Senhor Deus, ó terra inteira. · 2ª Leitura: Gl 6,14-18 · Evangelho: Lc 10,1-12.17-20') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('55f9ae63-e934-5b56-b94b-b94ef666e08f', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'entrada', 0, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7749c68a-40d9-5d13-926f-ae3edd463fcd', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'entrada', 1, '1a6db1db-bdf7-508d-82b7-6a68f98fb9a4', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5314f69f-072e-5983-bd5b-964120e223b0', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'entrada', 2, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('57a4c1ed-8d90-5bd2-93f7-0bee88d680d0', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('944cd57b-01f6-51e2-a9ce-a1370940e5b3', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8ee44b4e-764e-59b6-a36e-c3636553ae05', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'oferendas', 5, '3047805f-afb7-544e-9b1d-caabc1a549db', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0f018313-442f-5d96-8a70-6e78a6e2945c', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'oferendas', 6, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('717abd36-60a7-5f7f-9ff9-476f9c6ad5b8', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'oferendas', 7, '00152014-fb58-5c06-aa26-718e57333542', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('18ac901b-6103-5190-820d-f668a8a09213', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c2463b87-404f-59ed-95ea-6b30c0b216bd', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8a66ece-c2bc-5e25-9a43-7a9fcb6119b8', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'comunhao', 10, '3c81baae-826b-5bd0-b625-d23e6b304df0', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2071b859-4fa3-5a39-9a9e-19232d6720d1', 'Eu Sou o Pão Vivo Descido do Céu', 'Carlos Silva', 'F', 'Tom: F

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 1]
F              C         Dm
O Pão de Deus é o que desceu do Céu,
Bb             Dm        F         C
Para dar a vida ao mundo.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 2]
F              C         Dm
Isto é o meu corpo entregue por vós.
Bb             Dm        F         C
Este é o cálice da Nova Aliança.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 3]
F              C         Dm
Se não comerdes a carne do Filho do Homem,
Bb             Dm        F         C
Não tereis a vida em vós.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 4]
F              C         Dm
A minha carne é verdadeira comida,
Bb             Dm        F         C
O meu sangue é verdadeira bebida.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 5]
F              C         Dm
Quem come a minha carne e bebe o meu sangue,
Bb             Dm        F         C
Permanece em Mim e Eu nele.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 6]
F              C         Dm
Meu Pai é quem vos dá o Pão do Céu.
Bb             Dm        F         C
Só eu posso dar a vida ao mundo.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.', 'https://www.youtube.com/watch?v=fT-qf_Z2h6c', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/06/38_16o_D.T.C._Ano_C_20-jul-2025.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('32951793-e67b-5377-a7e9-c0485ea8065f', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'comunhao', 11, '2071b859-4fa3-5a39-9a9e-19232d6720d1', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Eu Sou o Pão que Vem do Céu', 'Pe. José Cândido da Silva', 'Bm', 'Tom: Bm

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 1]
F#7            Bm        A         D
Nós reconhecemos o Senhor, partindo o pão
C#7            F#m       D         Bm        F#7
Mistério de amor a nossa refeição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 2]
F#7            Bm        A         D
O Senhor Jesus no sacramento nos deixou
C#7            F#m       D         Bm        F#7
Memorial da cruz morte e ressurreição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 3]
F#7            Bm        A         D
Tão grande mistério adoramos, neste altar
C#7            F#m       D         Bm        F#7
Que nossa fé sustente o nosso caminhar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 4]
F#7            Bm        A         D
Ao povo de Deus lá no deserto, sem pão, sem lar
C#7            F#m       D         Bm        F#7
Deus fez cair do céu comida salutar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 5]
F#7            Bm        A         D
Todos se assentaram todos comeram, até fartar
C#7            F#m       D         Bm        F#7
Glória e louvor a Deus que vem nos saciar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 6]
F#7            Bm        A         D
Corpo do Senhor é o pão que temos no altar
C#7            F#m       D         Bm        F#7
E o vinho consagrado é o Sangue Redentor

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver', 'https://www.youtube.com/watch?v=1DuIcBxTSY0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-sou-o-pao-que-vem-do-ceu/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('da23d92a-fb26-58fa-8034-055c3e827487', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'comunhao', 12, 'e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bf31e416-9952-569f-958d-a022a010269b', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'pos-comunhao', 13, 'a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0d105e7a-04b7-5ccb-a5e3-1a25937933f3', 'Louvarei a Deus', 'Taizé', 'Am', 'Tom: Am
Am      D      Am    F   G    C    E
Louvarei a Deus, seu nome bendizendo
Am      D      Am    F   G    Am   E7
Louvarei a Deus, à vida nos conduz

Louvarei a Deus, seu nome bendizendo
Louvarei a Deus, à vida nos conduz', 'https://www.youtube.com/watch?v=fKn9hNCTkx4', 'Cifra Club', 'https://www.cifraclub.com.br/taize/louvarei-a-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fc7f3917-2e03-5a32-9144-5676643b3d2e', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'pos-comunhao', 14, '0d105e7a-04b7-5ccb-a5e3-1a25937933f3', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6f677249-81d3-5d7f-855a-a984be212f4c', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'pos-comunhao', 15, 'e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8373481e-51e5-50a2-a9f1-a40a86827e8c', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'final', 16, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7f957ce0-70e7-5585-b245-35787ce673cc', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'final', 17, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15763042-2535-59cd-92c1-716e01f33a69', 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'fbfcb71b-91ba-5000-8d3d-c4516b4b34bf'; -- deve dar 19

-- Repertório 2028-01-30 — 4º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/janeiro/2028-01-30.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('079bae00-8c24-5b53-9f4a-928a4f9966b9', '2028-01-30', '19:00', '4º Domingo do Tempo Comum', 'verde', '1ª Leitura: Jr 1,4-5.17-19 · Salmo: Sl 70(71) — refrão: Minha boca anunciará todos os dias vossas graças incontáveis, ó Senhor. · 2ª Leitura: 1Cor 12,31-13,13 · Evangelho: Lc 4,21-30') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c198f8a8-44b1-5b85-8fb2-99c20f367204', 'Tua Palavra', 'Pe. Zezinho, SCJ', 'F', 'Tom: F

   Dm       A   Dm
Eu vim para escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm       A   Dm
Eu gosto de escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm         A      Dm
Eu quero entender melhor
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm          A     Dm
O mundo ainda vai viver
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.', 'https://www.youtube.com/watch?v=orXD8NT0SUE', 'Cifra Club', 'https://www.cifraclub.com.br/liturgia-em-cancao/tua-palavra-senhor-eu-vim-para-escutar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8740e69d-95d7-5198-b1ae-2e7572702f37', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'entrada', 0, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('32e5d722-3c92-567a-aca9-82cab6e0044f', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'entrada', 1, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9e85e8e3-3602-53c1-8be8-a51aff4a6cd1', 'Vinde, Adoremos a Deus', 'Gílson Celerino', 'Bb', 'Tom: Bb

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

              Bb               F    Bb
1. VINDE, EXULTEMOS DE ALEGRIA NO SENHOR,
  C                  C7      F
ACLAMEMOS O ROCHEDO QUE NOS SALVA!

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

         Bb                 F      Bb
2. AO SEU ENCONTRO CAMINHEMOS COM LOUVORES
      C                   C7   F
E COM CANTOS DE ALEGRIA O CELEBREMOS!

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

       Bb                  F    Bb
3. NA VERDADE, O SENHOR É O GRANDE DEUS,
         C                       C7     F
O GRANDE REI, MUITO MAIOR QUE OS DEUSES TODOS.

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

       Bb                    F      Bb
4. TEM NAS MÃOS AS PROFUNDEZAS DOS ABISMOS,
       C                   C7     F
E AS ALTURAS DAS MONTANHAS LHE PERTENCEM.

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.

         Bb                    F      Bb
5. GLÓRIA AO PAI E AO FILHO E AO ESPÍRITO SANTO.
C                              C7       F
COMO ERA NO PRINCÍPIO, AGORA E SEMPRE. AMÉM.

Bb          F7    Bb
VINDE, ADOREMOS A DEUS,
    F         C7       F
PROSTREMO-NOS ANTE O SENHOR:
   Cm         D         D7     Gm Bb
CHOREMOS ANTE ELE,  QUE NOS CRIOU,
         Eb    Cm7         Bb
POIS ELE É O SENHOR, NOSSO DEUS.', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/vinde-adoremos-a-deus-gilson-celerino/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d698c69f-a19e-54e6-93c9-37f7a0b29a9b', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'entrada', 2, '9e85e8e3-3602-53c1-8be8-a51aff4a6cd1', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('04bdc5f5-52aa-5e5d-87cb-c9c5b2e23aa7', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d99557bf-4166-506a-9425-7da623c46913', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e665c66f-c571-50a3-858b-f17cf1de534a', 'Minha Oferta', 'Voz de Deus', 'A', 'Tom: A

Intro: G5(9)   F#m7   E/G#   A9   A/B

    E
Estendo minhas mãos agora
    F#m/E        B/D#
Na tua direção Senhor
    F#m7          B/D#          E        D/E     E7
Em tuas mãos agora entrego a minha oferta
    A             B/A
E junto deste pão e vinho
 G#m7                 C#m7
Senhor está meu coração

 F#m7   E/G#   A9   A/B     E       A/B
Minha vida venho te entregar
    E                       C#m7
Aceita nossa humanidade
    F#m7                         B
Que sofre a dor da solidão
    F#m7                       B/D#           E     D/E    E7
E o grito deste nosso povo que clama justiça
    A             B/A
Transforma o meu egoísmo
   G#m7             C#m7
Em grandes gestos de amor
 F#m7    E/G#   A9   A/B      E          D/E
É o que peço agora meu Senhor
Eb/E       A7M                  E/G#    F#m7
Recebe Senhor tudo que há em meu coração
    B/A   G#m7      G#7(#5)       C#m7
A minha alegria, minha dor, minha canção
 C#7/9-   F#m4/7                      A/B
Recebe Senhor em teu santo altar
            B      E      Bm7
A oferta do meu coração
 A#4+/7    A7M                         F#m7
Recebe Senhor a humanidade em seu sofrer
    B/A              G#m7       G#5+/7      C#m7
A dor de quem sofre por não ter o que comer
 C#7/9-   F#m4/7   E/G#   A   F#/Bb   B4       B       E
Recebe Senhor em teu santo altar e dá-nos sempre a tua paz

Solo:
E   E7/9+   E7/9-   A7+/9   F#m4/7   C#m7   D7+
D#m5-/7   G#4+/7   G#7/9   C#7+   F#m7/9   A/B   E', 'https://www.youtube.com/watch?v=K4L8PdZaQiI', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/07/minha-oferta-voz-de-deus.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('19230ec8-5ab1-59f5-a84d-6be30fdb8313', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'oferendas', 5, 'e665c66f-c571-50a3-858b-f17cf1de534a', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a324aff9-702f-5085-94d3-009217b1f5a2', 'A Mesa Santa', 'Pe. Almir G. dos Reis (letra) / Fr. Valtair Francisco da Silva (música)', 'A', 'Tom: A
[Intro] D  E  F#m  C#m  D  E7  A

A              F#m       C#m       D         E         A
A mesa santa que preparamos, mãos que se elevam a ti, ó Senhor.
A              F#m       C#m       D         E         A
O pão e o vinho, frutos da terra, duro trabalho, carinho e amor:
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
Flores, espinhos, dor e alegria, pais, mães e filhos diante do altar.
A              F#m       C#m       D         E         A
A nossa oferta em nova festa, a nossa dor vem, Senhor, transformar!
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
A vida nova, nova família, que celebramos, aqui tem lugar.
A              F#m       C#m       D         E         A
Tua bondade vem com fartura; é só saber reunir, partilhar.
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
E nós, unidos, participamos da construção de um mundo melhor,
A              F#m       C#m       D         E         A
Com os dons colhidos que apresentamos bendito seja Deus Pai criador.
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!', 'https://www.youtube.com/watch?v=uHYB5oQTco8', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/06/38_16o_D.T.C._Ano_C_20-jul-2025.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3e9451b9-2966-5a6d-8594-65f4663ec779', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'oferendas', 6, 'a324aff9-702f-5085-94d3-009217b1f5a2', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7290787-ffac-52b5-a076-ce68d86c4e30', 'Minha Vida Tem Sentido', 'Pe. Zezinho, SCJ', 'D', 'Tom: D

[Intro] D  A  D  A

       D    A     D
Minha vida tem sentido
Bm      Em         A7      D  A7
  Cada vez que eu venho aqui
      D      A    D    Bm
E te faço o meu pedido
          Em    A7     D A7
De não me esquecer de ti

      D             A7
Meu amor é como este pão
          D   Bm               Em
Que era trigo    que alguém plantou
A7            D  A7
   Depois colheu
           D       A7
E depois tornou-se salvação
            D    Bm     Em      A
E deu mais vida     e alimentou
        D A7
O povo meu

        D           A7
Eu te ofereço este pão
       Em       A7   D
Eu te ofereço o meu amor
       D            A7
Eu te ofereço este pão
          Em   A7   D   A7
Eu te ofereço o meu amor

       D    A     D
Minha vida tem sentido
Bm      Em         A7      D  A
  Cada vez que eu venho aqui
      D      A  D    Bm
E te faço o meu pedido
          Em    A7     D A
De não me esquecer de ti

      D              A7
Meu amor é como este vinho
          D   Bm
Que era fruto    que alguém plantou
A7            D
   Depois colheu
   D                    A7
E depois encheu-se de carinho
            D    Bm       Em  A7         D A
E deu mais vida     e saciou     o povo meu

          D           A7
Eu te ofereço vinho e pão
         Em     A7    D  A
Eu te ofereço o meu amor
        D             A7
Eu te ofereço vinho e pão
         Em     A7    D
Eu te ofereço o meu amor', 'https://www.youtube.com/watch?v=IwLl4_Z6TTk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/minha-vida-tem-sentido/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1b5a9ac4-e0f8-569f-8944-4f5ae7cb61f7', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'oferendas', 7, 'f7290787-ffac-52b5-a076-ce68d86c4e30', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cd867ac1-7fb7-5306-8fae-cb5f1e187bfb', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1f0d4f27-a5da-5751-bdf3-72abcdecc204', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e2e39a9e-46f2-59e6-a5be-378d89026f20', 'Eu Vim Para Que Todos Tenham Vida', 'Reginaldo Veloso / José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9
        F#m7(5-)  B7  Em

[Tab - Intro]
     Em      E7       Am9          F#m7(5-) B7      Em
E|-------------7-12-7-10--8------7-8-7----------------|
B|---------7-9----------------10-------10-8-7---8-7---|
G|---9-8-9------------------------------------------9-|
D|-9------------------------------------------9-------|
A|----------------------------------------------------|
E|----------------------------------------------------|

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Primeira Parte]
        Em        C
Reconstrói a tua vida
         Am7            F#m7(5-)
Em comunhão com teu Senhor
        B7
Reconstrói a tua vida
         Em
Em comunhão com teu irmão
      E7         Am7
Onde está o teu irmão
      D7           G
Eu estou presente nele

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Segunda Parte]
       Em            C
Eu passei fazendo o bem
      Am7          F#m7(5-)
Eu curei todos os males
      B7
Hoje és minha presença
         Em
Junto a todo sofredor
      E7            Am7
Onde sofre o teu irmão
      D7           G
Eu estou sofrendo nele

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Terceira Parte]
       Em          C
Entreguei a minha vida
      Am7         F#m7(5-)
Pela salvação de todos
        B7
Reconstrói, protege a vida
        Em
De indefesos e inocentes
      E7            Am7
Onde morre o teu irmão
      D7           G
Eu estou morrendo nele

[Refrão Final]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em   B7  Em
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=giow4eYjHtg', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eu-vim-para-que-todos-tenham-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3025935b-2dd2-5f70-8815-68667d1b40d8', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'comunhao', 10, 'e2e39a9e-46f2-59e6-a5be-378d89026f20', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('59d08f61-8be3-50df-bf78-f39b0030c62a', 'Vinde a Mim', 'Lucinha Rodrigues', 'D', 'Tom: D

Intro: F#m  G7+  A  Bm  A/C#  D  G  F#m  G7+  A  Bm  A/C#  D  G

G/D      D    G/D        D
Vinde a mim todos os cansados
  G/D       D     G/D     D      Em7  A4
Sobrecarregados e eu vos aliviarei
G/D      D     G/D      D
Vinde a mim todos os sedentos
    G/D           D  G/D      D    Em7  A4
Sou água da vida sua sede eu saciarei

      G7+      Em7        Bm        A/C#   D
O meu fardo é leve meu julgo é  su----a---ve
    A                    C#m7/5-     F#
Eu sou o descanso da tua alma      ferida
   G/D      D         G/D       D
Eu sou o caminho a verdade e a vida
Em7               D/F#  G7+     G#   A
Ninguém vem ao pai a    não ser por mim

        G/D  D            G/D  D
Vinde a mim       vinde a mim
     G/D           D          A4      (2x)
Sou Jesus te escolhi vinde a mim

(Intro)
D                F#m
Não foi vos quem lhe escolheu
Bm                    A      D
Mais foi eu quem chamei a ti
D           F#m          Bm              A      D
Meu amor te envolveu com meu olhar eu te atraí
        A    D        A
Filho meu, filho meu

        G/D  D           G/D  D
Vinde a mim      vinde a mim
       G/D        D           A4      (2x)
Sou Jesus te escolhi vinde a mim

Introdução final', '', 'Cifra Club', 'https://www.cifraclub.com.br/lucinha-rodrigues/vinde-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('005f4db4-b4d4-529d-b343-f3f093493c79', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'comunhao', 11, '59d08f61-8be3-50df-bf78-f39b0030c62a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('99cfbe05-31a1-5c1c-ba04-079a6acd8148', 'É Bom Estarmos Juntos', 'Ir. Míria T. Kolling', 'Bb', 'Tom: Bb

Bb        A7    Dm      Eb   F        Bb
1. É bom estarmos juntos à mesa do Senhor
    C7          F      C7    C7/G    F
E unidos na alegria, partir o Pão do Amor
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

   Bb      A7     Dm        Eb    F     Bb
2. Embora sendo muitos, é um o nosso Deus
    C7           F         C7              F
Com Ele, vamos juntos, seguindo os passos seus
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

    Bb       A7 Dm       Eb    F      Bb
3. Formamos a Igreja, o Corpo do Senhor
       C7          F      C7          F
Que em nós o mundo veja a luz do seu amor
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

       Bb          A7  Dm       Eb      F       Bb
4. Foi Deus quem deu outrora ao povo o pão do céu
  C7          F    C7            F
Porém, nos dá agora o próprio Filho seu
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

    Bb       A7      Dm        Eb        F    Bb
5. Será bem mais profundo o encontro: a comunhão
    C7          F     C7            F
Se formos para o mundo sinal de salvação
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão

     Bb       Am  Dm   Eb     F      Bb
6. Nossa Eucaristia ajude a sustentar
     C7           F     C7            F
Quem quer no dia-a-dia o amor testemunhar
   F7    Bb           F         Bb  Gm
Na vida caminha quem come deste pão
   Cm F7   Bb Gm   Cm       F7    Bb
Não anda sozinho quem vive em comunhão', 'https://www.youtube.com/watch?v=aM1wWNKjt3Q', 'Cifras.com.br', 'https://www.cifras.com.br/cifra/irma-miria-t-kolling/e-bom-estarmos-juntos', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9ff2f34a-577e-544e-a54c-3090571b302b', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'comunhao', 12, '99cfbe05-31a1-5c1c-ba04-079a6acd8148', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'Em Teu Altar', 'Walmir Alencar / Rodrigo Pires', 'E', 'Tom: E

 E9               G#m       E/G#        A             C#m B
Diante de Tua presença me encontro, Senhor, Deus infinito
E                   G#m    E/G#        A
O Teu olhar me acompanha e sabes quem sou
E                   G#m       E/G#     A            C#m B
Ao enxergar Tua grandeza e minha pequenez, eu reconheço
E                     G#m             A9
Que minha história é nada sem o Teu amor

          G#m        C#m
Por isso venho Te buscar
             F#m                       B4      B
Porque eu preciso, meu Deus, em Teus braços estar
G#m             C#m        F#m7                 C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m      A    B/D#    E
Me abandonarei em Ti, Senhor
G#m            A
Em Ti repousarei
   B/D#  A/C#      E
A Tua ternura me acolhe
     G#m               A
Um refúgio seguro encontrei
  G#m      A          B/D#   E
O meu coração venho a Ti render
 G#m                  A
Toma meu ser, meu querer
   B/D#     A/C#       E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  E/G#
Em Teu altar, Senhor

[Solo]
A B/D# E B C#m A D A/C# A9

          G#m         C#m
Por isso venho Te buscar
              F#m                      B4      B
Porque eu preciso, meu Deus, em Teus braços estar
   G#m           C#m         F#m7                C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m     A     B/D#    E
Me abandonarei em Ti, Senhor
G#m           A
Em Ti repousarei
   B/D#   A/C#     E
A Tua ternura me acolhe
     G#m                A
Um refúgio seguro encontrei
G#m        A          B/D#   E
O meu coração venho a Ti render
G#m                   A
Toma meu ser, meu querer
   B/D#    A/C#        E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m B  E
Em Teu altar Senhor

[Solo]
A B/D# E B C#m A9', 'https://www.youtube.com/watch?v=5YH0VlUB_c8', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1083-em-teu-altar-walmir-alencar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('645aad7b-efb9-5200-a625-45439c9da951', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'pos-comunhao', 13, '6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d69bc9cf-9a2b-5ffd-b113-d9992200e85f', 'Bendize, Ó Minha Alma, ao Senhor', 'Cantando a Santa Missa', 'C', 'Tom: C

C      F      G      C
Bendize, ó minha alma ao Senhor; bendirei ao Senhor toda a vida
C      F
O Senhor é fiel para sempre
C      G
Faz justiça aos que são oprimidos
C      C7     F
Ele dá alimento aos famintos
G      C
É o Senhor quem liberta os cativos
C      F
O Senhor abre os olhos dos cegos
C      G
O Senhor faz erguer-se o caído
C      C7     F
O Senhor ama aquele que é justo
G      C
É o Senhor quem protege os estrangeiros
C      F
Ele ampara a viúva e o órfão
C      G
Mas confunde os caminhos dos maus
C      C7     F
O Senhor reinará para sempre!
C      C7     F
Ó Sião, o teu Deus reinará
G      C
Para sempre e por todos os séculos!', '', 'Uke Cifras', 'https://ukecifras.com.br/cantando-a-santa-missa/bendize-o-minha-alma-ao-senhor-bendirei-ao-senhor-toda-a-vida', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('48131ba7-2797-5e6b-b238-6ec47bd26da1', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'pos-comunhao', 14, 'd69bc9cf-9a2b-5ffd-b113-d9992200e85f', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('248dd978-4bec-5bab-8c34-6927ceef3780', 'Deus é Amor', 'Pe. Ezequiel Dal Pozzo', 'E', 'Tom: E

[Intro] E  A  B7  E  C#m  F#m  B7  E  B7  E  B7

         E    B7        E
Em cada passo, no meu caminhar
         A           C#m                B7
Sei que Deus em seu amor irá me acompanhar
       B7          E   B/D# C#m
Nele espero, nele quero ficar.
    F#m                    A          B7
Sua luz é como o sol, que não se apagará.
E quem ama essa luz refletirá.

  E                A        C#m          B7
Deus é amor e quem ama permanece em seu amor.
 B7              E    B/D# C#m
Mesmo o mais distante coração,
    F#m             B7         E   B7
Se abrindo a esse amor renascerá.

 E            B7
Como a chuva cai
       A             E
E não passa sem dar vida ao chão.
             A             B7                     E
Quero ser sinal daquele grande coração que me criou.

 E             A             E
Quero compreender cada vez mais,
      A           E           B7
O mistério que envolve cada coisa.
        A              B7            E   B/D#  C#m
Para em tudo ver a presença e a grandeza do amor,
          F#m  B7               E  B7
Que me formou, que me projetou

 E            B7
Repartir os dons
            A             E           B7
Com as pessoas, as quais Deus me confiar.
       E             A               B7
Gritar alto: Deus é amor, sem me cansar de anunciar
               E
A Ele testemunhar.
              A            E
Ajudar as pessoas a descobrir,
     A               E                  B7
O sentido que está além e por trás das coisas.
       A           B7           E   B/D#  C#m
Somos feitos para juntos construirmos a união.
           F#m  B7
Somos comunhão.
               E  B7
Somos todos irmãos.', '', 'Música Católica', 'https://www.musicacatolica.com.br/padreezequieldalpozzo/cifra/padre-ezequiel-dal-pozzo-deus-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('539df902-f0e4-54ff-960c-ebb7ebcc5663', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'pos-comunhao', 15, '248dd978-4bec-5bab-8c34-6927ceef3780', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Oração de São Francisco', 'Pe. Casimiro Irala, sj', 'Am', 'Tom: Am

Am
Senhor
C              Dm              Am
Fazei-me um instrumento de vossa paz!
Dm             F         Am
Onde houver ódio, que eu leve o Amor
Dm             F         Am
Onde houver ofensas, que eu leve o perdão
C              G         Am
Onde houver discórdia, que eu leve a união
C              Dm        Am
Onde houver dúvidas, que eu leve a fé
Dm             F         Am
Onde houver erros, que eu leve a verdade
Dm             F         Am
Onde houver desespero, que eu leve esperança
C              G         Am
Onde houver tristeza, que eu leve alegria
C              Dm        E
Onde houver trevas, que eu leve a luz

Am
Ó Mestre
C              Am        Dm
Fazei que eu procure mais
Am             E         Am        A7
Consolar, que ser consolado
Dm             C         G
Compreender, que ser compreendido
C              Am
Amar, que ser Amado
E              Am        A7
Pois é dando, que se recebe
Dm             C         G
É perdoando, que se é perdoado
C              E         Am
E é morrendo que se vive
F              E7        Am
Para a vida eterna', 'https://www.youtube.com/watch?v=7QVlNsODVkY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8acdbcc1-4037-5225-9a4d-20eae1150536', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'final', 16, '02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
  (Ide  Anunciai)     Ide  Anunciai   OOOOOooooo   Ide  Anunciai', 'https://www.youtube.com/watch?v=QB5RcU9d1Dw', 'Música Católica', 'https://musicacatolica.com.br/elianaribeiro/cifra/eliana-ribeiro-ide-anunciai/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('10f5dfea-db2b-5cf1-a1cc-2c8cb8e7bb71', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'final', 17, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a8782cf0-89ab-55bc-ae64-df7878ebc5c3', '079bae00-8c24-5b53-9f4a-928a4f9966b9', 'final', 18, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '079bae00-8c24-5b53-9f4a-928a4f9966b9'; -- deve dar 19

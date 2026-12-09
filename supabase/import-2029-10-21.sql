-- Repertório 2029-10-21 — 29º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/outubro/2029-10-21.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('3534f789-b6a6-5aa5-83b3-166eec272b1f', '2029-10-21', '19:00', '29º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 45,1.4-6 · Salmo: Sl 95(96) — refrão: Ó família das nações, dai ao Senhor poder e glória! · 2ª Leitura: 1Ts 1,1-5 · Evangelho: Mt 22,15-21') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0a504e49-17a4-56bd-b7ad-ff8c0ea163b9', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'entrada', 0, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4e3c8970-e6ba-5334-85f3-6b7ee6f636ec', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'entrada', 1, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c033e8a9-501c-5b23-b3f4-b406f55d2d8a', 'Aclamai a Deus', 'Marcelo Oliveira', 'G', 'Tom: G

[Refrão]
G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

[Estrofe 1]
 F                  C           G
1. TODA A TERRA VOS ADORE COM RESPEITO
 F                   C           D
   E PROCLAME O LOUVOR DE VOSSO NOME!
 F                    C          G
   VINDE VER TODAS AS OBRAS DO SENHOR:
 F                    C               D
   SEUS PRODÍGIOS ESTUPENDOS ENTRE OS HOMENS!

[Refrão]
G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

[Estrofe 2]
 F                C            G
2. NAÇÕES, GLORIFICAI AO NOSSO DEUS,
 F                  C            D
   ANUNCIAI EM ALTA VOZ O SEU LOUVOR!
 F               C            G
   É ELE QUEM DÁ VIDA À NOSSA VIDA,
 F                     C            D
   E NÃO PERMITE QUE VACILEM NOSSOS PÉS.

[Refrão]
G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!

G         F
ACLAMAI A DEUS, TODA A TERRA,
C               D
CANTAI A GLÓRIA DE SEU NOME,
G                  F
RENDEI-LHE GLÓRIA, GLÓRIA E LOUVOR,
C        D    G
ALELUIA, ALELUIA!', 'https://www.youtube.com/watch?v=iVY-52HPHjo', 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/aclamai-a-deus-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('23553466-b92e-503c-8a55-9c69484aabd3', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'entrada', 2, 'c033e8a9-501c-5b23-b3f4-b406f55d2d8a', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ee7d4437-6f99-505d-b622-d5961983f202', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('62b2487d-3e8b-5af3-8332-689ecb2a40f3', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('06fff7b2-01df-5389-9922-55de160fe620', 'Este Sacrifício de Louvor', 'Pe. Ney Brasil', 'F', 'Tom: F

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Primeira Parte]
 Dm      G          Em           Am
Que PODEREI RETRIBUIR AO SENHOR DEUS
          Dm7           Bb     C7     F
Por TUDO AQUILO QUE ELE FEZ EM MEU FAVOR?

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Segunda Parte]
 Dm       G         Em         Am
Elevo O CÁLICE DA MINHA SALVAÇÃO
    Dm7          Bb    C7   F
Invocando O NOME SANTO DO SENHOR

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Terceira Parte]
 Dm       G              Em          Am
Vou CUMPRIR MINHAS PROMESSAS AO SENHOR
      Dm7          Bb   C7  F
Na PRESENÇA DE SEU POVO REU-NIDO

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Quarta Parte]
 Dm          G            Em           Am
Por ISSO OFERTO UM SACRIFÍCIO DE LOUVOR
    Dm7          Bb    C7   F
Invocando O NOME SANTO DO SENHOR', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/este-sacrificio-de-louvor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7ca63b6f-311b-5f69-ab93-64bef7c8fffa', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'oferendas', 5, '06fff7b2-01df-5389-9922-55de160fe620', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('626a2dee-31ff-528a-881d-d098c327ab0f', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'oferendas', 6, 'f7290787-ffac-52b5-a076-ce68d86c4e30', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('94b44318-4e18-5991-ab22-8f75bff71a69', 'Toma, Senhor, Minha Vida', 'Glaucio Luiz e Marcia Valéria', 'E', 'Tom: E

E       F#m7          G#m7  C#m7
Toma, Senhor, minha vida
A            A#°      B7
Tudo  o que tenho e sou
       A       Am6           G#m7  C#m7
Te entrego os meus sonhos e planos
         F#m7         B7(4)    E
Meus projetos são teus, Senhor

A                   E/G#
Te entrego a minha família
A                  B7
Consagro a Ti o meu lar
A        Am6     G#m7     C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)    Bm6    C#7(9-)
Pra que eu possa servir e amar... amar
A       Am6     G#m7       C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)    E
Pra que eu possa servir e amar

A                      E/G#
É Teu o fruto do meu trabalho
    A                     B7
Te honro com os dons que me deste
A       Am6     G#m7      C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)   Bm6     C#7(9-)
Pra que eu possa servir e amar... amar
A       Am6     G#m7      C#m7
Dá-me o Teu coração, Senhor
            F#m7    B7(4)    E
Pra que eu possa servir e amar

  C                   G
O pão e o vinho serão transformados
 D              C
No Teu corpo e no Teu sangue
    D
Da mesma forma Te peço
       C               G     D
Transforma-me, transforma-me
C         D           E
Toma, Senhor, minha vida', '', 'Cifra Club', 'https://www.cifraclub.com.br/glaucio-luiz/toma-senhor-minha-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f07f5dce-5526-59f9-b37e-edd833d2809e', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'oferendas', 7, '94b44318-4e18-5991-ab22-8f75bff71a69', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e78b7eb1-1cf3-5cdf-a8b0-b027acaf6efc', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('70951871-143f-57a1-a26f-ee2cbf8af437', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('be555271-7c0b-5e32-a1cf-4f51b46088ca', 'Se o Grão de Trigo Não Morrer', 'Pe. José Weber', 'Em', 'Tom: Em

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 1]
Em             D              Em
Eu vou exalto, ó Senhor, pois me livrastes
C            Am6         Am
E não deixastes rir de mim meus inimigos!
Am6           C               D
Senhor, clamei por vós pedindo ajuda
B            B7          Em
E vós meu Deus, me devolvestes a saúde

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 2]
Em             D           Em
Vós tirastes minha alma dos abismos
C            Am6         Am
E me salvastes, quando estava já morrendo!
Am6           C               D
Por vós, ó meu Senhor, agora eu clamo
B            B7          Em
E imploro a piedade do meu Deus

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 3]
Em             D           Em
Escutai-me, Senhor Deus, tende piedade!
C            Am6         Am
Sede, Senhor, o meu abrigo protetor!
Am6           C               D
Transformastes o meu pranto em uma festa,
B            B7          Em
Meus farrapos em adornos de alegria.

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!

[Estrofe 4]
Em             D           Em
Cantai salmos ao Senhor, povo fiel,
C            Am6         Am
Dai-lhe graças e invocai seu santo nome.
Am6           C               D
Se a tarde vem o pranto visitar-nos,
B            B7          Em
De manhã nos vem saudar a alegria.

[Refrão]
Em            C
Se o grão de trigo não morrer
D          Em
Caindo em terra fica só
C
Mas se morrer dentro da terra
D          Em
Dará frutos abundantes!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cantos-quaresmais-ano-b/se-grao-de-trigo-nao-morrer/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('84bbe641-acff-587f-89cf-dbf15bab3493', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'comunhao', 10, 'be555271-7c0b-5e32-a1cf-4f51b46088ca', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8faa7e18-3b27-57b3-905a-85cda31831c1', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'comunhao', 11, 'd1d31303-3c83-5894-b5d0-643884f79f20', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'Eu Não Sou Digno', 'Pe. Zezinho, SCJ', 'G', 'Tom: G
Intro: Am7 D7 C#º G
       E7 Am7 C G D7 G

G Am7 D7
EU NÃO SOU DIGNO, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNO
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA,
Dm7 G7 C C#º
PORQUE ÉS TÃO SANTO E EU PECADOR.
G Am D7 G
EU NEM ME ATREVO A TE PEDIR ESTE FAVOR

G Am7 D7
EU NÃO SOU DIGNA, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNA
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA.
Dm7 G7 C C#º
MEU CORAÇÃO É TÃO PECADOR
G Am D7 G
QUE NEM ME ATREVO A TE PEDIR ESTE FAVOR

D7 G
MAS SE DISSERES UMA PALAVRA,
D Am7 D7 G
A MINHA CASA SE TRANSFOR..MA....RÁ
D7 G
UMA PALAVRA É SUFICIENTE,
Am D7 G
SUAVEMENTE ELA NOS SALVARÁ.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Conexão+', 'https://conexao-catolica.vercel.app/musicas/eu-nao-sou-digno', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('980a900e-bc91-5900-8abe-faf04620caaa', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'comunhao', 12, '6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('87146657-6ae1-5890-a34a-7af5dad06944', 'Santa Cruz', 'Irmã Kelly Patrícia', 'Em', 'Tom: Em
Intro. ( Em D/E )

Em                                              D/E
Clarão que resplandece a eterna Luz
Em                              D/E
Arma da alma amante guerreira (2x)

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

Em                              D/E
Este sinal santo estará
Em                                  D/E
No céu quando o glorioso
Em
Rei vier julgar.  (2x)

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

[Refrão]
Em              C       D       Em
Ó Santa Cruz adorável
Am         Bm   Em
De onde a vida brotou
C D             Em
Nós, por ti redimidos
Am Bm      Em
A ti cantamos louvor (2x)

[Solo]
Em, C, D, Em, Am, Bm, Em

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

[Refrão]
Em              C       D       Em
Ó Santa Cruz adorável
Am         Bm   Em
De onde a vida brotou
C D             Em
Nós, por ti redimidos
Am Bm      Em
A ti cantamos louvor', '', 'Música Católica', 'https://www.musicacatolica.com.br/kellypatricia/cifra/kelly-patricia-santa-cruz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('04d490ca-c649-5d4c-a419-36305fe70796', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'pos-comunhao', 13, '87146657-6ae1-5890-a34a-7af5dad06944', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'Perdão, Senhor', 'Pe. Zezinho', 'C', 'Tom: C
[Intro] F  G  C  Am
         F  G  C

[Primeira Parte]
C           F      G   C
Perdão, Senhor, tantos erros cometi
C           Dm       G   C C7
Perdão, Senhor, tantas vezes me omiti
F          G           Em
Perdão, Senhor, pelos males que causei
Am           F           G             C    C7
Pelas coisas que falei, pelo irmão que eu julguei
F          G           Em
Perdão, Senhor, pelos males que causei
Am           F           G             C    C7
Pelas coisas que falei, pelo irmão que eu julguei

[Refrão]
F        G          Em       Am
Piedade, Senhor, tem piedade, Senhor,
F          G            C   C7
Meu pecado vem lavar com teu amor
F        G           Em        Am
Piedade, Senhor, tem piedade, Senhor,
F           G            C
E liberta minha alma para o amor

[Segunda Parte]
C           F       G      C
Perdão, Senhor, por que sou tão pecador
Em         F       G      C  C7
Perdão, Senhor, sou pequeno e sem valor
F         G
Mas mesmo assim tu me amas
C           Am          F
Quero então te entregar meu coração
G            C   C7
Suplicar o teu perdão
F         G
Mas mesmo assim tu me amas
( C  Am  F )
Quero então te entregar meu coração
G            C   C7
Suplicar o teu perdão

[Refrão]
F        G           C        Am
Piedade, Senhor, tem piedade, Senhor,
F          G            C   C7
Meu pecado vem lavar com teu amor
F        G           C        Am
Piedade, Senhor, tem piedade, Senhor,
F           G            C
E liberta minha alma para o amor

[Final] C  F', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/perdao-senhor/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0911c65-e563-50b0-847d-128839df72f7', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'pos-comunhao', 14, 'f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1f059bd0-d3dd-5d46-9c18-646e0e28ccdf', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'pos-comunhao', 15, '0a80b37b-d5fc-57d2-9a43-e9dea5ae24b7', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('02a9b91d-f600-50cb-bfe1-ea19953d5ce1', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'final', 16, '194be78d-62b7-5e94-bf97-73dd269e81a8', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f9b50427-b27c-5258-bee0-c3698dcbd0b0', 'Ave Maria, Cheia de Graça', 'CNBB (Hinário Litúrgico)', 'Cm', 'Tom: Cm

[Intro]
Cm  F  Bb  Cm
Cm  F  Ab  Bb  Cm

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 1]
Cm        Gm     Cm
LOUVAI, É BOM CANTAR
         Gm    Cm
MERECE O NOSSO DEUS
      Gm    Cm
JERUSALÉM RENOVA
Eb         F      Gm
E JUNTA OS FILHOS SEUS
Cm       F     Cm
DOS CORAÇÕES FERIDOS
Fm           Gm       Cm
QUEM CUIDA É DEUS DOS CÉUS!

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 2]
Cm        Gm     Cm
SÃO QUANTAS AS ESTRELAS
         Gm    Cm
QUEM É QUE VAI SABER
      Gm    Cm
QUEM SABE O NOME DELAS
Eb         F      Gm
SÓ ELE TEM PODER
Cm       F     Cm
LEVANTA OS HUMILHADOS
Fm           Gm       Cm
OS MAUS VAI ABATER.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 3]
Cm        Gm     Cm
CANTAI A NOSSO DEUS
         Gm    Cm
AO SOM DE VIOLÕES
      Gm    Cm
COM NUVENS COBRE O CÉUS
Eb         F      Gm
E DESFAZ OS TORRÕES
Cm       F     Cm
E FAZ BROTAR NOS CAMPOS
Fm           Gm       Cm
AS ERVAS E OS FEIJÕES.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 4]
Cm        Gm     Cm
FORNECE O ALIMENTO
         Gm    Cm
ÀS AVES E ANIMAIS
      Gm    Cm
NA FORÇA DOS GUERREIROS
Eb         F      Gm
MEU DEUS NÃO SE COMPRAZ
Cm       F     Cm
QUEM TEME E NELE ESPERA
Fm           Gm       Cm
LHE AGRADA MUITO MAIS.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 5]
Cm        Gm     Cm
AO DEUS DO CÉU LOUVEMOS
         Gm    Cm
E AO QUE VEM CANTEMOS
      Gm    Cm
E AO DIVINO, ENTÃO
Eb         F      Gm
A NOSSA LOUVAÇÃO
Cm       F     Cm
OS TRÊS QUE SÃO UM DEUS
Fm           Gm       Cm
EXALTE O POVO SEU.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.', '', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1690-ave-maria-cheia-de-graca', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fbfba8a7-80f9-56f9-aef8-70001969e2b4', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'final', 17, 'f9b50427-b27c-5258-bee0-c3698dcbd0b0', 'Cm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'Maria, Mãe dos Caminhantes', 'Pe. Geraldo Pennock', 'F', 'Tom: F

[Refrão]
C7  F  C7            F     F7   Bb    D7         Gm   C7
Maria, mãe dos caminhantes, ensina-nos a caminhar
     F     C7         F                  Gm   C7       F
Nós somos todos viandantes, mas é difícil sempre andar

1.
                      C7                       F
Fizeste longa caminhada, para seguir a Isabel
                     C7                         F
Sabendo-te de Deus morada, após teu sim a Gabriel

2.
                      C7                          F
Depois de dura caminhada, para a cidade de Belém
                      C7                       F
Não encontraste lá pousada, mandaram-te passar além

3.
                        C7                              F
Com fé fizeste a caminhada, levando ao templo teu Jesus
                      C7                          F
Mas lá ouviste da espada, da longa estrada para a cruz

4.
                     C7                           F
De medo foi a caminhada, que para longe te levou
                      C7                         F
Para escapar à vil cilada, que um rei atroz preparou

5.
                         C7                       F
Quão triste foi a caminhada, de volta a Jerusalém
                      C7                       F
Sentindo-te angustiada, na longa busca do teu bem

6.
                     C7                        F
Humilde foi a caminhada, em companhia de Jesus
                      C7                            F
Quando pregava, sem parada, levando aos homens sua luz!

7.
                     C7                          F
De dores foi a caminhada, no fim da vida de Jesus!
                      C7                        F
Mas o seguiste conformada, com ele foste até a cruz!

8.
                 C7                           F
Vitoriosa caminhada, fez finalmente te chegar
                      C7                       F
Ao céu, a meta da jornada, dos que caminham sem parar!

(Repete-se o refrão entre as estrofes)', 'https://www.youtube.com/watch?v=FZFmN5SfR2w', 'Cifra Club (Cantando Louvor a Maria)', 'https://www.cifraclub.com.br/cantando-louvor-a-maria/maria-mae-dos-caminhantes/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('419f9dbd-e6a7-5c54-b9bd-0fa299341883', '3534f789-b6a6-5aa5-83b3-166eec272b1f', 'final', 18, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '3534f789-b6a6-5aa5-83b3-166eec272b1f'; -- deve dar 19

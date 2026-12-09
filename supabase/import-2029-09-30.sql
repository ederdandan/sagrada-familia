-- Repertório 2029-09-30 — 26º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/setembro/2029-09-30.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('80bbbbb0-2d40-57f6-bedc-225da052024a', '2029-09-30', '19:00', '26º Domingo do Tempo Comum', 'verde', '1ª Leitura: Ez 18,25-28 · Salmo: Sl 24(25) — refrão: Recordai, Senhor meu Deus, vossa ternura e compaixão! · 2ª Leitura: Fl 2,1-11 ou 1-5 · Evangelho: Mt 21,28-32') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eaeea81a-1b93-5d58-917f-0c554d5d6968', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'entrada', 0, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9837fad4-2a37-5fa3-bfe4-bf4a8c950f86', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'entrada', 1, 'e00da649-5c14-57b3-bfc0-e8be15aedac8', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5dfc0f01-b7e7-52b9-84b7-03fc01c980c2', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'entrada', 2, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3e273e46-47ef-5904-8b55-6bede7264750', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f887f592-b7b9-50b5-af51-6f19d409510d', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f30854cb-4c4d-5726-9db7-b6d890dc0944', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'oferendas', 5, 'f7290787-ffac-52b5-a076-ce68d86c4e30', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a61ceda0-45fa-530d-8e35-efcb63885a05', 'Sabes, Senhor', 'Caminho de Fé', 'D', 'Tom: D

D              Em
Sabes, senhor
A7             D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Queremos nesta hora, diante dos irmãos
B7             Em        A7        D         A7
Comprometer a vida, buscando a união

D              Em
Sabes, senhor
A              D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Sabemos que é difícil, os bens compartilhar
Bm             Em        A7        D         A7
Mas com a tua graça, senhor, queremos dar

D              Em
Sabes, senhor
A7             D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Olhando o teu exemplo, senhor, vamos seguir
Bm             Em        A7        D         A7
Fazendo o bem a todos, sem nada exigir

D              Em
Sabes, senhor
A7             D
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar', 'https://www.youtube.com/watch?v=E2LspKoSLhU', 'Cifra Club', 'https://www.cifraclub.com.br/caminho-de-fe/ofertorio-sabes-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e452bb15-bde5-519c-ab12-a3ab3f1f66a8', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'oferendas', 6, 'a61ceda0-45fa-530d-8e35-efcb63885a05', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'Recebe, Senhor, Nossa Vida', 'Eliana Ribeiro (Ofertório JMJ Rio 2013)', 'C', 'Tom: C
Intro: C  Am7  Dm7  G7

[Estrofe 1]
  C
É teu o que somos
                  Am7
E tudo que temos, ó Senhor
    Dm7
Pra reconhecer
               G7
Que só tu és o Salvador
C                   Am7
Pra retribuir e ofertar
Dm7
Com o pão e o vinho
      G                F
Nossa vida em teu altar

[Refrão]
C
Recebe Senhor nossa vida,
Am7         F
Palavras e ações
C
Seguimos fazendo discípulos
   Am7        F
Em todas as nações
  Dm7
Recebe Senhor nossa oferta
F
É de coração
Dm7
E com todo amor,
      Fm        C   Am7 C Am7
Somos teus, ó Senhor

[Estrofe 2]
C
Nós somos teus,
                 Am7
Somos milhões de mil lugares
Dm7
Jovens na igreja
              G7
Uma só fé nos corações
C
Recebe nosso sim
        Am7
E compromisso
Dm7
De fazer discípulos
      G              F
Entre todas as nações
[Refrão]

[Estrofe 3]
C
A alegria
                    Am7
Nos nossos sonhos e atitudes
Dm7
Toda energia
               G7
Do nosso ser e nosso amor
C
Recebe nossa fé
       Am7
E juventude
Dm7
Oferendas vivas
         G         F
Do teu altar Senhor
[Refrão]

[Estrofe 4]
C
Nessa jornada
           Am7
Buscando a tua vontade
Dm7
No santuário
              G7
Do nosso Cristo Redentor
C
Recebe a tua igreja
      Am7
Em unidade
Dm7
Culturas tão diversas,
    G            F
Uma só identidade
[Refrão]

[Estrofe 5]
C
Todos os frutos
                 Am7
De nosso esforço e trabalho
Dm7
Oferecemos com o vinho
  G7
E com o pão
C
Juntos de mãos dadas
       Am7
Com a igreja
Dm7
Plantamos semente
     G7          F
Pra evangelização
[Refrão]', 'https://www.youtube.com/watch?v=aTItDWL3xBU', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/191-recebe-senhor-nossa-vida-eliana-ribeiro', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('54b68117-edab-5240-948d-9ef969adb7ba', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'oferendas', 7, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('38ec2534-69be-5b3c-a724-61441628b7a5', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('db968ea6-a0e9-54df-b2ce-8183ed177d17', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6da5158b-38d6-5df6-96e3-da92cb698b88', 'Quem Faz a Vontade de Deus', 'Pe. Jocy Rodrigues', 'Dm', 'Tom: Dm

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 1]
Dm  Am  Dm
1. Vamos juntos dar glória ao Senhor
F  C  F
e a seu nome fazer louvação.
Dm  Am  Dm
Procurei o Senhor, me atendeu,
Gm  Am  Dm
me livrou de uma grande aflição.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 2]
Dm  Am  Dm
2. Olhem todos pra ele e se alegrem,
F  C  F
todo tempo sua boca sorria!
Dm  Am  Dm
Este pobre gritou e ele ouviu,
Gm  Am  Dm
fiquei livre de minha agonia.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 3]
Dm  Am  Dm
3. Acampou na batalha seu anjo,
F  C  F
defendendo seu povo e o livrando.
Dm  Am  Dm
Provem todos, pra ver como é bom
Gm  Am  Dm
o Senhor que nos vai abrigando.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 4]
Dm  Am  Dm
4. Santos todos, adorem o Senhor,
F  C  F
aos que o amam, nenhum mal assalta.
Dm  Am  Dm
Quem é rico, empobrece e tem fome,
Gm  Am  Dm
mas, a quem busca a Deus, nada falta.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 5]
Dm  Am  Dm
5. Ó meus filhos, escutem o que eu digo,
F  C  F
pra aprender o temor do Senhor.
Dm  Am  Dm
Qual o homem que ama sua vida,
Gm  Am  Dm
e a seus dias quer dar mais valor?

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 6]
Dm  Am  Dm
6. Tua língua preserva do mal
F  C  F
e não deixes tua boca mentir.
Dm  Am  Dm
Ama o bem e detesta a maldade,
Gm  Am  Dm
vem a paz procurar e seguir!

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 7]
Dm  Am  Dm
7. Sobre o justo o Senhor olha sempre,
F  C  F
seu ouvido se põe a escutar.
Dm  Gm  Dm
Que teus olhos se afastem dos maus,
Gm  Am  Dm
pois, ninguém deles vai se lembrar.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 8]
Dm  Am  Dm
8. Deus ouviu, quando os justos chamaram
F  C  F
e livrou-os de sua aflição.
Dm  Am  Dm
Está perto de quem se arrepende,
Gm  Am  Dm
ao pequeno ele dá salvação.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 9]
Dm  Am  Dm
9. Para o justo há momentos amargos,
F  C  F
mas vem Deus pra lhe dar proteção.
Dm  Am  Dm
Ele guarda com amor os seus ossos,
Gm  Am  Dm
nenhum deles terá perdição.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 10]
Dm  Am  Dm
10. A malícia do ímpio o liquida,
F  C  F
quem persegue o inocente é arrasado.
Dm  Am  Dm
O Senhor a seus servos liberta,
Gm  Am  Dm
quem o abraça, não é castigado.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!', '', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/quem-faz-a-vontade-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('40c6ecdc-0b1e-547d-af47-bfe13bc9e6ac', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'comunhao', 10, '6da5158b-38d6-5df6-96e3-da92cb698b88', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f09fc2e0-8da9-516f-b47a-301a7ddc08bb', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'comunhao', 11, '2071b859-4fa3-5a39-9a9e-19232d6720d1', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('983dc960-0aa2-5712-b392-660540d3ba90', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'comunhao', 12, 'e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2ab83ec7-fd02-5403-a73c-5934a64ee00a', 'Te louvo, Senhor', 'João Pedro Limeira', 'A', 'Tom: A

[Primeira Parte]
F#m                       E
Eu amo o Senhor porque ouve
        F#m
Ouve o grito
              E
Da minha oração
 F#m                      C#m
Cercavam me os laços da morte
  A                           B
Na angústia invoquei o Senhor

[Refrão]
 A
Te louvo Senhor
     E
Pelas graças da minha vida
F#m                         B
Meu Coração transborda de Alegria
 A
Quero louvar
  C#m
Te glorificar
       F#m                     B
Não tenho palavras para agradecer
A
Te louvo Senhor
     E
Pelo que fez em mim
F#m                        B
Quero entregar-me inteiramente a ti
 A
Quero louvar
  C#m
Te glorificar
       F#m                     E
Não tenho palavras para agradecer

[Segunda Parte]
F#m                E
Deus é Bom, é Amor
        F#m
Eu fraquejava
         E
E Ele me salvou
 F#m                 C#m
Volta ao repouso minha vida
  A           B
O Senhor te libertou

[Terceira Parte]
A
Senhor
       E
Como posso
      A               B
Agradecer todo esse amor
   C#m
Pois fizestes
   B                 A
Muito mais que eu merecia', '', 'Cifra Club', 'https://www.cifraclub.com.br/joao-pedro-limeira/te-louvo-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('741bb587-9b43-524b-8fa6-ee9acf93150b', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'pos-comunhao', 13, '2ab83ec7-fd02-5403-a73c-5934a64ee00a', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c0ac2dc3-dd5c-591b-907f-d08cc0f4be5b', 'Bem-aventurados', 'Ocimar de Paula', 'C', 'Tom: C

C
Bem aventurados
       C7M        C     F
Os que tem um coração humilde
       Dm                 G
Porque deles é o reino do céus
C
Felizes também
       C7M        C       F
Os que tem um coração bem puro
         Dm          G
Porque verão o nosso deus
F       G
Bem aventurados
     C      G/B    Am   Am/G
São aqueles que perdoam
F             G      C        C7
Porque sentirão o amor de jesus
F     G    C    G/B   Am   Am/G  F
Sim jesus agora compreendo seu amor
 G                 C      G/B
Agora sei que o meu nome está
   Am      Am/G  F
Gravado em suas mãos
       G             C
Pois você morreu por mim
     C             C7M       C
Ei você que não sentiu esse amor
    F           Dm                G
Que pensa que jesus esqueceu de você
        C       C7M     C
Basta você entregar sua vida
   F         Dm         G
E ele invadirá seu coração
F          G       C        G/B
Porque ele diz são bem aventurados
Am    Am/G   F        G        C     C7
Os que choram porque serão consolados
F     G    C    G/B   Am   Am/G  F
Sim jesus agora compreendo seu amor
 G                 C      G/B
Agora sei que o meu nome está
   Am      Am/G  F
Gravado em suas mãos
       G             C
Pois você morreu por mim
F      G             C   E7  Am
Pois você morreu por mim
       F    G        C
Pois você morreu por mim', 'https://www.youtube.com/watch?v=g5c1Sii-P5s', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/11/bem-aventurados-adoremos.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('13219f9b-e3f6-5e7a-80b5-502ddfe71ffb', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'pos-comunhao', 14, 'c0ac2dc3-dd5c-591b-907f-d08cc0f4be5b', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('db6c2b4a-3502-5827-be03-c6f6c750e936', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'pos-comunhao', 15, 'a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b3160fc1-baa6-575e-bce5-d690383fc974', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'final', 16, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a3a8f6ad-4838-570a-8820-06de23dc4b62', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'final', 17, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('487237fe-702c-5eb8-8c04-0dbe8bc1dc97', 'Envia-me, Senhor', 'Juventude Missionária', 'D', 'Tom: D

[Primeira Parte]
        D        F#m    Bm          G        Em            A            D
Foi meu Deus quem me chamou, me escolheu, me quis, me consagrou, para anunciar ao
 F#m        Bm   Bm/A          G   Em        A      A4       D       A4
mundo o seu grande amor e respondi: Aqui eu estou, envia-me Senhor! (2x)

[Segunda Parte]
    D        F#m       Bm            G     Em       A       D       F#m        Bm
O mundo precisa conhecer Jesus. O amor precisa ser amado. A minha alegria está em te
  G          Em         A           D     A4
servir. Te anunciar é o meu maior prazer.

[Refrão]
    D         F#m     Bm        G        Em          A        D        F#m
A minha vocação é o amor, servir a Deus nas pequenas coisas. E se ao mundo o
Bm          G         Em                A          D    A4
Senhor me enviar, não hesitarei, vou pra onde me mandar.

[Refrão]
        D        F#m    Bm          G        Em            A            D
Foi meu Deus quem me chamou, me escolheu, me quis, me consagrou, para anunciar ao
 F#m        Bm   Bm/A          G   Em        A      A4       D       A4
mundo o seu grande amor e respondi: Aqui eu estou, envia-me Senhor!

[Final — um tom acima]
      E         G#m    C#m          A        F#m           B            E
Foi meu Deus quem me chamou, me escolheu, me quis, me consagrou para anunciar
   G#m        C#m                 A  F#m        B            E
ao mundo o seu grande amor e respondi: Aqui eu estou, envia-me Senhor!
F#m    B         E
Envia-me Senhor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/juventude-missionaria/envia-me-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d063c8bf-7fd7-5aa8-a3ab-d62743c0318d', '80bbbbb0-2d40-57f6-bedc-225da052024a', 'final', 18, '487237fe-702c-5eb8-8c04-0dbe8bc1dc97', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '80bbbbb0-2d40-57f6-bedc-225da052024a'; -- deve dar 19

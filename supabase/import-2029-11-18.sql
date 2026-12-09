-- Repertório 2029-11-18 — 33º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/novembro/2029-11-18.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('a1269906-85cb-5172-9f43-1a14a3e950f8', '2029-11-18', '19:00', '33º Domingo do Tempo Comum', 'verde', '1ª Leitura: Pr 31,10-13.19-20.30-31 · Salmo: Sl 127(128) — refrão: Felizes os que temem o Senhor e trilham seus caminhos! · 2ª Leitura: 1Ts 5,1-6 · Evangelho: Mt 25,14-30') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c4f87755-75bf-5c99-a047-fb54d3a1b574', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'entrada', 0, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('241d31aa-b388-5cf8-8d37-8d4f21f08d7a', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'entrada', 1, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ca6f8884-516a-5d24-ac6f-ce6373382cee', 'Vem e Segue-me', 'Gen Rosso', 'G', 'Tom: G

G           C                 G
Deixa que o mundo siga pela sua estrada,
         Bm           C           D/C
Deixa que o Homem retorne a sua casa.
        Em               C               G
Deixa que os outros conservem a sua riqueza.
      D   C          G         D  C          G
Mas tu, vem, vem e segue-me. Tuuu vem e segue-me.

         G            C             G
Deixa que o barco abra velas ao vento.
         Bm7           C           D/C
Deixa que encontre afeto quem segue o coração.
        Em               C               G
Deixa que da árvore caiam os frutos maduros.
      D   C          G         D  C          G
Mas tu vem, vem e segue-me. Tuuu vem e segue-me.

E                     A9       E               Bm    A9
E serás luz para os homens, e serás como sal da terra,
E                     A         E
no mundo deserto abrirás uma nova estrada. ( bis)

E           D/F#    E/G#     D/F#                  E
E por esta estrada vai.... vai...., e não te voltes para trás,
D/F#                  E/G#     D/F#                  E
e não te voltes para trás, e não te voltes para trás.', 'https://www.youtube.com/watch?v=wejieTO2_kE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-e-segue-me/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eb90c663-20c2-50ab-9867-f8204b388138', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'entrada', 2, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('46f1a391-068c-5fdd-88c6-4d9b8fbcbabd', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7dc78447-18fc-554b-9b32-36172d7a87ff', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'As Sementes que Me Deste', 'José Acácio Santana', 'D', 'Tom: D

[Intro] D  Em  A7  D

[Estrofe 1]
     D             Bm              Em   A7      D
As sementes que me deste e que não eram pra guardar
       D             Bm           Em     A7      D D7
Pus no chão da minha vida, quis fazer frutificar

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D
Trago os frutos que colhi e em Tua mesa quero pôr

( D  Em  A7  D )

[Estrofe 2]
      D            Bm          Em     A7     D
Pelos campos deste mundo quero sempre semear
     D             Bm            Em    A7      D D7
Os talentos que me deste para eu mesmo cultivar

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D
Trago os frutos que colhi e em Tua mesa quero pôr

( D  Em  A7  D )

[Estrofe 3]
       D               Bm            Em    A7       D
Quanto mais eu for plantando, mais terei para colher
       D             Bm             Em     A      D D7
Quanto mais eu for colhendo, mais terei a oferecer

[Refrão]
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D          D7
Trago os frutos que colhi e em Tua mesa quero pôr
         G            G/B       D/F#       Bm
Dos meus dons que recebi pelo Espírito do amor
         Em           G            D    A     D   D2
Trago os frutos que colhi e em Tua mesa quero pôr', 'https://www.youtube.com/watch?v=9bVZUpdbNr4', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/as-sementes-que-me-deste/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7a2b04f2-83a1-524d-aff0-9ef7487f30d0', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'oferendas', 5, '58c3a5af-0cee-5c49-a8e7-d3cc1f879538', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'Muitos Grãos de Trigo', 'José Acácio Santana', 'C', 'Tom: C
Intro: C  G  C

[Primeira Parte]
 C       G7       C C7 F     G     C
Muitos grãos de trigo se tornaram pão
 Am           Dm     G          C
Hoje são teu Corpo, ceia e comunhão
 Am              Dm   G7           C
Muitos grãos de trigo se tornaram pão

[Refrão]
 C      C7           F
Toma, Senhor, nossa vida em ação
 G               C         G
Para mudá-la em fruto e missão!
 C       C7          F
Toma, senhor, nossa vida em ação
 G      G7          C
Para mudá-la em missão

[Segunda Parte]
 C      G7       C C7 F     G     C
Muitos cachos de uva se tornaram vinho
 Am           Dm      G          C
Hoje são teu Sangue, força no caminho
 Am              Dm  G7           C
Muitos cachos de uva se tornaram vinho

[Refrão]

[Terceira Parte]
 C      G7     C C7  F      G   C
Muitas são as vidas feitas vocação
 Am        Dm   G          C
Hoje oferecidas em consagração
 Am           Dm    G7         C
Muitas são as vidas feitas vocação

[Refrão]', 'https://www.youtube.com/watch?v=RD6UG3Mlg64', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/muitos-graos-de-trigo/principal.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c004d8ef-ec04-53dd-b484-09c79eeebe97', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'oferendas', 6, '3d4abd73-1edf-5662-952f-1fdcd3da7aea', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('64a41b7a-0321-5174-84bf-46c3f1649dce', 'Tudo o Que Tenho', 'Banda Em Nome do Pai', 'E', 'Tom: E

[Intro] E  B4/D#  C#m  E/B  A9

[Estrofe 1]
E                A9                  E
Sei que está pra acontecer um milagre
A9                B/A                 E
Pois o pão que eu levo se transformará
B/D#         C#m      C#m/B       B/A       A9
Em teu corpo que sofreu tanto por mim
E                A9                  E
Sei que o vinho que eu levo ao altar
A9                B/A              E
Em breve será o teu sangue
B/D#         C#m      C#m/B       B/A       A9     B
Que foi derramado pelos pecados meus

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Estrofe 2]
E                A9                    E
Sei que a minha vida não me pertence
A9                B/A              E
Pois fui criado e redimido
B/D#         C#m      C#m/B       B/A       A9
Por este Cristo que hoje já se donou
E                A9                  E
Sei que eu não mereço nem presenciar
A9                B/A              E
A este sacrifício de tão grande amor
B/D#         C#m      C#m/B       B/A       A9     B
E então por isso me prostrarei aos teus pés

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Refrão]
E          B/D#       C#m
Ao levar o vinho e o pão
C#m/B        A9            B
Que se transformarão em teu corpo e teu sangue
E           B/D#       C#m
Quero oferecer a minha vida
C#m/B        A9          B        A9
É tudo o que tenho, e hoje eu entrego sobre este altar

[Final] E  A  E  A', 'https://www.youtube.com/watch?v=Ha7snTzHmkc', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/05/tudo-o-que-tenho.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6637efe7-8400-5bca-a8a1-fdbd93429819', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'oferendas', 7, '64a41b7a-0321-5174-84bf-46c3f1649dce', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8535db6c-1192-501c-a554-92069c174cdd', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5905adb8-1228-51b1-9398-2c3ce850e0fa', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15b989bd-9489-567e-91c4-aae3a3aa17f4', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'comunhao', 10, '6da5158b-38d6-5df6-96e3-da92cb698b88', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'Eu Sou a Videira', 'Marcelo Oliveira', 'D', 'Tom: D

[Intro] D9  F#m  G  A4  A

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 1]
Bm        A
Arrancastes do Egito esta videira,
   G           D
E expulsastes as nações para plantá-la;
Bm        A
Diante dela preparastes o terreno,
   G        A4      A
Lançou raízes e encheu a terra inteira.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 2]
Bm        A
Os montes recobriu com sua sombra,
   G           D
E os cedros do Senhor com os seus ramos;
Bm        A
Até o mar se estenderam seus sarmentos,
   G        A4      A
Até o rio os seus rebentos se espalharam.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 3]
Bm        A
Foi a vossa mão direita que a plantou;
   G           D
Protegei-a e ao rebento que firmastes!
Bm        A
E aqueles que a cortaram e a queimaram,
   G        A4      A
Vão perecer ante o furor de vossa face.

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!

[Estrofe 4]
Bm        A
Pousai a mão por sobre o vosso protegido,
   G           D
O filho do homem que escolhestes para vós!
Bm        A
E nunca mais vos deixaremos, Senhor Deus!
   G        A4      A
Dai-nos vida, e louvaremos vosso nome!

[Refrão]
D9          F#m7
Eu sou a videira, vós os ramos,
   G         A
Diz o Senhor.
D9            F#m7
Quem permanece em mim e eu nele,
   G        A       D
Dá muito fruto, aleluia!', 'https://www.youtube.com/watch?v=9kTyK2YwqiM', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/eu-sou-a-videira-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1194e6f1-6774-5b08-9358-b0a414bfdec3', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'comunhao', 11, 'fa9a2f63-05c7-5e9c-8c65-7b8a77d083e2', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9e8315ac-e442-589c-8d29-c2b25c224610', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'comunhao', 12, 'be555271-7c0b-5e32-a1cf-4f51b46088ca', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('52339230-b757-5e41-b61c-1dc1aec05e4e', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'pos-comunhao', 13, 'a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8519b094-ba83-54b2-ade1-ffa3cfd2cf4d', 'Eu Te Louvarei, Senhor', 'Músicas Católicas', 'A', 'Tom: A

[Estrofe 1]
A  C#m  D  Dm  A  E
Eu te louvarei Senhor, de todo meu coração
A  C#m  D  Dm  A
Eu te louvarei Senhor, de todo meu coração
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores

[Estrofe 2]
A  C#m  D  Dm  A  E
Eu te bendirei Senhor, de todo meu coração
A  C#m  D  Dm  A
Eu te bendirei Senhor, de todo meu coração
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores

[Estrofe 3]
A  C#m  D  Dm  A  E
Eu te exaltarei Senhor, de todo meu coração
A  C#m  D  Dm  A
Eu te exaltarei Senhor, de todo meu coração
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores
D  C#7  F#m  B/D#  A  E  A
Na presença dos anjos, a Ti cantarei louvores', '', 'CifraNET', 'https://www.cifranet.com.br/repertorio-pdf.php?slug=corpus-christi', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cac313ad-2fe3-5aef-ae22-38fdee35f859', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'pos-comunhao', 14, '8519b094-ba83-54b2-ade1-ffa3cfd2cf4d', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('794e154a-5101-5c96-bd7c-e83c6d959db4', 'Tudo Posso', 'Celina Borges', 'G', 'Tom: G
Intro: Em  D  C  Am  G  D4  D
       C  G/B  Am  D  C  G/B  Am  Am/G  D

G           D/F#     C                Em  D
Posso, tudo posso Naquele que me fortalece
C                 G/B                Am   D
Nada e ninguém no mundo vai me fazer desistir

G             D/F#     C                     Em   D
Quero, tudo quero sem medo entregar meus projetos
C                  G/B
Deixar-me guiar nos caminhos
Am      D
Que Deus desejou pra mim e ali está

G          D/F#                  C/E        D
Vou perseguir tudo aquilo que Deus já escolheu pra mim
G     D/F#                C
Vou persistir e mesmo nas marcas daquela dor
G/B                  Am  D
Do que ficou, vou me lembrar
G     D/F#                  C/E        D
E realizar o sonho mais lindo que Deus sonhou
Eb°       Em             Bm                  C
Em meu lugar estar na espera de um novo que vai chegar
G/B           Am           D  Em7  D/F#  D
Vou persistir, continuar a esperar e crer
C           G/B         Am        D/F#  D       C
Mesmo quando a visão se turva e o coração só chora
G/B          Am        D
Mas na alma, há certeza da vitória

G           D/F#     C                Em  D
Posso, tudo posso Naquele que me fortalece
C                 G/B                Am   D
Nada e ninguém no mundo vai me fazer desistir
G          D/F#                  C/E        D
Vou perseguir tudo aquilo que Deus já escolheu pra mim
G     D/F#                C
Vou persistir e mesmo nas marcas daquela dor
G/B                  Am  D
Do que ficou, vou me lembrar
G     D/F#                  C/E        D
E realizar o sonho mais lindo que Deus sonhou
Eb°       Em             Bm                  C
Em meu lugar estar na espera de um novo que vai chegar
G/B           Am           D  Em7  D/F#  D
Vou persistir, continuar a esperar e crer
C           G/B         Am        D/F#  D       C
E mesmo quando a visão se turva e o coração só chora
G/B          Am        D
Mas na alma, há certeza da vitória

(Eb  F  G)
(Eb  F  D4  D)

C           G/B         Am        D/F#  D       C
Mesmo quando a visão se turva e o coração só chora
G/B          Am        D
Mas na alma, há certeza da vitória

C             G/B            Am
Eu vou sofrendo, mas seguindo enquanto tantos
D/F#   D      C
Não entendem vou cantando
G/B          Am            D
Minha história profetizando, que eu posso
C    G/B  Am
Eu tudo posso
D     C  G/B  Am  D/F#  G
Em Jesus', 'https://www.youtube.com/watch?v=nTTeSKlR_ew', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/10/tudo-posso-celina-borges.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f5f4e39d-9593-5ca9-a97e-a7eafaa8f6a0', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'pos-comunhao', 15, '794e154a-5101-5c96-bd7c-e83c6d959db4', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1e1c9845-d161-5e07-a3bc-000aa18d8971', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'final', 16, '9aaac5d7-d30f-55ef-be1b-794ff968aa32', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff166805-6a33-57e6-aeee-88ccc989f53c', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'final', 17, '194be78d-62b7-5e94-bf97-73dd269e81a8', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('95f298eb-7eb1-592e-b0fb-09f767eef398', 'a1269906-85cb-5172-9f43-1a14a3e950f8', 'final', 18, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'a1269906-85cb-5172-9f43-1a14a3e950f8'; -- deve dar 19

-- Repertório 2029-12-30 — Sagrada Família de Jesus, Maria e José (branco) — 19 músicas
-- Gerado de repertorio-2029/dezembro/2029-12-30.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('7cddf941-736f-5a3a-94a3-20b5f878bee7', '2029-12-30', '19:00', 'Sagrada Família de Jesus, Maria e José', 'branco', '1ª Leitura: Eclo 3,3-7.14-17a · Salmo: Sl 127(128) — refrão: Felizes os que temem o Senhor e trilham seus caminhos! · 2ª Leitura: Cl 3,12-21 · Evangelho: Lc 2,22-40 (Apresentação no Templo)') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b93250e6-fa29-5323-ad3b-d1ca7ba1edf8', 'Família, Vive Tua Missão (Sagrada Família de Nazaré)', 'Dom Pedro Brito Guimarães', 'G', 'Tom: G
Intro: C  D7  G  G7  C  D7  G

G              D7
Sagrada Família de Nazaré,
C         D7     G
Maria, Jesus e José,
              D7
Modelo perfeito de doação,
C         D7     G  G7
Ajude as famílias em sua missão.

G7             C          D7     G
1. A minha missão é gerar nova vida,
Em         Am      D7          G
Viver o perdão e amar sem medida,
G7             C        D7      G
Partilhar a vida e repartir o pão:
Em         Am        D7     G
Um par de alianças num só coração.

G7             C          D7    G
2. Do ventre materno por amor nasci,
Em     Am         D7     G
Nos braços paternos andei e cresci,
G7             C         D7        G
No beijo e abraço e no aperto de mão,
Em         Am          D7     G
Revivo a origem da minha missão.

G7           C         D7       G
3. Família é festa, comunhão e amor,
Em      Am        D7      G
Imagem humana de Deus criador,
G7             C          D7     G
Recriando a vida e vivendo a paixão,
Em          Am        D7      G
Unidos pra sempre na mesma missão.

G7             C       D7     G
4. Há vidas morrendo antes de nascer!
Em         Am        D7     G
Mulheres e homens precisam saber
G7             C         D7        G
Brincar de criança, de jovem e velho,
Em     Am    D7               G
Servindo a vida, à luz do Evangelho.

G7             C       D7     G
5. Família é fonte da fraternidade,
Em     Am       D7         G
É porta aberta ao amor de verdade,
G7             C         D7      G
No berço da vida se aprende a lição:
Em          Am        D7      G
Amores de todos na mesma missão.

G7              C        D7      G
6. Ao pai que a vida por amor me deu,
Em           Am      D7       G
À mãe que em dores já me concebeu,
G7               C     D7       G
Ao filho que trago no meu coração,
Em        Am       D7      G
Oferto contente a minha oração!', 'https://www.youtube.com/watch?v=cacLzOPMssk', 'Arquidiocese de Goiânia — Cifras do Folheto Comunhão e Participação (Sagrada Família, Ano B)', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/27-dez-2020-sagrada-familia-02132310.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0cb3d51-150b-5b5f-8a99-68471fa732ce', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'entrada', 0, 'b93250e6-fa29-5323-ad3b-d1ca7ba1edf8', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('06d71783-f402-522d-8414-ea4d01eb0988', 'Família de Nazaré', 'Marcelo Leite e Ana Cláudia Santos (intérprete: Bruna Marques)', 'E', 'Tom: E

E                 B/D#
Olhando a família de Nazaré
    C#m7               G#m7
Tão grande exemplo de amor
    A7M           E/G#
Não há como não sonhar em ser
D7M           B7(4/9)
Como Maria e José

E                 B/D#
Olhando a família de Nazaré
    C#m7               G#m7
Tão grande exemplo de amor
    A7M           E/G#
Não há como não sonhar em ser
D7M           B7(4/9)
Como Maria e José

    E            B/D#
Bem-aventurada Maria gerou
   C#m7               G#m7
No ventre Jesus nosso salvador
   A7M                     E/G#
Sempre tão zelosa, exemplo de mulher
  F#m7               B7(4/9)
Rainha do Céu, nossa mãe

  E                   B/D#
José, homem forte, trabalhador
  C#m7              G#m7
Cuidou de Maria, educou Jesus
  A7M                     E/G#
Fiel ao que o anjo lhe revelou
      D7M                B7(4/9)
Fez segundo a vontade de Deus

   E                 B/D#
Olhando a família de Nazaré
    C#m7               G#m7
Tão grande exemplo de amor
    A7M           E/G#
Não há como não sonhar em ser
  F#m7              B7(4/9)
Como Maria e José

   E                 B/D#
Olhando a família de Nazaré
    C#m7               G#m7
Tão grande exemplo de amor
    A7M           E/G#
Não há como não sonhar em ser
  F#m7              B7(4/9)
Como Maria e José

      F#m7          G#m7
Ser família, ser de Deus
  C#m7   B/D#    A7M
Jesus, Maria e José
        A7M
Nossa família
     E/G#
Vossa é
     D7M  B7(4/9)
Vossa é', 'https://www.youtube.com/watch?v=KLs1YKiktXM', 'Cifra Club — Família de Nazaré, Bruna Marques', 'https://www.cifraclub.com.br/bruna-marques/familia-de-nazare/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7f1d9f46-19f8-50e4-8b27-ef8bc29954fb', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'entrada', 1, '06d71783-f402-522d-8414-ea4d01eb0988', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9fee3655-7cbe-5626-b003-0c495fa21d3f', 'Sagrada Família', 'Rodrigo Ferreira e Daniel Stavarengo (Banda Louvor e Glória)', 'D', 'Tom: D

[Intro] D  A/G  G  Em7  A4  A

    D9                                        A   G           Em
Dos presentes que o Senhor já te deu, tua família é, um dos mais
               G                A                  F#m7
Importantes tesouros, plano do amor de Deus, e por mais que difícil
                    Bm7  A  G       Em7               C
Estiver, nem penses em desistir, não abandones, a tua família precisa de
A/C# ( A4 A )
Ti

Em7           G           A4   A Em7                  G
Crê na força do amor, que tudo pode mudar,   ama tua família, o amor
   A4             Em7                G                 A4    A Em7
Vencerá,          como foi feliz, a santa família de Nazaré,    a tua
         G              A F#
Também será se tiveres fé

F#             Bm7        G      D/A  F#/A#                 Bm7
Jesus, Maria e José, minha família vossa é! Jesus, Maria e José, minha
  G       A   F#
Família vossa é!

  G             F#      Bm7     A           G      D/A          A
Abençoai a minha casa, cuidai bem dela pra mim, vou amar minha família
    D9   A   G   ( D/F# )     G            F#       Bm7     A     E
Até o fim                Abençoai a minha casa, cuidai bem dela pra mim
   D/A     A       D
Vou amar minha família até o fim

[Solo] G  F#  Bm7  A  G  D/A  A  D

Em7           G           A4   A Em7      G
Crê na força do amor, que tudo pode mudar,   ama tua família, o amor
   A4 A/C#     D   Em7             G           A4    A Em7
Vencerá,          como foi feliz, a santa família de Nazaré,    a tua
    G         A
Também será se tiveres fé

[Refrão 2x]
F#         Bm7        G      D/A  F#/A#        Bm7
Jesus, Maria e José, minha família vossa é! Jesus, Maria e José, minha
  G       A
Família vossa é!

  G         F#      Bm7     A   G      D/A    A
Abençoai a minha casa, cuidai bem dela pra mim, vou amar minha família
    D9   A   G   ( D/F# )     G        F#       Bm7     A  G
Até o fim                Abençoai a minha casa, cuidai bem dela pra mim
   D/A     A       C9   D
Vou amar minha família até o fim', 'https://www.youtube.com/watch?v=U8DLKOtzpAQ', 'Cifra Club — Sagrada Família, Banda Louvor e Glória', 'https://www.cifraclub.com.br/banda-louvor-gloria/sagrada-familia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('03b52426-9bf4-5f7f-a460-a0de18a6c9d3', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'entrada', 2, '9fee3655-7cbe-5626-b003-0c495fa21d3f', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cfcbfef5-25a2-57a6-80f9-277788197d90', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5f90aa07-5425-551e-ae38-7bfcf081220c', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b6260334-b596-5e22-9bd7-fe78f9d43dfe', 'Pão e Vinho', 'Carlos Tocco e Thiago Tomé (Ministério Amor e Adoração)', 'A', 'Tom: A
Intro: D9  C#m7  Bm7

[Primeira Parte]
A9             E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
     C#m7        D9            C#m7
Como sinal que Tu recolhes nossa oferta
          Bm7      Bm7/A   E
Tudo o que somos deixamos aqui

A9             E/G#          F#m7
Pão e vinho Te apresentamos nesse altar
     C#m7        D9            C#m7
Como sinal que Tu recolhes nossa oferta
          Bm7                  E
Tudo o que somos deixamos aqui

[Refrão]
A/C#       D9          A/C#
É um milagre que se dá
          D9       F°       F#m7
O pão e o vinho em corpo e sangue
        Bm         E
Vão se transformar
A/C#        D9           A/C#
Não há limites para o amor
          D9                 F#m7
Vem transformar também minha vida
      Bm7    E                  A4  A9
Oh Senhor, é Teu esse milagre de amor

[Segunda Parte]
D9             A             Bm7
Pão e vinho Te apresentamos nesse altar
     F#m7        G9            F#m7
Como sinal que Tu recolhes nossa oferta
          Em7                  A
Tudo o que somos deixamos aqui

D9             A             Bm7
Pão e vinho Te apresentamos nesse altar
     F#m7        G9            F#m7
Como sinal que Tu recolhes nossa oferta
          Em7                  A
Tudo o que somos deixamos aqui

[Refrão]
D/F#       G9          F#m7
É um milagre que se dá
          G9                 Bm7
O pão e o vinho em corpo e sangue
        Em7       A
Vão se transformar
D/F#        G9           F#m7
Não há limites para o amor
          G9                 Bm7
Vem transformar também minha vida
      Em7    A                  D9  Bm7  Em7
Oh Senhor, é Teu esse milagre de amor

[Final]
A                         D9  Bm7  Em7
É Teu esse milagre de amor
A                         D9
É Teu esse milagre de amor', 'https://www.youtube.com/watch?v=m_piMLNVbVE', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/08/pao-e-vinho-ministerio-amor-e-adoracao.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a5474043-f521-582f-802c-7258d599662e', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'oferendas', 5, 'b6260334-b596-5e22-9bd7-fe78f9d43dfe', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bfc43be4-6371-5990-b407-eed8aad78c38', 'Em Procissão Vão o Pão e o Vinho', 'D. Carlos Alberto Navarro (Clamor Celeste)', 'F', 'Tom: F

[Primeira Parte]
          F       Ab°     Gm7
Em procissão vão o pão e o vinho
       C7(9)               F
Acompanhados de nossa devoção
           F7      F7(13-)      Bb
Pois simbolizam aquilo que ofertamos
       F        C7        F
Nossa vida e o nosso coração

[Refrão]
         F   D7          Bb   Gm
Ao celebrar    nossa páscoa
               C7       F/F7
E ao vos trazer nossa oferta
          Bbm             F   C/E   Dm
Fazei de nós, ó Deus de amor
      Gm7       C7    F
Imitadores do redentor!

[Segunda Parte]
          F             Ab°   Gm7
A nossa igreja, que é mãe deseja
             C7(9)                F
Que a consciência do gesto de ofertar
        F7      F7(13-)       Bb
Se atualize durante toda a vida
          F        C7             F
Como o Cristo se imola sobre o altar

[Terceira Parte]
        F      Ab°   Gm7
Eucaristia é sacrifício, aquele
  C7(9)                 F
Mesmo que Cristo ofereceu
             F7                Bb
O mundo e o homem serão reconduzidos
        F       C7           F
Para a nova aliança com seu Deus

[Quarta Parte]
           F       Ab°    Gm7
O pão e o vinho serão em breve
             C7(9)                F
O corpo e o sangue de Cristo salvador
        F7        F7(13-)   Bb
Tal alimento nos une num só corpo
          F         C7              F
Para a glória de Deus e o seu louvor!', 'https://www.youtube.com/watch?v=T3ahHMn77NI', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/04/em-procissao-vao-o-pao-e-o-vinho.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aaa99c72-3aa6-5500-b00a-4449db949172', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'oferendas', 6, 'bfc43be4-6371-5990-b407-eed8aad78c38', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'Bendito Seja Deus Pai', 'Pe. José Cândido da Silva', 'E', 'Tom: E

[Estrofe 1]
E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo pão que nós recebemos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

[Estrofe 2]
E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo vinho que nós recebemos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

[Estrofe 3]
E             G#   C#m     F#m       B          E
E nós participamos da construção do mundo novo
B7    E              G#   C#m     F#m       B7        E   E7
Com Deus que jamais despreza nossa imensa pequenez
A   B7          G#m   C#m    F#m       B7        E
O homem que trabalha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir', 'https://www.youtube.com/watch?v=QPXjXRkyW6Y', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/09/bendito-sejas-deus-pai-catolicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('33562ec7-7789-5435-ae7e-aea56f81504d', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'oferendas', 7, 'c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eaa53eee-a496-5d33-ba78-a7a14e397f25', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('30e471f0-ef28-55ed-883e-6914b7b557f6', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('04fe63a3-2507-5091-b54a-b57405920fac', 'Quando Teu Pai Revelou o Segredo a Maria', 'Letra: Dom Carlos Alberto Navarro; Música: Waldeci Farias', 'G', 'Tom: G
Intro: G  Em  Am  D

G                                    B7
1. Quando Teu Pai revelou o segredo a Maria,
C                                  G
Que, pela força do Espírito, conceberia,
Am               D7                  G     D/F#  Em
A ti Jesus, ela não hesitou logo em responder:
A7                                 D7
Faça-se em mim, pobre serva o que a Deus aprouver!

G                                      B7
Hoje imitando a Maria que é imagem da Igreja,
C                                      G
Nossa família outra vez te recebe e deseja,
Am                  D7
Cheia de fé, de esperança e de amor,
G      D/F#  Em         A7         D7         G
Dizer sim a Deus. Eis aqui os teus servos, Senhor!

Refrão:
Em      B7              C         G
Que a graça de Deus, cresça em nós sem cessar!
C       B7             Em     D7        G
E de ti nosso Pai, venha o Espírito Santo de amor,
Em       D7            G
Pra gerar e formar Cristo em nós.

G                                  B7
2. Por um decreto do Pai ela foi escolhida,
C                                        G
Para gerar-te, ó Senhor que és origem da vida,
Am                D7                  G     D/F#  Em
Cheia do Espírito Santo no corpo e no coração,
A7                       D7
Foi quem melhor cooperou com a tua missão.

G                                B7
Na comunhão recebemos o Espírito Santo,
C                                   G
E vem contigo Jesus o teu Pai sacrossanto,
Am             D7                 G     D/F#  Em
Vamos agora ajudar-te no plano da salvação:
A7          D7         G
Eis aqui os teus servos, Senhor!

Refrão:
Em      B7              C         G
Que a graça de Deus, cresça em nós sem cessar!
C       B7             Em     D7        G
E de ti nosso Pai, venha o Espírito Santo de amor,
Em       D7            G
Pra gerar e formar Cristo em nós.

G                                    B7
3. No coração de Maria, no olhar doce e terno,
C                                 G
Sempre tiveste na vida um apoio materno,
Am             D7                 G     D/F#  Em
Desde Belém, Nazaré, só viveu para te servir,
A7                                   D7
Quando morrias na cruz tua mãe estava ali.

G                                B7
Mãe amorosa da Igreja quer ser nosso auxílio,
C                                       G
Reproduzir no cristão as feições de teu Filho,
Am             D7                  G     D/F#  Em
Como ela fez em Caná, nos convida a te obedecer:
A7          D7         G
Eis aqui os teus servos, Senhor!

Refrão:
Em      B7              C         G
Que a graça de Deus, cresça em nós sem cessar!
C       B7             Em     D7        G
E de ti nosso Pai, venha o Espírito Santo de amor,
Em       D7            G
Pra gerar e formar Cristo em nós.', 'https://www.youtube.com/watch?v=VOrdCFstIN0', 'Cifra Club — Quando Teu Pai Revelou (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/quando-teu-pai-revelou/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ebdda776-4b5d-5662-b1f1-ec8c3466cad6', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'comunhao', 10, '04fe63a3-2507-5091-b54a-b57405920fac', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'Eis o Cordeiro de Deus', 'Marcus Vinícius Lima', 'D', 'Tom: D

[Estrofe 1]
D          Gm       D
Antes de mim, Ele era
          Gm     D
Depois me precederá
  F#m        Bm          F#m           Bm
João dá testemunho que o Verbo se encarnou
      G   Bm    A
E habitou entre nós

[Estrofe 2]
Gm    D
Ele não era o Cristo
             Gm        D
Nem se proclamou um profeta
        F#m      Bm
Mas sua voz no deserto
   F#m      Bm    G  D    A
Prepara o caminho do Senhor!

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Estrofe 3]
Gm     D            Gm      D
O Espírito Santo desceu sobre Jesus
       F#m       Bm
Permaneceu sobre Ele
     F#m       Bm
João viu e atestou
        G   Bm       A
Que Ele é o Filho de Deus!
     Gm         D
É preciso que o Cristo
         Gm     D
Cresça e eu diminua
  F#m      Bm       F#m         Bm
João nos ensina tão grande humildade
G        D      A
Tudo nos vem do céu!

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Estrofe 4]
A      D
E nos salvar', 'https://www.youtube.com/watch?v=yFLb-WgR3yg', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/621-eis-o-cordeiro-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a512c80b-8cc8-5781-9ff0-e16ecd6b1de6', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'comunhao', 11, '8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('06daada3-c575-54e2-932c-bcd8431e32ca', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'comunhao', 12, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8607345-bf22-5064-be7a-09504c8f85e2', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'pos-comunhao', 13, '20f517ca-70c1-52d4-a67d-6ffe578cd32e', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('33be9652-cbce-53ef-a1dc-2b33fb68c9e5', 'Muito Obrigado, Senhor', 'Pe. José Freitas Campos', 'G', 'Tom: G

[Refrão]
G                 Am
Muito obrigado, Senhor
D7                  G
Pelos bens da criação
C          C#dim     G
Vimos com amor ofertar
Em          Am    D7         G   G7
Os dons partilhar, doar ao irmão
C          C#dim     G
Vimos com amor ofertar
Em          Am    D7         G   D7
Os dons partilhar, doar ao irmão

1.
G                  Am
Senhor, aqui ofertamos
D7                  G
Vidas sofridas que temos
C                   G
Fadiga, tempo e trabalho
D7                 G   G7
Graças de ti recebemos
C                   G
Fadiga, tempo e trabalho
D7                 G   D7
Graças de ti recebemos

2.
G                  Am
Senhor, aqui ofertamos
D7                 G
Vinho unido ao pão
C                  G
Semente de esperança
D7                 G   G7
Fruto de paz neste chão
C                  G
Semente de esperança
D7                 G   G7
Fruto de paz neste chão

3.
G                  Am
Senhor, aqui ofertamos
D7                 G
Nosso clamor de justiça
C                  G
Queremos ser solidários
D7                 G   G7
Livres de toda cobiça
C                  G
Queremos ser solidários
D7                 G   G7
Livres de toda cobiça', 'https://www.youtube.com/watch?v=Pkusy8f4cEg', 'Universo Litúrgico — Muito Obrigado, Senhor (Coral Palestrina)', 'https://www.universoliturgico.com.br/2010/11/muito-obrigado-senhor-coral-palestrina.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ce85bd82-15a5-5d74-a1bd-bfad56f22c57', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'pos-comunhao', 14, '33be9652-cbce-53ef-a1dc-2b33fb68c9e5', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('de780b50-e78f-5f38-883c-0c23000bf630', 'Graças e Louvores', 'Tradicional (Músicas Católicas)', 'Em', 'Tom: Em

[Intro] Em

Em                      Am           Em
Graças e louvores sejam dadas a todo momento
   Am           B7          Em
Ao santíssimo e diviníssimo sacramento
Em                      Am           Em
Graças e louvores sejam dadas a todo momento
   Am           B7          Em
Ao santíssimo e diviníssimo sacramento
Em                      Am           Em
Graças e louvores sejam dadas a todo momento
   Am           B7          Em
Ao santíssimo e diviníssimo sacramento

E7    Am            D
Alma de Cristo, santificai-me
          G          Em
Corpo de Cristo, salvai-me
           Am           B7
Sangue de Cristo, inebriai-me
         Em               E7
Água do lado de Cristo lavai-me
          Am             D
Paixão de Cristo, confortai-me
        G        Em
Oh bom Jesus, ouvi-me
Am               B7            Em
Dentro de vossas chagas, escondei-me
E7       Am                      D
Não permitai que eu me separe de vós
                G          Em
Do espírito maligno, defendei-me
 Am               B7      Em
Na hora da minha morte, chamai-me
E7  Am              D
E mandai-me ir para vós
      G                Em
Para que com os vossos santos
  Am               B7                       Em
Vos louve por todos os séculos dos séculos, amém', '', 'Cifra Club — Graças e Louvores (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/gracas-e-louvores/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d7995401-c566-53f3-a4eb-e0c3e0b89c86', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'pos-comunhao', 15, 'de780b50-e78f-5f38-883c-0c23000bf630', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3b657f66-01ab-55df-95b9-5b91756e47ee', 'Oração pela Família', 'Pe. Zezinho', 'D', 'Tom: D
Intro: D  A7  D

D
Que nenhuma família comece
                    A7
Em qualquer de repente,
D
Que nenhuma família termine
                 A7
Por falta de amor.
D
Que o casal seja um para o outro
                  A7
De corpo e de mente,
D
E que nada no mundo separe
                  A7
Um casal sonhador.

D
Que nenhuma família
                          A7
Se abrigue debaixo da ponte,
D
Que ninguém interfira no lar
                          A7
E na vida dos dois.
D
Que ninguém os obrigue
                           A7
A viver sem nenhum horizonte,
D
Que eles vivam do ontem,
                                A7
Do hoje e em função de um depois.

Refrão:
D
Que a família comece
        D/F#              Em
E termine sabendo onde vai,
            A7                A/C#
E que o homem carregue nos ombros
                  D
A graça de um pai.
                                D/F#
Que a mulher seja um céu de ternura,
                  Em
Aconchego e calor,
            D
E que os filhos conheçam
     A7                  D
A força que brota do amor.

                                   A7
Abençoa, Senhor, as famílias! amém!
       G       A7              D
Abençoa, Senhor, a minha também.
                                   A7
Abençoa, Senhor, as famílias! amém!
       G       A7              D
Abençoa, Senhor, a minha também.

D
Que marido e mulher tenham força
                  A7
De amar sem medida,
D
Que ninguém vá dormir sem pedir
                  A7
Ou sem dar seu perdão.
D
Que as crianças aprendam no colo
                  A7
O sentido da vida,
D
Que a família celebre a partilha
                  A7
Do abraço e do pão.

D
Que marido e mulher não se traiam,
                  A7
Nem traiam seus filhos,
D
Que o ciúme não mate
                  A7
A certeza do amor entre os dois.
D
Que no seu firmamento
                  A7
A estrela que tem maior brilho,
D
Seja a firme esperança
                  A7
De um céu aqui mesmo e depois.

Refrão:
D
Que a família comece
        D/F#              Em
E termine sabendo onde vai,
            A7                A/C#
E que o homem carregue nos ombros
                  D
A graça de um pai.
                                D/F#
Que a mulher seja um céu de ternura,
                  Em
Aconchego e calor,
            D
E que os filhos conheçam
     A7                  D
A força que brota do amor.

                                   A7
Abençoa, Senhor, as famílias! amém!
       G       A7              D
Abençoa, Senhor, a minha também.
                                   A7
Abençoa, Senhor, as famílias! amém!
       G       A7              D
Abençoa, Senhor, a minha também.', 'https://www.youtube.com/watch?v=mr1qPTxi0k0', 'Cifra Club — Oração Pela Família, Padre Zezinho', 'https://www.cifraclub.com.br/padre-zezinho/oracao-pela-familia/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e59af782-82ee-5a8e-a69b-03971a3fafee', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'final', 16, '3b657f66-01ab-55df-95b9-5b91756e47ee', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('be60d47f-1b0d-5b7e-aec3-a3d0f5e710c3', 'Abençoa, Senhor, a Minha Família', 'Vera Lúcia', 'C', 'Tom: C

  C        F   G          C   Am
Abençoa senhor, a minha família
           Dm       G         C
Que minha casa seja o teu santuário

           F         C        F          C
Que eu tenha compreensão, e amor no coração
         Dm       G          C         C7
Que tua luz me oriente na tarefa de educar
       F          C        F              C
E te peço meu senhor tuas bênçãos em meu lar
     Dm       G        Dm           G C
Peço a sabedoria, a família em harmonia

  C        F   G           C Am
Abençoa senhor, a minha família
           Dm       G          C
Que minha casa seja o teu santuário

      F          C
Quero ser a boa mãe
     F                 C
E ESPOSA (MARIDO) exemplar
        Dm       G          C         C7
Que eu tenha paciência e ternura no olhar
       F            C     F            C
Demonstrar a minha fé o exemplo quero dar
        Dm       G         Dm             G C
No caminho da verdade caminhar na honestidade

Abençoa senhor    a minha família
F         G          C      Am
    Que irmão ame o outro irmão
F             G              C
    Que um ao outro sempre estendam as mãos
F          G        C         Am       C   G
    Que entendam a força e a riqueza desta união
F             G              C    Am
    Nos conduza senhor por tua mão
F          G              C C7
    Oriente em tua direção
F               G      C
   Acolhe minha família
        Am        D        G
   Em teu infinito coração', 'https://www.youtube.com/watch?v=xciGDFN-JNE', 'Cifra Club', 'https://www.cifraclub.com.br/vera-lucia/abencoa-senhor-a-minha-familia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('81cb4826-d934-53d4-bd35-a3cde0802105', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'final', 17, 'be60d47f-1b0d-5b7e-aec3-a3d0f5e710c3', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d14cdcec-4884-548c-80d0-bbf44147134f', 'Família', 'Régis Danese', 'G', 'Tom: G
Intro: G9  G/F  C/E  Eb7M (2x)

Verso:
G9                D/F#
Te agradeço pela minha família
G/F                 C/E
E por Tua presença no meu lar
Am7                   G/B
Te agradeço pelo pão de cada dia
C9                  D  D4  D
Que o Senhor nunca deixou faltar
G9                   D/F#
Te agradeço pela nossa harmonia
G/F                   C/E
Só em Ti Senhor podemos confiar
Am7                   G/B
Já Te agradeço pelas Tuas maravilhas
C9               C9/E     D4  D
E os milagres que ainda há de operar

Refrão:
G9    G/B     C/E          D/F#
A minha família é benção do Senhor
D/C       G/B         C9         D4  D
Me ensina a tratar minha família com amor
Em7  G/B  C9            G/B
Edifica minha casa para o teu louvor
C9      G/D           C/D         G
A minha família é um presente do Senhor

( G/F  C/E  Eb7M )

Verso:
G9                D/F#
Te agradeço pela minha família
G/F                 C/E
E por Tua presença no meu lar
Am7                   G/B
Te agradeço pelo pão de cada dia
C9                  D  D4  D
Que o Senhor nunca deixou faltar
G9                   D/F#
Te agradeço pela nossa harmonia
G/F                   C/E
Só em Ti Senhor podemos confiar
Am7                   G/B
Já Te agradeço pelas Tuas maravilhas
C9               C9/E     D4  D
E os milagres que ainda há de operar

Refrão:
G9    G/B     C/E          D/F#
A minha família é benção do Senhor
D/C       G/B         C9         D4  D
Me ensina a tratar minha família com amor
Em7  G/B  C9            G/B
Edifica minha casa para o teu louvor
C9      G/D           C/D         G
A minha família é um presente do Senhor

Final: G/F  C/E  G', 'https://www.youtube.com/watch?v=5vULIBk4Be0', 'Louvores Cifrados', 'https://www.louvorescifrados.com.br/2026/11/cifra-familia-regis-danese', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('efd25b16-703d-5d25-a70b-d799886f9b55', '7cddf941-736f-5a3a-94a3-20b5f878bee7', 'final', 18, 'd14cdcec-4884-548c-80d0-bbf44147134f', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7cddf941-736f-5a3a-94a3-20b5f878bee7'; -- deve dar 19

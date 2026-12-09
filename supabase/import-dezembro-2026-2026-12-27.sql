-- Repertório 2026-12-27 — Sagrada Família de Jesus, Maria e José (branco) — 28 músicas
-- Gerado de repertorio-dezembro/2026-12-27.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('bf15bb9f-9b24-5720-b8fc-9d66c54fc550', '2026-12-27', '19:00', 'Sagrada Família de Jesus, Maria e José', 'branco', '1ª leitura: Eclo 3,3-7.14-17a; Salmo 127(128) — Felizes os que temem o Senhor e trilham seus caminhos!; 2ª leitura: Cl 3,12-21; Evangelho: Lc 2,22-40 (Apresentação no Templo)') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b93250e6-fa29-5323-ad3b-d1ca7ba1edf8', 'Família, Vive Tua Missão (Sagrada Família de Nazaré)', 'Dom Pedro Brito Guimarães', 'G', 'Tom: G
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
Oferto contente a minha oração!', 'https://www.youtube.com/watch?v=cacLzOPMssk', 'Arquidiocese de Goiânia — Cifras do Folheto Comunhão e Participação (Sagrada Família, Ano B)', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/27-dez-2020-sagrada-familia-02132310.pdf') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e9b1f088-7ef5-54ed-a740-565ecc4e8b06', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'entrada', 0, 'b93250e6-fa29-5323-ad3b-d1ca7ba1edf8', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('06d71783-f402-522d-8414-ea4d01eb0988', 'Família de Nazaré', 'Marcelo Leite e Ana Cláudia Santos (intérprete: Bruna Marques)', 'E', 'Tom: E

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
Vossa é', 'https://www.youtube.com/watch?v=KLs1YKiktXM', 'Cifra Club — Família de Nazaré, Bruna Marques', 'https://www.cifraclub.com.br/bruna-marques/familia-de-nazare/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2015fb88-3d6c-584c-878f-172dfc60b43d', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'entrada', 1, '06d71783-f402-522d-8414-ea4d01eb0988', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('9fee3655-7cbe-5626-b003-0c495fa21d3f', 'Sagrada Família', 'Rodrigo Ferreira e Daniel Stavarengo (Banda Louvor e Glória)', 'D', 'Tom: D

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
Vou amar minha família até o fim', 'https://www.youtube.com/watch?v=U8DLKOtzpAQ', 'Cifra Club — Sagrada Família, Banda Louvor e Glória', 'https://www.cifraclub.com.br/banda-louvor-gloria/sagrada-familia/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2d59f6b2-ae1c-5c3e-8b2c-ab90acc48381', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'entrada', 2, '9fee3655-7cbe-5626-b003-0c495fa21d3f', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('1a6db1db-bdf7-508d-82b7-6a68f98fb9a4', 'Alegres vamos à casa do Pai', 'Ir. Míria T. Kolling', 'D', 'Tom: D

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
Da ceia do amor', 'https://www.youtube.com/watch?v=vkMUftMaGs8', 'Cifra Club — Alegres Vamos à Casa do Pai, CNBB', 'https://www.cifraclub.com.br/cnbb/alegres-vamos-casa-do-pai/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d860dea4-fc05-52a4-a6d8-539ec97fb441', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'entrada', 3, '1a6db1db-bdf7-508d-82b7-6a68f98fb9a4', 'D', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('a132f029-8772-5115-9c60-618e3317fa2c', 'Olhando a Sagrada Família', 'José Acácio Santana', 'G', 'Tom: G

[Intro] G  Em  Am  D7
        Eb7  D7

[Refrão]
   G
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé

[Primeira Parte]
   G        E7        Am
Maria, Mãe santa e esposa exemplar
D                      G
  José, pai zeloso voltado a seu lar
               Em         C         Am  D7
Jesus, Filho amado em missão de salvar
   C                    D       G  D  C  D
Caminhos distintos num só caminhar

[Refrão]
   G
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé

[Segunda Parte]
   G      E7        Am
Maria do sim e do amor-doação
D                      G
  José, operário a serviço do pão
          Em       C      Am  D7
Jesus ocupado com sua missão
      C                   D      G  D  C  D
Três vidas distintas num só coração

[Refrão]
   G
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé

[Terceira Parte]
    G        E7        Am
Se todas as mães em Maria se acharem
D                        G
  Se todos os pais em José se espelharem
             Em         C          Am   D7
Se todos os filhos em Cristo se olharem
   C                    D             G  D  C  D
Serão mais família quanto mais se amarem

[Refrão]
   G
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé
Olhando a Sagrada Família
Jesus, Maria e José
            Em       D
Saibamos fazer a partilha dos
                     G
Gestos de amor e de fé', 'https://www.youtube.com/watch?v=bPHGQSVPtQM', 'Cifra Club — Olhando a Sagrada Família, Músicas Católicas', 'https://www.cifraclub.com.br/catolicas/olhando-a-sagrada-familia/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('03ec0b65-09be-5399-9e1a-5c16ac027289', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'entrada', 4, 'a132f029-8772-5115-9c60-618e3317fa2c', 'G', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('e3ddd22c-e5a9-518d-94ca-91a88df03f9c', 'Glória a Deus nos Altos Céus', 'Texto litúrgico (CNBB); melodia: Cristãos, Vinde Todos (Adeste Fidelis, séc. XVIII)', 'C', 'Tom: C
Intro: C  Am  F  G  Em  Am  Dm  G  C

C                G7     C                G7     C
1. Glória a Deus nos altos céus! Paz na terra seus amados.
              G7      C                    G7   C
A vós louvam, Rei celeste, os que foram libertados!

Refrão:
C   Am  F   G   Em  Am   Dm   G   C   Am  F  G7  C
Glória a Deus nas alturas! Glória a Deus nas alturas!

C              G7      C              G7     C
2. Deus e Pai, nós vos louvamos, adoramos, bendizemos.
                G7     C                 G7    C
Damos glória ao vosso nome, vossos dons agradecemos.

Refrão:
C   Am  F   G   Em  Am   Dm   G   C   Am  F  G7  C
Glória a Deus nas alturas! Glória a Deus nas alturas!

C           G7      C          G7       C
3. Senhor nosso Jesus Cristo, Unigênito do Pai,
                 G7        C                G7    C
Vós, de Deus Cordeiro e Santo, nossas culpas perdoai.

Refrão:
C   Am  F   G   Em  Am   Dm   G   C   Am  F  G7  C
Glória a Deus nas alturas! Glória a Deus nas alturas!

C               G7       C              G7     C
4. Vós, que estais junto do Pai, como nosso intercessor,
         G7      C               G7    C
Acolhei nossos pedidos, atendei nosso clamor.

Refrão:
C   Am  F   G   Em  Am   Dm   G   C   Am  F  G7  C
Glória a Deus nas alturas! Glória a Deus nas alturas!

C           G7      C                 G7    C
5. Vós somente sois o Santo, o Altíssimo, o Senhor,
        G7       C                   G7     C
Com o Espírito Divino, de Deus Pai no esplendor!

Refrão:
C   Am  F   G   Em  Am   Dm   G   C   Am  F  G7  C
Glória a Deus nas alturas! Glória a Deus nas alturas!', 'https://www.youtube.com/watch?v=jZy_w58BCGc', 'Cifra Club — Glória In Excelsis Deo (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/gloria-in-excelsis-deo-gloria-deus-nos-alto-ceus/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2b8d1ca7-93f0-5b5b-ba81-262f3e81315f', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'gloria', 5, 'e3ddd22c-e5a9-518d-94ca-91a88df03f9c', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b6260334-b596-5e22-9bd7-fe78f9d43dfe', 'Pão e Vinho', 'Carlos Tocco e Thiago Tomé (Ministério Amor e Adoração)', 'A', 'Tom: A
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
É Teu esse milagre de amor', 'https://www.youtube.com/watch?v=m_piMLNVbVE', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/08/pao-e-vinho-ministerio-amor-e-adoracao.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('75255d31-15bf-5c5e-8940-b8b8368f68a7', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'oferendas', 6, 'b6260334-b596-5e22-9bd7-fe78f9d43dfe', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('bfc43be4-6371-5990-b407-eed8aad78c38', 'Em Procissão Vão o Pão e o Vinho', 'D. Carlos Alberto Navarro (Clamor Celeste)', 'F', 'Tom: F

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
Para a glória de Deus e o seu louvor!', 'https://www.youtube.com/watch?v=T3ahHMn77NI', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/04/em-procissao-vao-o-pao-e-o-vinho.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('778dd033-dec7-536e-a151-d9bd21b65994', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'oferendas', 7, 'bfc43be4-6371-5990-b407-eed8aad78c38', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('38caec04-0cf8-56fe-932f-c8737eaee7f3', 'Ofertas Singelas', 'Pe. Silvino Turco', 'D', 'Tom: D

[Estrofe 1]
D D#º
Ofertas singelas, pão e vinho
Em
Sobre a mesa colocamos
A
Sinais do trabalho que fizemos
D
E aqui depositamos
G A
É teu também nosso coração

[Refrão]
G
Aceita, Senhor, a nossa oferta
A/G
Que será depois, na certa
F#m7(11) Bm7
O teu próprio ser
B7 Em7
Aceita, Senhor, a nossa oferta
A
Que será depois, na certa
A7 D
O teu próprio ser

[Estrofe 2]
D D#º
Recebe, Senhor, da natureza
Em
Todo fruto que colhemos
A
Recebe o louvor de nossas obras
D
E o progresso que fizemos
G A
É teu também nosso coração
[Refrão]

[Estrofe 3]
D D#º
Sabemos que tudo tem valor
Em
Depois que a terra visitaste
A
Embora tivéssemos pecado
D
Foi bem mais o que pagaste
G A
É teu também nosso coração
[Refrão]', 'https://www.youtube.com/watch?v=sa2dnTOChQI', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/05/sugestao-de-musica-liturgica-ofertorio.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1198b04-1dc9-5f66-a4c2-eb33cd299521', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'oferendas', 8, '38caec04-0cf8-56fe-932f-c8737eaee7f3', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'Bendito Seja Deus Pai', 'Pe. José Cândido da Silva', 'E', 'Tom: E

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
O trabalho multiplica os dons que nós vamos repartir', 'https://www.youtube.com/watch?v=QPXjXRkyW6Y', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/09/bendito-sejas-deus-pai-catolicas.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('feb5ca84-f4a6-5f4e-a876-ea8a8763b6d2', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'oferendas', 9, 'c204ba54-5ef4-5b6b-ad9c-6d8f21996bfd', 'E', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('d70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'Recebe, Senhor, Nossa Vida', 'Eliana Ribeiro (Ofertório JMJ Rio 2013)', 'C', 'Tom: C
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
[Refrão]', 'https://www.youtube.com/watch?v=aTItDWL3xBU', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/191-recebe-senhor-nossa-vida-eliana-ribeiro') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b847b2c2-e464-546c-9fa5-a75280cd8f7b', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'oferendas', 10, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('cef578bc-4c45-535a-9214-ed441b4a565c', 'Santo, Santo, Santo é o Senhor', 'Texto litúrgico (autoria da melodia desconhecida)', 'Am', 'Tom: Am
Intro: Am  Dm  G  C  F  Dm  E7  Am

Am      Dm      G         C
Santo, Santo, Santo é o Senhor,
Am       Dm          E7        Am
Deus do Universo, do Céu e da Terra (2x)

A7    Dm     G       C
Hosana, Hosana,
Am    Dm  E7      Am
Hosana nas alturas (2x)

Am          Dm          G     C
Bendito o que vem, em nome do Senhor,
Am          Dm      E7   Am
Hosana nas alturas, nas alturas (2x)', 'https://www.youtube.com/watch?v=VbpMG0VLOU0', 'Cifra Club — Santo É o Senhor (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/santo--o-senhor/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a74e0ebf-78f3-5e69-a55e-783de7d561f4', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'santo', 11, 'cef578bc-4c45-535a-9214-ed441b4a565c', 'Am', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('afbe2cf5-0383-545c-9303-7f98988ba5de', 'Cordeiro de Deus', 'Texto litúrgico (versão Cantos de Missa; gravação conhecida: Pe. Marcelo Rossi)', 'Dm', 'Tom: Dm
Intro: Dm  C  Bb  Gm  A7

Dm
Cordeiro de Deus que tirais o pecado
Gm  A7  Dm  D7     Gm   C         F
Do mundo, tende piedade, tende piedade,
Bb        Gm     Bb  A7   Dm  A7
Tende piedade, piedade de nós.

Dm
Cordeiro de Deus que tirais o pecado
Gm  A7  Dm  D7     Gm   C         F
Do mundo, tende piedade, tende piedade,
Bb        Gm     Bb  A7   Dm  A7
Tende piedade, piedade de nós.

Dm
Cordeiro de Deus que tirais o pecado
Gm  A7  Dm   D7    Gm   C         F
Do mundo, dai-nos a paz, dai-nos a paz,
Bb        Gm            Bb  A7  Dm
Dai-nos a paz, Senhor, a vossa paz.', 'https://www.youtube.com/watch?v=rUGrfACBO5A', 'Cifra Club — Cordeiro de Deus (que Tirais o Pecado do Mundo), Som da Paz', 'https://www.cifraclub.com.br/som-da-paz/cordeiro-de-deus-que-tirais-o-pecado-do-mundo/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cadff74c-27b3-5c0c-9382-bf6c3cf67132', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'cordeiro', 12, 'afbe2cf5-0383-545c-9303-7f98988ba5de', 'Dm', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('04fe63a3-2507-5091-b54a-b57405920fac', 'Quando Teu Pai Revelou o Segredo a Maria', 'Letra: Dom Carlos Alberto Navarro; Música: Waldeci Farias', 'G', 'Tom: G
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
Pra gerar e formar Cristo em nós.', 'https://www.youtube.com/watch?v=VOrdCFstIN0', 'Cifra Club — Quando Teu Pai Revelou (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/quando-teu-pai-revelou/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a8b3b46a-cabb-538e-84d2-a5b07fd89c94', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'comunhao', 13, '04fe63a3-2507-5091-b54a-b57405920fac', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('17c2d987-662e-54fb-bf1c-046c35e1dbb2', 'Pão da Vida', 'Ministério Príncipe da Paz', 'G', 'Tom: G

G             C9           G
Na comunhão, Jesus se dá no pão
     G        Em          F (D4 D7)
O cordeiro imolado é refeição
 G                 C9          G
Nosso alimento de amor e salvação
     G          Em         F (D4 D7)
Em torno deste altar somos irmãos

[Refrão]
         G             C9            G              (C D)
O pão da vida és Tu, Jesus, o pão do céu   (O pão do céu)
    G           C9            G            F     D7     G
O caminho, a verdade, via de amor, Dom de Deus, nosso redentor

 G              C9           G
Toma e come, isto é Meu corpo
     G        Em          F (D4 D7)
Que do trigo se faz pão, é refeição
 G                C9            G
Na eucaristia o vinho se torna sangue
     G       Em         F (D4 D7)
Verdadeira bebida, nossa Alegria

[Refrão]
         G             C9            G              (C D)
O pão da vida és Tu, Jesus, o pão do céu   (O pão do céu)
    G           C9            G            F     D7     G
O caminho, a verdade, via de amor, Dom de Deus, nosso redentor', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-principe-da-paz/pao-da-vida/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d22919f7-c572-57b1-8242-e0a244de031e', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'comunhao', 14, '17c2d987-662e-54fb-bf1c-046c35e1dbb2', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'Eis o Cordeiro de Deus', 'Marcus Vinícius Lima', 'D', 'Tom: D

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
E nos salvar', 'https://www.youtube.com/watch?v=yFLb-WgR3yg', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/621-eis-o-cordeiro-de-deus') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7404833a-1e97-501c-bdbe-cc3080fd9259', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'comunhao', 15, '8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('d63efa9e-01da-586c-86bb-cd6a7ccb1684', 'Quem Come a Minha Carne e Bebe o Meu Sangue', 'Frei Wanderson Luiz Freitas, O. Carm.', 'G', 'Tom: G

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
É uma lâmpada luzente em meu caminho', 'https://www.youtube.com/watch?v=GRNUS1sxfeA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/quem-come-a-minha-carne-e-bebe-o-meu-sangue/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('60f4edcd-e10a-577a-b58c-ad35b6317ef3', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'comunhao', 16, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('ed908a94-896f-5f8c-939f-6c08d8723b8c', 'Família, Santuário da Vida', 'Glaucio Luiz', 'Em', 'Tom: Em

[Refrão]
  Em             D         Em
Família, Santuário da vida
   G              D      G
Família, criação de Deus
   C        B7         Em  D
Família, igreja doméstica
   C                B7            Em
Família, só com a benção de Deus!

[Estrofe 1]
  C          D          Em
O homem deixará pai e mãe
   C            D    Em
E se unirá à sua mulher
      C          D        Em
E os dois serão uma só carne
      C            D           B7
O que Deus uniu o homem não separe

[Estrofe 2]
      C         D         Em
Como filho, honrar pai e mãe
      C          D     Em
Para ser feliz e muito viver
  C              D       Em
Obedecer, respeitar e amar
  C             D         B7
E na velhice, acolher e cuidar

[Estrofe 3]
      C      D      Em
Como pais, ensinar a amar
   C             D           Em
Saber ouvir, acolher e a conselhar
C          D            Em
Educar com vigor, sem temor
  C             D       B7
Incentivar, abraçar e beijar

[Final]
     F                         C
Eu quero um lar feliz onde eu possa crescer
 G                    D
Com a família amadurecer
F                C
Estudar, me preparar, trabalhar
   G                D
E nova família formar', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/glaucio-luiz/familia-santuario-da-vida/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('afb0c7e0-aece-5181-99b4-f7d782576b76', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'comunhao', 17, 'ed908a94-896f-5f8c-939f-6c08d8723b8c', 'Em', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('d79cb9f5-03af-5684-9103-fb473c9179be', 'Sagrada Família', 'Jonny (Jonny Mendes)', 'G', 'Tom: G
Intro 2x: G  D  C  G  D

G              D       C                     G
Numa humilde família fizestes questão de habitar,
G                 D      C                   G
Viestes trazer nova vida e toda família santificar,
C                          G
Por isso escolhestes Maria e o justo e sereno José,
D               C             G
Que viveram na santidade um lindo amor.

Refrão:
D           G                D                   G
Sagrada família de Nazaré fazei-nos bem fortes no amor e na fé,
D           G               D       G
Abençoai nossas famílias Jesus, Maria e José.
D           G               D       G
Abençoai nossas famílias Jesus, Maria e José.

Passagem: D  C  G  D (2x)
D         C             G         D
Rogai por nós Sagrada Família,
G               D        C                  G
Guardai as nossas famílias e dai-nos a graça da paz,
D         C                  G
Trazei-nos a força e a coragem pra não desanimarmos jamais,
C                     G
Rogai por nós, Maria; rogai por nós, José,
D             C        G
Junto a vosso filho, Jesus.

Refrão:
D           G                D                   G
Sagrada família de Nazaré fazei-nos bem fortes no amor e na fé,
D           G               D       G
Abençoai nossas famílias Jesus, Maria e José.
D           G               D       G
Abençoai nossas famílias Jesus, Maria e José.', 'https://www.youtube.com/watch?v=be3BPvH3pOY', 'Cifra Club — Sagrada Família, Jonny Mendes (letra)', 'https://www.cifraclub.com.br/jonny-mendes/sagrada-familia/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3d61c561-3b62-5902-9d37-78bacf8b995e', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'pos-comunhao', 18, 'd79cb9f5-03af-5684-9103-fb473c9179be', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('20f517ca-70c1-52d4-a67d-6ffe578cd32e', 'Cântico de Simeão', 'Pe. Zezinho', 'D', 'Tom: D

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
Presente já se faz tua libertação.', 'https://www.youtube.com/watch?v=4HBFgi3lL9w', 'O Canto na Missa — Blog do Jura (folhetosdecanto.com)', 'https://www.folhetosdecanto.com/2019/12/cantico-de-simeao.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('899debb1-3e1f-5b5c-875e-ec80c99830b9', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'pos-comunhao', 19, '20f517ca-70c1-52d4-a67d-6ffe578cd32e', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('de780b50-e78f-5f38-883c-0c23000bf630', 'Graças e Louvores', 'Tradicional (Músicas Católicas)', 'Em', 'Tom: Em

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
Vos louve por todos os séculos dos séculos, amém', NULL, 'Cifra Club — Graças e Louvores (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/gracas-e-louvores/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9dcf5d21-67ee-5af2-bbce-1b8972b2fc06', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'pos-comunhao', 20, 'de780b50-e78f-5f38-883c-0c23000bf630', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('33be9652-cbce-53ef-a1dc-2b33fb68c9e5', 'Muito Obrigado, Senhor', 'Pe. José Freitas Campos', 'G', 'Tom: G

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
Livres de toda cobiça', 'https://www.youtube.com/watch?v=Pkusy8f4cEg', 'Universo Litúrgico — Muito Obrigado, Senhor (Coral Palestrina)', 'https://www.universoliturgico.com.br/2010/11/muito-obrigado-senhor-coral-palestrina.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('50e9c95c-4c5d-5ce8-8675-e7de2732b29e', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'pos-comunhao', 21, '33be9652-cbce-53ef-a1dc-2b33fb68c9e5', 'G', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('8a5f2575-d31e-5b3b-aac2-46e4b6ff8e08', 'Sacramento da Comunhão', 'Ana Lúcia, Dalvimar Gallo e Diácono Nelsinho Corrêa', 'D', 'Tom: D

   D9              A/C#          Bm7       Bm7/A
Senhor, quando te vejo no sacramento da comunhão
 G              A9 A/C#    D9   D/F#       G9
Sinto o céu se abrir e uma luz a me atingir
  Em7                    D/F#   G              A4 A
Esfriando minha cabeça e esquentando meu coração
    D                A/C#         Bm7              Bm7/A
Senhor, graças e louvores sejam dados a todo momento
 G                 A9 A/C#         D9   D/F#       G
Quero te louvar na dor, na alegria e no sofrimento
       Em7          A9 A/C#          D9   D/F#   G A/G G G9
E se em meio à tribulação, eu me esquecer de ti
  Em7                           A4  A G/B A/C#
Ilumina minhas trevas com tua luz

 D9       A/C#                  Bm7                Bm7/A
Jesus, fonte de misericórdia que jorra do templo
  Em7   D/F#        A4 A/G
Jesus, o filho da rainha
 F#m  Bb°  Bm7             G7(13) C7(13)
Jesus, rosto divino do homem
   D9   Em7       A9    D9
Jesus, rosto humano de Deus

  G9                        A/G
Chego muitas vezes em tua casa, meu senhor
F#m        F#m7         Bm7      Bm7/A
Triste, abatido, precisando de amor
 Em7                   D9     C7M                D9
Mas depois da comunhão tua casa é meu coração
      Em7         G          A9
Então sinto o céu dentro de mim
       G                            A/G
Não comungo porque mereço, isso eu sei, oh meu senhor
F#m             F#m7    B7(4)   B7
Comungo pois preciso de ti
 Em7                   D9    C7M                   D9
Quando faltei à missa, eu fugia de mim e de ti
     Em7     D7/F# G                   A4 A
Mas agora eu voltei, por favor, aceita-me

 D9       A/C#                  Bm7                   Bm7/A
Jesus, fonte de misericórdia que jorra do templo
  Em7    D/F#        A4 A A/G
Jesus, o filho da rainha
 F#m  Bb°  Bm7              G7(13) C7(13)
Jesus, rosto divino do homem
   D9   Em7       A9    D9
Jesus, rosto humano de Deus', 'https://www.youtube.com/watch?v=1Tj3gzS76W4', 'Cifra Club — Sacramento da Comunhão (Diácono Nelsinho Corrêa)', 'https://www.cifraclub.com.br/diacono-nelsinho-correa/sacramento-da-comunhao/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9bfea305-1642-5572-97db-064b4034b8ce', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'pos-comunhao', 22, '8a5f2575-d31e-5b3b-aac2-46e4b6ff8e08', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('3b657f66-01ab-55df-95b9-5b91756e47ee', 'Oração pela Família', 'Pe. Zezinho', 'D', 'Tom: D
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
Abençoa, Senhor, a minha também.', 'https://www.youtube.com/watch?v=mr1qPTxi0k0', 'Cifra Club — Oração Pela Família, Padre Zezinho', 'https://www.cifraclub.com.br/padre-zezinho/oracao-pela-familia/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('24fc85d3-ee2a-5b7e-8357-a30003c7ee14', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'final', 23, '3b657f66-01ab-55df-95b9-5b91756e47ee', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('be60d47f-1b0d-5b7e-aec3-a3d0f5e710c3', 'Abençoa, Senhor, a Minha Família', 'Vera Lúcia', 'C', 'Tom: C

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
   Em teu infinito coração', 'https://www.youtube.com/watch?v=xciGDFN-JNE', 'Cifra Club', 'https://www.cifraclub.com.br/vera-lucia/abencoa-senhor-a-minha-familia/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b337367a-b96c-5e46-8336-5bda91410092', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'final', 24, 'be60d47f-1b0d-5b7e-aec3-a3d0f5e710c3', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('d14cdcec-4884-548c-80d0-bbf44147134f', 'Família', 'Régis Danese', 'G', 'Tom: G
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

Final: G/F  C/E  G', 'https://www.youtube.com/watch?v=5vULIBk4Be0', 'Louvores Cifrados', 'https://www.louvorescifrados.com.br/2026/11/cifra-familia-regis-danese') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fc6f8638-413c-5d3f-a44a-43ca97fd0285', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'final', 25, 'd14cdcec-4884-548c-80d0-bbf44147134f', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('5a5b03b3-28e4-5b96-9dba-54902becd5f7', 'Família', 'Ministério Restauração da Fé', 'G', 'Tom: G
Intro: G9  D/F#  Am  C  Em  D

[Verso 1]
G              D/F#     Am             C D
Senhor quero pedir tua graça sobre os meus
G                   D/F#
Vem mostrar o teu caminho
        Am C   Em         D
Pra que todos cheguem ao céu
G              D/F#
Salva senhor a minha família
Am                       C       D
Livra-os por teu grande eterno amor
G              D/F#
Salva senhor a minha família
F9            C        Em   D  G
Pois eles pertencem somente a ti

Solo: G  D/F#  Am  C  D
      G  D/F#  Am  C  Em  D

[Verso 2]
G                 D/F#      Am    C     D
Quero consagrar a ti o meu lar e profetizar
            G            D/F#
Eu e minha casa te serviremos
    Am       C         Em     D
Por todos os dias pra sempre amém
G              D/F#
Salva senhor a minha família
Am                       C       D
Livra-os por teu grande eterno amor
G              D/F#
Salva senhor a minha família
F9             C      Em   D       G
Pois eles pertencem somente a ti

( D )
G              D/F#
Salva senhor a minha família
Am                       C       D
Livra-os por teu grande eterno amor
G              D/F#
Salva senhor a minha família
   F           C/E
Pois eles pertencem
Am       G/B
Eles pertencem
Am      G/B     C       D   G
Eles pertencem somente a ti', NULL, 'Cifras.com.br', 'https://www.cifras.com.br/cifra/ministerio-restauracao-da-fe/familia') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('41304cce-ed22-5ad6-a638-837ef0378cae', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'final', 26, '5a5b03b3-28e4-5b96-9dba-54902becd5f7', 'G', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('ff3fb684-ad77-5f3d-81d7-90d1f7b8057a', 'Famílias', 'Jonny (Jonny Mendes)', 'D', 'Tom: D
Intro: D  G/D  A/D (2x)

D                   A9/C#
É lindo ver um lar erguido sobre a rocha
Em          G           A4          A
Amor indissolúvel que o Senhor abençoou
D                       A9/C#
É lindo ver os filhos e os pais na mesma mesa
Em            G         A4             A  (D C# B A)
Na alegria e na tristeza partilhando o mesmo pão

Refrão:
G                      A
A família é o Santuário da Vida
G/B                 A/C#
É a menina dos olhos de Deus
G      A4       D
Abençoa Senhor, Abençoa Senhor
G            A4     A    D
As famílias com a luz do teu amor
G      A4       D
Abençoa Senhor, Abençoa Senhor
G/D       A/D         D
"Eu e minha casa serviremos ao Senhor"

D                         A9/C#
Há famílias que nasceram de uma nova união
Em          G              A4           A
E de coração sincero buscam em Deus restauração
D                A9/C#
Se por nossa fragilidade algo foi quebrado
Em          G       A4           A
Pela Divina Misericórdia seremos restaurados', NULL, 'Música Católica', 'https://www.musicacatolica.com.br/jonny/cifra/jonny-familias/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6a2e2385-0389-587c-b562-29509538afe5', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'final', 27, 'ff3fb684-ad77-5f3d-81d7-90d1f7b8057a', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550'; -- deve dar 28

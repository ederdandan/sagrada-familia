-- Repertório 2027-10-03 — 27º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2027/outubro/2027-10-03.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', '2027-10-03', '19:00', '27º Domingo do Tempo Comum', 'verde', '1ª Leitura: Gn 2,18-24 · Salmo: Sl 127 — refrão: O Senhor te abençoe de Sião, cada dia de tua vida. · 2ª Leitura: Hb 2,9-11 · Evangelho: Mc 10,2-16') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d4c6b7dc-5fce-5369-98d4-3fbf5a5878fe', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'entrada', 0, 'b93250e6-fa29-5323-ad3b-d1ca7ba1edf8', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'Reunidos Aqui', 'Católica Jovem', 'E', 'Tom: E

E
Reunidos aqui
A
Só pra louvar ao Senhor!
B7 E B7
Novamente aqui, em união!
E E7
Algo bom vai acontecer!
A
Algo bom Deus tem para nós!
B7
Reunidos aqui
E A E
Só pra louvar ao Senhor!
B7 E
Reunidos aqui (reunidos aqui)
A
Só pra louvar ao Senhor!
(Só pra louvar ao Senhor)
B7
Novamente aqui (novamente aqui)
E B7
Em união!
E E7
Algo bom vai acontecer!
A
Algo bom Deus tem para nós!
B7
Reunidos aqui (reunidos aqui)
E
Só pra louvar ao Senhor!
A E A E
(Só pra louvar ao Senhor)', 'https://www.youtube.com/watch?v=rjGUnw7Nruk', 'Cifra Club', 'https://www.cifraclub.com.br/catolica-jovem/reunidos-aqui/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('93e8e778-9f41-5a96-b3e9-f57aceeaaf36', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'entrada', 1, '5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b64dd82d-85b3-5933-99c0-1940ae335767', 'Alegres Vamos à Casa do Pai', 'CNBB', 'D', 'Tom: D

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
Da ceia do amor', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/alegres-vamos-casa-do-pai/principal.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('18978d14-9c4c-520a-84d9-9a7b1dea096b', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'entrada', 2, 'b64dd82d-85b3-5933-99c0-1940ae335767', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fc8c9490-1f93-576d-9ce0-3f5e82388689', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1327de70-b032-54cf-bd6b-37196a83f5ab', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5aa75604-d5f0-59d1-8736-145445f5b282', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'oferendas', 5, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7582d07-d637-5c9e-9f57-cfbaadc77db1', 'Bendito Sejas, Senhor Deus', 'Maria de Fátima Oliveira / Giovani Rodrigues', 'Em', 'Tom: Em

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Primeira Parte]
   Em                     B7                              Em
Ó Senhor, neste altar colocamos, com ofertas de pão e de vinho
                       Am              F#7      B7       Em
Alegria, esperança e angústia, que são parte do nosso caminho

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Segunda Parte]
   Em                  B7                         Em
Mesmo quando forçado a partir e deixar sua terra natal
                    Am          F#7       B7      Em
Este povo caminha contigo, com vigor combatendo o mal!

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Terceira Parte]
    Em                     B7                                  Em
Se os estranhos nos vêm perguntar: "povo errante, pra onde tu vais?"
                           Am              F#7       B7      Em
Nós dizemos: "com Deus caminhamos, para o amor, a verdade e a paz!"

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Quarta Parte]
    Em                    B7                              Em
És um Deus peregrino na história, Deus fiel, que caminha à frente
                            Am           F#7         B7     Em
Do teu povo, que luta, à procura do seu chão, com coragem valente

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!', 'https://www.youtube.com/watch?v=WJY495OrqPY', 'Cifra Club', 'https://www.cifraclub.com.br/maria-de-fatima-oliveira-e-giovani-rodrigues/bendito-sejas-senhor-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('436b4ec5-59a1-5651-8f79-39cfbe615ad2', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'oferendas', 6, 'f7582d07-d637-5c9e-9f57-cfbaadc77db1', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1a84d652-941d-52a7-8da4-d7255418fb09', 'As Nossas Mãos Se Abrem', 'José Raimundo Galvão', 'D', 'Tom: D

[Intro] D  Em  F#m7(5-)  G  A

[1ª parte]
    D      Em     Bm
As nossas mãos se abrem
 A                  D
Mesmo na luta e na dor
          Em    F#m
E trazem pão e vinho
 E                 A
Para esperar o Senhor

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém

[2ª parte]
    D      Em       Bm
As nossas mãos se elevam
 A                  D  A
Para num gesto de amor
    D  Em    Bm
Retribuir a vida
  E                     A
Que vem das mãos do Senhor

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém

[Interlúdio] D  Em  F#m7(5-)  G  A

[3ª parte]
    D      Em        Bm
As nossas mãos se encontram
 A                  D
Na mais fraterna união
         Em    Bm
Façamos deste mundo
E                  A
A grande "casa do pão"

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém

[4ª parte]
    D      Em      Bm
As nossas mãos sofridas
     A                D
Nem sempre têm o que dar
             F#m    C#m
Mas vale a própria vida
 E                     B
De quem prossegue a lutar

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém', 'https://www.youtube.com/watch?v=h-QR5H31Rp0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/as-nossas-maos-se-abrem/simplificada/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('81b5d738-9621-5067-b6b7-04d19a1d6fa7', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'oferendas', 7, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('36a61917-0f75-599b-94e6-a44f5d373e50', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e6b1c981-def4-5381-b9dc-e441dcb84afc', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ed908a94-896f-5f8c-939f-6c08d8723b8c', 'Família, Santuário da Vida', 'Glaucio Luiz', 'Em', 'Tom: Em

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
E nova família formar', '', 'Cifra Club', 'https://www.cifraclub.com.br/glaucio-luiz/familia-santuario-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ae0e40af-75de-5a43-93f4-3db93225979d', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'comunhao', 10, 'ed908a94-896f-5f8c-939f-6c08d8723b8c', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1f2de761-5cb0-5a56-8f18-51db3b451974', 'Deixai Vir a Mim as Criancinhas', 'Aldemar Pinheiro', 'C', 'Tom: C

[Intro] C  F9  F°  C9  F9
        C  Am  G  F  G  C

[Primeira Parte]
C
Neste rostinho inocente
F                C
Onde tudo é natural
F             C E/G#  Am
A pureza é constante
F          G      C  G
E o bem supera o mal

C
É um rio cristalino
F               C
Um lírio no lamaçal
F                 C E/G#  Am
É um livro sempre aberto
F         G     C   G
Uma gota de cristal

[Refrão]
C                        F
Deixai vir a mim as criancinhas
                        C
Cristo foi quem disse assim
F                    C E/G#  Am  G/B
D''elas é todo o meu reino
F            G       C  G
Eu as quero junto a mim

[Segunda Parte]
C
É lindo ver uma criança
F                           C
Sorrindo feliz sempre a brincar
F                         C   E/G#  Am
Vivendo o seu mundo encantado
F             G       C  G
Cheio de alegria sem par

C
Crianças são bênçãos de Deus
F                              C
São flores no jardim do nosso lar
F                   C   E/G#  Am  G/B
Tudo de bom Cristo deu para nós
F                    G        C  G
Ser criança é saber viver e amar

[Refrão]
C                        F
Deixai vir a mim as criancinhas
                        C
Cristo foi quem disse assim
F                    C    E/G#  Am  G/B
D''elas é todo o meu reino
F            G       C  G
Eu as quero junto a mim', '', 'Cifra Club', 'https://www.cifraclub.com.br/aldemar-pinheiro/deixai-vir-a-mim-as-criancinhas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ed6baaf-52fd-51d5-8af8-a0c6755349cd', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'comunhao', 11, '1f2de761-5cb0-5a56-8f18-51db3b451974', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6645746b-60ef-59c0-aef8-8ee7c6b2aa37', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'comunhao', 12, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d79cb9f5-03af-5684-9103-fb473c9179be', 'Sagrada Família', 'Jonny (Jonny Mendes)', 'G', 'Tom: G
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
Abençoai nossas famílias Jesus, Maria e José.', 'https://www.youtube.com/watch?v=be3BPvH3pOY', 'Cifra Club — Sagrada Família, Jonny Mendes (letra)', 'https://www.cifraclub.com.br/jonny-mendes/sagrada-familia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('32f9cbe6-5027-5bf5-87b8-fb802147987e', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'pos-comunhao', 13, 'd79cb9f5-03af-5684-9103-fb473c9179be', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6a74511c-b14f-5283-978e-49f820d68835', 'Te Amarei, Senhor', 'Pe. Zezinho', 'G', 'Tom: G

[Intro] G

   G                  C              G
Me chamaste para caminhar na vida contigo
  G                    Em         A7       D   D7
Decidi para sempre seguir-te, não voltar atrás
   G                     C                   G    Em
Me puseste uma brasa no peito, uma flecha na alma
     Am         D                      G
É difícil agora viver sem lembrar-me de ti

    D                     G       Em
Te amarei Senhor, Te amarei, Senhor
         Am
Eu só encontro a paz e a
     D                G
Alegria bem perto de ti

    G                    C                        G
Eu pensei muitas vezes calar e não dar nem resposta
    G                    Em         A7       D   D7
Eu pensei na fuga esconder-me, ir longe de ti
         G                   C                G   Em
Mas tua força venceu e ao final eu fiquei seduzido
      Am              D                      G
E é difícil agora viver sem saudade de ti

     D                   G      Em
Te amarei Senhor, Te amarei Senhor
         Am
Eu só encontro a paz e a
   D                  G
Alegria bem perto de ti

   G                   C                  G
Ó Jesus não me deixe jamais caminhar solitário
       G                 Em         A7     D   D7
Pois conheces a minha fraqueza e o meu coração
      G                 C               G    Em
Vem ensina-me a viver a vida na tua presença
   Am                   D                  G
No amor dos irmãos, na alegria, na paz, na união

      D                   G      Em
Te amarei Senhor, Te amarei Senhor
           Am
   Eu só encontro a paz e a
   D                  G
Alegria bem perto de ti', 'https://www.youtube.com/watch?v=R5qCVNHXqiQ', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/te-amarei-senhor/?instrument=guitar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('448eeece-dd6c-5d60-8ea1-50a3a4d5db77', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'pos-comunhao', 14, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bfaa4863-8813-5245-bf7f-cfa747b5696f', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'pos-comunhao', 15, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7e2a58b2-093b-51a9-bbe7-f4ce7a71b99e', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'final', 16, '3b657f66-01ab-55df-95b9-5b91756e47ee', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f7709739-0a8d-5cf2-86e1-2200fd94c500', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'final', 17, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('030fe572-7fb0-5a6d-b2c2-528607a0022a', 'Virgem do silêncio', 'Pe. Jonas Abib', 'C', 'Tom: C

          C    Em       Dm           G
Vivias sempre silenciosa, ó Maria
         C       Em       Dm               G
Guardavas tudo meditando com muito amor
      C        Em         Dm          G
Jesus que veio nos trazer a Boa Nova
         C Em      Dm                  G
Geraste silenciosamente em teu coração
C   Em                    F      G
No Natal nos trouxestes, entre cantos
      C      Em      F       G     Em       Dm
A alegria de Cristo, Verbo Eterno
C           G    C        Em   Dm G7
Que veio a nós, Teu Jesus
C            Em             F         G
Virgem silenciosa, tu me ensinas silenciar também
C          Em             F        G
Para, no silêncio, Teu menino eu gerar também
C            Em            F            C         Am
Quero só contigo meditar tudo o que a vida me trouxer
Dm             E   Am        Dm    G7   C
Para em meus atos proclamar Cristo Jesus', 'https://www.youtube.com/watch?v=UKG09enKKyA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/virgem-do-silencio/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('273f194a-7c81-574e-b5aa-936fcd9884fb', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'final', 18, '030fe572-7fb0-5a6d-b2c2-528607a0022a', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82'; -- deve dar 19

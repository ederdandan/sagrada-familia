-- Repertório 2029-02-18 — 1º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2029/fevereiro/2029-02-18.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('c6fe130c-4fd4-53e4-96e0-7449997ac7c4', '2029-02-18', '19:00', '1º Domingo da Quaresma', 'roxo', '1ª Leitura: Gn 2,7-9; 3,1-7 · Salmo: Sl 50(51) — refrão: Piedade, ó Senhor, tende piedade, pois pecamos contra vós. · 2ª Leitura: Rm 5,12-19 · Evangelho: Mt 4,1-11') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c2ba18cc-9817-5603-af97-e5b3d72c993e', 'Convertei-vos e crede no Evangelho', 'CNBB', 'D', 'Tom: D

[Refrão]
       D9        Bm7          Em7 A G
Convertei-vos e crede no Evangelho
      D/F#  G   A  A/C# D  (A)
Eis o tempo favorável
       D/F#       Dm7(5-)    Em7   A7
Convertei-vos e crede no Evangelho
      D/F#       G/B A/C#    D9
Eis o tempo favorável

[Estrofe 1]
    F#m7          Bm7        Em7
Tirarei de vós um coração de pedra
     G            A         D
E porei em vós um coração de carne!

[Estrofe 2]
    F#m7            Bm7      Em7
Dar-vos-ei o meu espírito de vida
    G             A           D
Mudarei a escravidão em liberdade!

[Estrofe 3]
Retomai de coração arrependido
Porque Deus é compassivo e indulgente!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/convertei-vos-e-crede-no-evangelho/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1a17012d-bf36-5681-a9f1-2561ce38dda2', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'entrada', 0, 'c2ba18cc-9817-5603-af97-e5b3d72c993e', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('737a09d3-4a7b-520c-9b76-8579a37bd617', 'Senhor, meu Deus, a vós elevo a minha alma', 'Músicas para Missa', 'Am', 'Tom: Am

[Refrão]
Am           Dm           Am   Em
SENHOR MEU DEUS, A VÓS ELEVO A MINHA ALMA!
           Am           Dm           Am   Em
SENHOR MEU DEUS, A VÓS ELEVO A MINHA ALMA!

[Estrofe 1]
Am           Em             Am
MOSTRAI-ME, Ó SENHOR, VOSSOS CAMINHOS,
    Dm                        Am    Em
E FAZEI-ME CONHECER A VOSSA ESTRADA!
         Am         Em           Am
VOSSA VERDADE ME ORIENTE E ME CONDUZA,
       Dm                        Am    Em
PORQUE SOIS O DEUS DA MINHA SALVAÇÃO.

[Refrão]
Am           Dm           Am   Em
SENHOR MEU DEUS, A VÓS ELEVO A MINHA ALMA!

[Estrofe 2]
Am        Em         Am
O SENHOR É PIEDADE E RETIDÃO,
       Dm                        Am    Em
E RECONDUZ AO BOM CAMINHO OS PECADORES.
      Am        Em           Am
ELE DIRIGE OS HUMILDES NA JUSTIÇA,
      Dm                        Am    Em
E AOS POBRES ELE ENSINA O SEU CAMINHO.

[Refrão]
Am           Dm           Am   Em
SENHOR MEU DEUS, A VÓS ELEVO A MINHA ALMA!

[Estrofe 3]
Am           Em          Am
VERDADE E AMOR SÃO OS CAMINHOS DO SENHOR
          Dm                           Am     Em
PARA QUEM GUARDA SUA ALIANÇA E SEUS PRECEITOS.
    Am            Em               Am
O SENHOR SE TORNA ÍNTIMO AOS QUE O TEMEM
       Dm                   Am    Em
E LHES DÁ A CONHECER SUA ALIANÇA.

[Refrão]
Am           Dm           Am   Em
SENHOR MEU DEUS, A VÓS ELEVO A MINHA ALMA!
           Am           Dm           Am   Em
SENHOR MEU DEUS, A VÓS ELEVO A MINHA ALMA!', '', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1397-salmo-24-25-senhor-meu-deus-a-vos-elevo-a-minha-alma-musicas-para-missa', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cf4af358-50ad-5b4d-8c85-7d81cd3fa9e0', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'entrada', 1, '737a09d3-4a7b-520c-9b76-8579a37bd617', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3ebfeffd-74c5-5e81-bbb8-8f84fa9046d9', 'Eis o tempo de conversão', 'Pe. José Weber', 'D', 'Tom: D

[Intro] D  G  A7  D
        Bm  Em7  A7  D
        D7  G  G/A  D9/F#
        Bm  A7(4/9)  A7(9)  D

[Refrão]
D/F#   Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D
Eis o dia da salvação
D/F#       G      A/G      D/F#
Ao Pai voltemos, juntos andemos
Bm     Em7      A7    D
Eis o tempo de conversão!
D/F#   Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D
Eis o dia da salvação
D/F#       G      A/G      D/F#
Ao Pai voltemos, juntos andemos
Bm     Em7      A7    D
Eis o tempo de conversão!

[Primeira Parte]
      D/F#         Am
Os caminhos do Senhor
     B7            Em
São verdade, são amor
     Em/D         A/C#
Dirigi os passos meus
          A          D
Em vós espero, ó Senhor!
      D/F#         Dm7
Ele guia ao bom caminho
        D#°           Em
Quem errou e quer voltar
       Em7         A/C#
Ele é bom, fiel e justo
     A              D
Ele busca e vem salvar

[Refrão]
D/F#   Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D
Eis o dia da salvação
 D/F#      G      A4       Bm
Ao Pai voltemos, juntos andemos
Bm/E   A4       A7     D
Eis o tempo de conversão!

[Segunda Parte]
     D/F#
Viverei com o Senhor
    B7          Em
Ele é o meu sustento
       Em7         A/C#
Eu confio, mesmo quando
       A              D
Minha dor não mais aguento
       D/F#          Cº
Tem valor aos olhos seus
        B7           Em
Meu sofrer e meu morrer
      Em/D        A/C#
Libertai o vosso servo
     A         D
E fazei-o reviver!

[Refrão]
D      Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D/F#
Eis o dia da salvação
D7         G      Em       A
Ao Pai voltemos, juntos andemos
D      G        A7    D
Eis o tempo de conversão!', 'https://www.youtube.com/watch?v=qswIiK_eTOQ', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eis-o-tempo-de-conversao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('495ec670-2159-5c6d-991f-fb5b2e3c4030', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'entrada', 2, '3ebfeffd-74c5-5e81-bbb8-8f84fa9046d9', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ede9e375-75c2-5b5d-ae74-9c593cd3ff1f', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1ba87e76-413d-5697-8002-5444bb787af5', 'A Mesa Santa', 'Pe. Almir G. dos Reis', 'A', 'Tom: A

[Intro] D  E  F#m  C#m  D  E7  A

[Estrofe 1]
     A        F#m             C#m
A mesa santa que preparamos
              D       E        A
Mãos que se elevam a Ti, ó Senhor
          F#m               C#m
O pão e o vinho, frutos da Terra
         D        G#       C#
Duro trabalho, carinho e amor

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor

[Estrofe 2]
          F#m          C#m
Flores, espinhos, dor e alegria
             D       E         A
Pais, mães e filhos diante do altar
         F#m           C#m
A nossa oferta em nova festa
         D           G#          C#
A nossa dor vem, Senhor, transformar

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor

[Estrofe 3]
       F#m          C#m
A vida nova, nova família
          D       E         A
Que celebramos aqui tem lugar
     F#m            C#m
Tua bondade vem com fartura
        D     G#         C#
É só saber reunir, partilhar

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor

[Estrofe 4]
     A        F#m             C#m
E nós, unidos, participamos
              D       E        A
Da construção de um mundo melhor
          F#m               C#m
Com os dons colhidos que apresentamos
         D        G#       C#
Bendito seja Deus Pai criador

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor', 'https://www.youtube.com/watch?v=uHYB5oQTco8', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/a-mesa-santa-que-preparamos-845/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a6769b8c-0eb4-5a27-a150-e98e9fef6737', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'oferendas', 4, '1ba87e76-413d-5697-8002-5444bb787af5', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('68d128ae-768b-5fa2-ab94-01ffcb5a7e8c', 'Nossa Oferta na Trindade Santa', 'Coral Palestrina', 'F', 'Tom: F

[Estrofe 1]
F                    Gm
Quando esse tudo era nada
     C            F
Só três Pessoas havia
  Dm         Gm
Numa comunicação de amor
     C7          F       F7
Em total e perfeita harmonia
Bb                F
Uma doou-se na Criação
   Gm                    F
A outra doou-se na Encarnação
     Bb          F                 Gm
E a terceira se doa e trabalha na Igreja
     C           F
Por nossa santificação

[Refrão]
       Bb
Nossa oferta, na Trindade Santa
                             F
De nossas vidas, talentos e bens
   Dm                         C
Apresentemos, pra que as consagrem
              Bb       C       F
Pai, Filho e Espírito Santo. Amém
         Bb
Nossa oferta, na Trindade Santa
                             F
De nossas vidas, talentos e bens
      Dm               G
Ofereçamos em nome do Pai
               C7              F
Do Filho e do Espírito Santo. Amém

[Estrofe 2]
  F                Gm
Temos que ser solidários
C                  F
Saber nossos bens partilhar
Dm                   Gm
Tal qual o amor Trinitário
C                  F
Que se doa no comunicar
  Bb              F
O Pai doou-se no Filho
   Gm             F
O Filho se deu a nós por amor
Bb              F                 Gm
E ao Espírito Santo no Pai e no Filho
     C               F
Prestemos o nosso louvor', 'https://www.youtube.com/watch?v=Ws240tNo6Ks', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/06/nossa-oferta-na-trindade-coral.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('687b0c23-5b5c-5fc0-8287-7f66e7113b24', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'oferendas', 5, '68d128ae-768b-5fa2-ab94-01ffcb5a7e8c', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('090685b7-0154-557a-8fab-e31d6f311bc2', 'Senhor, Recebe a Nossa Oferta', 'Américo Soares Fonseca', 'E', 'Tom: E

[Intro] E  B7  F#m  B7  E  A  E  B7  E

[Refrão]
B7        E                                B7
Senhor recebe a nossa oferta
                     F#m        B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E          B7     E
Venha, oh Senhor, nos renovar

[Estrofe 1]
            E
1. Da terra brotou o trigo
                                                      B7
Das mãos do homem veio o pão
Trazemos os frutos da vida
                                             E
Com fé e amor no coração

[Refrão]
B7      E                                  B7
   Senhor recebe a nossa oferta
                   F#m          B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E           B7     E
Venha, oh Senhor, nos renovar

[Estrofe 2]
              E
2. Da vinha colhemos as uvas
                                                   B7
Que se transformaram em vinho
Ofertamos nossas vidas
                                               E
Vem conduzir nosso caminho

[Refrão]
B7       E                                  B7
   Senhor recebe a nossa oferta
                    F#m         B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E           B7     E
Venha, oh Senhor, nos renovar

[Estrofe 3]
              E
3. Neste tempo de esperança
                                              B7
Preparamos nosso coração
Esperamos tua chegada
                                       E
Com amor e conversão

[Refrão]
B7       E                                  B7
   Senhor recebe a nossa oferta
                    F#m         B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E           B7     E
Venha, oh Senhor, nos renovar

[Estrofe 4]
              E
4. Recebe, Senhor, nossas lutas
                                                  B7
Nosso trabalho e nosso amor
Que o pão e o vinho ofertados
                                            E
Sejam sinais do teu amor

[Refrão]
Senhor recebe a nossa oferta
O pão e o vinho sobre o altar
Vigilantes te esperamos
Venha, oh Senhor, nos renovar', 'https://www.youtube.com/watch?v=hfSzHaa5uWM', 'YouTube — descrição do vídeo', 'https://www.youtube.com/watch?v=hfSzHaa5uWM', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('807c84ae-1723-5c31-9bf5-b5e1ac531b12', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'oferendas', 6, '090685b7-0154-557a-8fab-e31d6f311bc2', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('caece1b9-78b5-57e0-8631-0b692ecbd351', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('70403c1b-a47e-5f49-8cf4-2609932010f5', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('57e76463-b3c7-597d-a049-7ade2bba8c19', 'Provai e vede quão suave é o Senhor', 'Flávio Cardoso Matias', 'C', 'Tom: C

[Refrão]
         C           F          C (C4 C)
Provai e vede quão suave é o Senhor!
         F            G          C F/G
Provai e vede quão suave é o Senhor!

[Estrofe 1]
      C           C/E            F   (F4 F)
Bendirei o Senhor Deus em todo o tempo
       C           F               G
Seu louvor estará sempre em minha boca
       F         E7       Am  Am/G
Minha alma se gloria no Senhor
    D7         C/E   D/F#   G7
Que ouçam os humildes e se alegrem!
( G/F  Em7  G/D )

[Estrofe 2]
  C            C/E           F  (F4 F)
Comigo engrandecei ao Senhor Deus
     C           F           G
Exaltemos todos juntos o seu nome!
          F              E7            Am Am/G
Todas às vezes que o busquei, ele me ouviu
     D7         C/E  D/F#   G7
E de todos os temores me livrou
( G/F  Em7  G/D )

[Estrofe 3]
       C         C/E       F    (F4 F)
Contemplai a sua face e alegrai-vos
        C              F          G
E vosso rosto não se cubra de vergonha!
         F            E7            Am  Am/G
Este infeliz gritou a Deus, e foi ouvido
       D7         C/E    D/F#   G7
E o Senhor o libertou de toda angústia
( G/F  Em7  G/D )

[Estrofe 4]
  C         C/E           F (F4 F)
O anjo do Senhor vem acampar
     C              F         G
Ao redor dos que o temem, e os salva
         F            E7         Am Am/G
Provai e vede quão suave é o Senhor!
        D7            C/E   D/F#  G7
Feliz o homem que tem nele o seu refúgio!
( G/F  Em7  G/D )', '', 'Cifra Club', 'https://www.cifraclub.com.br/flavio-cardoso-matias/provai-e-vede-quao-suave-e-o-senhor-salmo-33-34-melodia-flavio-cardoso/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dd4b6abe-bf5c-59d3-b444-f64656c7497e', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'comunhao', 9, '57e76463-b3c7-597d-a049-7ade2bba8c19', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d5a2ecd5-7308-5eef-b9e4-0332d130b8d3', 'A Quem Iremos, Senhor?', 'Pe. José Weber', 'E', 'Tom: E

[Refrão]
  E     C#m      A
A QUEM IREMOS, SENHOR?
  F#m   B        B7
A QUEM IREMOS, SENHOR?
   E         C#7             F#m
SÓ TU TENS PALAVRAS DE VIDA ETERNA!
   B7         F#m7     B7    E
SÓ TU TENS PALAVRAS DE VIDA ETERNA! (BIS)

[Estrofe 1]
        E            B            F#m
1. BENDIREI O SENHOR DEUS EM TODO TEMPO,
       F#m6       B               E
SEU LOUVOR ESTARÁ SEMPRE EM MINHA BOCA.
      E          B        F#m
MINHA ALMA SE GLORIA NO SENHOR,
    A          B7           E
QUE OUÇAM OS HUMILDES E SE ALEGREM!

[Estrofe 2]
     E            B             F#m
2. COMIGO ENGRANDECEI AO SENHOR DEUS,
    F#m6        B            E
EXALTEMOS TODOS JUNTOS O SEU NOME!
         E              B              F#m
TODAS AS VEZES QUE O BUSQUEI, ELE ME OUVIU,
     A          B7         E
E DE TODOS OS TEMORES ME LIVROU.

[Estrofe 3]
         E          B         F#m
3. CONTEMPLAI A SUA FACE E ALEGRAI-VOS,
        F#m6         B           E
E VOSSO ROSTO NÃO SE CUBRA DE VERGONHA!
         E            B             F#m
ESTE INFELIZ GRITOU A DEUS, E FOI OUVIDO,
      A           B7            E
E O SENHOR O LIBERTOU DE TODA ANGÚSTIA.

[Estrofe 4]
          E             B       F#m
4. QUAL O HOMEM QUE NÃO AMA SUA VIDA,
     F#m6        B            E
PROCURANDO SER FELIZ TODOS OS DIAS?
 E           B            F#m
AFASTA-TE DO MAL E FAZE O BEM!
          A             B7           E
PROCURA A PAZ E VAI COM ELA EM SEU CAMINHO!', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/a-quem-iremos-senhor-jose-weber/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('24d779c4-0fcb-5467-b5f1-b3c2f00fa04d', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'comunhao', 10, 'd5a2ecd5-7308-5eef-b9e4-0332d130b8d3', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('009fa39d-406b-5449-89c6-26379032d2bc', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'comunhao', 11, 'ee031d8e-76d4-5b48-bae2-ddef3c64f030', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6660010f-b616-5b2c-8ec5-4db5e7f3c6ff', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'pos-comunhao', 12, 'f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4efe8dcf-5915-5227-83c9-6ec606335f5d', 'Misericórdia, ó Senhor, pois pecamos', 'Salmodiai ao nosso Deus', 'C', 'Tom: C

[Intro]
C9  G/B  Am  A7
Dm  F  G

[Refrão]
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 1]
Gm                     Dm
TENDE PIEDADE, Ó MEU DEUS, MISERICÓRDIA!
G                       C9             G/B
NA IMENSIDÃO DE VOSSO AMOR, PURIFICAI-ME!
Am7              Dm
LAVAI-ME TODO INTEIRO DO PECADO,
G                 F             C9    G
E APAGAI COMPLETAMENTE A MINHA CULPA!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 2]
Gm                    Dm
EU RECONHEÇO TODA A MINHA INIQÜIDADE,
G                  C9                  G/B
O MEU PECADO ESTÁ SEMPRE À MINHA FRENTE.
Am7                        Dm
FOI CONTRA VÓS, SÓ CONTRA VÓS, QUE EU PEQUEI,
G                  F              C9    G
PRATIQUEI O QUE É MAU AOS VOSSOS OLHOS!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 3]
Gm                    Dm
CRIAI EM MIM UM CORAÇÃO QUE SEJA PURO,
G                    C9            G/B
DAI-ME DE NOVO UM ESPÍRITO DECIDIDO.
Am7                   Dm
Ó SENHOR, NÃO ME AFASTEIS DE VOSSA FACE,
G                      F             C9     G
NEM RETIREIS DE MIM O VOSSO SANTO ESPÍRITO!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 4]
Gm                    Dm
DAI-ME DE NOVO A ALEGRIA DE SER SALVO
G                     C9             G/B
E CONFIRMAI-ME COM ESPÍRITO GENEROSO!
Am7                    Dm
ABRI MEUS LÁBIOS, Ó SENHOR, PARA CANTAR,
G                    F           C9  G
E MINHA BOCA ANUNCIARÁ VOSSO LOUVOR!

[Refrão]
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!', 'https://www.youtube.com/watch?v=wKxwgzvnvvM', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1957-salmo-50-51-misericordia-o-senhor-pois-pecamos-salmodiai-ao-nosso-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8e5a2859-e991-5c6a-8f5a-48fa71def17a', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'pos-comunhao', 13, '4efe8dcf-5915-5227-83c9-6ec606335f5d', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c01bd4d3-f9cd-5a3c-8765-6ea5814b7440', 'Perdoa-me', 'Comunidade Católica Shalom', 'E', 'Tom: E

[Intro] E  B/D#  F#m7  E
        B/D#  E  B/D#  C#m
        B/D#  F#m7  E9

[Primeira Parte]
E9             B/D#       E9
Senhor, que Te deixaste ferir
E/G#    A      A/C#      E9
Do Teu sangue vem a paz!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 1]
C#m7    B/D#    E4  E
Kyrie eleison
E       B/D#  C#m  B  A
Kyrie eleison
B/D#  E  F#m7  E/G#  A9
Kyrie eleison
C#m7  B  E9
Ooooo

[Segunda Parte]
E9             B/D#       E9
Oh Cristo, elevado na cruz
E/G#    A9     A/C#      E9
És amigo do pecador!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 2]
C#m7    B/D#    E4  E
Christe eleison
E       B/D#  C#m  B  A
Christe eleison
B/D#  E  F#m7  E/G#  A9
Christe eleison
C#m7  B  E9
Ooooo

[Terceira Parte]
E9             B/D#       E9
Senhor, da morte, vencedor
E/G#    A9     A/C#      E9
Verdadeiro Filho de Deus!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 1]
C#m7    B/D#    E4  E
Kyrie eleison
E       B/D#  C#m  B  A
Kyrie eleison
B/D#  E  F#m7  E/G#  A9
Kyrie eleison
C#m7  B  E9
Ooooo

[Final]
C#m7  B  E9
C#m7  B  E9', 'https://www.youtube.com/watch?v=pIN2AxACA5E', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2013/09/perdoa-me-comunidade-shalom.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5b83b790-926d-5d32-9883-eb341dc4ef65', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'pos-comunhao', 14, 'c01bd4d3-f9cd-5a3c-8765-6ea5814b7440', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e90e34d9-7378-553a-9e0f-282a5dc5b91b', 'Maria, Mãe da Igreja', 'Rafael Porto', 'G', 'Tom: G

[Intro] G  D/F#  C  D

[Estrofe 1]
G             D     C          G
Mãe do novo Homem, mãe da Salvação
   C           G          Am         D
Maria mãe da Igreja, para nós intercessão.

[Estrofe 2]
G           D      C            G
Virgem concebida, Mãe do meu Senhor,
 C          G         Am            F       D
Mãe do meu Salvador, Jesus meu Redentor.

[Estrofe 3]
  G        D/F#      Em       Bm
Maria nossa Mãe, o caminho a Jesus,
     C      G/B         Am           D
Me ajuda a seguir, no caminho para o Céu

[Refrão]
G                  D               C         G
Jesus foi que nos disse: " Filho, eis a tua Mãe.
   C              G           Am             D
Mulher eis o teu Filho, permanecei com esse Amor.

[Estrofe 2]
G           D      C            G
Virgem concebida, Mãe do meu Senhor,
 C          G         Am           F     D
Mãe do meu Salvador, Jesus meu Redentor.

[Estrofe 3]
 G         D/F#      Em       Bm
Maria nossa Mãe, o caminho a Jesus,
   C        G/B        Am            D
Me ajuda a seguir, no caminho para o Céu

[Refrão]
G                  D               C         G
Jesus foi que nos disse: " Filho, eis a tua Mãe.
   C              G           Am             D
Mulher eis o teu Filho, permanecei com esse Amor.', '', 'Cifra Club', 'https://www.cifraclub.com.br/rafael-porto/maria-mae-da-igreja/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('16cdd9fa-bc02-53cf-aad0-a23976f56acf', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'final', 15, 'e90e34d9-7378-553a-9e0f-282a5dc5b91b', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e2815758-cb8c-5149-b926-d11edeebfb20', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'final', 16, '030fe572-7fb0-5a6d-b2c2-528607a0022a', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1c28f26d-4a61-5f12-b84e-e3abaa0d8481', 'Hino a Sete Dores da Santíssima Virgem Maria', 'Tradicional', 'D', 'Tom: D

[Estrofe 1]
                   D       Bm
1. Ó Mãe dolorosa,
     Em       A7
que aflita chorais
  Em         A
repleta de angústias,
   Em A    D
bendita sejais.
   D       Bm
Bendita sejais,
  Em        A7
Senhora das Dores
  Em         A
ouvi nossos rogos,
    G   A   D
Mãe dos pecadores!

[Estrofe 2]
     D          Bm
2. A voz de Simeão
   Em         A7
no templo escutais
   Em       A
cruéis profecias,
   Em A    D
bendita sejais.

[Estrofe 3]
     D            Bm
3. O céu manda um anjo
   Em         A7
dizer que fujais
   Em        A
da fúria de Herodes,
   Em A    D
bendita sejais.

[Estrofe 4]
      D        Bm
4. Voltando do templo,
   Em       A7
Jesus não achais
    Em      A
que susto sofrestes,
   Em A    D
bendita sejais.

[Estrofe 5]
     D       Bm
5. Que dor invisível
    Em        A
quando o encontrais
    Em        A
com a cruz às costas,
   Em A    D
bendita sejais.

[Estrofe 6]
      D         Bm
6. A dor ainda cresce
   Em       A7
quando contemplais
   Em      A
Jesus expirando,
   Em A    D
bendita sejais.

[Estrofe 7]
      D       Bm
7. No vosso regaço,
    Em        A7
seu corpo abrigais
    Em      A
com ele abraçada,
   Em A    D
bendita sejais.

[Estrofe 8 — só na letra da fonte, sem acordes; mesma melodia das estrofes anteriores]
8. Sem filho e tal filho
então suportais, cruel solidão,
bendita sejais.', 'https://www.youtube.com/watch?v=1wMtJFRyACE', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/hino-a-sete-dores-da-santissima/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5a19a9d0-344e-5117-b64a-a7567fd61d0b', 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4', 'final', 17, '1c28f26d-4a61-5f12-b84e-e3abaa0d8481', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c6fe130c-4fd4-53e4-96e0-7449997ac7c4'; -- deve dar 18

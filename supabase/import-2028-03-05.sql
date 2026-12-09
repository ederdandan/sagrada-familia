-- Repertório 2028-03-05 — 1º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2028/marco/2028-03-05.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('160f2160-67e2-5413-aae2-1a6ca2ca7f53', '2028-03-05', '19:00', '1º Domingo da Quaresma', 'roxo', '1ª Leitura: Dt 26,4-10 · Salmo: Sl 90(91) — refrão: Em minhas dores, ó Senhor, permanecei junto de mim! · 2ª Leitura: Rm 10,8-13 · Evangelho: Lc 4,1-13') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0d2a7852-93b2-509f-a385-20d0cb718969', 'Eis o Tempo de Conversão', 'Pe. José Weber', 'D', 'Tom: D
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
Eis o tempo de conversão!', 'https://www.youtube.com/watch?v=oRXYKTxPSnw', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eis-o-tempo-de-conversao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('37417280-41d5-5aea-b4e0-b088ea11e3eb', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'entrada', 0, '0d2a7852-93b2-509f-a385-20d0cb718969', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('daf32ec9-b60b-5c7a-b1dc-2f2fe36d7cbc', 'Convertei-vos, Voltai a Mim!', 'Pe. Ney Brasil Pereira', 'D', 'Tom: D

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!

[Verso 1]
   Bm           A              D
A morte do pecador não me compraz
      Bm         Em             F#m
Mas a sua conversão traz-me alegria
     D           Bm           F#m
Afastai-vos do caminho que seguis
 D6     G         Em7        A    Am A7
Porque hás de perecer, ó Israel!

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!

[Verso 2]
     Bm            A           D
Não mais te mostrarei o meu furor
    Bm         Em            F#m
Israel não é eterno o meu rancor
     D           Bm         F#m
Reconhece tão somente a tua falta:
D6  G              Em7            A     Am A7
Infiel foste ao Senhor que é teu Deus!

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!

[Verso 3]
    Bm           A        D
Eu vos reconduzirei até Sião
          Bm              Em      F#m
Tereis pastores segundo o meu coração
      D           Bm         F#m
E, então, derramarei o meu espírito
D6     G         Em7           A    Am A7
Sobre cada um de vós o infundirei!

[Refrão]
       D   G             D
Convertei-vos, voltai a mim
           G    F#m
E eu voltarei a vós
   Am  D           G  F#m
Renunciai a vossos ídolos
 G    F#m  G         D
Convertei-vos e vivereis!', 'https://www.youtube.com/watch?v=8DPnjnaQPec', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/convertei-vos-voltai-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dc5a7c2e-4473-56e1-87e9-6558869b6ccc', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'entrada', 1, 'daf32ec9-b60b-5c7a-b1dc-2f2fe36d7cbc', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c5aae7e7-4488-57e9-9da5-0457c9d4343b', 'Volta, meu povo, ao teu Senhor', 'Pe. José Weber', 'C', 'Tom: C
[Intro] Am  Dm  G  C  Am  Dm  G

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)
( Dm  G7  C )

[Estrofe 1]
Am        Em Am
1. Se confessas teu pecado
G            Am
Ele é justo e compassivo
F
Cantarás purificado
Dm                 G7
Os louvores do Deus vivo

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)

[Estrofe 2]
Am           Em  Am
2. Nossas vidas tão dispersas
G            Am
Nosso Deus as juntará
F
E seremos novo povo
Dm                 G7
Ele nos renovará

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)

[Estrofe 3]
Am           Em  Am
3. Se voltares ao Senhor
G            Am
Ele a ti se voltará
F
Pois imenso é seu amor
Dm                 G7
E jamais se acabará

[Refrão]
C          F        G    C
Volta, meu povo, ao teu Senhor
Em    Am      B7  Em
E exultará teu coração
C     F      G    C
Ele será teu condutor
Am     Dm        G7    C
Tua esperança de salvação (bis)', 'https://www.youtube.com/watch?v=f2UU8uceGQo', 'Cifra Club', 'https://www.cifraclub.com.br/cf-2014/volta-meu-povo-ao-teu-senhor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f28e6168-9ad6-5583-a4af-48b812fc9a3d', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'entrada', 2, 'c5aae7e7-4488-57e9-9da5-0457c9d4343b', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('df577411-f8ea-5292-9719-081bde87fb87', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('626f4000-536b-5ad0-8350-ac68b2475656', 'Escuta, Senhor, a Voz do Povo Teu', 'Frei Telles Ramon / Fr. Wanderson Luiz Freitas', 'Em', 'Tom: Em
[Intro] Em  C  G  D/F#  F  Em  Bm  Em

[Refrão]
  Em        C     D7          G       Am       D7        B7   E7
Escuta, Senhor, a voz do povo teu / E dá-nos a tua salvação!
      Am      B7          Em           Am      B7          Em
Que Cristo Jesus nos prometeu! / Que Cristo Jesus nos prometeu!

[Estrofe 1]
D7                  G      D7               G
Como outrora nossos pais / conduziste à boa terra
Am                   Em    B7                    Em
vem, conduz a tua Igreja / que caminha e em ti espera
C                   F#7      B7                Em
Tua esperança nós vivemos, / pois não é uma quimera

[Refrão]

[Estrofe 2]
D7               G      D7              G
Se nos falta tua luz, / na penumbra andaremos
Am                   Em      B7                    Em
Nossas vidas transformadas / por tua Páscoa nós queremos
C                    F#7   B7               Em
e a morte, o mal e a dor / para sempre venceremos

[Refrão]

[Estrofe 3]
D7              G       D7                G
À verdade que liberta / vem conduz, ó Justiceiro
Am            Em     B7            Em
O abismo do pecado / é o nosso cativeiro
C                  F#7     B7             Em
Mas em tua Palavra temos / o refúgio verdadeiro

[Refrão]

[Estrofe 4]
D7                     G      D7                  G
Eis que estamos nesses dias / de provarmos teu perdão
Am                Em      B7                Em
Nossas culpas tu apagas / e nos tiras da prisão
C                 F#7     B7             Em
Teu amor nós cantaremos / em eterna gratidão

[Refrão]

( Am  Em  Bm  Em )', 'https://www.youtube.com/watch?v=aZAxR6y6t20', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/escuta-senhor-a-voz-do-povo-teu/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('90500e1e-aa77-542f-99ef-b252a5516a1b', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'oferendas', 4, '626f4000-536b-5ad0-8350-ac68b2475656', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('534df3df-7a49-5a44-acfc-ada386e6869f', 'Nossos Dons Apresentamos', 'Frei José Moacyr Cadenassi / Adenor Leonardo Terra', 'Dm', 'Tom: Dm
[Intro] Dm  G  Dm  Am  Dm Em  Dm  G Dm

        Dm    G    Dm
Nossos dons apresentamos
           Em     Am
Em memória do Cordeiro
    G    Dm         G
Revivemos os seus passos
        Dm   Am   Dm
Somos povo caminheiro

           F    C    Dm
Eis que o novo nascimento
     G       Dm
Da humana criatura
    F      C     Dm
É sinal da Páscoa nova
      G        Dm/A  Am
Nesta mesa já fulgura!

Dm            G    Dm
É feliz quem persevera
      Em           Am
Na justiça e na verdade
G             Dm    G
Espalhando o bom perfume
       Dm       Am   Dm
E o frescor da caridade!

        Dm    G       Dm
Nossa terra, grande ventre!
      Em        Am
É o lugar da esperança
        G    Dm    G
Somos todos cultivados
     Dm   Am   Dm
No jardim da Aliança!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/nossos-dons-apresentamos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dd4563d1-2efd-52ef-84ee-5047831bc449', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'oferendas', 5, '534df3df-7a49-5a44-acfc-ada386e6869f', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0cb762b3-78b7-5b14-916c-77fd6ea8cb0f', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'oferendas', 6, '94b44318-4e18-5991-ab22-8f75bff71a69', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f82c3fee-042b-5cb5-8af9-50c662123abe', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7203b89e-2709-5835-a7a9-7e90d46ed51d', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('39e334a4-3f08-5d1a-8262-62731e2b622e', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'comunhao', 9, 'be555271-7c0b-5e32-a1cf-4f51b46088ca', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('deaecefb-7a24-553f-ab00-4d8dc6398ad1', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'comunhao', 10, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('61ea98c4-8c8d-52a2-84af-c02567e3e04f', 'Mesa da Partilha', 'Alex N. Luz', 'Bb', 'Tom: Bb
[Intro]
 Cm7  Bb  F/A  Gm7
 Eb  F4  F  Bb

[Primeira Parte]
Bb             F/A        Gm7  Dm7
Quando na última ceia, Jesus abençoou o pão
Eb              F4     F
Deu graças e o partiu
Bb               F/A          Gm7  Eb
Distribuiu aos apóstolos e dessa forma
Cm7              F4     F
A Eucaristia instituiu

[Segunda Parte]
Bb                    F/A
Ele se tornou o alimento santo
Gm                   Dm
Que nos traz a união
Eb                  Bb
Seu corpo e seu sangue
Cm7             F4     Bb
Nos levam à salvação

[Refrão]
Bb                Dm                 Eb
"Tomai e comei, pois este é o meu corpo..."
Bb/D      Cm7  F4     Bb
Recebeis
F4     Bb
"Tomai e bebei, pois este é meu sangue que derramei."
Dm                         Eb
Para limpar o mundo de todo o pecado
Bb/D          Cm7        F4     Bb
"Até o fim dos tempos, assim vós fareis."

[Interlúdio]
 Bb  Gm  Dm
 Eb  Bb/D  Cm7
 F4  Bb

[Terceira Parte]
Bb                    F/A
Aumenta nossa fé e nossa esperança
Gm                    Dm
Pela Santa Comunhão
Eb                 Dm              Gm
Desta forma repetimos a partilha de amor
Cm7                          Eb
Comungando o corpo e o sangue de Jesus Cristo
F4           Bb
O nosso Senhor

[Refrão]
Bb                Dm                 Eb
"Tomai e comei, pois este é o meu corpo..."
Bb/D      Cm7  F4     Bb
Recebeis
F4     Bb
"Tomai e bebei, pois este é meu sangue que derramei."
Dm                         Eb
Para limpar o mundo de todo o pecado
Bb/D          Cm7        F4     Bb
"Até o fim dos tempos, assim vós fareis."

[Ponte]
Bb          Gm          Dm  Eb
Com reverência, alegria e humildade
Dm              Bb/D       Cm7       F4     Bb
Para que um dia possamos contemplar a sua face
Eb          Bb/D       Eb       F4     Bb
E Contigo viver, o seu amor

[Final]
F/A       Gm       Eb  Bb/D
Sua Santa Eucaristia
Cm7              Gm       Eb  Bb/D
Partilharemos, ó Senhor
 Cm7  F4  Bb

[Final Instrumental]
 F/A  Gm
 Eb  F4
 Bb4  Bb', '', 'Cifra Club', 'https://www.cifraclub.com.br/alex-n-luz/mesa-da-partilha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d9d32951-4ad7-51fb-ac9b-407b0e8dcf05', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'comunhao', 11, '61ea98c4-8c8d-52a2-84af-c02567e3e04f', 'Bb', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e005a9b4-6be9-5007-87e4-d14b43f456e8', 'Criai em Mim um Coração que Seja Puro', 'Carlos Tocco e Paulinho de Jesus (Canção Nova)', 'C', 'Tom: C
[Intro] A9  Am  A4  Am  Dm7  D9(7)  A4/D  Am/D  G4  G5  Dm/G  C5  C  Bm7  E7

A9            Am               Dm7             Dm7/C
Criai em mim um coração que seja puro
G4              G                C     Bm7  E7
Dai-me de novo um espírito  decidido
A9            Am               Dm7             Dm7/C
Ó Senhor, não me afasteis de Vossa face
G4          G                    C       G4          G
Nem retireis de mim o vosso Santo Espírito

   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro
   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro

A9              Am           Dm7          Dm7/C
Dai-me de novo a alegria de ser salvo
G4           G                         C     Bm7  E7
E confirmai-me com um espírito generoso
A9        Am             Dm7                 Dm7/C
Ensinarei vosso caminho aos transviados
G4        G                C        G4    G
E para vós se voltarão os pecadores

   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro
   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro

       Am              A4          Bm7  E7
Da morte como pena libertai-me
    G4                   G               C         C5
E minha língua exaltará vossa justiça
F9               F                   C/E
Abre meus lábios, ó Senhor
               Dm               Dm7/C        G4  G  E
E minha boca anunciará vosso louvor!

[Solo] A9  Am  A4  Am  Dm7  D9(7)  A4/D  Am/D  G4  G5  Dm/G  C5  C  Bm7  E7
A9  D4  Dm  D5(9)  D5  Am/D  G4  G  G6  G7 C5  C  G  G9  G

  C5           Em             Dm7              G4  G
Criai em mim um coração que seja  puro
  C5           Em             Dm7              G4  G
Criai em mim um coração que seja  puro

[Final] C5  C  C9  C  C5', 'https://www.youtube.com/watch?v=3OcXKArnJJ4', 'YouTube — descrição do vídeo (Canção Nova)', 'https://www.youtube.com/watch?v=3OcXKArnJJ4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cf96ab45-5930-5405-ae03-f3e27ecf1dbc', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'pos-comunhao', 12, 'e005a9b4-6be9-5007-87e4-d14b43f456e8', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('89bcd6a8-fff9-54d6-bf2f-6c58cef9c69a', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'pos-comunhao', 13, 'f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d2e0308c-df53-525a-9886-3761093c4940', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'pos-comunhao', 14, '4efe8dcf-5915-5227-83c9-6ec606335f5d', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5527bd6e-919c-5dc1-91fb-d5be8f8a6aef', 'Nossa Glória é a Cruz', 'Pe. José Weber', 'Am', 'Tom: Am

[Intro] Am  Dm  E

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus

Estrofe 1:
Dm        Am
Nós devemos gloriarmos
G           C
Nesta cruz de salvação
F           C
Traz-nos vida e liberdade
Dm          E
E nos dá ressurreição

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus

Estrofe 2:
Dm         Am
Foi preciso ao senhor
G           C
Para entrar na sua glória
F          C
Ser na cruz crucificado
Dm         E
É o caminho da vitória

[Solo] Am  Dm  E

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus

Estrofe 3:
Dm         Am
E quem quer viver unida
G           C
Sua vida à de Jesus
F          C
Não terá outro caminho
Dm             E
Pela cruz se chega à luz!

Refrão:
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus
Am         Dm
Nossa glória é a cruz
E            Am
Onde nos salvou Jesus', 'https://www.youtube.com/watch?v=QNlIZ8dcYuU', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/nossa-gloria-e-a-cruz/simplificada/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('30ff615d-cfb3-59d5-9f8b-c1d7c11ac6ed', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'final', 15, '5527bd6e-919c-5dc1-91fb-d5be8f8a6aef', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d2c6b4d5-9f2f-54b1-81e6-439223bd8da3', 'Senhor Fazei de Mim (Um Instrumento de Tua Paz)', 'Marcelo Falcão', 'Dm', 'Tom: Dm

Dm                 A7                 Dm
Senhor, fazei-me instrumento de vossa paz
Gm              Dm
Onde houver ódio que eu leve o amor
A7                          Dm
Onde houver ofensa que eu leve o perdão
A7                          Dm
Onde houver discórdia que eu leve a união
A7                           Dm
Onde houver dúvidas que eu leve a fé
Gm              Dm
Onde houver erro que eu leve a verdade
A7                          Dm
Onde houver desespero que eu leve a esperança
A7                          Dm
Onde houver tristeza que eu leve a alegria
Gm        A7
Onde houver trevas que eu leve a luz

Dm
Ó mestre
                  A7
Fazei que eu procure mais
Dm
Consolar que ser consolado
Gm
Compreender que ser compreendido
Dm
Amar que ser amado
A7                          Dm
Pois é dando que se recebe
A7                         Dm
É perdoando que se é perdoado
A7                          Dm
É morrendo que se vive
A7                          Dm
Para a vida eterna', 'https://www.youtube.com/watch?v=caNTxDag1Vg', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-falcao/senhor-fazei-de-mim-um-instrumento-de-tua-paz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b2070699-0085-53db-823b-3b66bc202f82', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'final', 16, 'd2c6b4d5-9f2f-54b1-81e6-439223bd8da3', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'Um Novo Caminho', 'Adair Bertoni', 'A', 'Tom: A

E              A         E         A
Hoje o mundo oferece caminhos demais
E              A         C#m
Você chora, você ri.
C              D         E         A         E
Nem sempre é feliz, é feliz
E              A         E         A
O mundo não te satisfaz
E              A         C#m       C         D         E         A         E
Pois sua alma é grande demais. Só Deus pode enchê-la. Pode enchê-la.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalah tirurirurirurirurah

[Estrofe 2]
E              A         E         A
Pois Ele quer transformar sua vida
E              A         C#m       C         D         E         A         E
Alegria e paz encontrarás, quando nele se apoiar. Se apoiar.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah', 'https://www.youtube.com/watch?v=cCAByGND4Pg', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1593-um-novo-caminho', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('227bb62c-34b8-583b-9968-5b0babacabcd', '160f2160-67e2-5413-aae2-1a6ca2ca7f53', 'final', 17, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '160f2160-67e2-5413-aae2-1a6ca2ca7f53'; -- deve dar 18

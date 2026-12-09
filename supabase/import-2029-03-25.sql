-- Repertório 2029-03-25 — Domingo de Ramos da Paixão do Senhor (vermelho) — 18 músicas
-- Gerado de repertorio-2029/marco/2029-03-25.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('703434d8-def6-54c0-91d4-fcf9c9e1c65b', '2029-03-25', '19:00', 'Domingo de Ramos da Paixão do Senhor', 'vermelho', '1ª Leitura: Is 50,4-7 · Salmo: Sl 21 — refrão: Meu Deus, meu Deus, por que me abandonastes? · 2ª Leitura: Fl 2,6-11 · Evangelho (Paixão): Mt 26,14–27,66 · Procissão: Mt 21,1-11') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c19bf6ed-7607-5e26-b2af-99a58623a6a2', 'Hosana ao Filho de Davi', 'José Alves', 'E', 'Tom: E

[Intro] E  C7M  A5  F7M
D  E  A/E  E

Refrão:
E   E/G#  A/C#  A    E
Hosana ao Filho de Davi
E/G#  A/C#  A    E
Hosana ao Filho de Davi

Estrofe 1:
E          A/C#  E/G#  A          B
Bendito o que vem em nome do Senhor

Refrão:
E   E/G#  A/C#  A    E
Hosana ao Filho de Davi

Estrofe 2:
E         A/C#  E/G#    A          B
Rei de Israel, hosana nas alturas

Refrão:
E   E/G#  A/C#  A    E
Hosana ao Filho de Davi', 'https://www.youtube.com/watch?v=s8-LpbQ9bCo', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/hosana-ao-filho-de-davi/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4c27dab3-7e97-567b-87b1-3ddb492b5b27', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'entrada', 0, 'c19bf6ed-7607-5e26-b2af-99a58623a6a2', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5a360be6-1f72-5d1a-8a06-c81a25c03941', 'Aclamação para a Benção dos Ramos', 'Coral Palestrina', 'G', 'Tom: G

Refrão:
G  C      D          G
Hosana ao Filho de Davi!
C        D          G
Hosana ao Filho de Davi!
C                  G
Bendito o que vem em nome do Senhor
C
Rei de Israel
D
Hosana nas alturas

Refrão:
G  C      D          G
Hosana ao Filho de Davi!
C        D          G
Hosana ao Filho de Davi!

Estrofe 1:
G
Os filhos dos hebreus
C           G
Com ramos de oliveira
C                   D
Foram ao encontro do Senhor clamando

Refrão:
G  C      D          G
Hosana ao Filho de Davi!
C        D          G
Hosana ao Filho de Davi!', '', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/aclamacao-para-a-bencao-dos-ramos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7baddf99-6ad3-5b96-9580-e47239d0601a', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'entrada', 1, '5a360be6-1f72-5d1a-8a06-c81a25c03941', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6f77a517-cfe1-5a10-a6a3-e81ee20b6c1f', 'Glória, Louvor, Honra a Ti (Hino a Cristo Rei)', 'Pe. José Ximenes', 'D', 'Tom: D

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 1:
G    A     A7           D    Bm
De Israel, rei esperado: de Davi, ilustre filho
Em  A                     A7
O Senhor é que te envia, ouve, pois, nosso estribilho.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 2:
G     A        A7              D    Bm
Todos juntos te celebram, quer na terra ou nas alturas
Em    A                   A7
Cantam todos teus louvores, anjos, homens, criaturas.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 3:
G   A         A7          D      Bm
Veio a ti o povo hebreu, com seus ramos, suas palmas
Em   A                    A7
Também hoje te trazemos nossos hinos, nossas almas.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 4:
G    A         A7          D      Bm
Festejam a tua entrada, que ao Calvário conduzia
Em   A                 A7
Mas agora que tu reinas maior é nossa alegria.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!

Estrofe 5:
G     A       A7        D      Bm
Agradaram-te os seus hinos, nossos hinos igualmente
Em    A                     A7
O que é bom tu sempre acolhes, Rei bondoso, Rei clemente.

Refrão:
D                      Em
Glória, louvor, honra a ti
A                  D
Ó Cristo Rei, redentor
Bm                 Em
Sobe a ti piedoso hosana
A                 D     D7
Dos pequenos o clamor!', 'https://www.youtube.com/watch?v=A87lLBxBBhE', 'Cifra Club', 'https://www.cifraclub.com.br/frei-luiz-carlos-suzin/gloria-louvor-honra-a-ti-hino-a-cristo-rei/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8f5ca031-5211-5c9e-832d-0ea62626551d', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'entrada', 2, '6f77a517-cfe1-5a10-a6a3-e81ee20b6c1f', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cb69cf0f-57e6-5f05-8b21-eb36aa3aabf5', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e75af7d2-1edc-535f-8903-e1115ced13c3', 'Volta o Teu Olhar, Senhor', 'Fr. Telles Ramon do Nascimento, O. de M.', 'Em', 'Tom: Em

Refrão:
Em                D         Em     D       G   Am         Bm
Volta o teu olhar Senhor e dá-nos teu perdão. Bendito seja teu
Em
imenso coração! (2x)

Estrofe 1:
Em         D       C     B7  Em         Am
Aceita ó Deus Santo a nossa oração. Compadecido olha para
B7            Em                  Bm      Em           Am
Nós Senhor. Liberta nossas vidas, te suplicamos, e andaremos para
B7                        B7
sempre em teus caminhos.

Estrofe 2:
Acolhe, Deus bondoso, a nossa caminhada, revivendo o teu amor para sempre.
Confiantes aguardamos o teu perdão e do mal seremos nós purificados.

Estrofe 3:
Aceita o jejum e a nossa penitencia, que vivemos neste tempo quaresmal.
Confirma-nos em teu amor grandioso, Bendito sejas, Senhor Deus do universo!', 'https://www.youtube.com/watch?v=qDb_AW6QU1U', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/volta-o-teu-olhar-senhor-2011/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cfa2b6b5-2c7c-5469-ad69-ee4f471cb311', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'oferendas', 4, 'e75af7d2-1edc-535f-8903-e1115ced13c3', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('94d8bf08-fea6-5964-a4fa-9ffc0c82a085', 'O Insulto Me Partiu o Coração', 'Monges da Abadia da Ressurreição', 'G#m', 'Tom: G#m

[Intro] B  E  B  E  F#  G#m  D#m  F#m  E  B  G#m  F#  B

Refrão:
C#m         E         G#m
O insulto me partiu o coração
E           F#          D#m G#m
Não suportei, desfaleci de tanta dor
E                 C#m         D#m G#m
Eu esperei que alguém de mim tivesse pena
E      B              C#m            G#m
Mas foi em vão, pois a ninguém pude encontrar
E                F# G#m C#m       G#m
Procurei quem me aliviasse e não achei
F#       C#m                     G#m
Deram-me fel como se fosse um alimento
F# E       C#m        G#m
Em minha sede ofereceram-me vinagre

Estrofe 1:
G#m                                E
Senhor, ouvi-me pois suave é vossa graça
B                   C#m     G#m
Ponde os olhos sobre mim com grande amor
E                                  C#m
Não oculteis a vossa face ao vosso servo
B                    C#m          G#m
Como eu sofro! Respondei-me bem depressa

Refrão:
C#m         E         G#m
O insulto me partiu o coração
E           F#          D#m G#m
Não suportei, desfaleci de tanta dor
E                 C#m         D#m G#m
Eu esperei que alguém de mim tivesse pena
E      B              C#m            G#m
Mas foi em vão, pois a ninguém pude encontrar
E                F# G#m C#m       G#m
Procurei quem me aliviasse e não achei
F#       C#m                     G#m
Deram-me fel como se fosse um alimento
F# E       C#m        G#m
Em minha sede ofereceram-me vinagre

Estrofe 2:
G#m                                     E
Pois nosso Deus atende à prece dos seus pobres
B                 C#m    G#m
E não despreza o clamor de seus cativos
E                                C#m
Que céus e terra glorifiquem o Senhor
B                C#m           G#m
Com o mar e todo ser que neles vive

Refrão:
C#m         E         G#m
O insulto me partiu o coração
E           F#          D#m G#m
Não suportei, desfaleci de tanta dor
E                 C#m         D#m G#m
Eu esperei que alguém de mim tivesse pena
E      B              C#m            G#m
Mas foi em vão, pois a ninguém pude encontrar
E                F# G#m C#m       G#m
Procurei quem me aliviasse e não achei
F#       C#m                     G#m
Deram-me fel como se fosse um alimento
F# E       C#m        G#m
Em minha sede ofereceram-me vinagre

[Final] C#m  E6  G#m', 'https://www.youtube.com/watch?v=YC5KWLXZV8k', 'Cifra Club', 'https://www.cifraclub.com.br/monges-da-abadia-da-ressurreicao/o-insulto-me-partiu-o-coracao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('90cf6ca0-371e-5cdc-9fa7-fe1db60024ce', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'oferendas', 5, '94d8bf08-fea6-5964-a4fa-9ffc0c82a085', 'G#m', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2d96107e-b683-54b9-83d6-e04e74ff0235', 'Tomaste nos Ombros a Cruz', 'Dom André Martins (Abadia da Ressurreição)', 'Em', 'Tom: Em

[Intro] Em  Am  Em  E  C
Cm  Am  B7  B

Refrão:
Em                    D Em
Tomaste nos ombros a cruz
D         Bm       Em
Seguindo o caminho da dor
Em                     D  G
Tomamos também nossa cruz
G  D         Bm    Em
E vamos contigo, senhor

Estrofe 1:
Em                D  Em
No dia supremo da dor
D                  Bm    Em
Na hora em que ao pai se entregou
Em                    D G
Culpas de todos os tempos
D                Bm   Em
Nos braços da cruz expiou

Estrofe 2:
Em                   D  Em
Senhor, tua santa paixão
D              Bm    Em
As portas do céu veio abrir
Em                    D G
Queremos contigo, na cruz
D             Bm    Em
Morrer e depois ressurgir

Estrofe 3:
Em                   D  Em
É duro seguir-te, senhor
D        B   Bm      Em
Pois teu caminho é a cruz
Em                   D G
Pedimos que nos conserves
D                       Bm    Em
Na estrada que ao céu nos conduz

Estrofe final (doxologia):
Em                       D Em
Louvor e glória a ti, senhor
D             Bm    Em
Pois nos salvastes pela cruz
Em                     D  G
Igual honra também ao pai
D                   Bm Em
E ao espírito consolador

[Final] Am  C  Em', '', 'Cifra Club', 'https://www.cifraclub.com.br/monges-da-abadia-da-ressurreicao/hino-para-a-semana-santa/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2fdd2e46-6c9b-5e47-ae2c-9b023e17c621', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'oferendas', 6, '2d96107e-b683-54b9-83d6-e04e74ff0235', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('44384e6b-f9c8-55ca-9368-917ed3e5d2fe', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7a865838-c0fc-5fe3-ad9c-1517aa1b6afc', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fa8715ac-b3e3-5ceb-9092-f10b70c0ae43', 'Eu Vim Para Que Todos Tenham Vida', 'Pe. José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9  F#m7(5-)  B7  Em

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente

Estrofe 1:
Em         C           Am7            F#m7(5-)
Reconstrói a tua vida em comunhão com teu Senhor
B7                     Em
Reconstrói a tua vida em comunhão com teu irmão
E7         Am7       D7           G
Onde está o teu irmão, eu estou presente nele

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente

Estrofe 2:
Em            C         Am7          F#m7(5-)
Eu passei fazendo o bem, eu curei todos os males
B7                        Em
Hoje és minha presença junto a todo sofredor
E7            Am7       D7           G
Onde sofre o teu irmão, eu estou sofrendo nele

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente

Estrofe 3:
Em           C         Am7         F#m7(5-)
Entreguei a minha vida pela salvação de todos
B7                          Em
Reconstrói, protege a vida de indefesos e inocentes
E7            Am7       D7           G
Onde morre o teu irmão, eu estou morrendo nele

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente

Estrofe 4:
Em           C           Am7        F#m7(5-)
Vim buscar e vim salvar o que estava já perdido
B7                          Em
Busca, salva e reconduze a quem perdeu toda a esperança
E7           Am7          D7           G
Onde salvas teu irmão, tu me estás salvando nele

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente

Estrofe 5:
Em               C           Am7         F#m7(5-)
Este pão, meu corpo e vida para a salvação do mundo
B7                     Em
É presença e alimento nesta santa comunhão
E7         Am7       D7             G
Onde está o teu irmão, eu estou também com ele

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente

Estrofe 6:
Em       C           Am7           F#m7(5-)
Salvará a sua vida quem a perde, quem a doa
B7                     Em
Eu não deixo perecer nenhum daqueles que são meus
E7           Am7        D7             G
Onde salvas teu irmão, tu me estás salvando nele

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente

Estrofe 7:
Em          C           Am7          F#m7(5-)
Da ovelha desgarrada eu me fiz o Bom Pastor
B7                           Em
Reconduz, acolhe e guia a quem de mim se extraviou
E7           Am7         D7              G
Onde acolhes teu irmão, tu me acolhes, também, nele

Refrão:
Em                        Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente
Am7
Eu vim para que todos tenham vida
B7                     Em
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=kDssAee7zm8', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eu-vim-para-que-todos-tenham-vida/completa.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ead3727-c328-5ac8-b281-279aabe13ae3', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'comunhao', 9, 'fa8715ac-b3e3-5ceb-9092-f10b70c0ae43', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('304fba06-7c07-5944-b6e3-afb27b7b20ab', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'comunhao', 10, 'd1d31303-3c83-5894-b5d0-643884f79f20', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('77770172-69b3-50ec-9d46-5d7fafae0e97', 'Com Amor Eterno Eu Te Amei', 'Irmã Míria T. Kolling', 'Em', 'Tom: Em

Refrão:
Em              G                 B7    Em               C              B7
Com amor eterno eu te amei, dei a minha vida por amor
E7      Am               B7               Em
Agora, vai, também ama o teu irmão
Am     Em                 B7               Em
Agora, vai, também ama o teu irmão

Estrofe 1:
D7                                                    G
Já não somos servos, mas os teus amigos
Am                          Em              F#7        B7  Em
à tua mesa nos sentamos pra comermos deste pão

Estrofe 2:
D7                                                 G
Que nossa amizade se estenda a todos
Am                        Em              F#7     B7   Em
pois o Cristo nos ensina que o amor é dom total

Estrofe 3:
D7                                                G
Terá recompensa até um copo d''água
Am                        Em           F#7         B7  Em
O amor que é verdadeiro se traduz em gesto e vida

Estrofe 4:
D7                                             G
Cristo, partilhando sua graça e vida
Am                           Em          F#7      B7        Em
quer que, unidos, a vivamos sempre entre os irmãos

Estrofe 5:
D7                                                G
Se permanecermos no amor de Cristo
Am                        Em               F#7        B7 Em
viveremos sua mensagem de esperança e alegria

Estrofe 6:
D7                                      G
O pão da alegria nos alimentou
Am                          Em              F#7        B7    Em
que ele seja nossa força e nos sustente a caminhada', 'https://www.youtube.com/watch?v=S2VqnBbQ9Is', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/com-amor-eterno-eu-te-amei/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d5fdb262-1a06-5ffa-9e1d-8829f683d815', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'comunhao', 11, '77770172-69b3-50ec-9d46-5d7fafae0e97', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4bbc1c01-00e8-5c63-874a-fa13b45d2d45', 'Ó Pai, em Tuas Mãos Eu Entrego o Meu Espírito (Salmo 30)', 'Irmã Míria T. Kolling', 'Am', 'Tom: Am

Refrão:
Am  Am/G     F         Dm7           E
Ó PAI, EM TUAS MÃOS EU ENTREGO O MEU ESPÍRITO

Estrofe 1:
Am                             G
Senhor, eu ponho em Vós minha esperança
F                        E
Que eu não fique envergonhado eternamente!
Am                            G
Em Vossas mãos, Senhor, entrego o meu espírito
F                         E
Porque Vós me salvareis, ó Deus fiel!

Estrofe 2:
Am                      G
Tornei-me o opróbrio do inimigo
F                     E
O desprezo e zombaria dos vizinhos
Am                      G
E objeto de pavor para os amigos
F                       E
Fogem de mim os que me vêem pela rua
Am                          G
Os corações me esqueceram como um morto
F                         E
E tornei-me como um vaso espedaçado

Estrofe 3:
Am                           G
A Vós, porém, ó meu Senhor, eu me confio
F                           E
E afirmo que só Vós sois o meu Deus!
Am                            G
Eu entrego em Vossas mãos o meu destino
F                           E
Libertai-me do inimigo e do opressor!

Estrofe 4:
Am                          G
Mostrai serena a Vossa face ao Vosso servo
F                       E
E salvai-me pela vossa compaixão!
Am                       G
Fortalecei os corações, tende coragem
F                         E
Todos vós que ao Senhor vos confiais!', 'https://www.youtube.com/watch?v=gqrNPfR9iB4', 'Cifra Club', 'https://www.cifraclub.com.br/leo-montovani/salmo-30-31-o-pai-em-tuas-maos-eu-entrego-o-meu-espirito/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ca365669-e211-5708-b2bb-32937e293429', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'pos-comunhao', 12, '4bbc1c01-00e8-5c63-874a-fa13b45d2d45', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('96dc710b-b147-5903-8e46-ee479d6d41a7', 'Oração de São Francisco', 'Pe. Irala', 'Am', 'Tom: Am

Am
Senhor
C             Dm             Am
Fazei-me um instrumento de vossa paz!
Dm                 F      Am
Onde houver ódio, que eu leve o Amor
Dm             F       Am
Onde houver ofensas, que eu leve o perdão
C               G      Am
Onde houver discórdia, que eu leve a união
C             Dm      Am
Onde houver dúvidas, que eu leve a fé
Dm              F     Am
Onde houver erros, que eu leve a verdade
Dm             F      Am
Onde houver desespero, que eu leve esperança
C           G        Am
Onde houver tristeza, que eu leve alegria
C              Dm       E
Onde houver trevas, que eu leve a luz

Am
Ó Mestre
C            Am    Dm
Fazei que eu procure mais
Am          E     Am     A7
Consolar, que ser consolado
Dm         C             G
Compreender, que ser compreendido
C               Am
Amar, que ser Amado
E                Am    A7
Pois é dando, que se recebe
Dm           C         G
É perdoando, que se é perdoado
C       E    Am
E é morrendo que se vive
F     E7           Am
Para a vida eterna', 'https://www.youtube.com/watch?v=7QVlNsODVkY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a6bd9bbc-144c-5dfb-a654-9abcee974bf0', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'pos-comunhao', 13, '96dc710b-b147-5903-8e46-ee479d6d41a7', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('28ac643a-e6d3-5b23-9e5e-d7c490704eba', 'O Senhor É Meu Pastor (Salmo 23)', 'Chamados a Viver', 'D', 'Tom: D

Refrão:
D            G
O Senhor é meu pastor
A             D
Nada me faltará
Bm           Em
Me dá descanso junto as águas
A
Refrigera a alma
D            G
E me leva a repousar
A            D
Em pastos verdejantes
Bm         Em
E mantém na justiça
A              D
Por amor do seu nome
(Refrão 2x)

Estrofe 1:
G                                     A
E ainda que eu ande pelo vale da escuridão
D
Da morte
G                D
Eu não temerei mal nenhum
E                 A
Pois sempre estas comigo
D                  G
Bondade e misericórdia
A              D
Certamente me segurião
Bm         Em
E habitarei no Senhor
A           D
Para Sempre Amém', '', 'Cifra Club', 'https://www.cifraclub.com.br/chamados-a-viver/o-senhor--meu-pastor-salmo-23/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c63796fe-67b7-506c-aee5-0e305ee87e71', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'pos-comunhao', 14, '28ac643a-e6d3-5b23-9e5e-d7c490704eba', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3e8fb11b-04f3-538c-bd73-31b392dcc88a', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'final', 15, '5527bd6e-919c-5dc1-91fb-d5be8f8a6aef', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b90671cf-ae01-5aea-9c34-fdd651603127', 'Ó Morte, Estás Vencida', 'Antônio do Prado', 'F', 'Tom: F

Refrão:
F       Bb       F
Ó morte, estás vencida
C
Pelo Senhor da vida
Dm    Gm    C F
Pelo Senhor da vida!

Estrofe 1:
Dm    C    F       Gm         C
O Servo do Senhor Fez sua, nossa dor

Estrofe 2:
Dm     C       F            Gm              C
De Adão a triste sorte, Ao Cristo trouxe a morte

Estrofe 3:
Dm     C       F     Gm         C
Eis o Cordeiro mudo, Vazio está de tudo

Estrofe 4:
Dm      C      F     Gm         C
Amou a humilhação, Por ela a redenção

Estrofe 5:
Dm      C      F     Gm         C
Ao Filho e a ti, Senhora,Chegada é a hora

Estrofe 6:
Dm      C      F     Gm         C
A espada te feria, Pois, Mãe tu és, Maria', 'https://www.youtube.com/watch?v=iv2tRdxyUE8', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/o-morte-estas-vencida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c0b80d9d-3efb-57ed-b111-cdbe39f9115d', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'final', 16, 'b90671cf-ae01-5aea-9c34-fdd651603127', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('53d750eb-f095-5b38-9689-14302566ed01', 'Cristo Vence', 'Tradicional (D.R.)', 'F', 'Tom: F

Refrão:
F C Dm Am Bb6 C F Bb G9 C F
/:Cristo vence, Cristo reina, Cristo, Cristo impera:/

Estrofe 1:
Dm Gm
Com os anjos e as crianças, fiéis sejamos achados,
Dm Gm A
"Hosana nas alturas!" clamando ao vencedor da morte.

Estrofe 2:
Dm Gm
A imensa multidão que viera para a festa,
Dm Gm A
clamava, então, ao Senhor:

Estrofe 3:
Dm Gm
Com flores e palmas acorre a turba ao Redentor,
Dm Gm A
prestando homenagem ao vencedor triunfante.

Estrofe 4:
Dm Gm
Proclamam as nações o Filho de Deus
Dm Gm A
e em louvor de Cristo cantam vozes "Hosana!"

Estrofe 5:
Dm Gm
Bendito o que em nome do Senhor,
Dm Gm A
hosana nas alturas!

Estrofe 6:
Dm Gm
A multidão pôs-se a louvar a Deus, pelos milagres que vira, dizendo alegre e alto:

Estrofe 7:
Dm Gm
Bendito o que vem como Rei,
Dm Gm A
em nome do Senhor!', 'https://www.youtube.com/watch?v=JeiYKkHLhio', 'Hinário Catedral São João Batista', 'http://cantos.psjb.org.br/uploads/audios/319/293-CRISTO-VENCE.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0be1cf1e-fb8f-5765-8b54-ce2d3ebdd249', '703434d8-def6-54c0-91d4-fcf9c9e1c65b', 'final', 17, '53d750eb-f095-5b38-9689-14302566ed01', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '703434d8-def6-54c0-91d4-fcf9c9e1c65b'; -- deve dar 18

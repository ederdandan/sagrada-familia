-- Repertório 2028-04-02 — 5º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2028/abril/2028-04-02.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', '2028-04-02', '19:00', '5º Domingo da Quaresma', 'roxo', '1ª Leitura: Is 43,16-21 · Salmo: Sl 125(126) — refrão: Maravilhas fez conosco o Senhor, exultemos de alegria! · 2ª Leitura: Fl 3,8-14 · Evangelho: Jo 8,1-11') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f4067c55-cb38-56d0-8242-02d600ee8ed8', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'entrada', 0, '0d2a7852-93b2-509f-a385-20d0cb718969', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fb8c4d8a-2948-5b31-8020-d97017c136e6', 'Convertei-vos e Crede no Evangelho', 'Fr. Luiz Turra', 'D', 'Tom: D

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A D
Eis o tempo favorável

[Verso 1]
     F#m           Bm         Em
Tirarei de vós um coração de pedra
     G             A7         D
E porei em vós um coração de carne!

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A  D
Eis o tempo favorável

[Verso 2]
        F#m         Bm        Em
Dar-vos-ei o meu espírito de vida
     G            A7          D
Mudarei a escravidão em liberdade!

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A  D
Eis o tempo favorável

[Verso 3]
     F#m        Bm         Em
Retomai de coração arrependido
        G            A7          D
Porque Deus é compassivo e indulgente!

[Refrão]
       D          Bm          Em
Convertei-vos e crede no Evangelho
       D     G   A  D
Eis o tempo favorável', 'https://www.youtube.com/watch?v=HoNai8K4jGE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/convertei-vos-e-crede-no-evangelho/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ceeed641-b7bd-56ad-a90b-2684fc7686ff', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'entrada', 1, 'fb8c4d8a-2948-5b31-8020-d97017c136e6', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('688aefbc-e8b9-57a2-a9b2-842059d3d1f2', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'entrada', 2, 'daf32ec9-b60b-5c7a-b1dc-2f2fe36d7cbc', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1260388c-ca62-5c58-9606-15ccf9c03368', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a2aaaa2e-fbe2-5324-848c-ec7ee4e1e6ce', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'oferendas', 4, '94b44318-4e18-5991-ab22-8f75bff71a69', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'Em Tuas Mãos', 'Comunidade Católica Palavra Viva', 'C', 'Tom: C

C                 G/B       F7+                 G
Venho oferecer ao meu Senhor, junto com o vinho e o pão,
      Am          Em       Dm                 G       Am
O desejo de cada dia, servi-lo de todo coração, e pra sempre ao
       Em          Dm                  G
teu lado estar, e só a Ele então adorar.

C                 G/B   Am7                 F7+
Toma ó Pai minha vida, está segura em tuas mãos
C                    G/B   Am7                 F7+
Cumpra a tua vontade e faça o que está em teu coração.

C                 G/B       F7+                    G
Todos os meus sonhos e planos coloco hoje, aqui, a teus pés,
       Am       Em      Dm                  G
E minha alma eu derramo, como prova do meu amor por Ti.
     Am              Em       Dm
E assim pra sempre hei de cantar, tua glória diante do teu
     G
altar.

C                 G/B   Am7                 F7+
Toma ó Pai minha vida, está segura em tuas mãos
C                    G/B   Am7                 F7+
Cumpra a tua vontade e faça o que está em teu coração.', 'https://www.youtube.com/watch?v=SRo89IHRyKk', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/07/em-suas-maos-com-palavra-viva.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('844f2e3d-aecf-5a34-828c-d366856b9431', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'oferendas', 5, 'ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bea7c2ca-55df-5101-a3b8-d7a93d3261f5', 'Minha Oferta', 'Voz de Deus', 'A', 'Tom: A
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6f7dbd68-f6a1-5c7e-bb41-3827368b6e6b', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'oferendas', 6, 'bea7c2ca-55df-5101-a3b8-d7a93d3261f5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('191971a4-98f4-599c-9bec-af5c3d3d1215', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('90ad614b-e47b-5ce4-b0a5-f4fe33b1f8a5', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6adbbbd-a034-572b-a3b0-f6d5b0950892', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'comunhao', 9, 'be555271-7c0b-5e32-a1cf-4f51b46088ca', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('742bbf4f-f436-5874-822b-b4622c63ac6e', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'comunhao', 10, '61ea98c4-8c8d-52a2-84af-c02567e3e04f', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3b6a9804-ffa4-5071-92c4-42be953a5e65', 'Eu Sou o Pão da Vida', 'Padre Cícero Roberto Vieira', 'G', 'Tom: G
[Intro]
 G  Em  C9  D
 C9  D  G  C9

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G C9
Quem come deste pão, não morrerá
G    Em                   C9   D
Eu sou o amor de Deus revelado
            C9 D        G    Am Bm
Dou-me para que sejas curado

[Primeira Parte]
C9     D             G  Bm Em
Todo aquele que come deste pão
C9       D          G     Am Bm
E o que bebe deste cálice
C9   D      G  Bm  Em
Viverá para sempre
  C9    D         G   C9
E eu o ressuscitarei

[Refrão]
G    Em         C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G     Em                  C9   D
Eu sou o amor de Deus revelado
            C9 D        G     Am Bm
Dou-me para que sejas curado

[Segunda Parte]
C9     D             G   Bm Em
Todo aquele a qual o Pai atrair
  C9       D
Virá até mim
           G     D      Em  Em7
E eu me darei a ele no pão

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G     Em                  C9   D
Eu sou o amor de Deus revelado
            C9 D        G     Am Bm
Dou-me para que sejas curado

[Terceira Parte]
C9     D                G Bm Em
Todo aquele que vem até mim
C9      D        G    Am Bm
Não sentirá mais fome
C9     D               G Bm Em
Todo aquele que crê em mim
C9      D         G    C9
Não sentirá mais sede

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G    Em                   C9   D
Eu sou o amor de Deus revelado
            C9 D        G   C9  G
Dou-me para que sejas curado', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-cicero-roberto-vieira/eu-sou-o-pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('584e7941-57c8-5df5-ba0f-0cf1f31fdc88', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'comunhao', 11, '3b6a9804-ffa4-5071-92c4-42be953a5e65', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5eca4213-1e68-588d-9943-0c7211a16578', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'pos-comunhao', 12, 'e005a9b4-6be9-5007-87e4-d14b43f456e8', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d45de58c-cb77-58eb-b0d0-164f7db3968f', 'A Ti, Senhor, Elevo a Minha Alma (Salmo 25)', 'GAD', 'Dm', 'Tom: Dm
[Intro] Dm  C  Bb
        Gm  A7  Dm  D7

       Gm7(9) C7M                F7M
A Ti Senhor       elevo a minha alma
Bb7M                   Eb7M
     Deus meu em Ti confio
A7                    Dm    C
   Não seja eu envergonhado
Bb                   Gm  A7
   Nem exultem sobre mim
           Dm    D7
Os meus inimigos
       Gm7(9) C7M                F7M
A Ti Senhor       elevo a minha alma
Bb7M                   Eb7M
     Deus meu em Ti confio
A7                    Dm    C
   Não seja eu envergonhado
Bb                   Gm  A7
   Nem exultem sobre mim
           Dm    D7
Os meus inimigos

     Gm7              C7
Com efeito dos que em Ti esperam
          F
Ninguém será envergonhado
       Bb7M
Envergonhados serão
           Gm7   A7
Os que sem causa
         A7(5+)     Dm7  D7
Procedem traiçoeiramente
     Gm7              C7
Com efeito dos que em Ti esperam
          F
Ninguém será envergonhado
       Bb7M
Envergonhados serão
           Gm7   A7
Os que sem causa
         A7(5+)     Dm7  D7
Procedem traiçoeiramente

         Gm   C7                   F
Faz-me Senhor   conhecer os Teus caminhos
Bb7M                  Eb7M  A7
     Ensina-me Tuas veredas
                  Dm       D7
Guia-me na Tua verdade e ensina-me
             Gm7  C7               F
Pois Tu és o Deus   da minha salvação
Bb7M                       Eb7M  A7
     Em que eu espero todo dia
A7(5+)    Dm
Todos os dias', '', 'Cifra Club', 'https://www.cifraclub.com.br/gad/salmo-25-a-ti-senhor-elevo-a-minha-alma/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4db2ff22-be57-58a4-b5b5-a0a4b10cfb21', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'pos-comunhao', 13, 'd45de58c-cb77-58eb-b0d0-164f7db3968f', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d43fb5a7-12ef-56bd-82a2-190e819512cd', 'Sois, Senhor, para Mim, Alegria e Refúgio (Salmo 31)', 'Banda Capella', 'C', 'Tom: C
Introdução:  C / G / Am / Em / Dm / F / G

[Refrão]
C                  G                Am    Em
SOIS, SENHOR, PARA MIM,
        Dm    F              G
ALEGRIA E REFÚGIO

[Estrofe 1]
             Am          G                  C       F
Feliz o homem que foi perdoado
             Dm   F                 G
e cuja falta já foi encoberta!
             Am            G                C
Feliz o homem a quem o Senhor
                 Dm              F                G
não olha mais como sendo culpado,
                    Dm           C              G
e em cuja alma não há falsidade!

[Refrão]
C                  G                Am    Em
SOIS, SENHOR, PARA MIM,
        Dm    F              G
ALEGRIA E REFÚGIO

[Estrofe 2]
                 Am      G                  C
Eu confessei, afinal, meu pecado,
                Dm           F                 G
e minha falta vos fiz conhecer.
                   Am            G                   C
Disse: "Eu irei confessar meu pecado!
            Dm              F                    G
E perdoastes, Senhor, minha falta.

[Refrão]
C                  G                Am    Em
SOIS, SENHOR, PARA MIM,
        Dm    F              G
ALEGRIA E REFÚGIO

[Estrofe 3]
            Am          G                  C       F
Regozijai-vos, ó justos, em Deus,
               Dm          F              G
e no Senhor exultai de alegria!
                  Am       G             C
Corações retos, cantai jubilosos!
                  Dm     F                G
Corações retos, cantai jubilosos!', 'https://www.youtube.com/watch?v=U2ZnXYpg2i4', 'YouTube — descrição do vídeo (Banda Capella)', 'https://www.youtube.com/watch?v=U2ZnXYpg2i4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff321b03-202f-546c-8314-816542f4da8c', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'pos-comunhao', 14, 'd43fb5a7-12ef-56bd-82a2-190e819512cd', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('73a7066b-a26e-5e5d-ae44-f31a6116c9ec', 'Ide por Todo o Mundo', 'Músicas Católicas', 'C', 'Tom: C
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
Estarei convosco e serei vossa luz na missão', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/ide-por-todo-o-mundo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('013221dc-69c1-5628-9759-737c1241c48a', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'final', 15, '73a7066b-a26e-5e5d-ae44-f31a6116c9ec', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eaeaac9c-3d0e-54ee-a4d8-000e44121b43', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'final', 16, 'd2c6b4d5-9f2f-54b1-81e6-439223bd8da3', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('926a760c-fa44-518c-bf2c-2f2f7fa69841', 'Vem, Vem, Vem, Espírito Santo', 'Lara Gaya', 'G', 'Tom: G

[Primeira Parte]
 G         Em7           C
Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
D7  G         Em7           C
   Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
 G         Em7           C
Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
D7  G         Em7           C
   Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer

( G7 )

[Refrão]
             C              D/C
Quero abandonar-me em seu amor
       B7                      Em
Encharcar-me em seus rios, Senhor
      C            D              Dm7
Derrubar as barreiras em meu coração
G7              C              D/C
   Quero abandonar-me em seu amor
       B7                      Em
Encharcar-me em seus rios, Senhor
      C            D7             G  D7
Derrubar as barreiras em meu coração', 'https://www.youtube.com/watch?v=GCSBX4PDTAA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-vem-vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eb59db6c-2b24-530f-ae92-e12961987f33', 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9', 'final', 17, '926a760c-fa44-518c-bf2c-2f2f7fa69841', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'fa0943aa-fdf9-57cd-8d05-61e9f5c3f0c9'; -- deve dar 18

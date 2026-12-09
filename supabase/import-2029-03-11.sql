-- Repertório 2029-03-11 — 4º Domingo da Quaresma (rosa) — 18 músicas
-- Gerado de repertorio-2029/marco/2029-03-11.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('0a4ede61-70e9-51fc-9d95-3c8111e10be0', '2029-03-11', '19:00', '4º Domingo da Quaresma', 'rosa', '1ª Leitura: 1Sm 16,1.6-7.10-13 · Salmo: Sl 22(23) — refrão: O Senhor é o pastor que me conduz; não me falta coisa alguma. · 2ª Leitura: Ef 5,8-14 · Evangelho: Jo 9,1-41') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('11e9941a-1016-56ce-9082-93c50ee71d68', 'Alegra-te, Jerusalém', 'Reginaldo Veloso e Eurivaldo Ferreira', 'D', 'Tom: D
[Intro] G  F#m  B7(b9)
        Em  D  A7

[Refrão]
  D    A7         D   D7
Alegra-te, Jerusalém
   G       A             D
E quem no mundo te quer bem
    G     A             Bm
Se junte alegre para a festa
  C                   D
Quem só curtia a tristeza
    G     A          Bm
Contentes com satisfação
      Em       A7     D
Transbordem de consolação!

[Estrofe 1]
 D   Am              Bm           D
Que alegria quando ouvi que me disseram:
         Em          D
Vamos à casa do Senhor!
  D  Am          Bm           D
E agora nossos pés já se detêm
      Em           D       A7
Jerusalém, em tuas portas

[Refrão]

[Estrofe 2]
  D   Am           Bm        D
Jerusalém, cidade bem edificada
       Em           D
Num conjunto harmonioso
D    Am          Bm            D
Para lá sobem as tribos de Israel
   Em           D       A7
As tribos do Senhor

[Refrão]

[Estrofe 3]
  D      Am              Bm        D
Para louvar, segundo a lei de Israel
   Em         D
O nome do Senhor
  D Am         Bm        D
A sede da justiça lá está
    Em         D       A7
E o trono de Davi

[Refrão]

[Estrofe 4]
 D         Am      Bm        D
Roguem que viva em paz Jerusalém
         Em              D
E em segurança os que te amam!
D     Am         Bm             D
Que a paz habite dentro de teus muros
         Em              D       A7
Tranquilidade em teus palácios!

[Refrão]

[Estrofe 5]
 D   Am            Bm          D
Por amor a meus irmãos e meus amigos
         Em            D
Peço: a paz esteja em ti!
D     Am              Bm         D
Pelo amor que tenho à casa do Senhor
        Em           D       A7
Eu te desejo todo o bem!', 'https://www.youtube.com/watch?v=iOcWSK9Wzts', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/alegra-te-jerusalem/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('075fe3e2-2fa4-5f54-952d-edab2b52754f', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'entrada', 0, '11e9941a-1016-56ce-9082-93c50ee71d68', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'O Senhor é minha luz e salvação', 'Católicas', 'F', 'Tom: F

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)

     Dm                     Am
O Senhor é minha luz e salvação
   Bb              C  C#º
De quem eu terei medo?
     Dm                        C/E
O Senhor é a proteção da minha vida
        Bb   Gm       C7
Perante quem eu tremerei?

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F
O Senhor é minha luz e salvação

     Dm                      Am
Ao Senhor eu peço apenas uma coisa
       Bb              C
E é só isto que eu desejo
  Dm                      Am
Habitar no santuário do Senhor
   Bb              C  C#º
Por toda a minha vida
     Dm                   C/E
Saborear a suavidade do Senhor
          Bb   Gm       C7
E contemplá-lo no seu templo

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F
O Senhor é minha luz e salvação

              Dm                      Am
Sei que a bondade do Senhor eu hei de ver
    Bb          C  C#º
Na terra dos viventes
     Dm                   C/E
Espera no Senhor e tem coragem
  Bb   Gm     C7
Espera no Senhor!
     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas-2/salmo-26-27-o-senhor-e-minha-luz-e-salvacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4080aa0d-69b6-582b-8983-82e615970d6e', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'entrada', 1, 'a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('63f873c2-75ed-536e-ab6e-137f38c082be', 'Senhor, Quem Entrará', 'Monsenhor Jonas Abib', 'D', 'Tom: D
[Primeira Parte]
    D             Bm
Senhor quem entrará
        Em     A7        D  A7
no santuário pra te louvar
    D             Bm
Senhor quem entrará
        Em     A7       D  D7
no santuário pra te louvar
                  G      A              D    Bm
Quem tem as mãos limpas, e o coração puro
               Em   A7          C/D  D7
Quem não é vaidoso, e sabe amar!
                  G      A              D    Bm
Quem tem as mãos limpas, e o coração puro
               Em   A7          D   A7
Quem não é vaidoso, e sabe amar!

[Segunda Parte]
    D                Bm
Senhor, eu quero entrar
        Em     A7        D  A7
No santuário pra te louvar
    D                Bm
Senhor, eu quero entrar
        Em     A7        D  D7
No santuário pra te louvar
                G      A               D    Bm
Oh! Dá-me mãos limpas, e um coração puro
              Em   A7               C/D  D7
Arranca a vaidade, ensina-me a amar!
                G      A               D    Bm
Oh! Dá-me mãos limpas, e um coração puro
              Em   A7               D   A7
Arranca a vaidade, ensina-me a amar!

[Terceira Parte]
    D                Bm
Senhor, já posso entrar
        Em     A7        D  A7
No santuário pra te louvar
    D                Bm
Senhor, já posso entrar
        Em     A7        D  D7
No santuário pra te louvar
               G    A               D    Bm
Teu sangue me lava, teu fogo me queima
            Em    A7             C/D  D7
O Espírito Santo inunda meu ser!
               G    A               D    Bm
Teu sangue me lava, teu fogo me queima
            Em    A7             D   A7
O Espírito Santo inunda meu ser!', 'https://www.youtube.com/watch?v=818HBtCR36E', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/senhor-quem-entrara/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f5c09e15-550e-5b90-a7ca-28e34e8d63e4', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'entrada', 2, '63f873c2-75ed-536e-ab6e-137f38c082be', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4a3f0211-8128-5aa7-9146-60e67f6bf716', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c66c68ff-8fb2-589d-8738-43b468b9cf2c', 'Este Sacrifício de Louvor', 'Pe. Ney Brasil Pereira', 'F', 'Tom: F
[Refrão]
F         Bb          Gm
Este sacrifício de louvor
C/Bb Am    Bb   C7       F
Aceitai benignamente, Senhor!

[Primeira Parte]
 Dm      G          Em           Am
Que poderei retribuir ao Senhor Deus
          Dm7           Bb     C7     F
Por tudo aquilo que Ele fez em meu favor?

[Refrão]

[Segunda Parte]
 Dm       G         Em         Am
Elevo o cálice da minha salvação
    Dm7          Bb    C7   F
Invocando o nome santo do Senhor

[Refrão]

[Terceira Parte]
 Dm       G              Em          Am
Vou cumprir minhas promessas ao Senhor
      Dm7          Bb   C7  F
Na presença de seu povo reunido

[Refrão]

[Quarta Parte]
 Dm          G            Em           Am
Por isso oferto um sacrifício de louvor
    Dm7          Bb    C7   F
Invocando o nome santo do Senhor', 'https://www.youtube.com/watch?v=IgJoocSWysg', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/este-sacrificio-de-louvor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6b4eda10-0132-52c0-aa94-7b891cc8cf2e', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'oferendas', 4, 'c66c68ff-8fb2-589d-8738-43b468b9cf2c', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('33cd5d90-c91f-58bd-8475-c4995062ec06', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'oferendas', 5, '626f4000-536b-5ad0-8350-ac68b2475656', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a5a4d2d8-bc07-52f0-b989-79556619e98e', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'oferendas', 6, '534df3df-7a49-5a44-acfc-ada386e6869f', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9230ccc8-9ade-5eda-a6e1-4207be45775d', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43b62deb-5a34-5648-91ce-151a86148771', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5b7cfb1c-7a03-52e9-bab0-0fa6ac5a4f73', 'Tu És a Luz, Senhor', 'Reginaldo Veloso', 'D', 'Tom: D
[Refrão]
D       Em     A
Tu és a luz, Senhor,
Bm       D      F#m
Do meu andar, Senhor,
Bm       Em      G
Do meu lutar, Senhor,
 D        E7    A
Força do meu sofrer.
D       Em      A
Em tuas mãos, Senhor,
G7+     D
Quero viver.

[Estrofe 1]
   D       D7    Em
1. Meu coração penetras
A               D
E lês meus pensamentos;
D       D#º      Em
Se luto ou se descanso,
A      A7/C#    D
Tu vês meus movimentos;
D               Em/G   A/G
De todas minhas palavras
A          A7  D
Tu tens conhecimento.

[Refrão]

[Estrofe 2]
   D           D7      Em
2. Quisesse eu me esconder
A              D
Do teu imenso olhar,
D      D#º  Em
Subir até o céu,
A        A7/C#   D
Na terra me entranhar,
D        Em/G   A/G
Atrás do horizonte
A       A7      D
Lá iria te encontrar!

[Refrão]

[Estrofe 3]
   D           D7     Em
3. Por trás e pela frente
A                    D
Teu ser me envolve e cerca,
D       D#º      Em
O teu saber me encanta,
A           A7/C#   D
Me excede e me supera,
D           Em/G A/G
Tua mão me acompanha,
A         A7    D
Me guia e me acoberta!

[Refrão]

[Estrofe 4]
   D           D7     Em
4. Se a luz do sol se fosse,
A               D
Que escuridão seria!…
D            D#º     Em
Se as trevas me envolvessem,
A      A7/C#  D
O que adiantaria?…
D         Em/G    A/G
Pra ti, Senhor, a noite
A       A7   D
É clara como dia!

[Refrão]

[Estrofe 5]
   D         D7     Em
5. As fibras do meu corpo
A               D
Teceste e entrançaste;
D       D#º      Em
No seio de minha mãe
A        A7/C#    D
Bem cedo me formaste;
D         Em/G   A/G
Melhor do que ninguém
A       A7       D
Me conheceste e amaste!

[Refrão]

[Estrofe 6]
   D       D7       Em
6. Teus planos insondáveis!
A                 D
Sem fim, tuas maravilhas!
D         D#º   Em
Contá-las eu quisera,
A        A7/C#  D
Mas quem o poderia?
D       Em/G    A/G
Como da praia a areia,
A         A7 D
Só tu as saberias!

[Refrão]

[Estrofe 7]
   D              D7    Em
7. Que os maus da terra sumam,
A             D
Pereçam os violentos,
D          D#º    Em
Que tramam contra ti
A         A7/C#  D
Com vergonhoso intento;
D      Em/G   A/G
Abusam do teu nome
A        A7        D
Pra seus planos sangrentos.

[Refrão]

[Estrofe 8]
   D          D7  Em
8. Mas vê meu coração
A                D
E minha angústia sentes.
D             D#º  Em
Olha, Senhor, meus passos,
A         A7/C# D
Se sou erradamente,
D        Em/G  A/G
Me bota no caminho
A       A7      D
Da vida para sempre.', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/tu-es-a-luz-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0c2edac9-a51a-5710-bfed-3da167df3bfb', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'comunhao', 9, '5b7cfb1c-7a03-52e9-bab0-0fa6ac5a4f73', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('22903bba-b482-581f-8ca9-c3d714f15931', 'O Senhor é o meu pastor', 'Daiana Máximo — letra: Lecionário', 'G', 'Tom: G

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)

G                        Em
 O SENHOR É O PASTOR QUE ME CONDUZ;
       C9            D
NÃO ME FALTA COISA ALGUMA.
G                        Em
 PELOS PRADOS E CAMPINAS VERDEJANTES
       C9        D
ELE ME LEVA A DESCANSAR.
G                          Em
 PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA,
     C9              D
E RESTAURA AS MINHAS FORÇAS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                       Em
 ELE ME GUIA NO CAMINHO MAIS SEGURO,
      C9           D
PELA HONRA DO SEU NOME.
G                             Em
 MESMO QUE EU PASSE PELO VALE TENEBROSO,
       C9         D
NENHUM MAL EU TEMEREI;
G                           Em
ESTAIS COMIGO COM BASTÃO E COM CAJADO;
        C9        D
ELES ME DÃO A SEGURANÇA!

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                         Em
 PREPARAIS À MINHA FRENTE UMA MESA,
      C9          D
BEM À VISTA DO INIMIGO,
G                     Em
 E COM ÓLEO VÓS UNGIS MINHA CABEÇA;
      C9          D
O MEU CÁLICE TRANSBORDA.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                          Em
 FELICIDADE E TODO BEM HÃO DE SEGUIR-ME
    C9           D
POR TODA A MINHA VIDA;
G                       Em
E, NA CASA DO SENHOR, HABITAREI
      C9         D
PELOS TEMPOS INFINITOS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/salmo-22-o-senhor-e-o-pastor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0862849a-495e-50bd-9268-e3a21cc8e699', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'comunhao', 10, '22903bba-b482-581f-8ca9-c3d714f15931', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6df8b998-9a7a-5676-927d-4661ff509ceb', 'Salmo 22 — O Senhor é o Pastor que me Conduz', 'Comunidade Católica Shalom', 'D', 'Tom: D
[Intro] D7M(9)  Bm7  G7M  D9/F#  Em9  G7M  G/A

[Refrão]
D7M                           F#m7  Bm7
O Senhor é o pastor que me conduz
        Em7            A
Não me falta coisa alguma
D7M                           F#m7  Bm7
O Senhor é o pastor que me conduz
        Em7            A
Não me falta coisa alguma

[Verso 1]
        D7M                 F#m7 Bm7
Pelos prados e campinas verdejantes
         Em          A  F#7(5+)
Ele me leva a descansar
         G7M        F#m7         C7M(9)
Para as águas repousantes me encaminha
      Em7      G7M     Bm7  A
E restaura as minhas forças
     G7M      G#º       A
E restaura as minhas forças

[Refrão]

[Verso 2]
        D7M                 F#m7 Bm7
Ele me guia no caminho mais seguro
         Em7            A
Pela honra do seu nome
        D7M                 F#m7 Bm7
Mesmo que eu passe pelo vale tenebroso
         Em          A  F#7(5+)
Nenhum mal eu temerei
         G7M        F#m7         C7M(9)
Estais comigo com bastão e com cajado
      Em7      G7M     Bm7  A
Eles me dão a segurança
     G7M      G#º       A
Eles me dão a segurança

[Refrão]

[Verso 3]
        D7M                 F#m7 Bm7
Preparais à minha frente uma mesa
         Em7            A
Bem à vista do inimigo
        D7M                 F#m7 Bm7
E com óleo vós ungis minha cabeça
         Em          A  F#7(5+)
E o meu cálice transborda

[Refrão]

[Verso 4]
        D7M                 F#m7 Bm7
Felicidade e todo o bem hão de seguir-me
         Em7            A
Por toda a minha vida
        D7M                 F#m7 Bm7
E na casa do Senhor habitarei
         Em          A  F#7(5+)
Pelos tempos infinitos', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/salmo-22/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9b021119-27dd-582c-9cbf-9c7e407a38ca', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'comunhao', 11, '6df8b998-9a7a-5676-927d-4661ff509ceb', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6c638243-b688-5f01-afa3-23392056ec27', 'Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma', 'Esther Bimbato', 'Am', 'Tom: Am
[Refrão]
              Am                       Dm
Senhor meu Deus, a vós elevo a minha alma!
              G                        Am
Senhor meu Deus, a vós elevo a minha alma!

[Estrofe 1]
                   A7            Dm
Mostrai-me, ó Senhor, vossos caminhos
       G                        Am
E fazei-me conhecer a vossa estrada!
                      A7           Dm
Vossa verdade me oriente e me conduza
          E                         Am
Porque sois o Deus da minha salvação!

[Refrão]

[Estrofe 2]
                A7          Dm
O Senhor é piedade e retidão
          G                        Am
E reconduz ao bom caminho os pecadores
                   A7           Dm
Ele dirige os humildes na justiça
         E                         Am
E aos pobres Ele ensina o seu caminho

[Refrão]

[Estrofe 3]
             A7                       Dm
Verdade e amor são os caminhos do Senhor
             G                           Am
Para quem guarda sua Aliança e seus preceitos
                     A7                Dm
O Senhor se torna íntimo aos que o temem
         E                    Am
E lhes dá a conhecer sua Aliança', 'https://www.youtube.com/watch?v=asBensGd430', 'Cifra Club', 'https://www.cifraclub.com.br/esther-bimbato/salmo-24-senhor-meu-deus-a-vos-elevo-a-minha-alma/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('241f1b9f-5e80-52eb-9bc7-1be69b09604c', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'pos-comunhao', 12, '6c638243-b688-5f01-afa3-23392056ec27', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0d105e7a-04b7-5ccb-a5e3-1a25937933f3', 'Louvarei a Deus', 'Taizé', 'Am', 'Tom: Am
Am      D      Am    F   G    C    E
Louvarei a Deus, seu nome bendizendo
Am      D      Am    F   G    Am   E7
Louvarei a Deus, à vida nos conduz

Louvarei a Deus, seu nome bendizendo
Louvarei a Deus, à vida nos conduz', 'https://www.youtube.com/watch?v=fKn9hNCTkx4', 'Cifra Club', 'https://www.cifraclub.com.br/taize/louvarei-a-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fa8594e5-6997-5d63-ad75-5aa8c9408fd8', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'pos-comunhao', 13, '0d105e7a-04b7-5ccb-a5e3-1a25937933f3', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('676725c0-6c07-559e-b7c6-77da385e5a78', 'Crer em Ti', 'Canal da Graça', 'E', 'Tom: E

Intro:  C#m7  B  A9

E		       A9	 		 B7	         C#m7
Creio em Ti, Senhor, mas aumentai a minha fé
G#m7      	       F#m7 		 B7	               E
Creio em Ti, Senhor, mas aumentai a minha fé (2x)

        C9	      D		     E			          C9            D		           E
Submeto minha inteligência e todo o meu ser à Tua vontade, Pai (2x)

E		          A9	 	    B7	                   C#m7
Espero em Ti, Senhor, mas aumentai minha esperança
G#m7      	       F#m7 		     B7	              	           E
Espero em Ti, Senhor, mas aumentai minha esperança (2x)

        C9	      D		     E			          C9            D		           E
Submeto minha inteligência e todo o meu ser à Tua vontade, Pai (2x)

E		A9	 	    B7	             C#m7
Amo-te, Senhor, mas aumentai o meu amor
G#m7                     F#m7 		      B7	              	       E
Amo-te, Senhor, mas aumentai o meu amor (2x)', 'https://www.youtube.com/watch?v=VD6dbCKVZts', 'Música Católica', 'https://www.musicacatolica.com.br/canaldagraca/cifra/canal-da-graca-crer-em-ti/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('80f96a2f-572c-5bc1-98cb-bae0486c3a83', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'pos-comunhao', 14, '676725c0-6c07-559e-b7c6-77da385e5a78', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2b7a9d86-beb4-5e9e-9de6-354e78f97db7', 'Peregrinos de Esperança (Hino Oficial do Jubileu 2025)', 'Antonio Cartageno / Pierangelo Sequeri / Francesco Meneghello', 'F', 'Tom: F
[Intro] F

[Refrão]
       F    C/E          Dm   Dm/C
Chama viva da minha esperança
      Bb  ( F/A ) Gm      ( C/E  Dm7  C
Este canto       suba para Ti!
 C/Bb ) F/A   A7        ( Dm  Dm/C ) Bb
Seio  eterno de infinita vida
      F/A  Gm     C      F
No caminho eu confio em Ti!

[Primeira Parte]
        Dm      C/D      Dm  Dm/C
Toda a língua, povo e nação
     Bb    C           F  F5+  F6
Tua luz encontra na Palavra
         Gm       A7          Bb  F/A  Gm
Os teus filhos, frágeis e dispersos
     Gm/F       ( Eb   Dm ) C7(4)  C7
Se reúnem no teu Filho amado

[Refrão]

[Segunda Parte]
         Dm     C/D        Dm   Dm/C
Deus nos olha, terno e paciente
           Bb   C            F   F5+  F6
Nasce a aurora de um futuro novo
       Gm    A7          Bb  F/A  Gm
Novos Céus, Terra feita nova
          Gm/F   ( Eb  Dm )  C7(4)  C7
Passa os muros, ‘Spirito de vida

[Refrão]

[Terceira Parte]
         Dm      C/D           Dm   Dm/C
Ergue os olhos, move-te com o vento
          Bb
Não te atrases:
  C             F    F5+  F6
chega Deus, no tempo
        Gm    A7            Bb   F/A  Gm
Jesus Cristo por ti se fez Homem
        Gm/F      ( Eb  Dm ) C7(4)  C7
Aos milhares seguem o Caminho

[Refrão]

[Refrão final — modula para G]
( C/E  D/F# ) G    D/F#         Em   Em/D
Chama     viva da minha esperança
      C     Am7     ( D/F#  C/E  D
Este canto suba para Ti!
 D/C ) G/B   B7        ( Em  Em/D ) C
Seio eterno de infinita vida
      G/B  Am7    D      G9(11)  G
No caminho eu confio em Ti!', 'https://www.youtube.com/watch?v=bSq86Vs_9aA', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/hino-oficial-do-jubileu-2025-peregrinos-de-esperanca/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('425b992d-eedb-5810-882b-186ad470967a', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'final', 15, '2b7a9d86-beb4-5e9e-9de6-354e78f97db7', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f6d059f-4ffd-5c2c-a4a1-b721a90a9098', 'À Senhora Aparecida', 'Pe. Zezinho', 'G', 'Tom: G
[Intro] G  D7  G  D7   G

[Refrão]
G                       E               Am
Venho cantar meu canto, cheio de amor e vida
               D                                  G
Venho louvar aquela a quem chamo "Senhora de Aparecida"
G              E                 Am
Venho louvar Maria mãe do libertador
C              G               D              G
Venho louvar a virgem de cor morena, por seu amor
C              G               D              G   C  G  D7  G
Venho louvar a virgem de cor morena, por seu amor

[Estrofe 1]
G                                E             Am
Quero lembrar os fatos que aconteceram naquele dia
                    D                          G
Quando por entre as redes, aquela imagem aparecia
G                E                             Am
Vendo surgir das águas a tosca imagem de negra cor
C           G              D                 G
Agradeceram todos à mãe de Cristo por tanto amor
C           G              D                 G   C  G  D7  G
Agradeceram todos à mãe de Cristo por tanto amor

[Refrão]

[Estrofe 2]
 G                             E                Am
Quero entender o culto que começou, desde aquele dia
 D                                          G
Muitos não compreendem, dizendo ser uma idolatria
 G              E                             Am
Mas neste simbolismo daquela imagem, de negra cor
 C            G           D              G
Chega-se com Maria ao santuário do Salvador
 C            G           D              G  C G D7 G
Chega-se com Maria ao santuário do salvador

[Refrão]

[Estrofe 3]
G                                  E             Am
Torno a lembrar os fatos que agora tocam a tanta gente
                D                              G
Esta senhora humilde, de cor morena, se fez presente
G            E                                Am
Numa nação, aonde imperava a mancha da escravidão
C               G                  D                  G
Nossa senhora escura nos diz que o Cristo nos quer irmãos
C               G                  D                  G  C G D7 G
Nossa senhora escura nos diz que o Cristo nos quer irmãos

[Refrão]

[Estrofe 4]
G                                  E            Am
Hoje, que eu vejo gente voltar contente de aparecida
                 D                            G
Penso na minha igreja com os pequenos comprometida
G             E                             Am
Penso nas diferenças que ainda ferem o meu país
C                  G               D                G
Peço que a mãe do Cristo conduza o povo ao final feliz
C                  G               D                G  C G D7 G
Peço que a mãe do Cristo conduza o povo ao final feliz

[Refrão]

[Estrofe 5]
G                              E            Am
Hoje eu me fiz romeiro sem ilusão e sem utopia
              D                              G
Fui visitar a casa que construíram pra mãe Maria
G               E                            Am
E, no meu jeito simples de entender esta devoção
C                G                 D              G
Virgem morena eu disse: conduz meu povo à libertação
( C  G  D7  G  C  G )', 'https://www.youtube.com/watch?v=oxtflFnXPTk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/-senhora-aparecida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('550df57a-1c5e-5d63-b99f-eed23f4480cc', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'final', 16, '8f6d059f-4ffd-5c2c-a4a1-b721a90a9098', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('543f04ad-da80-5a30-9434-d4ba3489d6af', '0a4ede61-70e9-51fc-9d95-3c8111e10be0', 'final', 17, '73a7066b-a26e-5e5d-ae44-f31a6116c9ec', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '0a4ede61-70e9-51fc-9d95-3c8111e10be0'; -- deve dar 18

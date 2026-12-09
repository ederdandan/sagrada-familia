-- Repertório 2028-03-26 — 4º Domingo da Quaresma (rosa) — 18 músicas
-- Gerado de repertorio-2028/marco/2028-03-26.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('ff129091-a08b-5236-adb4-c7674c0bb29e', '2028-03-26', '19:00', '4º Domingo da Quaresma', 'rosa', '1ª Leitura: Js 5,9-12 · Salmo: Sl 33(34) — refrão: Provai e vede quão suave é o Senhor! · 2ª Leitura: 2 Cor 5,17-21 · Evangelho: Lc 15,1-3.11-32') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9031c86d-b91f-5f27-b94d-a8efdd432c0c', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'entrada', 0, '11e9941a-1016-56ce-9082-93c50ee71d68', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('df2dfd7c-4ee6-58a0-af51-ebf84b40f31d', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'entrada', 1, '0d2a7852-93b2-509f-a385-20d0cb718969', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'O Senhor É Minha Luz', 'Pe. Jocy Rodrigues', 'Bm', 'Tom: Bm

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 1]
                    Em
1. O Senhor é minha luz,
      A          D
ele é minha salvação.
Bm                   F#
O que é que eu vou temer?
                  Bm
Deus é minha proteção.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 2]
                       Em
2. Quando os maus vêm avançando,
     A           D
procurando me acuar,
Bm                F#
desejando ver meu fim,
              Bm
querendo me matar,
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 3]
                       Em
3. Se um exército se armar
       A            D
contra mim, não temerei.
Bm               F#
Meu coração está firme,
            Bm
e firme ficarei.
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 4]
                     Em
4. Sei que eu hei de ver,
             A         D
um dia, a bondade do Senhor:
Bm                 F#
lá, na terra dos viventes,
               Bm
viverei no seu amor.
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!', 'https://www.youtube.com/watch?v=4As0uVJO1-o', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/o-senhor-e-minha-luz-10-domingo-do-tempo-comum/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e0f37330-3a89-518f-8506-c30b4665ed93', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'entrada', 2, 'c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('322b57c4-3ada-503e-a440-b86b45c157a0', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'É Dom de Amor', 'João de Araújo (letra) / Ir. Míria T. Kolling (música)', 'Am', 'Tom: Am

[Intro] Dm  Am  E7  Am  A7

      Am                  Dm
1. Do céu vai descer o cordeiro!
  E         E7        Am
É dom, puro dom, salvação!
     Am       A7        Dm
No altar do penhor verdadeiro
   Am        E7      A   E7
Também vamos ser oblação

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

      Am                   Dm
2. Na terra já brota a esperança
    E        E7         Am
E a graça de deus vem dizer
      Am      A7      Dm
Que o povo da nova aliança
   Am     E7        A    E7
Também oferenda vai ser

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

     Am                  Dm
3. Irmãos na fé viva exultante
   E        E7         Am
Partilham o pão sempre mais
   Am        A7        Dm
E campos já mais verdejantes
   Am        E7        A    E7
Também já se tornam trigais!

[Refrão]
A       F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am
Mais que fruto é dom de amor!', 'https://www.youtube.com/watch?v=UR4RUO7ez-8', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/e-dom-de-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eb824cbf-5eb2-556d-9070-e1096282a43e', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'oferendas', 4, 'b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'Abençoa', 'Benedikt Enderle e Valerio Ciprì (Gen Rosso)', 'A', 'Tom: A

[Intro] Bm  A  G  F#

[1ª estrofe]
Bm                         A
Noite e dia, longas madrugadas
   F#m           Bm
E a semente espera
D                            A
E o milagre, antigo e sempre novo
   F#m            G
Fecunda toda a terra
        D        A        Bm         D
Do grão morto e pisado, a vida nascerá
   A      F#       B
Na mesa, eis o pão

[Refrão]
E    B    E    B
Abençoa, ó Senhor
A       E/G#              F#
Nossa oferta: dá-nos Tua paz
E       B      G#m    D#m
E a unidade no Teu corpo
C#         E       B
Que se consuma também por nós

[2ª estrofe]
Bm                         A
Nossas vinhas, com o sol aberto
  F#m           Bm
Já estão florindo
D                         A              F#m
E o orvalho, no silêncio, toca os primeiros
   G
Frutos
      D              A
E as cores são mais vivas
Bm                 D
Acendem os grãos maduros
   A          F#   B
Na mesa, eis o vinho

[Refrão]
E     B    E    B
Abençoa, ó Senhor
A        E/G#              F#
Nossa oferta: dá-nos Tua paz
E       B      G#m    D#m
E a unidade no Teu sangue
C#         E       B
Que se consuma também por nós', 'https://www.youtube.com/watch?v=sy29woRjiN0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/08/abencoa-focolares.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7a6ff836-7110-5a8a-80c5-5886b83a3751', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'oferendas', 5, 'cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('269a3488-d480-5f49-9c0b-b79b210ef658', 'Pão e Vinho Apresentamos com Louvor', 'Pe. José Weber', 'C', 'Tom: C

[Intro] C  F  G  C

[Refrão] (2x)
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
1. Pão e vinho, repartidos entre irmãos,
   Dm       G       C     C7
são o laço da unidade do teu povo.
F        G       C       Am
Nossas vidas são também pequenos grãos,
   Dm       G       C
que contigo vão formar o homem novo.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
2. Eis aqui a nossa luta, dia a dia,
   Dm       G       C     C7
pra ganhar com o trabalho nosso pão.
F        G       C       Am
Mas Tu és o alimento da alegria,
   Dm       G       C
que dos pobres fortalece o coração.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
3. Vem, Senhor, vem caminhar à nossa frente,
   Dm       G       C     C7
vem conosco toda a terra transformar.
F        G       C       Am
E no mundo libertado e transparente,
   Dm       G       C
os irmãos à mesma mesa vão sentar.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!', 'https://www.youtube.com/watch?v=JtKWIxq5VO8', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/P%C3%A3o+e+vinho+apresentamos+com+louvor-1732/t=-1', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('519f5881-a715-5977-acd3-5657434a4fae', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'oferendas', 6, '269a3488-d480-5f49-9c0b-b79b210ef658', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e9a821a2-1283-5a8a-b234-6cffa620b0f0', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8e6006dc-f7f8-553c-b691-d750e4155cef', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('149bd36a-4b54-5ec8-a0fa-559fabbe5f19', 'Deus É Rico em Misericórdia', 'Frei Telles Ramon / Adenor Leonardo Terra', 'Bm', 'Tom: Bm
[Estrofe 1]
      Bm    E     Bm             E         F#  B7
1. Deus é rico em misericórdia. Seu amor é grande, sim, por nós
    Em  A       Em          Am     C       F#
Das amarras da antiga morte / Nos livrou, pois ouve nossa voz
    Bm   E         Bm           E       F#  B7
Este amor está em Jesus Cristo / Que por nós morreu e ressurgiu
   Em    A          Em        Am    C        F#
À direita de Deus Pai se encontra / E do céu as portas nos abriu

[Refrão]
   B       C#m      F#
Este é o amor de Deus por nós
E    D#m    C#m           G#m
Caminha conosco!   Visita seu povo!
 E    F#    B
Amor de Deus por nós!

[Estrofe 2]
       Bm     E       Bm         E    F#     B7
2. Quando o povo andou em maus caminhos / Praticando a infidelidade
   Em   A       Em        Am   C       F#
Deus envia os seus mensageiros / Para conduzi-los à verdade
    Bm   E      Bm          E    F#   B7
Mas em nada adianta o envio / E vem logo a escravidão
   Em    A       Em        Am   C   F#
O amor de Deus nunca se cansa / Promovendo a libertação

[Refrão]

[Estrofe 3]
      Bm      E        Bm             E    F#  B7
3. "Qual serpente no deserto, um dia, / Que Moisés ao povo levantou
   Em    A      Em            Am  C       F#
É preciso que o Filho d'' Homem / Mostre ao mundo todo o seu amor
    Bm     E        Bm           E       F#    B7
Os que creem terão a vida eterna / Pois é esta a minha missão
    Em     A       Em       Am    C       F#
Dar a vida em abundância a todos / E livrá-los da condenação"

[Refrão]

[Estrofe 4]
    Bm   E        Bm            E     F#   B7
4. Ó Jerusalém, cidade santa / És perfeita em tudo, na unidade
   Em    A       Em         Am    C          F#
Para lá acorre toda gente; / Que o Senhor de seu louvor se agrade
     Bm    E       Bm            E     F#   B7
E este canto se repita sempre / A Deus que nos dá a salvação
    Em      A        Em        Am    C       F#
Que nos deu seu Filho, Jesus Cristo, / Nossa vida e ressurreição', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/deus--rico-em-misericordia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d7bb0fb9-2e88-5283-a558-f70ecf50a786', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'comunhao', 9, '149bd36a-4b54-5ec8-a0fa-559fabbe5f19', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8e84711-6441-5c53-b640-03788669fd0d', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'comunhao', 10, '6df8b998-9a7a-5676-927d-4661ff509ceb', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'Vem, ó Senhor, com o Teu povo caminhar', 'Fátima de Oliveira e Pe. José Weber', 'G', 'Tom: G

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 1:
            D7                                       G
A boa nova proclamai com alegria
                      Em                                          D7
Deus vem a nós, ele nos salva e nos recria
           Am                                   D7
E o deserto vai florir e se alegrar
                Am                 D7                    G
Da terra seca, flores, frutos vão brotar (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 2:
                    D7                                     G
Eis nosso Deus, e Ele vem para salvar
                 Em                                         D7
Com sua força vamos juntos caminhar
            Am                                           D7
E construir um mundo novo e libertado
          Am                    D7                  G
do egoísmo, da injustiça e do pecado (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 3:
                  D7                                        G
Uma voz clama no deserto com vigor:
                 Em                                        D7
preparai hoje os caminhos do Senhor
                Am                                       D7
Tirai do mundo a violência e ambição
                       Am                  D7                         G
que não nos deixa ver no outro o nosso irmão (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 4:
          D7                                                 G
Distribuí os vossos bens com igualdade,
                 Em                                   D7
fazei na terra germinar fraternidade
                   Am                                         D7
O Deus da vida marchará com o seu povo
                     Am              D7                       G
e homens novos viverão um mundo novo (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 5:
                    D7                                          G
Vem, ó Senhor, ouve o clamor de tua gente
                  Em                                                 D7
que luta e sofre, porém crê que estás presente
                Am                                   D7
Não abandones o teu povo Deus fiel
                      Am                         D7                 G
porque teu nome é Deus conosco, Emanuel (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)', 'https://www.youtube.com/watch?v=owToYKM5if4', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=owToYKM5if4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c25c88ca-05f4-5cb3-b9f1-f6c99ec264e1', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'comunhao', 11, 'e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cb812749-b983-5c45-aec3-96864e5c2e3a', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'pos-comunhao', 12, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'Sempre Te Darei Graças', 'Coral Pequenos Cantores de Curitiba', 'B', 'Tom: B

[Intro] B  F#  G#m
        E  B  F#

B                           F#         G°  G#m                D#m
Graças, sempre te darei graças Senhor,   graças, pelo teu infinito amor
E                         B      C#m            F#            B  B7
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

   E                   F#          D#m      G#m
Jesus, estou em tua mesa de fraterna refeição
C#m                  F#                    B  B7
Fonte de vida, esperança e presença de luz
         E           F#   D#m         G#m
Que me faz ficar contigo e com teu amor
       C#m             F#                E  B/D#
Transborda em meu coração tua paz, Jesus

E                           F#         G°  G#m                D#m
Graças, sempre te darei graças senhor,   graças, pelo teu infinito amor
   E                     B        C#m            F#           B  F#
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

[Solo] B  F#  G#m  E
       B  F#  B7

   E              F#         D#m             G#m
Jesus, eu te agradeço pela tua presença sagrada
    C#m                F#                  B  B7
Tu és verdadeiro alimento no vinho e no pão
       E                 F#            D#m           G#m
Teu corpo e teu sangue saciam toda a sede e toda a fome
      C#m              F#               E  B/D#
Te louvo e te dou graças nesta comunhão

  E                       B           G°  G#m                D#m
Graças, sempre te darei graças senhor,   graças, pelo teu infinito amor
    E                     B       F#                          B  F#
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

[Solo] B  F#  G#m  E
       B  F#  B

  E                   F#         D#m                 G#m
Jesus, és pão vivo do céu, que desceu para a vida do mundo
 C#m           F#                 B       B7
Teu Espírito Santo renova-me e traz a luz
 E                    F#        D#m          G#m
Luz que ilumina os caminhos e conduz a tua igreja
    C#m         F#                E   B/D#
Com fé e confiança, te louvo, Jesus', 'https://www.youtube.com/watch?v=UPKQKcmTKJI', 'Cifra Club', 'https://www.cifraclub.com.br/grupo-de-canto-dalbergia/sempre-te-darei-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e4149c25-2641-51a0-9a8a-e592ad670c71', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'pos-comunhao', 13, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('03951817-aff6-549f-aa69-c1fd75867490', 'As Misericórdias do Senhor', 'Irmã Kelly Patrícia', 'C', 'Tom: C

[Intro] C  G  Dm  Am  C  G  F  G

[Refrão]
C        G     Dm     Am             F
As misericórdias do Senhor eternamente
       C                  F                   G
 eu cantarei, eu cantarei, eu cantarei (2x)

[Estrofe 1]
Em   Am          F                           G
Celebrai o Senhor porque Ele é bom,
Em          Am       F           G
Porque o seu amor é para sempre.

[Refrão]
C        G     Dm     Am             F
As misericórdias do Senhor eternamente
       C                  F                   G
 eu cantarei, eu cantarei, eu cantarei (2x)

[Estrofe 2]
F          G      C      Am   F            G              Am
A casa de Israel repita: "o seu amor é para sempre"
F          G       C      Am   F           G                Am
A casa de Aarão repita: "o seu amor é para sempre"
F          G                C       Am        F       G     Am    Am  G  G
Os que temem o Senhor repitam: "o seu amor é para sempre"', 'https://www.youtube.com/watch?v=7x7j2W-kpH4', 'Música Católica', 'https://www.musicacatolica.com.br/kellypatricia/cifra/kelly-patricia-as-misericordias-do-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2b2a1cdf-245b-5980-9427-5b86aa4517e7', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'pos-comunhao', 14, '03951817-aff6-549f-aa69-c1fd75867490', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f5a0c16-1e5e-5d2c-abdd-0b2255501cbd', 'Hoje É Tempo de Louvar a Deus', 'Mons. Jonas Abib', 'D', 'Tom: D
[Intro] D  G  A

D              G         A
Hoje é tempo de louvar a Deus
D              G         A
Em nós agora habita o Seu Espírito
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)

D              G         A
No meio dos louvores Deus habita
D              G         A
É seu prazer cumprir o que nos diz
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)
D              G         A
Vem louvar', 'https://www.youtube.com/watch?v=Eh7zSfGxvYI', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/hoje-tempo-de-louvar-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8c56573a-6e36-503f-84d8-424372d827ae', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'final', 15, '8f5a0c16-1e5e-5d2c-abdd-0b2255501cbd', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('84ddb588-61c2-56ab-915c-46cf5831de80', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'final', 16, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('774a2d0a-57d7-5153-9fbd-f1f59fca4d14', 'ff129091-a08b-5236-adb4-c7674c0bb29e', 'final', 17, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ff129091-a08b-5236-adb4-c7674c0bb29e'; -- deve dar 18

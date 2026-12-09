-- Semana de exemplo 2026-12-18 — 6ª feira da 3ª Semana do Advento (roxo) — 8 músicas
-- Gerado de repertorio-semana-exemplo/json/2026-12-18.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('b9517fe9-0d3b-535f-acc4-6bfbb4605236', '2026-12-18', '19:00', '6ª feira da 3ª Semana do Advento', 'roxo', '1ª Leitura: Jr 23,5-8 · Salmo: Sl 71(72) — refrão: Nos seus dias, a justiça florirá e paz em abundância, para sempre. · Evangelho: Mt 1,18-24') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43a73066-f7e5-5227-acce-6b2ddbffbd71', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'entrada', 0, '11e9941a-1016-56ce-9082-93c50ee71d68', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1952c39a-7be1-5cc1-9b8e-4e04d3276699', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'ato-penitencial', 1, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('210f3b93-f0ca-5193-83c6-15feb9713a7c', 'Um Coração para Amar', 'Pe. Zezinho', 'G', 'Tom: G

[Estrofe 1]
G              Am
Um coração para amar,
D7             C         G
Pra perdoar e sentir
G7             C
Para chorar e sorrir
D              E
Ao me criar tu me destes
Em             Am
Um coração pra sonhar,
D7             G
Inquieto e sempre a bater
G7             C
Ansioso por entender
D              E
As coisas que tu me deste

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)

[Estrofe 2]
G              Am
Quero que o meu coração,
D7             C         G
Seja tão cheio de paz
G7             C
Que não se sinta capaz,
D              E
De sentir ódio ou rancor
Em             Am
Quero que a minha oração,
D7             G
Possa me amadurecer
G7             C
Leve-me a compreender
D              E
As consequências do amor

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)', 'https://www.youtube.com/watch?v=LadrZqwfq3A', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/157-um-coracao-para-amar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9b9befd2-2fff-53ad-9127-b61650976077', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'oferendas', 2, '210f3b93-f0ca-5193-83c6-15feb9713a7c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('70570373-18dd-5e2a-89dc-aa5f44fdab2b', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'santo', 3, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f22c49f4-893e-5f15-87b0-6f78bdb0f9dd', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'cordeiro', 4, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Dizei, Gritai aos Corações Desanimados', 'Reginaldo Veloso', 'Bm', 'Tom: Bm

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 1]
Bm       F#m Bm             F#m      Bm
LOUVA, JERUSALÉM, LOUVA O SENHOR TEU DEUS:
            F#m  Bm    D       E   F#m
TUAS PORTAS REFORÇOU E OS TEUS ABENÇOOU.
Bm     E      Bm    Em       F#m    Bm    A  Bm
TE CUMULOU DE PAZ E O PÃO DO CÉU TE TRAZ.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 2]
Bm    F#m      Bm           F#m     Bm
SUA PALAVRA, ENVIA, CORRE VELOZ SUA VOZ.
         F#m     Bm   D        E         F#m
DA NÉVOA DESCE O VÉU, UNINDO A TERRA E O CÉU.
Bm        E     Bm       Em      F#m     Bm     A  Bm
AS NUVENS SE DESMANCHAM, O VENTO SOPRA E AVANÇA.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 3]
Bm      F#m     Bm       F#m  Bm
AO POVO REVELOU PALAVRAS DE  AMOR.
      F#m     Bm    D      E     F#m
A SUA LEI NOS DEU E O MANDAMENTO SEU.
Bm          E    Bm    Em    F#m  Bm   A  Bm
COM NINGUÉM FEZ ASSIM, AMOU ATÉ O FIM.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 4]
Bm       F#m   Bm             F#m   Bm
A VIRGEM MÃE SERÁ, UM FILHO À LUZ DARÁ;
           F#m Bm  D       E       F#m
SEU NOME: EMANUEL "CONOSCO DEUS DO CÉU".
Bm       E    Bm  Em      F#m  Bm   A  Bm
O MAL DESPREZARÁ, O BEM ESCOLHERÁ.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 5]
Bm        F#m    Bm             F#m     Bm
AO PAI DO CÉU LOUVEMOS E AO QUE VEM, CANTEMOS.
       F#m     Bm   D       E    F#m
E AO DIVINO, ENTÃO, A NOSSA LOUVAÇÃO!
Bm           E      Bm    Em     F#m  Bm   A  Bm
OS TRÊS, QUE SÃO UM DEUS, EXALTE POVO SEU!

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!', 'https://www.youtube.com/watch?v=astbtjPf3O8', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1479-dizei-gritai-aos-coracoes-3-domingo-do-advento-ano-a', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4b57c22a-f549-5efe-8035-2933ddc30d0a', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'comunhao', 5, 'f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'O Cântico de Maria', 'Walmir Alencar (Ministério Adoração e Vida)', 'F', 'Tom: F

Intro: F9 F4 F F9 F4 F Dm C Bb

F                Dm7         F/C
A minha alma engrandece e glorifica ao Senhor
Bb                  Gm7            C/E
Meu espírito se alegra em Deus, meu Salvador
Bb             C9/E   C      Bb9       Gm         C/E
Meu Salvador, Meu Salvador, Meu Salvador, Meu Salvador

F             Dm                      F/C
Ele olhou minha pequenez, fez-me bendita entre as nações
Bb                      Gm7       C/E
Realizou em mim maravilhas, o Poderoso
Bb9      C9/E  C    Bb9  Gm7      C/E
Poderoso, Poderoso, Poderoso, Poderoso

F           Dm             F/C
A sua misericórdia é de geração em geração
Bb                    Gm7          C
Sobre os que temem Aquele, cujo nome é Santo
Bb9      C9/E  C  Bb9  Gm7      C
É Santo, É Santo, É Santo, É Santo

Bb9
Agiu com poder, com o seu braço forte
C/E                   C
Orgulhosos dispersou, poderosos destronou
Bb9                 Gm7
Exaltou os humildes, saciou os famintos
Bb/C
Despediu os ricos sem nada
Bb9
Lembrou-se do amor a Israel, o seu servo
C9/E               C
Conforme prometeu a nossos pais, em favor
Bb9                   Gm7
De Abraão e sua posteridade, para todo o sempre
Bb/C
Para todo o sempre (2x)

Bb7M(9)    C9/E    C    Bb7M(9)   Gm7      C
Para sempre, Para sempre, Para sempre, Para sempre
Bb9         C9/E    C           Bb9   Gm7       C
Meu Salvador, Poderoso, cujo nome é Santo para sempre!
Gm7          C       Gm7   C      Gm7      C
Para sempre, Para sempre, sempre', 'https://www.youtube.com/watch?v=d6YA9xWcU1M', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-adoracao-vida/o-cantico-de-maria/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cd7059a8-0649-53d8-bdba-8f64416fa867', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'pos-comunhao', 6, '276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fe348950-5bed-5045-9ff4-ac599bac8663', 'Estrela da Manhã', 'Melissa e Mateus', 'A', 'Tom: A
Intro: F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#  A
       F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A      D(add9)  F#m  E     A Bm7 D(add9) E
Mãe do meu Senhor, Mãe do Amor
A      D(add9)   F#m  E    A   Bm7 D(add9) E
Mãe Rainha do Céu, Mãe da Igreja
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A       D(add9)  F#m   E    A   Bm7   D(add9) E
Mãe, senhora da Paz, consolo dos pobres
A       D(add9)    F#m   E    A   Bm7 D(add9) E
Mãe, primeiro sacrário, Ó Imaculada
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor
     E              D
Em ti resplandece o Sol da Justiça
    E              F#m  E   D  F#m E D
Bem-Aventurada pra sempre Maria, Maria
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7   A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   D    A', 'https://www.youtube.com/watch?v=nbymKQN3F7U', 'Cifra Club', 'https://www.cifraclub.com.br/melissa-e-mateus/estrela-da-manha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5bb613eb-25c3-5878-8e5d-5e5be56e0e11', 'b9517fe9-0d3b-535f-acc4-6bfbb4605236', 'final', 7, 'fe348950-5bed-5045-9ff4-ac599bac8663', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'b9517fe9-0d3b-535f-acc4-6bfbb4605236'; -- deve dar 8

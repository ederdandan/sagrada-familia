-- Repertório 2027-02-28 — 3º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2027/fevereiro/2027-02-28.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('4f282944-76fd-5b62-a999-3224005c13bd', '2027-02-28', '19:00', '3º Domingo da Quaresma', 'roxo', '1ª Leitura: Ex 20, 1-17 · Salmo: Sl 18 — refrão: Senhor, tens palavras de vida eterna. · 2ª Leitura: 1Cor 1, 22-25 · Evangelho: Jo 2, 13-25') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7f5e26ed-3677-5e1d-ba85-3c485cc70a84', 'A lei do Senhor é perfeita', 'Músicas Católicas', 'E', 'Tom: E

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 1]
C           D               E
A lei do Senhor Deus é perfeita
C    D            E
Conforto para a alma
A        B  G#m B C#m  B
O testemunho do senhor é fiel
A E       A      B
Sabedoria dos humildes

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 2]
C        D          E
É puro o temor do senhor
C   D          E
Imutável para sempre
A            B          C#m   B
Os julgamentos do Senhor são corretos
e justos igualmente

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 3]
A         G#m  B    C#m
Mais desejáveis do que o ouro são eles,
do que o ouro refinado
A              G#m    B     C#m  B
Suas palavras são mais doces que o mel,
que o mel que sai dos favos

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/salmo-18-a-lei-do-senhor-deus-e-perfeita/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fa989a84-9f20-5557-9cd5-a9836d9d1e24', '4f282944-76fd-5b62-a999-3224005c13bd', 'entrada', 0, '7f5e26ed-3677-5e1d-ba85-3c485cc70a84', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6c47fe3-88f7-56da-9476-2d9d875a1267', '4f282944-76fd-5b62-a999-3224005c13bd', 'entrada', 1, '3ebfeffd-74c5-5e81-bbb8-8f84fa9046d9', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b68849e4-c0be-5995-90a6-5bcf84f20a14', '4f282944-76fd-5b62-a999-3224005c13bd', 'entrada', 2, 'c5aae7e7-4488-57e9-9da5-0457c9d4343b', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('233608bd-b00c-56ec-9ee3-0b255a66a82a', '4f282944-76fd-5b62-a999-3224005c13bd', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9d3015fe-9f64-5f3f-ac11-fd017a707adc', 'Purifica-me, Senhor', 'Pe. João Carlos', 'C', 'Tom: C
[Intro] C  F

C           Am
Purifica-me, Senhor
Dm
Nas tuas águas
G       G7
Purifica-me, Senhor
C    G7
Com o fogo santo
C
Para então cantar
Am       Dm
Para proclamar o teu louvor
G          G7          C
Para bendizer e engrandecer o teu amor
C       C7         F
Para publicar as tuas maravilhas
G/C
Com teu espírito
G7        C
Purifica-me, Senhor

C           Am
Renova-me, Senhor
Dm
Nas tuas águas
G       G7
Renova-me, Senhor
C    G7
Com o fogo santo
C           C7    F       G/C
Para então cantar, com teu espírito
G7        C
Renova-me, Senhor

( G/A  A7 )
D           Bm
Consagra-me, Senhor
Em
Nas tuas águas
A      A7
Consagra-me, Senhor
D    A7
Com o fogo santo
D
Para então cantar
Bm         Em
Para proclamar o teu louvor
A             A7       D
Para bendizer e engrandecer o teu amor
D7           G
Para publicar as tuas maravilhas
A/D       A       D    D/F#   G
Com teu espírito   Consagra-me, Senhor
A/D       A       D
Com teu espírito   Consagra-me, Senhor', 'https://www.youtube.com/watch?v=LM9gl_SXO0M', 'Cifra Club', 'https://www.cifraclub.com/pe-joao-carlos/purifica-me/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('77f56d17-4f63-5d63-a287-295799510be4', '4f282944-76fd-5b62-a999-3224005c13bd', 'oferendas', 4, '9d3015fe-9f64-5f3f-ac11-fd017a707adc', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7fe87462-9da1-58e1-8eb9-684483bcdd77', '4f282944-76fd-5b62-a999-3224005c13bd', 'oferendas', 5, '68d128ae-768b-5fa2-ab94-01ffcb5a7e8c', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7972b5fe-e235-5bc8-9455-2871f5b157af', 'Aceita, ó Pai, a nossa oferta', 'Ir. Maria de Fátima Ávila / Lindberg Pires', 'D', 'Tom: D

[Refrão]
D         Bm      G       A
Aceita, ó Pai, a nossa oferta
transforma tudo o que te damos
F#m       Bm      A7      D
Por Jesus Cristo te pedimos
pois é com Ele que contamos!

[Estrofe 1]
Bm        G       A7      Bm
Ofertamos ao Senhor a nossa luta
para um mundo mais fraterno construir
G         Em      A7      D
Começando o trabalho em nossa casa
na família pra depois se difundir

[Refrão]
D         Bm      G       A
Aceita, ó Pai, a nossa oferta
transforma tudo o que te damos
F#m       Bm      A7      D
Por Jesus Cristo te pedimos
pois é com Ele que contamos!

[Estrofe 2]
Bm        G       A7      Bm
Ofertamos ao Senhor com alegria
nossa vida em sacrifício e oblação
G         Em      A7      D
Por famílias e povos que não sabem
o que é ser fraterno, ser cristão

[Refrão]
D         Bm      G       A
Aceita, ó Pai, a nossa oferta
transforma tudo o que te damos
F#m       Bm      A7      D
Por Jesus Cristo te pedimos
pois é com Ele que contamos!', NULL, 'Livro de Cantos 2011', 'https://www.yumpu.com/pt/document/view/62208512/livrodecantos2011-110125142845-phpapp02/157', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7378bc08-6b63-5468-a25e-90a372ee729b', '4f282944-76fd-5b62-a999-3224005c13bd', 'oferendas', 6, '7972b5fe-e235-5bc8-9455-2871f5b157af', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ca086fb9-4897-58e1-86cc-89b1e783bda1', '4f282944-76fd-5b62-a999-3224005c13bd', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6251dfed-076b-5f48-90c3-7ba4bc82c5f4', '4f282944-76fd-5b62-a999-3224005c13bd', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('adbd5602-5565-5f3c-bebe-f9f45d642a16', 'O Senhor é a minha luz e salvação', 'Católicas', 'F', 'Tom: F

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)

[Estrofe 1]
Dm                     Am
O Senhor é minha luz e salvação
Bb              C  C#º
De quem eu terei medo?
Dm                        C/E
O Senhor é a proteção da minha vida
Bb   Gm       C7
Perante quem eu tremerei?

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F
O Senhor é minha luz e salvação

[Estrofe 2]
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

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F
O Senhor é minha luz e salvação

[Estrofe 3]
Dm                      Am
Sei que a bondade do Senhor eu hei de ver
Bb          C  C#º
Na terra dos viventes
Dm                   C/E
Espera no Senhor e tem coragem,
Bb   Gm       C7
Espera no Senhor!

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/catolicas-2/salmo-26-27-o-senhor-e-minha-luz-e-salvacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6b3ca274-3b33-5892-8c27-aa6b56ccf6d8', '4f282944-76fd-5b62-a999-3224005c13bd', 'comunhao', 9, 'adbd5602-5565-5f3c-bebe-f9f45d642a16', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d94790b5-4c4f-5039-8f84-f4cf717ebb53', 'Eu sou o caminho, a verdade e a vida', 'José Acácio Santana', 'F', 'Tom: F

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 1]
F                          C7  F
1. NINGUÉM CHEGARÁ AO PAI, SE NÃO POR MIM,
C   F C   F
PORQUE EU SOU O CAMINHO.

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 2]
F                              C7  F
2. AS PALAVRAS QUE EU PROCLAMO NÃO SÃO MI-NHAS,
C        F        C   F
SÃO DO PAI QUE HABITA EM MIM;

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 3]
F                    C7  F
3. QUEM ME AMA GUARDARÁ MINHA PALA-VRA,
C     F    C   F
NELE O PAI FARÁ MORA-DA

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 4]
F                            C7  F
4. EM MEU NOME O PAI ENVIARÁ O SANTO ESPÍRITO,
C      F       C   F
PARA VOS LEMBRAR DE TU-DO.

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!', 'https://www.youtube.com/watch?v=4Lfm9KJ-RA4', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/eu-sou-o-caminho-a-verdade-e-a-vida-jose-acacio/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ff31e1ef-b07c-5d33-ab11-24761a4fb2fe', '4f282944-76fd-5b62-a999-3224005c13bd', 'comunhao', 10, 'd94790b5-4c4f-5039-8f84-f4cf717ebb53', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('57c92718-efdd-50b1-aba2-c4287e2380f6', 'Vinde a mim', 'Ministério São João Paulo II', 'D', 'Tom: D

D           A       G           A        D
Preciso de ti Senhor, pois sem ti nada sou
D      A     G                       A              D
Quero ser curado, quero ser transformado pelo teu amor
G                   A
Vinde a mim todos vós que estais cansados
D        A         G
sob o peso de vosso fardo
A           D
Sou Jesus quero te fazer feliz, segue-me
D                     A                G                 A
Te darei o reino dos céus, porque és precioso aos olhos meus
D                  A     G                  A
Só a tua graça me basta, serás feliz se me seguir', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-sao-joao-paulo-ii/vinde-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b476e201-78d7-58ce-8f17-855b59030adc', '4f282944-76fd-5b62-a999-3224005c13bd', 'comunhao', 11, '57c92718-efdd-50b1-aba2-c4287e2380f6', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('87146657-6ae1-5890-a34a-7af5dad06944', 'Santa Cruz', 'Irmã Kelly Patrícia', 'Em', 'Tom: Em
Intro. ( Em D/E )

Em                                              D/E
Clarão que resplandece a eterna Luz
Em                              D/E
Arma da alma amante guerreira (2x)

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

Em                              D/E
Este sinal santo estará
Em                                  D/E
No céu quando o glorioso
Em
Rei vier julgar.  (2x)

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

[Refrão]
Em              C       D       Em
Ó Santa Cruz adorável
Am         Bm   Em
De onde a vida brotou
C D             Em
Nós, por ti redimidos
Am Bm      Em
A ti cantamos louvor (2x)

[Solo]
Em, C, D, Em, Am, Bm, Em

Em          D    Em         D   G       B
Ó Bendita Cruz, adorável Cruz,
Em          D              Em
Te adoramos Santa Cruz

[Refrão]
Em              C       D       Em
Ó Santa Cruz adorável
Am         Bm   Em
De onde a vida brotou
C D             Em
Nós, por ti redimidos
Am Bm      Em
A ti cantamos louvor', NULL, 'Música Católica', 'https://www.musicacatolica.com.br/kellypatricia/cifra/kelly-patricia-santa-cruz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d1a30ca8-3834-5ddd-94af-7bc3d1cca443', '4f282944-76fd-5b62-a999-3224005c13bd', 'pos-comunhao', 12, '87146657-6ae1-5890-a34a-7af5dad06944', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c5bf055a-b538-5979-82d7-99adfde5ea62', 'Guardai-me, ó Deus', 'Comunidade Católica Shalom', 'C', 'Tom: C

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!

[Primeiro Verso]
C        F      Dm    Em   F    Em
Ó Senhor sois minha herança e minha taça, meu destino está
Dm     Em     (F G#º)
Seguro em Vossas mãos
Am     Em     F     G    G#º   Am   Em
Tenho sempre o Senhor ante meus olhos pois se o tenho ao meu
Am     G#     G4    G
Lado, Não vacilo

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!

[Segundo Verso]
C        F      Dm    Em   F    Em   Dm
Eis porque meu coração está em festa, minha alma rejubila de
Em
Alegria
F      Em     Dm    Em    (F G#º)
E até meu corpo no repouso está tranquilo
Am     Em     F     G    G#º   Am   Em
Pois não haveis de me deixar entregue à morte
Am     G#     G4    G
Nem vosso amigo conhecer a corrupção

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!

[Terceiro Verso]
C        F      Dm    Em   F    Em
Vós me ensinais vosso caminho para vida, delícia eterna e
Dm     Em     (F G#º)
Alegria ao vosso lado
Am     Em     F     G    G#º   Am   Em   F
Junto de vós felicidades sem limite, delícia eterna e alegria ao
G#     G4    G
Vosso lado

[Refrão]
C      C7M     Bb7     F/A   Bº
Guardai-me ó Deus porque em vós me refugio!
C      C7M     Bb7     F/A
Guardai-me ó Deus porque em vós me refugio!', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/guardai-me-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05fac43f-de4a-5bd5-8fad-d384d6b0b88d', '4f282944-76fd-5b62-a999-3224005c13bd', 'pos-comunhao', 13, 'c5bf055a-b538-5979-82d7-99adfde5ea62', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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

[Final] C  F', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/perdao-senhor/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a0cb1a07-ef49-57bb-a296-ed13a0d7609d', '4f282944-76fd-5b62-a999-3224005c13bd', 'pos-comunhao', 14, 'f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8659e50e-9eea-5237-8fd3-f3128334197f', 'Ó Mãe de bondade', 'Ministério Magnificat', 'D', 'Tom: D
[Intro] Bm7  A2  G  D/F#  Em9
         D/F#  C7M(13)  G/A  A7(9-)

D2               D/F#  G
Ó Mãe de bondade e misericórdia
Bm7            A2        G
Santa Virgem Maria Mãe de Deus
D2                    D/F#   G
Assim como estivestes de pé junto à cruz
Bm7           A2     G
Do vosso Amado Filho Jesus

D2               D/F#  G
Ó Mãe de bondade e misericórdia
Bm7            A2        G
Santa Virgem Maria Mãe de Deus
D2                    D/F#   G
Assim como estivestes de pé junto à cruz
Bm7           A2     G
Do vosso Amado Filho Jesus

D2               D/F# G     A/G
Eu, pobre e indigno pecador, a vós recorro
F#m11                      Bm11
Com todo o afeto do meu coração, implorando a
E7
Vossa santa piedade
G               A2       D2
Implorando a vossa Santa Piedade

D2               D/F#  G
Ó Mãe de bondade e misericórdia
Bm7            A2        G
Santa Virgem Maria Mãe de Deus
D2                    D/F#   G
Assim como estivestes de pé junto à cruz
Bm7           A2     G
Do vosso Amado Filho Jesus

D2               D/F# G     A/G
Também vos digneis me assistir, não só a mim
F#m11                      Bm11
Pobre pecador, como a todos os sacerdotes que
E7
Hoje celebram
G               A2       D2
Na santa Igreja a Eucaristia Corpo do Senhor
D2               D/F# G     A/G
Auxiliados por vós, possamos oferecer ao Deus
F#m11                      Bm11
Uno o trino a vítima do seu agrado, Amém
E7
Ao Deus uno o trino a vítima do seu agrado, Amém', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-magnificat/o-mae-de-bondade/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b64157d-16d8-5dee-8e9f-8195daa94c64', '4f282944-76fd-5b62-a999-3224005c13bd', 'final', 15, '8659e50e-9eea-5237-8fd3-f3128334197f', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('46fbf7b2-fea9-51b9-b284-7dbe81b4ed1a', 'Bendita sejais, Senhora das Dores', 'Tradicional', 'D', 'Tom: D

[Estrofe 1]
D      Bm7     Em      A7
Ó mãe dolorosa, que aflita chorais
Em     A       G       A       D
Repleta de angústia, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores

[Estrofe 2]
D      Bm7     Em      A7
A voz de Simeão no templo escutais
Em     A       G       A       D
Cruéis profecias, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores

[Estrofe 3]
D      Bm7     Em      A7
O Céu manda um Anjo dizer que fujais
Em     A       G       A       D
Da fúria de Herodes, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores

[Estrofe 4]
D      Bm7     Em      A7
Voltando do templo, Jesus não achais
Em     A       G       A       D
Que susto sofrestes, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores

[Estrofe 5]
D      Bm7     Em      A7
Que dor indizível, quando O encontrai
Em     A       G       A       D
Com a cruz às costas, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores

[Estrofe 6]
D      Bm7     Em      A7
A dor ainda cresce quando contemplais
Em     A       G       A       D
Jesus expirando, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores

[Estrofe 7]
D      Bm7     Em      A7
No vosso regaço, seu corpo abrigais
Em     A       G       A       D
Com ele abraçada, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores

[Estrofe 8]
D      Bm7     Em      A7
Sem filho e tal filho então suportais
Em     A       G       A       D
Cruel solidão, Bendita sejais

[Refrão]
D      Bm7     Em      A7
Bendita sejais, Senhora das Dores
Em     A       G       A       D
Ouvi nossos rogos, Mãe dos pecadores', NULL, 'Som e Liturgia', 'https://www.someliturgia.com.br/som-e-liturgia/bendita-sejais-senhora-das-dores/1621/cifra', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0d8c2121-b943-5297-8610-382313283bfb', '4f282944-76fd-5b62-a999-3224005c13bd', 'final', 16, '46fbf7b2-fea9-51b9-b284-7dbe81b4ed1a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2b468f62-c7bb-5f43-b98a-c5bb3494ca58', 'Senhora das Dores', 'Sebastião Nunes', 'A', 'Tom: A
[Intro] Bm7  C#m
         D  E  A
         D  E  A  E

A                             F#m                Bm7 F#
Nossa senhora das dores, contemplastes teu filho Jesus
Bm7          Bm/A    E      Bm7     E           A  E/G#
Que foi condenado à morte, vindo a morrer numa cruz
F#m            Bm7          D        Bm7         C#m
Por isso nós te pedimos, nos coloca também em teu colo
D         E        A E
E nos conduz a Jesus

A                 A7          D           Bm7                 C#m7
Mãe puríssima, virgem dolorosa, que sofrestes as dores com Cristo Jesus
Bm7                 C#m7    D     E          A  D   E
Ajuda também vossos filhos, a carregar nossa cruz

A                              F#m           Bm7 F#
As sete dores por ti suportadas, traspassaram o teu coração
Bm7          Bm/A    E      Bm7     E           A  E/G#
Mas foi aos pés da cruz, que recebestes a missão
F#m            Bm7          D        Bm7         C#m
Ser mãe da igreja e dos homens, Jesus te entregou todos nós
D         E        A E
Conforme narra joão

A                 A7          D           Bm7                 C#m7
Mãe puríssima, virgem dolorosa, que sofrestes as dores com Cristo Jesus
Bm7                 C#m7    D     E          A  D   E
Ajuda também vossos filhos, a carregar nossa cruz

A                              F#m           Bm7 F#
Agora pedimos copadroeira, interceda junto a Jesus
Bm7       Bm/A        E         Bm7        E         A  E/G#
Por todos aqueles que sofrem, e padecem num mundo sem luz
F#m        Bm7             D  Bm7       C#m
Nos encoraja também a lutar, abençoa teus filhos oh mãe
D      E       A  E
E nos leve a Jesus

A                 A7          D           Bm7                 C#m7
Mãe puríssima, virgem dolorosa, que sofrestes as dores com Cristo Jesus
Bm7                 C#m7    D     E          A  D   E
Ajuda também vossos filhos, a carregar nossa cruz', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/sebastiao-nunes/senhora-das-dores/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('36e265e4-a52d-53c1-a1c0-46f7b1726fda', '4f282944-76fd-5b62-a999-3224005c13bd', 'final', 17, '2b468f62-c7bb-5f43-b98a-c5bb3494ca58', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '4f282944-76fd-5b62-a999-3224005c13bd'; -- deve dar 18

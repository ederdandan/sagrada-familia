-- Repertório 2028-12-03 — 1º Domingo do Advento (roxo) — 18 músicas
-- Gerado de repertorio-2028/dezembro/2028-12-03.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('bb351df1-83b8-5618-b78b-1f85cf1774fe', '2028-12-03', '19:00', '1º Domingo do Advento', 'roxo', '1ª Leitura: Is 2,1-5 · Salmo: Sl 121(122) — refrão: Que alegria quando me disseram: “Vamos à casa do Senhor!” · 2ª Leitura: Rm 13,11-14 · Evangelho: Mt 24,37-44') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'Preparai o Caminho', 'Marcelo Oliveira', 'G', 'Tom: G
[Intro] Em D C  G/B
       Am D/F# G G4 G

[Estrofe 1]
      Am                   D
1. O ISAÍAS, PROFETA, ESCREVEU:
          G     G/B      C
EIS QUE ENVIO O MEU MENSAGEIRO;
     Am                 D
PREPARANDO, À FRENTE, CAMINHO
       Em       D         C    D
PARA O FILHO DO DEUS VERDADEIRO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 2]
        Am                  D
2. NO DESERTO, O BATISTA SURGIU,
      G     G/B      C
O BATISMO ERA O QUE ELE PREGAVA;
   Am                 D
SEU BATISMO ERA DE CONVERSÃO
     Em       D           C
E PERDÃO PARA QUEM SE ACHEGAVA.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 3]
        Am              D
3. DA JUDEIA E DE JERUSALÉM,
      G          G/B       C
TODOS VINHAM PRA TER COM JOÃO;
     Am                D
CONFESSAVAM ALI SEUS PECADOS,
    Em       D         C   D
BATIZAVAM-SE LÁ NO JORDÃO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 4]
         Am                   D
4. EU PROCLAMO QUE, DEPOIS DE MIM,
     G     G/B      C
OUTRO MAIS PODEROSO VIRÁ;
   Am                D
A CORREIA DE SUAS SANDÁLIAS
        Em       D     C   D
NÃO SOU DIGNO DE DESAMARRAR.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 5]
      Am                D
5. EU BATIZO APENAS COM ÁGUA,
     G           G/B      C
MAS AQUELE QUE ESTAIS ESPERANDO
  Am               D
É AQUELE QUE BATIZARÁ
      Em       D      C    D
TODOS VÓS NO ESPÍRITO SANTO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!', 'https://www.youtube.com/watch?v=WAXPko97cZs', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/preparai-o-caminho-marcelo-oliveira/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('89c2b5cd-a137-5ae1-8dbd-d72c30e8c30a', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'entrada', 0, '34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3e00d429-8a0b-5154-9f7e-30c0400b6959', 'Ouve-se na terra um grito', 'Pe. José Raimundo Galvão', 'Bm', 'Tom: Bm

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.

   Bm                G          D
1- É um só canto de amor e esperança
 G                  Em       Bm
Que a terra mãe, germinando contém
A7                 Bm
A ti, Senhor, nós clamamos
G     Em     F#    Bm
Vem, Senhor Jesus, vem.

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.

    Bm            G                 D
2- Mesmo se as guerras destroem a terra
 G                Em       Bm
Pondo em perigo a paz e o bem
A7                    Bm
Que a nossa voz não se canse
G     Em    F#     Bm
Vem, Senhor Jesus, vem.

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.

   Bm                G      D
3- Vem reunir hoje as tuas Igrejas
G           Em         Bm
A tua prece rezamos, também
A7                   Bm
O nosso amor sempre espere
G     Em    F#      Bm
Vem, Senhor Jesus, vem.

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.', 'https://www.youtube.com/watch?v=6G9WrCDzVtE', 'Folheto de Cantos Cifrado — Missa 4º Domingo do Advento (O Canto na Missa — Blog do Jura)', 'https://www.folhetosdecanto.com/2026/11/folheto-de-cantos-cifrado-missa-4.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9e889163-eded-58b5-820d-ecc2f7023e30', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'entrada', 1, '3e00d429-8a0b-5154-9f7e-30c0400b6959', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4f64cb16-cf44-543b-a863-1f3bea250079', 'Maranatha', 'Eliana Ribeiro', 'E', 'Tom: E
[Intro] E  A  E  A
        C#m  A  E
        C#m  A  B

          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria
          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria

         A             B
Junto a toda criação unimos nossas vozes
A/C#                     B/D#
Para uma só voz então clamar

     E             A
Maranathá, vem Senhor Jesus!
    F#m                  D    A/C#
Esperamos Senhor a tua volta
     E             A
Maranathá, vem Senhor Jesus!
     F#m           A      B     E
Preparamo-nos pro dia que há de vir

( C#m  A  E )
( C#m  A  B )

          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria
          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria

         A             B
Junto a toda criação unimos nossas vozes
A/C#                     B/D#
Para uma só voz então clamar

     E             A
Maranathá, vem Senhor Jesus!
    F#m                  D    A/C#
Esperamos Senhor a tua volta
     E             A
Maranathá, vem Senhor Jesus!
     F#m           A      B     E
Preparamo-nos pro dia que há de vir', '', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/maranatha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('018dfc9e-42f3-559c-9333-b1213dd610a4', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'entrada', 2, '4f64cb16-cf44-543b-a863-1f3bea250079', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c2c7c107-4db0-5944-8704-aaa8f7acff38', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba198ffb-042e-58df-afab-3fd408665ed1', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'oferendas', 4, 'b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a7674817-309c-5795-986c-17c952c1167a', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'oferendas', 5, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9cdf802e-a7d7-58e9-8bb0-2c658cf84945', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'oferendas', 6, '269a3488-d480-5f49-9c0b-b79b210ef658', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('811594b8-2545-5f2d-b7f7-3ab7022edc96', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7044ed1e-7199-56bd-b59b-f1e275ec94ff', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1891b12-768c-526d-8ad8-f99bbb778f73', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'comunhao', 9, 'e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e5106bf5-89ff-5879-8137-05e76a644eb6', 'Vem Senhor Jesus', 'Pe. Rafael, Wenderson Marques e Andreza Marques (Banda Capella)', 'D', 'Tom: D

[Intro] D  A  Bm  A  G

D        F#m     Bm                 D
A espera aqui estou  Cheio de esperança
G        D         E                    A
O amor vence o mal  Se faz Eterna aliança
G        D         Em    A           D
O amor vence o mal  Se faz Eterna aliança

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[1º Domingo do Advento - Ano B]
D        F#m     Bm                 A
Ficai atentos  Vigiai pois não sabeis
G        D                E                          A
A hora que o dono da casa vem Atento quer te encontrar
G       D           Em        A                   D
A hora que o dono da casa vem  Atento quer te encontrar

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[2º Domingo do Advento - Ano B]
D     F#m              Bm              A
João Batista é a voz que Clama no deserto
G         D             E                        A
Preparai o caminho do senhor  Endireitai suas veredas
G       D                     Em    A               D
Preparai o caminho do senhor  Endireitai suas veredas

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[3º Domingo do Advento - Ano B]
D       F#m          Bm                D
Joao enviado por Deus  Ele não era a luz
G       D         E                     A
Mas veio para dar, sim testemunho da luz
G       D            Em  A             D
Mas veio para dar, sim testemunho da luz

[Refrão]
D              A
Vem Senhor Jesus
Bm       A   G
Vem Oh Senhor Jesus
Em                Bm
Nossa vida Iluminar
E  A              G   A
A eucaristia nos conduz

[4º Domingo do Advento - Ano B]
D         F#m           Bm                  A
O anjo anuncia a Maria  De ti virá o Salvador
G        D       E                        A
Será chamado de Jesus Deus conosco Emanuel
G        D         Em      A           D    Am
Será chamado de Jesus Deus conosco Emanuel', 'https://www.youtube.com/watch?v=_yNSxQYbARE', 'Cifra Club', 'https://www.cifraclub.com.br/banda-capella/vem-senhor-jesus-canto-comunhao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('db16edc1-cc36-5063-9c02-509932a1651b', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'comunhao', 10, 'e5106bf5-89ff-5879-8137-05e76a644eb6', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Em Vosso Meio Está Alguém', 'Pe. José Weber', 'Am', 'Tom: Am

Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 1]
Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 2]
Am           Em             Am
BENDIREI O SENHOR DEUS EM TODO O TEMPO,
       Am         Em              Am
SEU LOUVOR ESTARÁ SEMPRE EM MINHA BOCA.
      Am         Em       Am
MINHA ALMA SE GLORIA NO SENHOR;
    F          G            Am
QUE OUÇAM OS HUMILDES E SE ALEGREM!

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 3]
Am           Em            Am
COMIGO ENGRANDECEI AO SENHOR DEUS,
    Am          Em           Am
EXALTEMOS TODOS JUNTOS O SEU NOME!
         Am             Em              Am
TODAS AS VEZES QUE O BUSQUEI, ELE ME OUVIU,
     F          G          Am
E DE TODOS OS TEMORES ME LIVROU.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 4]
Am         Em        Am
CONTEMPLAI A SUA FACE E ALEGRAI-VOS,
        Am           Em          Am
E VOSSO ROSTO NÃO SE CUBRA DE VERGONHA!
         Am           Em            Am
ESTE INFELIZ GRITOU A DEUS, E FOI OUVIDO,
      F           G             Am
E O SENHOR O LIBERTOU DE TODA ANGÚSTIA.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 5]
Am          Em        Am
PROVAI E VEDE QUÃO SUAVE É O SENHOR!
        Am            Em           Am
FELIZ O HOMEM QUE TEM NELE O SEU REFÚGIO!
   Am        Em             Am
OS RICOS EMPOBRECEM, PASSAM FOME,
            F          G              Am
MAS AOS QUE BUSCAM O SENHOR NÃO FALTA NADA.

         Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.', 'https://www.youtube.com/watch?v=dlke0E3C-r4', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1483-em-vosso-meio-esta-alguem-3-domingo-do-advento-ano-c', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a45d54a6-c9ce-5926-8d7a-9679342e1045', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'comunhao', 11, '6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9a854504-fec6-5790-8c7f-d743068361f5', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'pos-comunhao', 12, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('48b75064-6c7f-5078-8577-bd02c951a31a', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'pos-comunhao', 13, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bd661ad9-0114-55ba-af0a-b57c178535f4', 'Sacramento da Comunhão', 'Diácono Nelsinho Corrêa (intérprete: Eliana Ribeiro)', 'G', 'Tom: G

[Intro] D  C  G  C
        G  C  D

  G               D            Em
Senhor, quando te vejo no sacramento da comunhão
C               D          G        G/B  C
Sinto o céu se abrir e uma luz a me atingir
    Am                G       C             D4  D
Esfriando minha cabeça  esquentando meu coração

  G                D           Em
Senhor graças e louvores sejam dados a todo momento
C                  D         G         G/B  C
Quero te louvar na dor na alegria e no sofrimento
        Am            D4  D      G    G/B    C
E se em meio a tribulação, eu me esquecer de ti
    Am                        D4  D
Ilumina minhas trevas com tua luz

   G  D               Em
Jesus, fonte de misericórdia que jorra do templo
  Am     G          D  D/C  Bm C°    Em              C
Jesus, o filho da Rainha  Jesus,     rosto divino do homem
  G   Em    D         G   C  D  G  G/B
Jesus,rosto humano de Deus

   G  D               Em
Jesus, fonte de misericórdia que jorra do templo
  Am     G          D  D/C  Bm  C°    Em              C
Jesus, o filho da Rainha  Jesus,     rosto divino do homem
  G   Em    D         G   C  D  G  G/B
Jesus,rosto humano de Deus

C                         D7
Chego muitas vezes em tua casa, meu senhor
Bm                     Em           Em/D
Triste e abatido, precisando de amor
      C               G/B     Am                G
Mas depois da comunhão    tua casa é meu coração
       C                    D4    D
Então sinto o céu dentro de mim
G/B        C                           D/C
    Não comungo porque mereço, isso eu sei
                  Bm                       E4  E
Oh, meu senhor, comungo, pois, preciso de ti
Am                   Am/G       F             G
Quando faltei na missa,   eu fugia de mim de ti
     Am              C          D4       C/E  D
Mas agora eu voltei, por favor aceita-me', 'https://www.youtube.com/watch?v=1Tj3gzS76W4', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/sacramento-da-comunhao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1fb78bb8-d50a-5dc1-a124-ff4e93dea8fb', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'pos-comunhao', 14, 'bd661ad9-0114-55ba-af0a-b57c178535f4', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'Imaculada, Maria de Deus', 'Frei Fabreti — letra: José Thomaz Filho', 'G', 'Tom: G
Intro: G  C  D
       G  C  G

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 1:
                               C
Um coração que era sim para a vida
        D                        G
Um coração que era sim para o irmão
        C                    G
Um coração que era sim para Deus
 E7       Am7       D           G
Reino de Deus renovando este chão

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 2:
                           C
Olhos abertos pra sede do povo
           D                   G
Passo bem firme que o medo desterra
           C                     G
Mãos estendidas que os tronos renegam
 E7       Am7         D7        G
Reino de Deus que renova esta terra

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 3:
                                C
Faça-se, ó Pai, vossa plena vontade
               D                  G
Que os nossos passos se tornem memória
          C               G
Do amor fiel que Maria gerou
 E7       Am7     D7          G
Reino de Deus atuando na História

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz', 'https://www.youtube.com/watch?v=McjfV4cizfA', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1034-imaculada-maria-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('442419c1-f367-5830-8c58-129d15d76b0f', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'final', 15, 'ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b60b59ad-dba5-57e2-8a6a-cb0f7cf02cec', 'Magnificat', 'Cris Deziró', 'C', 'Tom: C

C             G        F
A minh''alma engrandece ao Senhor
        E            Am          F             G
E se alegrou o meu espírito em Deus, meu Salvador
         C          G           F
Pois Ele viu a pequenez de sua serva
       E           Am                F            G
Desde agora as gerações hão de chamar-me de bendita
      E           E7      Am
O poderoso fez em mim maravilhas
  F              G
E Santo é o seu nome!
      E          E7           Am
Seu amor, de geração em geração
       F               G
Chega a todos que o respeitam
       Em                 Am
Demonstrou o poder de seu braço
      F           G
Dispersou os orgulhosos
     Em                       Am
Derrubou os poderosos de seus tronos
       F           G
E os humildes exaltou
    E      E7       Am
De bens saciou os famintos
       F                 G
E despediu, sem nada, os ricos
    E      E7            Am
Acolheu Israel, seu servidor
 F          G
Fiel ao seu amor
       C        G               F
Como havia prometido aos nossos pais
     E         Am             F           G
Em favor de Abraão e de seus filhos para sempre
Em         Am  Em   Am    F              G
Glória ao Pai e ao Filho e ao Espírito Santo
Em   Am  Em     Am       F      G        C
Como era no princípio, agora e sempre. Amém', '', 'Cifra Club', 'https://www.cifraclub.com.br/cris-deziro/magnificat/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('132f5b95-3b7e-5344-b1a5-ffa06d527c71', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'final', 16, 'b60b59ad-dba5-57e2-8a6a-cb0f7cf02cec', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7105a91d-e416-579a-8bd7-d2fdc639ab6d', 'Salve Rainha', 'Iahweh', 'G', 'Tom: G

Intro 3x: G  D  C  D

 G      D
Salve Rainha
 C        D
Mãe de misericórdia
 G       D         C     D
vida, doçura, esperança nossa, salve!
   G       D             C        D
A vós bradamos os degredados filhos de Eva.
   G        D        C          D
A vós suspiramos, gemendo e chorando
Em     Bm      C    D
neste vale de lágrimas.
Em   Bm    C        D  G  D  C  D
Eia pois, advogada nossa,
G            D            C           D
esses vossos olhos misericordiosos a nós volvei,
     G             D         C       D
e depois deste desterro mostrai-nos Jesus,
   Em    Bm    C        D
bendito fruto do vosso ventre,
Em    Bm
ó clemente, ó piedosa,
   C              D      G  D  C  D
ó doce sempre Virgem Maria.
       G  D  C  D
Ave Maria.
         G  D  C  D
Santa Maria.
Solo: G  D  C  D
( G  D  C  D )
   G                  D
Rogais por nós Santa Mãe de Deus
      C           D
Para que sejamos dignos
 G                D                C  D
das promessas do teu filho Jesus Cristo.
  G D  C  D
amém.      (4x)
( G  D  C  D  G )', 'https://www.youtube.com/watch?v=eRfQ6yzV_7E', 'Música Católica (musicacatolica.com.br)', 'https://www.musicacatolica.com.br/iahweh/cifra/iahweh-salve-rainha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6b8b4e5-b00a-52e6-a264-22064c64e033', 'bb351df1-83b8-5618-b78b-1f85cf1774fe', 'final', 17, '7105a91d-e416-579a-8bd7-d2fdc639ab6d', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bb351df1-83b8-5618-b78b-1f85cf1774fe'; -- deve dar 18

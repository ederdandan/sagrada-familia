-- Repertório 2028-03-19 — 3º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2028/marco/2028-03-19.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('67dd2fa1-5384-524c-817f-23e7a60cd7e6', '2028-03-19', '19:00', '3º Domingo da Quaresma', 'roxo', '1ª Leitura: Ex 3,1-8.13-15 · Salmo: Sl 102(103) — refrão: O Senhor é bondoso e compassivo. · 2ª Leitura: 1 Cor 10,1-6.10.12 · Evangelho: Lc 13,1-9') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6cabaf8b-877f-5542-8a29-4be0de52314d', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'entrada', 0, '63f873c2-75ed-536e-ab6e-137f38c082be', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('361a3a4f-5626-593e-b6a6-8f26848f7ea2', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'entrada', 1, 'daf32ec9-b60b-5c7a-b1dc-2f2fe36d7cbc', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e3491cb7-fc64-51bf-95ab-24b200cd55ae', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'entrada', 2, '34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('071ee2b9-bf44-5a67-8c6d-026c4a5f5a4b', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0bca19f8-79df-5a69-9d07-dbb7f8edf1d7', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'oferendas', 4, 'e75af7d2-1edc-535f-8903-e1115ced13c3', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('86b492ff-f4cf-559c-a72d-418a8632b287', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'oferendas', 5, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0f1e520d-b501-519d-a472-a49edb45c864', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'oferendas', 6, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dcf53a79-9e06-5019-9baf-6776f140e3da', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1ffdac58-06de-5db8-8048-7052ead933c1', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0c896d2f-311e-57cd-8365-d624f88bed0e', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'comunhao', 9, 'd1d31303-3c83-5894-b5d0-643884f79f20', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5cc33a5e-efb9-56f2-a104-8c1b7f744f88', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'comunhao', 10, '77770172-69b3-50ec-9d46-5d7fafae0e97', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('36d5aff2-ad58-5588-b23f-6ee4a1e69089', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'comunhao', 11, '149bd36a-4b54-5ec8-a0fa-559fabbe5f19', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5e212bbf-a33a-5bd6-8d75-418addc567ff', 'Salmo 102 (103) – O Senhor É Indulgente e Favorável', 'Marcela Buback', 'C', 'Tom: C
[Intro] C  F  Gm  C  Am / Dm  Gm  C

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável
F              Gm        C         F
O Senhor é indulgente e favorável.

[Estrofe 1]
Am             Dm
Bendize, ó minha alma, ao Senhor,
Gm             C
E todo o meu ser, seu santo nome!
Am             Dm
Bendize, ó minha alma, ao Senhor,
Gm             C
Não te esqueças de nenhum de seus favores!

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 2]
Am             Dm
Pois Ele te perdoa toda culpa,
Gm             C
E cura toda a tua enfermidade;
Am             Dm
Da sepultura Ele salva a tua vida
Gm             C
E te cerca de ternura e compaixão.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 3]
Am             Dm
Não fica sempre repetindo as suas queixas
Gm             C
Nem guarda eternamente o seu rancor
Am             Dm
Não nos trata como exigem nossas faltas
Gm             C
Nem nos pune em proporções às nossas culpas.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 4]
Am             Dm
Quanto os céus por sobre a terra se elevam,
Gm             C
Tanto é grande o seu amor aos que o temem
Am             Dm
Quanto dista o nascente do poente
Gm             C
Tanto afasta para longe nossos crimes.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável
F              Gm        C         F
O Senhor é indulgente e favorável.', 'https://www.youtube.com/watch?v=LNtLXZ64f7w', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/2008-salmo-102-103-o-senhor-e-indulgente-e-favoravel-pocket-terco-marcela-buback', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0fc746a7-35df-5cba-9312-94a65faf8a08', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'pos-comunhao', 12, '5e212bbf-a33a-5bd6-8d75-418addc567ff', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('050ccc07-8b83-51ef-a244-51b6e5a4200f', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'pos-comunhao', 13, 'd43fb5a7-12ef-56bd-82a2-190e819512cd', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
A ti cantamos louvor', '', 'Música Católica', 'https://www.musicacatolica.com.br/kellypatricia/cifra/kelly-patricia-santa-cruz/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6b6a2178-a6f6-5561-abfd-c211a5b53162', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'pos-comunhao', 14, '87146657-6ae1-5890-a34a-7af5dad06944', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d6365675-004d-51e6-a1ad-9c67398bc7c5', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'final', 15, '5527bd6e-919c-5dc1-91fb-d5be8f8a6aef', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('72946055-a0b5-53da-accc-580e987746c6', 'É Missão de Todos Nós', 'Zé Vicente', 'E', 'Tom: E

E                      A  B7            E
O Deus que me criou, me quis, me consagrou para anunciar o seu amor!
E                      A  B7            E
O Deus que me criou, me quis, me consagrou para anunciar o seu amor!

[Estrofe 1]
 B7               E
Eu sou como a chuva em terra seca
 B7               E   E7
Eu sou como a chuva em terra seca
     A         E    B7               E E7
Pra saciar, fazer brotar eu vivo pra amar e pra servir!
     A         E    B7               E E7
Pra saciar, fazer brotar eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 2]
 B7                  E
Eu sou como a flor por sobre o muro
 B7                  E   E7
Eu sou como a flor por sobre o muro
     A         E    B7              E   E7
Eu tenho mel, sabor do céu, eu vivo pra amar e pra servir!
     A         E    B7              E
Eu tenho mel, sabor do céu, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 3]
 B7                 E
Eu sou como estrela em noite escura
 B7                 E  E7
Eu sou como estrela em noite escura
     A        E     B7               E E7
Eu levo a luz, sigo a Jesus, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 4]
 B7            E
Eu sou como abelha na colméia
 B7            E   E7
Eu sou como abelha na colméia
    A          E     B7              E   E7
Eu vou voar, vou trabalhar, eu vivo pra amar e pra servir!
    A          E     B7              E
Eu vou voar, vou trabalhar, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!

[Estrofe 5]
  B7              E
Eu sou, sou profeta da verdade
  B7              E    E7
Eu sou, sou profeta da verdade
       A         E      B7              E   E7
Canto a justiça e a liberdade, eu vivo pra amar e pra servir!
      A         E      B7               E
Canto a justiça e a liberdade, eu vivo pra amar e pra servir!

[Refrão]
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!
 E         A      B7              E
É missão de todos nós, Deus chama, eu quero ouvir a sua voz!', 'https://www.youtube.com/watch?v=NUDdJH03-CY', 'Cifra Club', 'https://www.cifraclub.com.br/ze-vicente/e-missao-de-todos-nos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9448665b-543a-514f-9add-7e6cb7a23b4c', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'final', 16, '72946055-a0b5-53da-accc-580e987746c6', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f864542a-6c19-5839-9786-ba1ed3607090', '67dd2fa1-5384-524c-817f-23e7a60cd7e6', 'final', 17, '53d750eb-f095-5b38-9689-14302566ed01', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '67dd2fa1-5384-524c-817f-23e7a60cd7e6'; -- deve dar 18

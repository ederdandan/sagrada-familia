-- Repertório 2026-12-13 — 3º Domingo do Advento (rosa) — 28 músicas
-- Gerado de repertorio-dezembro/2026-12-13.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('99d9ce6a-03cf-5862-a4a8-c02b51152b99', '2026-12-13', '19:00', '3º Domingo do Advento', 'rosa', '1ª Leitura: Is 61,1-2.10-11 · Salmo: Lc 1 — refrão: A minha alma se alegra no meu Deus · 2ª Leitura: 1Ts 5,16-24 · Evangelho: Jo 1,6-8.19-28') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('767d90f6-719f-5b11-913b-fd871b0bc2df', 'Alegrai-vos, Ele está bem perto', 'Joseph Gelineau', 'A', 'Tom: A

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 1:
                A              G               A
Foste amigo, Senhor, da tua terra
          Em             A                  D
Libertaste os cativos de Jacó
          G              Em                Bm
Perdoaste o pecado de teu povo
            A      G                 A
Encobriste toda a sua falta
                   D           Em              Bm
Não guardaste rancor contra nós
            Em             G             A
Acalmaste o furor da tua ira

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 2:
          A                   G                   A
Restaura-nos, ó Deus e Salvador
       Em                  A                      D
Esquece a tua mágoa contra nós
           G      Em              Bm
Ficarás irritado para sempre?
              Em         G                  A
Guardarás tua cólera sem fim?

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 3:
                A          G                 A
Não darás tua vida novamente
               Em                 A                  D
Ao teu povo que em ti se alegrará?
            G                Em               Bm
Mostra-nos, Senhor, tua bondade
        Em                 G              A
Concede-nos a tua salvação!

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)', 'https://www.youtube.com/watch?v=OV8WAgauFKA', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=OV8WAgauFKA') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7eeaab4d-9c52-57c3-8daf-2f79a9ae31c7', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'entrada', 0, '767d90f6-719f-5b11-913b-fd871b0bc2df', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('ec3664d4-c2ac-58dc-81b9-9cf4eb151ff9', 'Sempre alegrai-vos no Senhor, sempre alegrai-vos!', 'CNBB', 'C', 'Tom: C
[Intro] F  G  C

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!

[Estrofe 1]
  C              F           Dm
Senhor, quem morará em vossa casa
     Dm          G           C
E em vosso Monte santo habitará?
   Am          Dm          G
É aquele que caminha sem pecado
     F         G7       C
E pratica a Justiça fielmente

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!

[Estrofe 2]
       C         F           Dm
Quem pensa a verdade no seu íntimo
      Dm          G          C
E não solta em calúnias sua língua
       Am        Dm           G
Que em nada prejudica o seu irmão
     F         G7             C
Nem cobre de insultos o seu vizinho

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!

[Estrofe 3]
       C             F              Dm
Que sustenta o que jurou, mesmo com dano
      Dm              G          C
Não empresta o seu dinheiro com usura
       Am         Dm              G
Nem se deixa subornar contra o inocente
  F          G7              C
Jamais vacilará quem vive assim!

[Refrão]
G         C             F
Sempre alegrai-vos no Senhor
          G4   G
Sempre alegrai-vos!
C    A        Dm
Eu repito: Alegrai-vos!
    G              Dm             G4    G
O Senhor já se aproxima! Ele está perto!
   C        G    C
Alegrai-vos no Senhor!

C  F   G C
Alegrai-vos!', 'https://www.youtube.com/watch?v=AeX2HeAFvFY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/entrada-do-3-domingo-do-advento-sempre-alegrai-vos-no-senhor-sempre-alegrai-vos/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b56d9c13-2644-545e-a76c-92f2d55b6a0f', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'entrada', 1, 'ec3664d4-c2ac-58dc-81b9-9cf4eb151ff9', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Senhor, vem salvar teu povo', 'Pe. José Weber', 'Em', 'Tom: Em
[Intro] Em  Am  D7  G
        C  Am  Bm7  Em

[Primeira Parte]
    Em          Am      G
Senhor, vem salvar teu povo
                  Am  Em
Das trevas da escravidão!
    C               D
Só tu és nossa esperança
    B7           Em
És nossa libertação!

[Refrão]
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar

[Interlúdio] Em  Am  D7  G
             C  Am  Bm7  Em

[Segunda Parte]
    Em       Am      G
Contigo o deserto é fértil
           Am        Em
A terra se abre em flor
    C                D
Da rocha brota água viva
     B7               Em
Da treva nasce esplendor!

[Refrão]
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar
 Em      Am   D          G
Vem, Senhor, vem nos salvar
 Em      Am   B7       Em
Com teu povo vem caminhar

(Fm  Bbm7  Eb7  Ab)
(Db  Gm7(5-)  C  Fm)

[Terceira Parte]
    Fm        Bbm    Ab
Tu marchas à nossa frente
             Bbm     Fm
És força, caminho e luz
     Db              Eb
Vem logo salvar teu povo
     Cm               Fm
Não tardes, Senhor Jesus!

[Refrão Final]
 Fm      Bbm  Eb         Ab
Vem, Senhor, vem nos salvar
 Fm      Bbm  C        Fm
Com teu povo vem caminhar
 Fm7     Bbm  Eb         Ab
Vem, Senhor, vem nos salvar
 Fm      Bbm  C        Fm
Com teu povo vem caminhar', 'https://www.youtube.com/watch?v=UWNlyTpqOhQ', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/senhor-vem-salvar-teu-povo/simplificada.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5529f4a6-c66a-506f-ad26-45a969bf6374', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'entrada', 2, 'b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('0c7813cc-eddd-5426-8a53-b3c04c59e047', 'Ó vem, Senhor, não tardes mais', 'Zé Vicente', 'Dm', 'Tom: Dm
[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Primeira Parte]
  Gm         C      Bb        F
Ó vem, como chega a brisa do vento
    Gm         Dm       E7          A7
Trazendo aos pobres justiça e bom tempo!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Segunda Parte]
   Gm          C        Bb        F
Ó vem, como a chuva que chega no chão
    Gm      Dm       E7        A7
Trazendo fartura de vida e de pão!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Terceira Parte]
   Gm         C      Bb        F
Ó vem, como chega a luz que faltou
    Gm    Dm        E7       A7
Só Tua palavra nos salva, Senhor!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Quarta Parte]
  Gm         C      Bb        F
Ó vem, como chega a carta querida
    Gm       Dm       E7      A7
Bendito carteiro do Reino da Vida!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Quinta Parte]
  Gm         C      Bb        F
Ó vem, como chega o filho esperado
   Gm      Dm     E7       A7
Caminha conosco, Jesus, Bem amado!

[Refrão]
   Dm                 A7   Dm
Ó vem, senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Sexta Parte]
  Gm         C      Bb     F
Ó vem, como chega o libertador
     Gm       Dm         E7     A7
Das mãos do inimigo nos salva, Senhor', 'https://www.youtube.com/watch?v=jAIea2kDu2c', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/o-vem-senhor-nao-tardes-mais/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('10fcc599-7288-52b7-9601-80ed4dd6b738', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'entrada', 3, '0c7813cc-eddd-5426-8a53-b3c04c59e047', 'Dm', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'Preparai o Caminho', 'Marcelo Oliveira', 'G', 'Tom: G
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
CLAMA A VOZ DO PRECURSOR!', 'https://www.youtube.com/watch?v=WAXPko97cZs', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/preparai-o-caminho-marcelo-oliveira/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('440ffb10-7bd6-5ba6-9ac1-d8591d18c1ec', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'entrada', 4, '34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'G', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'Senhor, Tende Piedade de Nós', 'Irmã Míria T. Kolling', 'C', 'Tom: C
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
Tende piedade de nós!', 'https://www.youtube.com/watch?v=4U7QM8eclUU', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/senhor-tende-piedade-faixa-12-irma.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba6ebf13-09ba-5c4f-8540-2c2e9fdec0f5', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'ato-penitencial', 5, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'É Dom de Amor', 'João de Araújo (letra) / Ir. Míria T. Kolling (música)', 'Am', 'Tom: Am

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
Mais que fruto é dom de amor!', 'https://www.youtube.com/watch?v=UR4RUO7ez-8', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/e-dom-de-amor/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a9d8f992-d355-596a-98d1-7e96cd669f22', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'oferendas', 6, 'b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'A Nossa Oferta Apresentamos no Altar', 'Maria de Fátima de Oliveira / Frei Joel Postma', 'C', 'Tom: C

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
E te pedimos vem senhor nos libertar', 'https://www.youtube.com/watch?v=iTc7lodG44s', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/a-nossa-oferta-apresentamos-apresentacao-das-oferendas/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0cc072eb-57aa-58f1-b30e-320b33543ddc', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'oferendas', 7, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('269a3488-d480-5f49-9c0b-b79b210ef658', 'Pão e Vinho Apresentamos com Louvor', 'Pe. José Weber', 'C', 'Tom: C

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
E pedimos o teu Reino: vem, Senhor!', 'https://www.youtube.com/watch?v=JtKWIxq5VO8', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/P%C3%A3o+e+vinho+apresentamos+com+louvor-1732/t=-1') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a5c045e5-2e52-50c1-a4d4-dc045e80fb35', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'oferendas', 8, '269a3488-d480-5f49-9c0b-b79b210ef658', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('1a84d652-941d-52a7-8da4-d7255418fb09', 'As Nossas Mãos Se Abrem', 'José Raimundo Galvão', 'D', 'Tom: D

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
E fez pousada em Belém', 'https://www.youtube.com/watch?v=h-QR5H31Rp0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/as-nossas-maos-se-abrem/simplificada/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('304276f4-92fa-5b2a-bce8-578be5137153', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'oferendas', 9, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'Abençoa', 'Benedikt Enderle e Valerio Ciprì (Gen Rosso)', 'A', 'Tom: A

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
Que se consuma também por nós', 'https://www.youtube.com/watch?v=sy29woRjiN0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/08/abencoa-focolares.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d7175ed6-c13f-5e44-9031-bdadd0cd090d', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'oferendas', 10, 'cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'A', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'Santo, Senhor, Deus do Universo', 'José Acácio Santana', 'C', 'Tom: C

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
Hosana, Hosana, Hosana nas alturas!', 'https://www.youtube.com/watch?v=YwYrRI1upoY', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/11/santo-senhor-deus-do-universo-coral.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8bf8b6e-07b1-5199-8e81-c5ebf4549c8b', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'santo', 11, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('9235f466-66c8-5d61-8dc7-5318913dfbc1', 'Cordeiro de Deus', 'Marcelo Oliveira — letra: Missal Romano', 'G', 'Tom: G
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
Dai-nos a paz, a vossa paz', 'https://www.youtube.com/watch?v=_TGGrAo7DPI', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/cordeiro-de-deus/missa/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bc81ab93-6f87-5fd9-a28c-a0c63ba9fade', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'cordeiro', 12, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'Vem, ó Senhor, com o Teu povo caminhar', 'Fátima de Oliveira e Pe. José Weber', 'G', 'Tom: G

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
Teu corpo e sangue, vida e força vem nos dar (2x)', 'https://www.youtube.com/watch?v=owToYKM5if4', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=owToYKM5if4') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('663a7442-d6f2-5d1f-8f21-daf6b88f5280', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'comunhao', 13, 'e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('e5106bf5-89ff-5879-8137-05e76a644eb6', 'Vem Senhor Jesus', 'Pe. Rafael, Wenderson Marques e Andreza Marques (Banda Capella)', 'D', 'Tom: D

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
Será chamado de Jesus Deus conosco Emanuel', 'https://www.youtube.com/watch?v=_yNSxQYbARE', 'Cifra Club', 'https://www.cifraclub.com.br/banda-capella/vem-senhor-jesus-canto-comunhao/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c22f179a-ce58-5772-8ee8-c44548b8cfcc', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'comunhao', 14, 'e5106bf5-89ff-5879-8137-05e76a644eb6', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Dizei, Gritai aos Corações Desanimados', 'Reginaldo Veloso', 'Bm', 'Tom: Bm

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
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!', 'https://www.youtube.com/watch?v=astbtjPf3O8', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1479-dizei-gritai-aos-coracoes-3-domingo-do-advento-ano-a') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('07e70bb1-0fef-505e-9535-cd8f6f93adbd', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'comunhao', 15, 'f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Em Vosso Meio Está Alguém', 'Pe. José Weber', 'Am', 'Tom: Am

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
  E DESATAR SUAS SANDÁLIAS.', 'https://www.youtube.com/watch?v=dlke0E3C-r4', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1483-em-vosso-meio-esta-alguem-3-domingo-do-advento-ano-c') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5fa52c0e-df77-52bd-acb8-21aa64cd6cfe', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'comunhao', 16, '6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Am', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'És Tu o Messias', 'Pe. José Weber (José Henrique Weber)', 'Bm', 'Tom: Bm

[Intro] Bm  G7M  F#7  Bm

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 1]
D            G       A
Por que os povos agitados se revoltam?
D            Bm          A
Por que tramam as nações projetos vãos?
D            G       A
Por que os reis de toda terra se reúnem
Bm         A7          D
Contra o Deus onipotente e o seu Ungido?

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 2]
D            G       A
"Vamos quebrar suas correntes", dizem eles,
D            Bm          A
"E lançar longe de nós o seu domínio!"
D            G       A
Ri-se deles o que mora lá nos céus;
Bm         A7          D
Zomba deles o Senhor onipotente.

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 3]
D            G       A
Ele, então, em sua ira os ameaça,
D            Bm          A
E em seu furor os faz tremer, quando lhes diz:
D            G       A
"Fui eu mesmo que escolhi este meu Rei,
Bm         A7          D
E em Sião, meu monte santo, o consagrei!"

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 4]
D            G       A
Foi assim que me falou o Senhor Deus:
D            Bm          A
"Tu és meu Filho, e eu hoje te gerei!
D            G       A
Podes pedir-me, e em resposta eu te darei
Bm         A7          D
Por tua herança os povos todos e as nações."

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 5]
D            G       A
E agora, poderosos, entendei;
D            Bm          A
Soberanos, aprendei esta lição:
D            G       A
Com temor servi a Deus, rendei-lhe glória
Bm         A7          D
E prestai-lhe homenagem com respeito!

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?', 'https://www.youtube.com/watch?v=6NhD1Z6WIN4', 'Cantos Litúrgicos', 'https://www.cantosliturgicos.com.br/2026/12/02/es-tu-o-messias-coro-paulus/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('da3c6601-3e0c-59f9-acc5-8fe7f5d65fad', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'comunhao', 17, 'b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'Bm', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('28e1cec2-a548-581b-8ffe-e340e7d573ad', 'Obrigado, Senhor', 'Martin Valverde', 'G', 'Tom: G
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
O sol cada manhã brilha mais, brilha mais.', 'https://www.youtube.com/watch?v=tsap8J8mNzI', 'Música Católica (musicacatolica.com.br)', 'https://www.musicacatolica.com.br/martinvalverde/cifra/martin-valverde-obrigado-senhor/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('161889c6-cac3-54f5-91ff-2828c84c096d', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'pos-comunhao', 18, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'Sempre Te Darei Graças', 'Coral Pequenos Cantores de Curitiba', 'B', 'Tom: B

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
Com fé e confiança, te louvo, Jesus', 'https://www.youtube.com/watch?v=UPKQKcmTKJI', 'Cifra Club', 'https://www.cifraclub.com.br/grupo-de-canto-dalbergia/sempre-te-darei-gracas/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6254a19a-2274-5ae6-9a12-54417aeab417', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'pos-comunhao', 19, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('bd661ad9-0114-55ba-af0a-b57c178535f4', 'Sacramento da Comunhão', 'Diácono Nelsinho Corrêa (intérprete: Eliana Ribeiro)', 'G', 'Tom: G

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
Mas agora eu voltei, por favor aceita-me', 'https://www.youtube.com/watch?v=1Tj3gzS76W4', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/sacramento-da-comunhao/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f97ecdde-c61c-5f88-a1a5-1157c777797d', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'pos-comunhao', 20, 'bd661ad9-0114-55ba-af0a-b57c178535f4', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'Santa Maria, Eu Quero Te Agradecer (Ação de Graças)', 'Irmã Míria T. Kolling', 'A', 'Tom: A

        A                      D
Santa Maria, eu quero te agradecer
                                 A
Por teu Filho que é a nossa salvação
                                   E
Santa Maria, escuta, eu quero te dizer
                                 A
Teu Jesus está aqui, no meu coração!

        E                  A
Santa Maria, estou tão contente
                   E
Jesus, que está contigo
                   A
Também está com a gente!

        E                     A
Santa Maria, ouve o que eu te digo
                E                  A
Na Santa Eucaristia, Jesus ficou comigo', 'https://www.youtube.com/watch?v=syMrwve_vF0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/santa-maria-eu-quero-te-agradecer-acao-de-gracas/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6b66eb9b-019f-52fb-a359-e771413e06b4', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'pos-comunhao', 21, '27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'A', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'Ação de Graças', 'Marquinho Rossi', 'D', 'Tom: D

D        F#m  A7
Sem entender
          D   D#º
Cheguei aqui
   Em            A7
Eu vim porque disseram
        G#°         D
Que era minha obrigação
          F#   A7
Cumpri, assim,
          D   D#°
Minha missão
        Em              A7
Sem atentar que tu me olhavas,
     Em
Me amavas
  A7        G#°  D
Curavas meu coração

         Am       D     Gm
Somente quando eu me calei
             D/F#       D#°  B7
É que em meu coração falou
       Em  A4
A tua voz
A7      D
Que ressoou:

  Am    D        G
O Sacrifício renovado
       B7         Em    C
Muda a vida, muda tudo.
      Bb°        G
A Esperança esquecida,
        E          A7
Muitas vezes já perdida
      D          G
Ressuscita no Altar.

D        F#m  A7
Sem entender
         D    D#°
Cheguei aqui
   Em            A7
Eu vim porque disseram
        G#°          D
Que era minha obrigação
           F#    A7
Cumpri, assim,
         D    D#º
Minha missão
        Em              A7
Sem atentar que tu me olhavas,
        Em
Me amavas
  A7        G#°  D
Curavas meu coração

         Am        D   Gm
Somente quando eu me calei
             D/F#      D#°  B7
É que em meu coração falou
      Em    A4
A tua voz
A7      D
Que ressoou:

        Am     D    G
O Compromisso comungado
  B7             Em
É Vida, se partilhado.
         Bb°        G
O Pão da Vida só refaz,
      E               A7
Transborda, conduz à Paz
        D             G
A vida que estende a mão.

D      F#m   A7
Eu entendi...
  Bb    Gm   D7+
O teu Amor!', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/marquinho-rossi/acao-de-gracas/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f7f4d8af-88ca-5a3d-8cc9-6556ce080e2e', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'pos-comunhao', 22, 'e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'Imaculada, Maria de Deus', 'Frei Fabreti — letra: José Thomaz Filho', 'G', 'Tom: G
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
Mãe dos aflitos que estão junto à cruz', 'https://www.youtube.com/watch?v=McjfV4cizfA', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1034-imaculada-maria-de-deus') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('47d8d519-5c24-5576-bdb3-03c091ee5b84', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'final', 23, 'ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b60b59ad-dba5-57e2-8a6a-cb0f7cf02cec', 'Magnificat', 'Cris Deziró', 'C', 'Tom: C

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
Como era no princípio, agora e sempre. Amém', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/cris-deziro/magnificat/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eecc684d-6a04-5d63-85cf-91c35c60f638', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'final', 24, 'b60b59ad-dba5-57e2-8a6a-cb0f7cf02cec', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('7105a91d-e416-579a-8bd7-d2fdc639ab6d', 'Salve Rainha', 'Iahweh', 'G', 'Tom: G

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
( G  D  C  D  G )', 'https://www.youtube.com/watch?v=eRfQ6yzV_7E', 'Música Católica (musicacatolica.com.br)', 'https://www.musicacatolica.com.br/iahweh/cifra/iahweh-salve-rainha/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('74ac40e6-1114-5163-b483-0618799f8d0a', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'final', 25, '7105a91d-e416-579a-8bd7-d2fdc639ab6d', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('4c9cb027-ab12-514e-bda3-26a6d322bec1', 'Maria de Nazaré', 'Padre Zezinho', 'E', 'Tom: E

    E        A       B7        E
1-Maria de Nazaré, Maria me cativou.
                       A    B7               E
Fez mais forte a minha fé, e por filho me adotou
 E7                 A
Às vezes eu paro e fico a pensar.
 B7                E
E sem perceber me vejo a rezar
  C#m            F#m
E meu coração se põe a cantar.
B7                 E
Para a virgem de Nazaré
  E7             A
Menina que Deus amou e escolheu.
   B                        E
Pra mãe de Jesus o filho de Deus
  C#m               F#m
Maria que o povo inteiro elegeu.
   B              E
Senhora e mãe do céu.
 E    B     B7   E    E7     A    B       E
Ave Maria, Ave Maria, Ave Maria, Mãe de Jesus
    E                 A     B7            E
2- Maria que eu quero bem, Maria do puro amor.
               A         B7             E
Igual a você ninguém Mãe pura do meu Senhor
   E7                  A
Em cada mulher que a terra criou
    B7            E
Um traço de Deus Maria deixou.
   C#m           F#m
Um sonho de mãe Maria plantou,
   B7                E
Pro mundo encontrar a paz.
  E7              A           B7             E
Maria que fez o Cristo falar Maria que fez Jesus caminhar
 C#m         F#m                  B7           E
Maria que só viveu pra seu Deus  Maria do povo meu', 'https://www.youtube.com/watch?v=odo3QEDVCFA', 'O Canto na Missa – Blog do Jura (folhetosdecanto.com)', 'https://www.folhetosdecanto.com/2014/10/maria-nazare-cativou-forte-fe.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c89b4001-e33e-5a35-a993-9c5243842900', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'final', 26, '4c9cb027-ab12-514e-bda3-26a6d322bec1', 'E', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('68880481-6769-5329-9945-b6a443edf46e', 'A Escolhida', 'Tradicional (DR)', 'D', 'Tom: D

[Intro]
D                     A
Uma entre todas foi a escolhida
Bm                      F#m
Foste tu Maria a serva preferida
G             D
Mãe do meu Senhor
E               A
Mãe do meu salvador
D      G        A      D
Maria, cheia de graça e consolo
G      A              D
Venha caminhar com teu povo
G          A     D    A
Nossa mãe sempre serás
D                     A
Roga pelos pecadores desta Terra
Bm                         F#m
Roga pelo povo que em seu Deus espera
G             D
Mãe do meu Senhor
E              A
Mãe do meu salvador', 'https://www.youtube.com/watch?v=rR1r1G9TY8Q', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/a-escolhida/versao-3.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('21d9e1bc-1ec2-5e9c-8d3d-4a40107b33fd', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'final', 27, '68880481-6769-5329-9945-b6a443edf46e', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '99d9ce6a-03cf-5862-a4a8-c02b51152b99'; -- deve dar 28

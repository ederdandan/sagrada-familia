-- Repertório 2028-12-10 — 2º Domingo do Advento (roxo) — 18 músicas
-- Gerado de repertorio-2028/dezembro/2028-12-10.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('cdd67257-4c56-5e26-958f-580b6e5ff31a', '2028-12-10', '19:00', '2º Domingo do Advento', 'roxo', '1ª Leitura: Is 11,1-10 · Salmo: Sl 71(72) — refrão: Nos seus dias, a justiça florirá. · 2ª Leitura: Rm 15,4-9 · Evangelho: Mt 3,1-12') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0c7813cc-eddd-5426-8a53-b3c04c59e047', 'Ó vem, Senhor, não tardes mais', 'Zé Vicente', 'Dm', 'Tom: Dm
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
Das mãos do inimigo nos salva, Senhor', 'https://www.youtube.com/watch?v=jAIea2kDu2c', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/o-vem-senhor-nao-tardes-mais/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('625d0ae0-c577-5dfc-a72a-a8761598a067', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'entrada', 0, '0c7813cc-eddd-5426-8a53-b3c04c59e047', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Senhor, vem salvar teu povo', 'Pe. José Weber', 'Em', 'Tom: Em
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
Com teu povo vem caminhar', 'https://www.youtube.com/watch?v=UWNlyTpqOhQ', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/senhor-vem-salvar-teu-povo/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2b13db1e-a540-5738-8f28-581415c4c625', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'entrada', 1, 'b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fef6895e-be1f-5e24-8a8f-4d0e0d237b25', 'Novo Amanhecer', 'Comunidade Católica Shalom', 'C', 'Tom: C
[Intro] C  D/F#  F
        C  D/F#  F  F7

C9                 F
Vejo uma estrela a brilhar no céu
C9               F
Que manifesta o Seu Amor
G       Am          C             F
Sim, nascerá toda a Luz de Deus entre nós
G       Am       C               F
E surgirá nova vida, novo amanhece...er

( C  D/F#  F )
( C  D/F#  F )

C9                 F
Vejo uma estrela a brilhar no céu
C9               F
Que manifesta o Seu Amor
G/B       Am          C             F
Sim, nascerá toda a Luz de Deus entre nós
G/B       Am       C               F    G
E surgirá nova vida, novo amanhece...er

C9         D    F                 G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D         F             G4  G
Sim, surgirá entre os homens o Emanuel!
C9        D      F                G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D             F         G4  G
Sim, surgirá entre os homens o Emanuel!

       A9       D9          F#m      E4  E
Vem mudar a história da humanidade
       A9       D9             F#m    E4  E
E trazer salvação e paz aos seus!
        F#m     D9                   A   E/G#
Vem traçar um caminho de luz, de verdade
      Bm         A/C#  D        E     E  D# D
Onde nada é impossível a quem crêêêê  êêê

C9         D     F                 F
Sim, nascerá o Amor de Deus entre nós
Am         D/F#       Dm7
Sim, surgirá entre os homens o Emanuel!
C9        D     F                  G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D             F          G4  G
Sim, surgirá entre os homens o Emanuel! (o Emanueeel!)
C9        D      F                 G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D             F          G4  G
Sim, surgirá entre os homens o Emanuel!

       C  D/F#  F
O Emanuel
       C  D/F#  F
O Emanuel
       C
O Emanuel', 'https://www.youtube.com/watch?v=S51N-U2bGB4', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/novo-amanhecer/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('399c44d0-0547-539b-91e0-57ed93605d8b', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'entrada', 2, 'fef6895e-be1f-5e24-8a8f-4d0e0d237b25', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9ad7bf3e-304a-5203-8486-a6a833e22e31', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5e1f87e4-f40f-573c-b042-1cbaf83693c7', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'oferendas', 4, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('98ef7da6-a163-5ab7-ac93-6f44aa0c26ab', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'oferendas', 5, 'cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a43db165-b10c-56a3-a2bd-071754507af4', 'Estar em Tuas Mãos', 'Comunidade Católica Shalom', 'F#m', 'Tom: F#m

[Intro] F#m  D  A  E
         F#m  D  A  E

[Primeira Parte]
F#m7                   D7M
     Mão na Terra e o coração
  A         C#7(4)
Além deste céu
F#m7                   D7M
     E a semente que brota é
  A              E
Um germe de eternidade
        F#m7       D/F#       A/E  E
Vai brotando, crescendo, esperando
     F#m7     D/F#      A/E  E
É a vida que vem despontar
         D      A/C#       Bm      A      E
E este trigo maduro, a colheita o recolherá

[Refrão]
               A       B/A  D/A
Estar em Tuas mãos, ó Pai
              A  E/G#
E a vida ofertar
    F#m7     F#m7/E    D  A/C#  Bm
No pão e no vinho a Ti
     A          E
E o céu se abrirá
               A     B/A   D/A
Estar em Tuas mãos, Senhor
               A  E/G#
E a vida entregar
   F#m7      F#m7/E  D  A/C#  Bm
A minha oblação em  Ti
 A       E            F#m7  D
Se perderá, frutificará
  A       E    F#m7    D    A       E
Frutificará, frutificará, frutificará!

[Segunda Parte]
F#m7                D7M          A        C#7(4)
     Da videira a flor não restará, passará
F#m7               D7M        A        E
     E o fruto da terra surgirá, brotará
      F#m7     D/F#       A/E  E
Pela força do vento, da chuva
      F#m7         D/F#     A/E  E
E do Sol que traz vida e calor
      D        A/C#         Bm      A     E
Cada dia, crescendo e aprendendo a recomeçar

[Refrão Final]
               A       B/A  D/A
Estar em Tuas mãos, ó Pai
              A  E/G#
E a vida ofertar
    F#m7     F#m7/E    D  A/C#  Bm
No pão e no vinho a Ti
     A          E
E o céu se abrirá
               A     B/A   D/A
Estar em Tuas mãos, Senhor
               A  E/G#
E a vida entregar
   F#m7      F#m7/E  D  A/C#  Bm
A minha oblação em  Ti
 A       E            F#m7  D
Se perderá, frutificará
  A       E    F#m7    D    A       E
Frutificará, frutificará, frutificará!', 'https://www.youtube.com/watch?v=TZe3-5rb3c4', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/06/estar-em-tuas-maos-com-shalom.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2163768c-77ec-53a0-9404-67bd1d9329fd', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'oferendas', 6, 'a43db165-b10c-56a3-a2bd-071754507af4', 'F#m', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d3b18d08-d545-5765-b5ff-4a7ef65f0ca9', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a92c66fa-8eb6-5223-8f92-57f1c932bdc7', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('63d75ce1-1b88-58bb-a013-e4d03407a98c', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'comunhao', 9, 'f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4c5d6658-a819-5873-9635-81e1d9645f48', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'comunhao', 10, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d856c829-6158-52b7-8c10-7efe5e1a565b', 'Eu Sou o Pão da Vida', 'Padre Kleber Tostes', 'C', 'Tom: C

C               Dm
Eu sou o Pão da Vida!
 Am                            Em
Aquele que crê em mim não terá fome
    F             G     C    G/B  Am
Aquele que crê em mim jamais terá sede
 Dm   G7       C
Disse Jesus às gerações!

 C                   Dm  Am           Em
Quando se come deste pão e se bebe do vinho
F         G    C  G/B Am  Dm    G7             C
Fica me amando em oração, e esperando a minha volta

          Am              Em
Podes confiar, Eu estou aqui
              F  G7          C
Pra te resgatar, és um filho meu!

          Am                Em
Prova de amor já dei pra você
  F           G7               C
Quando numa cruz eu me entreguei!', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-kleber-tostes/eu-sou-o-pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cecfa552-d05a-5ae7-9fa9-5cebae729f0b', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'comunhao', 11, 'd856c829-6158-52b7-8c10-7efe5e1a565b', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'Santa Maria, Eu Quero Te Agradecer (Ação de Graças)', 'Irmã Míria T. Kolling', 'A', 'Tom: A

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
Na Santa Eucaristia, Jesus ficou comigo', 'https://www.youtube.com/watch?v=syMrwve_vF0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/santa-maria-eu-quero-te-agradecer-acao-de-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('12dfc88a-084b-52b5-a4ca-03b138ab202d', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'pos-comunhao', 12, '27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'Ação de Graças', 'Marquinho Rossi', 'D', 'Tom: D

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
O teu Amor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/marquinho-rossi/acao-de-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f0f2564c-df0e-5d44-a482-f978af54c11c', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'pos-comunhao', 13, 'e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bb292b10-764d-5819-ac6c-d4f6fab686df', 'Magnificat - Cântico de Maria', 'Marcelo Oliveira', 'D', 'Tom: D

Intro: D C G D (bis)

D G C G
C       G                  D
Manifestou o poder do seu braço
C         G                 D
Desconcertou os corações assoberbados
C            G            D
Derrubou do trono os poderosos
C    G        D      D A/C#
Exaltou os humildes

(Refrão)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D    D A/C#
Meu espírito exulta de alegria
Bm                F#m
Minha alma glorifica o Senhor
C               G           D   C
Meu espírito exulta de alegria
G              D                     C
Em Deus, meu Salvador. Meu espírito exulta. (3x)

(Verso 1)
C          G             D
Saciou os indigentes de bens
C            G               D
Despediu os ricos de mãos vazias
C   G        D    C            G         D
Acolheu a Israel, lembrado de sua misericórdia
C         G           D
Conforme prometera a nossos pais
C         G         D        C G D
Em favor da posteridade de Abraão

(Refrão)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D    D A/C#
Meu espírito exulta de alegria
Bm                F#m
Minha alma glorifica o Senhor
C               G           D   C
Meu espírito exulta de alegria
G              D                     C
Em Deus, meu Salvador. Meu espírito exulta. (3x)

(Refrão final)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D
Meu espírito exulta de alegria', '', 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/magnificat-cantico-de-maria', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1614c64c-3b66-5264-a837-ba68e4c97dcc', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'pos-comunhao', 14, 'bb292b10-764d-5819-ac6c-d4f6fab686df', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4c9cb027-ab12-514e-bda3-26a6d322bec1', 'Maria de Nazaré', 'Padre Zezinho', 'E', 'Tom: E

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
Maria que só viveu pra seu Deus  Maria do povo meu', 'https://www.youtube.com/watch?v=odo3QEDVCFA', 'O Canto na Missa – Blog do Jura (folhetosdecanto.com)', 'https://www.folhetosdecanto.com/2014/10/maria-nazare-cativou-forte-fe.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ed9a2d16-0f4f-5677-b5d9-066d2a4148e3', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'final', 15, '4c9cb027-ab12-514e-bda3-26a6d322bec1', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('68880481-6769-5329-9945-b6a443edf46e', 'A Escolhida', 'Tradicional (DR)', 'D', 'Tom: D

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
Mãe do meu salvador', 'https://www.youtube.com/watch?v=rR1r1G9TY8Q', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/a-escolhida/versao-3.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5eacdc44-69cc-5361-a2f8-809264316be2', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'final', 16, '68880481-6769-5329-9945-b6a443edf46e', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b364d60b-2d1a-54ff-9511-a1b7ab01ef0a', 'Como o sol nasce da aurora', 'Letra: Armindo Trevisan / Música: Reginaldo Veloso', 'Em', 'Tom: Em

Antífona:
Em                                D       Em
Como o sol nasce da aurora, de Maria nascerá
  C                Am       B7            Em
Aquele que a terra seca, em jardim converterá
   Am                          B7              Em
Ó Belém, abre teus braços, ao Pastor que a ti virá
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

1.
  Am                      Em   Am                    Em
Ouve, ó Pastor do teu povo, vem do alto céu onde estás
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

2.
  Am                      Em   Am                    Em
Vem, teu rebanho salvar, mostra o amor que lhe tens
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

3.
  Am                      Em   Am                    Em
Salva e protege esta vinha, foi tua mão que a plantou
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

(Repete-se a antífona no fim)
Final: (Em  Am  Em)', 'https://www.youtube.com/watch?v=7HPjH19ndGA', 'Cifra Club (Músicas Católicas) — versão simplificada-2', 'https://www.cifraclub.com.br/catolicas/como-o-sol-nasce-da-aurora/simplificada-2/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c9c64406-11b3-5dd9-93de-2caa67476f18', 'cdd67257-4c56-5e26-958f-580b6e5ff31a', 'final', 17, 'b364d60b-2d1a-54ff-9511-a1b7ab01ef0a', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'cdd67257-4c56-5e26-958f-580b6e5ff31a'; -- deve dar 18

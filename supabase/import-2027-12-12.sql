-- Repertório 2027-12-12 — 3º Domingo do Advento (rosa) — 18 músicas
-- Gerado de repertorio-2027/dezembro/2027-12-12.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('2bf959bf-ec57-548f-9d63-5d81058b5f41', '2027-12-12', '19:00', '3º Domingo do Advento', 'rosa', '1ª Leitura: Sf 3,14-18a · Salmo: Is 12 — refrão: Exultai cantando alegres, habitantes de Sião, porque é grande em vosso meio o Deus Santo de Israel! · 2ª Leitura: Fl 4,4-7 · Evangelho: Lc 3,10-18') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('767d90f6-719f-5b11-913b-fd871b0bc2df', 'Alegrai-vos, Ele está bem perto', 'Joseph Gelineau', 'A', 'Tom: A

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
Sim, alegrai-vos mais no Senhor! (2x)', 'https://www.youtube.com/watch?v=OV8WAgauFKA', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=OV8WAgauFKA', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ba55fff5-6c87-503b-aa29-80dacc911c49', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'entrada', 0, '767d90f6-719f-5b11-913b-fd871b0bc2df', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ec3664d4-c2ac-58dc-81b9-9cf4eb151ff9', 'Sempre alegrai-vos no Senhor, sempre alegrai-vos!', 'CNBB', 'C', 'Tom: C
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
Alegrai-vos!', 'https://www.youtube.com/watch?v=AeX2HeAFvFY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/entrada-do-3-domingo-do-advento-sempre-alegrai-vos-no-senhor-sempre-alegrai-vos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('85ee7e2c-95eb-5f98-bae5-eecfea45b7b2', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'entrada', 1, 'ec3664d4-c2ac-58dc-81b9-9cf4eb151ff9', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('877e9307-0e4e-5f69-b855-907b21b50239', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'entrada', 2, 'b61cc5ca-9f13-57ca-ae65-123ea6116df6', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c3404628-69d0-5fe7-8e61-9297bd9ddf5c', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4f8970fe-b701-5f2f-9ea9-40e437019cd6', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'oferendas', 4, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d3db41a6-5560-5a04-a183-5bf1b72a3abe', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'oferendas', 5, 'cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cb8b1d06-5dad-5df6-b8ac-e47b261ad17b', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'oferendas', 6, 'a43db165-b10c-56a3-a2bd-071754507af4', 'F#m', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d998b1e3-eb80-53fc-a513-637c68af274e', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7312df26-3ee0-5549-aa4c-86b184623582', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9211c279-cf01-5e2e-bb18-a67013786e70', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'comunhao', 9, 'f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'És Tu o Messias', 'Pe. José Weber (José Henrique Weber)', 'Bm', 'Tom: Bm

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
Ou é outro o esperado?', 'https://www.youtube.com/watch?v=6NhD1Z6WIN4', 'Cantos Litúrgicos', 'https://www.cantosliturgicos.com.br/2026/12/02/es-tu-o-messias-coro-paulus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f0e8c0fd-ee30-570f-8c3a-3a085fca7e40', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'comunhao', 10, 'b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a8d34265-0850-5659-8a05-61fe73045c59', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'comunhao', 11, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('47c967d8-7b66-5f77-bb57-84d46ee32159', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'pos-comunhao', 12, '27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e3e50f9e-cd88-5548-844e-c7924bd89a23', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'pos-comunhao', 13, 'e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('301b28ee-b563-5c98-8874-3e46a29bd594', 'Magnificat', 'Ministério Amor e Adoração', 'E', 'Tom: E

Intro: C#m A B C#m A B
       C#m A E

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador (2x)

A              B              A
Porque ele olhou minha pequenez
B               E/G#
Fez-me bendita entre as nações
A              B
Realizou em mim maravilhas
A        B          A         B         E/G#
Os poderosos derrubou, os humildes exaltou
A            B     A/C#
O seu nome é santo
F#m     E/G#       A               B
Sua misericórdia se estende de geração em geração

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador (2x)

A     B          A             B               E/G#
Os famintos saciou, de mãos vazias os ricos deixou
A               B
Acolheu Israel, seu servidor
A      B          A         B        E/G#
Como aos nossos pais prometera a Abraão
A               B
Em favor dos seus filhos para sempre
F#m      E/G#      A              B
Sua misericórdia se estende de geração em geração

Solo: E B/D# D A/C# E F#m G A

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador

Final: C#m A B
       C#m A E', 'https://www.youtube.com/watch?v=1f_1N6_rw8M', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/ministerio-amor-e-adoracao-magnificat.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3443fbe0-4e36-59cb-bf98-02a2d6d082e4', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'pos-comunhao', 14, '301b28ee-b563-5c98-8874-3e46a29bd594', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a38d3c47-23ae-5b16-aa47-c5d1e002914b', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'final', 15, '4c9cb027-ab12-514e-bda3-26a6d322bec1', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05603d93-1dcf-5600-b62a-6b5ff201ffb9', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'final', 16, '68880481-6769-5329-9945-b6a443edf46e', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('36a6c1e2-a511-5e17-b0c5-d0f70b1bc881', '2bf959bf-ec57-548f-9d63-5d81058b5f41', 'final', 17, 'b364d60b-2d1a-54ff-9511-a1b7ab01ef0a', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '2bf959bf-ec57-548f-9d63-5d81058b5f41'; -- deve dar 18

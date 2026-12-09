-- Repertório 2029-12-09 — 2º Domingo do Advento (roxo) — 18 músicas
-- Gerado de repertorio-2029/dezembro/2029-12-09.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('e5005b34-46d9-52c9-a837-d3cecda21245', '2029-12-09', '19:00', '2º Domingo do Advento', 'roxo', '1ª Leitura: Is 40,1-5.9-11 · Salmo: Sl 84(85) — refrão: Mostrai-nos, ó Senhor, vossa bondade e a vossa salvação nos concedei! · 2ª Leitura: 2Pd 3,8-14 · Evangelho: Mc 1,1-8') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8494db5d-a21c-5c0c-ac94-9b987f9532aa', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'entrada', 0, '34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c925cc22-174f-539b-afe5-4a8f4ea68bf2', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'entrada', 1, '3e00d429-8a0b-5154-9f7e-30c0400b6959', 'Bm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c0e75687-700a-5d6b-851e-517df90f2d01', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'entrada', 2, '0c7813cc-eddd-5426-8a53-b3c04c59e047', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c4c1fcd0-b60f-5d65-ade7-b466999f8d67', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d2133ab3-63c7-5b38-9099-ca4a5a2181f8', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'oferendas', 4, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9d409cc5-51cd-5662-a5d2-e8f087777260', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'oferendas', 5, 'cae6cf0b-3cfb-5248-bf6d-6e163334436e', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b0ae7af9-34b8-50c9-b3fb-55f462c6c157', 'Nossa Oferta de Amor', 'Ministério Missionário Shalom (Comunidade Católica Shalom)', 'D', 'Tom: D

[Intro] Bm  G/B  D  A/C#  Bm  G/B  D  A/C#  Em  D/F#  G

[Estrofe 1]
 D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A           Em   D/F#   G
Como o grão de trigo cai e morre para frutificar
 D              A              G
Dons que se consagram neste altar
    D           A       G
O Eterno vem o tempo tocar
     Bm         G       D         A    Em
Sacrifício de amor que sempre se renovará
          D/F#              G                  A   A#°
Como no Altar da Cruz, o milagre da vida se fará

[Refrão]
     Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)
    Bm   G   D    A      Bm   G   D  A/C#   Em   D/F#   G
De amo...o...o...or, de amo...o...o...or

[Estrofe 2] (repete a Estrofe 1)
 D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A           Em   D/F#   G
Como o grão de trigo cai e morre para frutificar
 D              A              G
Dons que se consagram neste altar
    D           A       G
O Eterno vem o tempo tocar
     Bm         G       D         A    Em
Sacrifício de amor que sempre se renovará
          D/F#              G                  A   A#°
Como no Altar da Cruz, o milagre da vida se fará

[Refrão Final]
     Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)
    Bm   G   D  A/C#    Bm  G    D   A
De amor (Ô...Ô...Ô) de amor (Ô....Ô...Ô)
     Bm G   D  A/C#     Bm G   D   A   Em   D/F#   G
De amor (Ô...Ô...Ô) de amor (Ô...Ô...Ô)', '', 'Cifra Club', 'https://www.cifraclub.com.br/missionario-shalom/nossa-oferta-de-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c18253f4-6184-5fb8-8f9f-5ab7a709b2ed', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'oferendas', 6, 'b0ae7af9-34b8-50c9-b3fb-55f462c6c157', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('440f0d74-18d5-532f-912b-a7ca3da055a0', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9de03512-7707-5583-9b2f-1bee7808da00', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a3419631-5be6-5485-8793-1d487b083cb5', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'comunhao', 9, 'e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3afa090c-014c-5d9c-b0ea-70395e9bf283', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'comunhao', 10, 'e5106bf5-89ff-5879-8137-05e76a644eb6', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6ef00b0e-8f40-512e-96e3-b444f9f9e978', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'comunhao', 11, '6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e0d32767-2ffc-5cb5-a966-c07a8e96d8e6', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'pos-comunhao', 12, 'e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6a682f1e-8264-5e75-a688-3487dabc4988', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'pos-comunhao', 13, '27d6268e-ee8c-5a5c-9e7c-f7c810e5a817', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('15d02c43-e268-5f55-8221-10d9fde2d65a', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'pos-comunhao', 14, '301b28ee-b563-5c98-8874-3e46a29bd594', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('50d518b2-2e02-510c-957a-fb4028afa771', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'final', 15, 'ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8b8e6847-ef5d-55af-8e9f-5fecb82fb9fa', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'final', 16, '68880481-6769-5329-9945-b6a443edf46e', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eff50ca4-3354-53ee-a32a-7ae23de4c8b6', 'e5005b34-46d9-52c9-a837-d3cecda21245', 'final', 17, '7105a91d-e416-579a-8bd7-d2fdc639ab6d', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'e5005b34-46d9-52c9-a837-d3cecda21245'; -- deve dar 18

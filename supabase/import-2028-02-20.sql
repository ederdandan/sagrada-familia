-- Repertório 2028-02-20 — 7º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/fevereiro/2028-02-20.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('d1ad601e-8a39-5577-86e9-32609b5be515', '2028-02-20', '19:00', '7º Domingo do Tempo Comum', 'verde', '1ª Leitura: 1Sm 26,2.7-9.12-13.22-23 · Salmo: Sl 102(103) — refrão: O Senhor é bondoso e compassivo. · 2ª Leitura: 1 Cor 15,45-49 · Evangelho: Lc 6,27-38') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bc391f07-509d-5680-bc7f-36ca93042bd0', 'Amai-vos', 'Marcos Pavan', 'G', 'Tom: G

[Intro] G  C  Am  D  G  C  Am  D

[Refrão] (2x)
  G                             C                  Am
Amai-vos uns aos outros eis o novo mandamento  Amai-vos uns
             D                  G                    C  Am
Aos outros sem ressentimento Amai-vos uns aos outros      e
        D
Sejam felizes

            C              D          G           Em
Que seja assim no meio de vós amor comum sem intenção amar
  C                Am                D              C
Amar a quem te acompanha e te quer feliz  Também assim aqui e
  D            G           Em        C               Am
Agora abrir o coração perdoar amar amar a quem te magoa e ter
        D
Quer infeliz

(Refrão)

[Solo] C  D  G  Em  C  Am  D  G', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcos-pavan/amai-vos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3e43177a-e989-5b69-8569-4d60ba01903a', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'entrada', 0, 'bc391f07-509d-5680-bc7f-36ca93042bd0', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0278f711-89a8-5393-92e0-44e5c415e2cc', 'Cantai ao Senhor um Cântico Novo', 'Pe. Jonas Abib', 'Gm', 'Tom: Gm
[Intro] Gm  Dm  A7  Dm

[Estrofe 1]
Dm             A7
Cantai ao Senhor um cântico novo
Dm
Cantai ao Senhor um cântico novo
D7             Gm
Cantai ao Senhor um cântico novo
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 2]
Dm             A7
Porque Ele fez, Ele faz maravilhas
Dm
Porque Ele fez, Ele faz maravilhas
D7             Gm
Porque Ele fez, Ele faz maravilhas
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 3]
Dm             A7
É Ele quem dá o Espírito Santo!
Dm
É Ele quem dá o Espírito Santo!
D7             Gm
É Ele quem dá o Espírito Santo!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 4]
Dm             A7
Jesus é o Senhor! Amém Aleluia!
Dm
Jesus é o Senhor! Amém Aleluia!
D7             Gm
Jesus é o Senhor! Amém Aleluia!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 5]
Dm             A7
Louvai o Senhor! Amém Aleluia!
Dm
Louvai o Senhor! Amém Aleluia!
D7             Gm
Louvai o Senhor! Amém Aleluia!
Dm             A7        Dm
Louvai o Senhor! Louvai o Senhor!
Dm             A7        Dm        A7        Dm
Louvai o Senhor! Louvai o Senhor!', 'https://www.youtube.com/watch?v=R1_smH9qX7o', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1560-cantai-ao-senhor-um-cantico-novo-pe-jonas-abib', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('384d8ae2-bfc1-58d5-a687-933b5855e440', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'entrada', 1, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2206db6a-23fd-5b49-a480-e37bc9faabc6', 'Senhor, quem entrará?', 'Pe. Zezinho', 'C', 'Tom: C

 C                   Am       Dm    G       C
 Senhor quem entrará no Santuário pra Te Louvar?
 C                   Am       Dm    G       C
 Senhor quem entrará no Santuário pra Te Louvar?
 C7               F     G             Em  Am
 Quem tem as mãos limpas, e o coração puro
              Dm     G         C
 Quem não é vaidoso e sabe amar
      C             Am          Dm    G      C
 Senhor eu quero entrar no Santuário pra Te Louvar
 C7              F    G             Em  Am
 Oh dai-me mãos limpas e um coração puro
             Dm     G         C
 Arranca vaidade ensina a Me amar
 C                   Am       Dm    G      C
 Senhor já posso entrar no Santuário pra te Louvar
C7               F     G             Em  Am
 Teu sangue me lava, Teu fogo me queima
              Dm     G         C
 O Espírito Santo inunda meu ser', 'https://www.youtube.com/watch?v=LrA4JDvoU9g', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/senhor-quem-entrara/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e13cd501-1cce-587c-a252-ce6fa55698c4', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'entrada', 2, '2206db6a-23fd-5b49-a480-e37bc9faabc6', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8e19b9ca-fd8e-5123-8a68-ce81edb3600a', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'Glória a Deus nas Alturas', 'Pe. Lindomar Lopes Silva', 'G', 'Tom: G

G             D/F#    Em     Bm C
Glória a Deus nas alturas
                         Bm  C
e paz na terra aos homens por Ele amados
                                       D7
(bis)

Em         Bm
Senhor Deus, Rei dos céus,
          Em             Bm
Deus Pai todo-poderoso:
             Em         Bm
nós Vos louvamos,
             Em         Bm
nós Vos bendizemos,
             Em         Bm
nós Vos adoramos,
             Em         Bm
nós Vos glorificamos,
             Em         Bm
nós Vos damos graças,
             Em         C
por vossa imensa glória.
                    D
Glória a Deus nas alturas
e paz na terra aos homens por Ele amados

Em         Bm
Senhor Jesus Cristo, Filho Unigênito,
Em         Bm
Senhor Deus, Cordeiro de Deus, Filho de Deus Pai:
Em         Bm
Vós que tirais o pecado do mundo,
Em         Bm
tende piedade de nós;
Em         Bm
Vós que tirais o pecado do mundo,
Em         Bm
acolhei a nossa súplica;
Em         Bm
Vós que estais sentado à direita do Pai,
Em         C
tende piedade de nós.
                    D
Glória a Deus nas alturas
e paz na terra aos homens por Ele amados

Em         Bm
Só Vós sois o Santo,
Em         Bm
só Vós, o Senhor,
Em         Bm
só Vós, o Altíssimo, Jesus Cristo,
Em         C
com o Espírito Santo,
                    D
na glória de Deus Pai.

G
Amém.', 'https://www.youtube.com/watch?v=ToKDUSKmwY8', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2026/09/gloria-pe-lindomar-lopes-silva.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1edfc729-8c84-5d75-981d-b9cea1526baa', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7a42a49a-0eab-5273-bf47-6a85163c2f07', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'oferendas', 5, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'Senhor, Aceita Nosso Vinho e Nosso Pão', 'José Acácio Santana', 'C', 'Tom: C
Intro: C  G  F  C
       Dm  G  C  F  C

[Refrão]
    C           G       F      C   Am
Senhor, aceita nosso vinho e nosso pão
    F             C       G7    C   G7  C
Que eles mereçam teu amor e salvação
    C           G       F      C   Am
Senhor, aceita nosso vinho e nosso pão
    F             C       G7    C   G7  C
Que eles mereçam teu amor e salvação

[Estrofe 1]
    C              F       G7       C
Pai Eterno, as oferendas do teu povo
    Em      (Am)    D7       G
Sua vida colocada em tuas mãos
    C                 F
Que por elas venha ao mundo
    C
Um tempo novo
    C            G7             C   G7
Onde todos sejam vistos como irmãos

[Interlúdio]
C  G  F  C  Dm
G  C  F  C

[Refrão]

[Estrofe 2]
    C              F       G7       C
Tu serás o bom pastor à nossa frente
    Em       (Am)   D7       G
Dando rumo à caminhada dos irmãos
    C            F             C
Que teu reino seja verdadeiramente
    C             G7              C   G7
De justiça, de verdade e salvação

[Refrão]

[Final]
B  C', 'https://www.youtube.com/watch?v=IvqaG4xs3T4', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/12/senhor-aceita-nosso-vinho-e-nosso-pao.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('56d79d60-a8c6-5084-9819-cb0bf8278a0f', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'oferendas', 6, 'cfdfd6d5-e417-5654-b0d2-337e9453ad1e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0bfe60fa-851a-5c4e-81b2-fbf367f8eaf8', 'Oferta de Amor', 'Ministério Koinonya de Louvor', 'G', 'Tom: G

[Primeira Parte]
G                   D        Em
Venho Senhor, minha vida oferecer
C           G      Am     D
Como oferta de amor e sacrifício
G         D      Em
Quero minha vida a Ti entregar
 C           D             G  D
Como oferta viva em teu altar
G                   D         Em
Venho Senhor, minha vida oferecer
C           G       Am      D
Como oferta de amor e sacrifício
G          D       Em
Quero minha vida a Ti entregar
 C           D      G        D
Como oferta viva em teu altar

[Segunda Parte]
C    D          Bm  Em
Pois pra te adorar
 C    D      Em
Foi que eu nasci
Bm               C
Cumpre em mim o teu querer
 Am            D             G  Am Bm
Faça o que está em teu coração
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am           D       G
Estar  ao  teu lado, Senhor
C    D          Bm  Em
Pois pra te adorar
 C    D      Em
Foi que eu nasci
Bm               C
Cumpre em mim o teu querer
 Am            D             G  Am Bm
Faça o que está em teu coração
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am           D       G   D
Estar  ao  teu lado, Senhor

[Final]
C             D      Bm           Em
E que a cada dia eu queira mais e mais
   Am    C   G     D
Estar   ao  teu lado
   Am    C   G   Em
Estar   ao  teu lado
   Am    C   G   D        G
Estar   ao  teu lado, Senhor
( Bm  C  D )
   G
Senhor', 'https://www.youtube.com/watch?v=37NTtPilj0A', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-koinonya-de-louvor/oferta-de-amor/simplificada-2/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a367594c-348b-53c5-9a47-625f3191f350', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'oferendas', 7, '0bfe60fa-851a-5c4e-81b2-fbf367f8eaf8', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('881f7c0b-970b-5dca-ad04-dc7023fe4532', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e65e5696-5703-5174-8dce-f5a3bf107f18', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bfeb2c52-2444-5e41-9394-120babfd4a02', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'comunhao', 10, '149bd36a-4b54-5ec8-a0fa-559fabbe5f19', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3994b060-391f-5225-9681-8e9a53478d4a', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'comunhao', 11, '77770172-69b3-50ec-9d46-5d7fafae0e97', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'Vinde a Mim', 'Grupo Chamas', 'D', 'Tom: D
[Intro] G  A  D  G  A  D
        G  A  D  D/F#  G  A7(4)

D            Bm
Vinde a mim, vinde a mim
D/F#                 G
Eu estarei sempre convosco
A7(4)            Bm
Não vos abandonarei
D/F#                 G
Eu estarei sempre convosco
A7(4)            D    G  A
Não vos abandonarei

    D
Vós todos que estais cansados
      Em7
Atribulados, sobrecarregados
          C            G
Deixai de lado o vosso fardo
A7(4)        A      D     G  A
Vinde descansar em mim

  D
Tomai sobre vós o meu jugo
       Em7
E aprendei do meu coração
           C         G
Porque sou manso e humilde
A7(4)       A     D   G   A
E descanso vos darei

D
Vinde vós todos a mim
    Em7
E vivei em conversão
    C            G     A7(4)      A   D   G  A
Afastai de vós o medo, eu vos iluminarei', '', 'Cifra Club', 'https://www.cifraclub.com.br/grupo-chamas/vinde-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('564dff6d-41dc-59d8-b0de-ba158deee2e2', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'comunhao', 12, '7c991db7-9dbd-5f2f-b1bd-4c5d8ad72a7a', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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

[Final] C  F', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/perdao-senhor/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7f6cecf4-924a-5410-a013-9a2e8b88f0c8', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'pos-comunhao', 13, 'f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4efe8dcf-5915-5227-83c9-6ec606335f5d', 'Misericórdia, ó Senhor, pois pecamos', 'Salmodiai ao nosso Deus', 'C', 'Tom: C

[Intro]
C9  G/B  Am  A7
Dm  F  G

[Refrão]
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 1]
Gm                     Dm
TENDE PIEDADE, Ó MEU DEUS, MISERICÓRDIA!
G                       C9             G/B
NA IMENSIDÃO DE VOSSO AMOR, PURIFICAI-ME!
Am7              Dm
LAVAI-ME TODO INTEIRO DO PECADO,
G                 F             C9    G
E APAGAI COMPLETAMENTE A MINHA CULPA!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 2]
Gm                    Dm
EU RECONHEÇO TODA A MINHA INIQÜIDADE,
G                  C9                  G/B
O MEU PECADO ESTÁ SEMPRE À MINHA FRENTE.
Am7                        Dm
FOI CONTRA VÓS, SÓ CONTRA VÓS, QUE EU PEQUEI,
G                  F              C9    G
PRATIQUEI O QUE É MAU AOS VOSSOS OLHOS!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 3]
Gm                    Dm
CRIAI EM MIM UM CORAÇÃO QUE SEJA PURO,
G                    C9            G/B
DAI-ME DE NOVO UM ESPÍRITO DECIDIDO.
Am7                   Dm
Ó SENHOR, NÃO ME AFASTEIS DE VOSSA FACE,
G                      F             C9     G
NEM RETIREIS DE MIM O VOSSO SANTO ESPÍRITO!

[Refrão]
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!

[Estrofe 4]
Gm                    Dm
DAI-ME DE NOVO A ALEGRIA DE SER SALVO
G                     C9             G/B
E CONFIRMAI-ME COM ESPÍRITO GENEROSO!
Am7                    Dm
ABRI MEUS LÁBIOS, Ó SENHOR, PARA CANTAR,
G                    F           C9  G
E MINHA BOCA ANUNCIARÁ VOSSO LOUVOR!

[Refrão]
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      C9          G/B          Am    A7
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!
      Dm          F            G
MISERICÓRDIA, Ó SENHOR, POIS PECAMOS!', 'https://www.youtube.com/watch?v=wKxwgzvnvvM', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1957-salmo-50-51-misericordia-o-senhor-pois-pecamos-salmodiai-ao-nosso-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3fce7976-6dc3-5454-9c1f-894bcf291a7b', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'pos-comunhao', 14, '4efe8dcf-5915-5227-83c9-6ec606335f5d', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('25805630-acd6-5ff6-b45f-f00ee32db852', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'pos-comunhao', 15, '5e212bbf-a33a-5bd6-8d75-418addc567ff', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05ca791d-ba31-5557-bc8d-cca6ff2f1c5d', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'final', 16, '72946055-a0b5-53da-accc-580e987746c6', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('50a84740-7bf8-55e8-87df-86847a174a48', 'Ide, Anunciai', 'Eliana Ribeiro', 'Dm', 'Tom: Dm

Intr: Dm  Bb9  C  Am (2x)

Dm                      Bb9              C9          G
Eu te escolhi antes que fosse formado no seio de tua mãe
Dm               Bb9            C9           G
Olhei por tua infância  te recobri com meu amor
Dm                 Bb9              C9                   G
Olhei por tua juventude  para que o mal não pudesse te tocar
Bb9      C9            Bb9                   C9
Te formei  te consagrei  chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide  anunciai  o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Dm
pelo poder do meu santo espírito       Ide  anunciai!

Passagem: Dm  Bb9  C  Am

Dm                 Bb9          C9             G
Não olhei o teu passado  nem os erros que cometeste
Dm                      Bb9             C9                  G
Não te escolhi pelo que és  mas te escolhi porque em ti eu sou
Dm              Bb9              C9         G
Eu vou te purificar  cada vez que eu te enviar  pois
Bb9      C9            Bb9                   C9
Te formei  te consagrei  chegou a hora minha luz vai brilhar em ti

Dm         Bb9        C9               Am
Ide  anunciai  o evangelho entre as nações
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Dm    Bb9
pelo poder do meu santo espírito       Ide  anunciai!

   C9          Am
OOOOOOOOOOOOooooooooooooooo
Dm      Bb9         C9          Am
Para levar  o meu amor aos corações
Bb9                  C9
Usai os dons do céu     E vos deixai tomar
Bb9                C9            Bb9   C9         Bb9
pelo poder do meu santo espírito       Ide  anunciai!
  Dm          F       C          Dm     Bb9    G              Dm
  (Ide  Anunciai)     Ide  Anunciai   OOOOOooooo   Ide  Anunciai', 'https://www.youtube.com/watch?v=QB5RcU9d1Dw', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/ide-anunciai/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e0bca5e9-9869-5525-b81d-a4f853fb6840', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'final', 17, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c0a18c66-1708-5e0b-991c-081a275f9257', 'd1ad601e-8a39-5577-86e9-32609b5be515', 'final', 18, '4c9cb027-ab12-514e-bda3-26a6d322bec1', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd1ad601e-8a39-5577-86e9-32609b5be515'; -- deve dar 19

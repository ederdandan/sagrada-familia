-- Repertório 2029-05-13 — Ascensão do Senhor (branco) — 19 músicas
-- Gerado de repertorio-2029/maio/2029-05-13.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('4e2ff081-cd72-5614-ad19-09b87f828ab3', '2029-05-13', '19:00', 'Ascensão do Senhor', 'branco', '1ª Leitura: At 1,1-11 · Salmo: Sl 46(47) — refrão: Por entre aclamações, Deus se elevou, o Senhor subiu ao toque da trombeta. · 2ª Leitura: Ef 1,17-23 · Evangelho: Mt 28,16-20') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('45cb591a-e36b-53f5-9808-3ea97ea2c455', 'Aleluia! Batei Palmas, Povos Todos', 'Jocy Rodrigues / Ronaldo Pelaquim', 'F', 'Tom: F

[Refrão]
    F           C7            F
Aleluia, batei palmas, povos todos
        Gm       C          F
Cantai músicas alegres! Aleluia!
                  C7          F
Aleluia! Deus é grande e poderoso
        Gm              C7        F
Pois governa o mundo inteiro, Aleluia!

[Estrofe 1]
          Bb          Dm         C         Dm
Nos mandou levar a todos a mensagem do amor.
     Bb        Dm          C7            F
Ele fez uma aliança com o povo que escolheu

[Refrão]
    F           C7            F
Aleluia, batei palmas, povos todos
        Gm       C          F
Cantai músicas alegres! Aleluia!
                  C7          F
Aleluia! Deus é grande e poderoso
        Gm              C7        F
Pois governa o mundo inteiro, Aleluia!

[Estrofe 2]
          Bb          Dm         C         Dm
O Senhor é vencedor triunfante sobre o céu
     Bb        Dm          C7            F
Ele é rei de toda terra, cantai hinos de vitória

[Refrão]
    F           C7            F
Aleluia, batei palmas, povos todos
        Gm       C          F
Cantai músicas alegres! Aleluia!
                  C7          F
Aleluia! Deus é grande e poderoso
        Gm              C7        F
Pois governa o mundo inteiro, Aleluia!

[Estrofe 3]
          Bb          Dm         C         Dm
Deus domina o mundo todo assentado no seu trono
     Bb        Dm          C7            F
Reuniu os povos todos, todos são povo de Deus', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/aleluia-batei-palmas-povos-todos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9aeef778-a305-5fd7-a84c-bd4a53e19018', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'entrada', 0, '45cb591a-e36b-53f5-9808-3ea97ea2c455', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2cb29f05-327e-5418-8ecd-eee2a8b3e714', 'O Senhor Subiu ao Céu', 'Marcus Vinícius Lima', 'E', 'Tom: E

[Refrão]
E    A     B      C#m
O Senhor subiu ao Céu
F#m        E        B       A  B
Sentou-se à direita do Pai, aleluia!
E    A      Cº    C#m
O Senhor subiu ao Céu
F#m         E        B       E  B  A  E
Sentou-se à direita do Pai, alelu-ia!

[Primeira Parte]
A           E         B      C#m
Quando, da terra, eu for elevado
F#m      E       B
Atrairei todos a mim
A         E       Cº   C#m
As portas da casa do Pai abrirei
F#m      E       B       A  B
Tenhais esperança de, um dia, estar com Deus!

[Refrão]
E    A     B      C#m
O Senhor subiu ao Céu
F#m        E        B       A  B
Sentou-se à direita do Pai, aleluia!
E    A      Cº    C#m
O Senhor subiu ao Céu
F#m         E        B       E  B  A  E
Sentou-se à direita do Pai, alelu-ia!

[Segunda Parte]
A         E       B          C#m
Tão grande alegria partilho com aqueles
F#m      E       B
Que habitam, então, no Céu!
A       E      Cº   C#m
A eles eu me dei para sempre,
F#m      E       B       A  B
Mas convosco estarei cada dia!

[Refrão]
E    A     B      C#m
O Senhor subiu ao Céu
F#m        E        B       A  B
Sentou-se à direita do Pai, aleluia!
E    A      Cº    C#m
O Senhor subiu ao Céu
F#m         E        B       E  B  A  E
Sentou-se à direita do Pai, alelu-ia!', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcus-vinicius-lima/o-senhor-subiu-ao-ceu-canto-de-entrada-para-ascensao-do-senhor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e2e7db1e-7d93-5f40-a94c-9e5e4aa570a5', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'entrada', 1, '2cb29f05-327e-5418-8ecd-eee2a8b3e714', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('22817961-3aca-5691-a1c0-fbf99cd06af8', 'Não Fiqueis Tristes', 'Pe. José Pedro Martins', 'G', 'Tom: G

[Intro] G  C  D7  G

[Refrão]
G                  G/B           C    Am
Não fiqueis tristes,  eu vou partir
           D             G   D
Eu vou partir, mas voltarei

[Estrofe 1]
         Am           Em                A7            D
Vou preparar-vos um lugar, não fiqueis tristes, tende fé

[Refrão]
G                  G/B           C    Am
Não fiqueis tristes,  eu vou partir
           D             G   D
Eu vou partir, mas voltarei

[Estrofe 2]
        Am           Em             A7            D
Vou enviar-vos o Espírito que vos dará toda a verdade

[Refrão]
G                  G/B           C    Am
Não fiqueis tristes,  eu vou partir
           D             G   D
Eu vou partir, mas voltarei

[Estrofe 3]
           Am           Em                A7        D
Sereis as minhas testemunhas, para que todos me conheçam

[Refrão]
G                  G/B           C    Am
Não fiqueis tristes,  eu vou partir
           D             G   D
Eu vou partir, mas voltarei

[Estrofe 4]
      Am        Em               A7            D
Anunciai a Boa-Nova. Vou para o Pai que me enviou

[Refrão]
G                  G/B           C    Am
Não fiqueis tristes,  eu vou partir
           D             G   D
Eu vou partir, mas voltarei

[Estrofe 5]
         Am              Em            A7            D
Ficarei sempre ao vosso lado; onde estiverdes, Eu estou

[Refrão]
G                  G/B           C    Am
Não fiqueis tristes,  eu vou partir
           D             G   D
Eu vou partir, mas voltarei

[Estrofe 6]
             Am           Em                A7         D
Hão de expulsar-vos das cidades; por minha causa sofrereis

[Refrão]
G                  G/B           C    Am
Não fiqueis tristes,  eu vou partir
           D             G   D
Eu vou partir, mas voltarei', 'https://www.youtube.com/watch?v=6PVYmZwICMw', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/nao-fiqueis-tristes/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4454a676-506b-5a07-bb92-9da4ef898cf1', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'entrada', 2, '22817961-3aca-5691-a1c0-fbf99cd06af8', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ed5556f0-83fe-5f20-89f6-4628a6c39d48', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3ad0fa7f-e536-5665-a013-b50d50ea9da1', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('552d9dbb-7446-5b72-877d-0b753aa3812e', 'Eis a Procissão', 'Reginaldo Veloso', 'C', 'Tom: C

[Refrão]
      C               B         Em       Am       F
Eis a procissão do Rei, nosso Deus/ Ao seu santuário
   Dm        G    C    A7       Dm       G7        C
Seguido dos seus    Ao seu santuário, seguido dos seus

[Estrofe 1]
      C         B                Em        Am        F
Á frente, cantores, atrás, tocadores/ No meio vão jovens
   F        G    C    A7       Dm        G7      C
Tocando tambores   No meio vão jovens tocando tambores

[Estrofe 2]
   C          B                 Em       Am        F
Uni-vos em coros, a Deus bendizei/ Vós moços e idosos
    F         G   C     A7       Dm        G7         C
Cantai vosso Rei/   Vós moços e idosos, cantai vosso Rei

[Estrofe 3]
      C               B         Em       Am       F
Ó Deus, manifesta teu grande poder/ Ofertas e dons
   F        G    C    A7       Dm        G7      C
irás receber    Ofertas e dons irás receber

[Estrofe 4]
      C               B         Em       Am       F
Reprime os ferozes, os fortes que exploram/ Que oprimem
   F        G    C    A7       Dm        G7      C
teus pobres e a guerra promovem    Que oprimem teus pobres e a guerra promovem

[Estrofe 5]
      C               B         Em       Am       F
Do sul e do norte os povos se achegam/ Humildes se dobram,
   F        G    C    A7       Dm        G7      C
a Ti, Deus, adoram    Humildes se dobram, a Ti, Deus, adoram

[Estrofe 6]
      C               B         Em       Am       F
Cantai ao Senhor, ó reinos da terra/ Ao Deus poderoso,
   F        G    C    A7       Dm        G7      C
que tudo governa    Ao Deus poderoso, que tudo governa

[Estrofe 7]
      C               B         Em       Am       F
Seu grande poder nos céus resplandece/ Ele é nosso Deus,
   F        G    C    A7       Dm        G7      C
quem nos fortalece    Ele é nosso Deus, quem nos fortalece', 'https://www.youtube.com/watch?v=g_ijkjxh0HA', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eis-a-procissao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('832223cf-316d-5b97-818f-3dee6e39747d', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'oferendas', 5, '552d9dbb-7446-5b72-877d-0b753aa3812e', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('da8a9bba-8511-5682-8b31-04245a35dcae', 'Cristo Ressuscitou, o Sertão Se Abriu em Flor', 'Reginaldo Veloso', 'F', 'Tom: F

[Refrão]
F    C   F    C/E  Dm  Am
Cristo  res..sus..ci...tou
Dm   Em   Am   Dm  Am          Bb
O    ser..tão  se  a..briu em flor
Gm  C       Dm   C  F
Da pedra água   saiu
Bb    Am   Dm     Am    Bb
Era  noi...te  e o sol surgiu
Gm      Am      Dm
Glória ao Senhor!

[Estrofe 1]
F  Bb       Am   Gm    F
Vocês que tristes estão
 F/A  F    C     Dm
Que gemem sob a dor
F   Gm     Am    Bb
Na dor de sua paixão
 Gm   Am       Dm
Deus se irmanou

[Refrão]
F    C   F    C/E  Dm  Am
Cristo  res..sus..ci...tou
Dm   Em   Am   Dm  Am          Bb
O    ser..tão  se  a..briu em flor
Gm  C       Dm   C  F
Da pedra água   saiu
Bb    Am   Dm     Am    Bb
Era  noi...te  e o sol surgiu
Gm      Am      Dm
Glória ao Senhor!

[Estrofe 2]
F  Bm  Am  Gm     F
Vocês que pobres são
F/A F       C    Dm
Que temem o opressor
F    Gm   Am     Bb
Por sua ressurreição
Gm   Am     Dm
Deus nos livrou

[Refrão]
F    C   F    C/E  Dm  Am
Cristo  res..sus..ci...tou
Dm   Em   Am   Dm  Am          Bb
O    ser..tão  se  a..briu em flor
Gm  C       Dm   C  F
Da pedra água   saiu
Bb    Am   Dm     Am    Bb
Era  noi...te  e o sol surgiu
Gm      Am      Dm
Glória ao Senhor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/cristo-ressuscitou-o-sertao-se-abriu-em-flor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('689c111e-f7fc-5702-b707-67566dae216a', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'oferendas', 6, 'da8a9bba-8511-5682-8b31-04245a35dcae', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('601144e2-dab2-5bbf-9df5-e2f77ba4494c', 'Recebe, Ó Pai, Esta Nossa Oblação', 'Almery Bezerra', 'Em', 'Tom: Em

Em Am     Em Bm    Am Em
Aleluia, Aleluia, Aleluia

[Estrofe 1]
             Am          D       Em
1. Recebe, ó Pai, esta nossa oblação
            Am      D         Em
De nossas faltas concede o perdão
 C           Am          Em     Bm
Por Jesus cristo, que é nosso irmão
 Am Em
Aleluia

[Estrofe 2]
             Am          D       Em
2. Nós ofertamos, irmãos, ao Senhor
            Am      D         Em
Uma hóstia pura em seu louvor
 C           Am          Em     Bm
E cantaremos com todo ardor
 Am Em
Aleluia

[Estrofe 3]
              Am       D     Em
3. As nossas penas, o nosso labor
          Am      D    Em
Nossa Alegria e nosso amor
 C          Am      Em      Bm
Por Jesus Cristo, recebe, senhor
 Am Em
Aleluia

[Estrofe 4]
              Am       D     Em
4. As nossas almas santificarás
          Am         D     Em
Os nossos corpos ressuscitarás
C          Am          Em      Bm
Por Jesus Cristo nos transformarás
 Am Em
Aleluia', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/recebe-o-pai-esta-nossa-oblacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dfd73669-b142-5072-a5cb-b5a01330e897', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'oferendas', 7, '601144e2-dab2-5bbf-9df5-e2f77ba4494c', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5066a74d-5ecb-5f9a-ab5e-fc26689544c2', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('afe15977-bdb3-562a-b1d1-9d40ffb05760', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e0519c2c-3706-50db-9bb6-72b9aaed5b88', 'O Senhor Subiu ao Céu', 'Reginaldo Veloso', 'Dm', 'Tom: Dm

[Intro] Gm  F  Eb
        Cm  Am7(5-)  D

[Refrão]
      Gm           Dm      A7       D   D7
O Senhor Subiu ao céu, Aleluia, Aleluia
      Gm           Dm      A7       Dm  Gm  Dm
O Senhor Subiu ao céu, Aleluia, Aleluia

[Primeira Parte]
            Bb      Gm       Dm
Levanta-se Deus, cadê os inimigos?
           Am      Bb        A     Dm
Na sua presença perecem os iníquos!
            Am         Bb  A7  Dm
São como fumaça que desaparece
             C        Bb      Gm  Dm  Am7(5-)  D
São cera no fogo, que logo derrete!

[Refrão]
      Gm           Dm      A7       D
O Senhor Subiu ao céu, Aleluia, Aleluia
      Gm           Dm      A7       Dm
O Senhor Subiu ao céu, Aleluia, Aleluia

[Segunda Parte]
               Bb      Gm       Dm
Os justos se alegram diante de Deus
           Am         Bb         A   Dm
Cantai ao Senhor, vibrai, filhos seus!
          Am        Bb      A    Dm
Abri o caminho ao grão-cavaleiro
               C        Bb       Gm  Dm  Am7(5-)  D
Dançai diante dele, Senhor justiceiro

[Refrão]
      Gm           Dm      A7       D
O Senhor Subiu ao céu, Aleluia, Aleluia
      Gm           Dm      A7       Dm
O Senhor Subiu ao céu, Aleluia, Aleluia

[Terceira Parte]
              Bb        Gm     Dm
Dos órfãos é pai, das viúvas juiz
          Am     Bb          A  Dm
Em sua morada só ele é quem diz
               Am       Bb          A  Dm
Quem estava sozinho, família encontrou
                 C         Bb       Gm  Dm  Am7(5-)  D
Quem estava oprimido, tua mão libertou!

[Refrão]
      Gm           Dm      A7       D
O Senhor Subiu ao céu, Aleluia, Aleluia
      Gm           Dm      A7       Dm
O Senhor Subiu ao céu, Aleluia, Aleluia

[Quarta Parte]
             Bb    Gm       Dm
À frente do povo saíste, ó Deus
             Am      Bb       A  Dm
Os céus gotejaram, a terra tremeu
           Am        Bb       A  Dm
Na sua presença se abala o Sinai
             C           Bb      Gm  Dm  Am7(5-)  D
É Deus que avança, que avança e vai!

[Refrão]
      Gm           Dm      A7       D
O Senhor Subiu ao céu, Aleluia, Aleluia
      Gm           Dm      A7       Dm
O Senhor Subiu ao céu, Aleluia, Aleluia

[Quinta Parte]
            Bb      Gm       Dm
Uma chuva abundante do céu derramaste
           Am      Bb        A     Dm
E a tua herança exausta saciaste
            Am         Bb  A7  Dm
Fizeste em tua paz viver teu rebanho
             C        Bb      Gm  Dm  Am7(5-)  D
E os necessitados tiveram seu ganho

[Refrão]
      Gm           Dm      A7       D
O Senhor Subiu ao céu, Aleluia, Aleluia
      Gm           Dm      A7       Dm
O Senhor Subiu ao céu, Aleluia, Aleluia

[Sexta Parte]
            Bb      Gm       Dm
Falou sua palavra, saem os portadores
           Am      Bb        A     Dm
Debandam os reis e fartam-se os pobres!
            Am         Bb  A7  Dm
Imenso é o poder de nosso Senhor
             C        Bb      Gm  Dm  Am7(5-)  D
Subindo às alturas, cativo levou

[Refrão]
      Gm           Dm      A7       D
O Senhor Subiu ao céu, Aleluia, Aleluia
      Gm           Dm      A7       Dm
O Senhor Subiu ao céu, Aleluia, Aleluia', 'https://www.youtube.com/watch?v=aWx9Hn4Rn_A', 'Cifra Club', 'https://www.cifraclub.com.br/musicas-liturgicas/o-senhor-subiu-ao-ceu/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('04c7b1b9-f63b-5b19-a820-a5cf3f0252a2', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'comunhao', 10, 'e0519c2c-3706-50db-9bb6-72b9aaed5b88', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8313ec7c-e8f7-5790-ac7c-aac29bb4689c', 'Tu Nos Atraíste', 'Nicodemos Costa / Cristiano Pinheiro / Leonardo Biondo / Wilde Fabio / Leozany / Fernando Martins', 'D', 'Tom: D

[Intro] D  D5+  G/B  D/A  D/F#  G  D/A  Gm6/A  D

[Refrão]
      D         Em          F#m
Cada vez que comemos deste pão
       G           Bm         Em7  A4  A
O Teu corpo nos renova nesta comunhão
      D         Em          F#m
Cada vez que bebemos deste vinho
       G               Bm          Em   A       D
O Teu sangue nos transforma nesta comunhão de amor

[Estrofe 1]
         F#m7       Bm      G    A     D
   Quem come deste pão viverá para sempre
   F#m       Bm      A  G           D
Só Tu tens palavras de vida, vida eterna
 A        Bm  G        D
Para onde ir longe de Ti
F#m       Bm7    A     G   Em7       A4  A
Tu nos atraíste oh Senhor, eis nos aqui

[Refrão]
      D         Em          F#m
Cada vez que comemos deste pão
       G           Bm         Em7  A4  A
O Teu corpo nos renova nesta comunhão
      D         Em          F#m
Cada vez que bebemos deste vinho
       G               Bm          Em   A       D
O Teu sangue nos transforma nesta comunhão de amor

[Estrofe 2]
   F#m7        Bm       G       A   D
   Deus entre nós, holocausto de amor
   F#m     Bm     A  G         D
Eterna e nova aliança em teu sangue
   A        Bm      G        D
Elevado na cruz cordeiro de Deus
 F#m       Bm7   A     G    Em7       A4  A
Tu nos atraíste oh Senhor, nós somos teus

[Refrão]
      D         Em          F#m
Cada vez que comemos deste pão
       G           Bm         Em7  A4  A
O Teu corpo nos renova nesta comunhão
      D         Em          F#m
Cada vez que bebemos deste vinho
       G               Bm          Em   A       D
O Teu sangue nos transforma nesta comunhão de amor

[Estrofe 3]
 F#m7         Bm       G       A  D
 Vimos-te Senhor tua glória refugir
    F#        Bm     A    G            D
Em teu lado aberto encontramos, plena paz
    A         Bm    G         D
Em teu corpo santo somos recriados
F#m       Bm7    A     G   Em7     A4  A
Tu nos atraíste oh Senhor, vivo estás

[Refrão]
      D         Em          F#m
Cada vez que comemos deste pão
       G           Bm7          Em7  A/D  A
O Teu corpo nos renova nesta comunhão
      D         Em          F#m7
Cada vez que bebemos deste vinho
       G               Bm          Em7  A/D    D
O Teu sangue nos transforma nesta comunhão de amor

[Estrofe 4]
      F#m7        Bm        G     A    D
A a igreja tua esposa te espera com ardor
F#m      Bm      A  G          D
Alimento de eternidade, o teu corpo
 A          Bm      G       D
Nesta comunhão banquete do céu
F#m       Bm    A      G   Em      A   B
Tu nos atraíste oh Senhor, eterno bem

[Refrão final]
      E        F#m         G#m
Cada vez que comemos deste pão
       A          C#m7       F#m7  B4  B
O Teu corpo nos renova nesta comunhão
      E        F#m         G#m
Cada vez que bebemos deste vinho
       A               C#m7        F#m  B       A
O Teu sangue nos transforma nesta comunhão de amor
( G#m  F#m  A/E  E )', 'https://www.youtube.com/watch?v=rUZIVzJgDkw', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-catolica-shalom/tu-nos-atraiste/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('398440e3-f680-53db-9d24-7fbea5808940', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'comunhao', 11, '8313ec7c-e8f7-5790-ac7c-aac29bb4689c', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('36d4b5fe-ac2f-5063-bfea-68380879fb93', 'Eu Parti, Mas Não Vos Deixo', 'Fr. José Moacyr Cadenassi / Pe. Ney Brasil', 'C', 'Tom: C

[Estrofe 1]
C  G7 C  Em  G7 C
1. Um lugar em sua casa / o Senhor foi preparar-nos:
Am Em Am Dm G7 C
nos abriu do Reino a porta, / para todos convocar-nos

[Refrão]
Am Em  Am  G  C
EU PARTI, MAS NÃO VOS DEIXO! / FICO ATÉ O FIM DOS TEMPOS!
Am Em  Am  G  G7  C Am G7 C
NESTA CEIA DA ALIANÇA, / SOU A VIDA E O SUSTENTO!

[Estrofe 2]
C  G7 C  Em  G7 C
2. O Senhor antecedeu-nos / no caminho à plenitude:
Am Em Am Dm G7 C
ao voltar à sua origem, / vence a nossa inquietude!

[Refrão]
Am Em  Am  G  C
EU PARTI, MAS NÃO VOS DEIXO! / FICO ATÉ O FIM DOS TEMPOS!
Am Em  Am  G  G7  C Am G7 C
NESTA CEIA DA ALIANÇA, / SOU A VIDA E O SUSTENTO!

[Estrofe 3]
C  G7 C  Em  G7 C
3. Quando a noite for temível, / recordemos confiantes:
Am Em Am Dm G7 C
o Senhor venceu o mundo, / e o seu Reino é triunfante!

[Refrão]
Am Em  Am  G  C
EU PARTI, MAS NÃO VOS DEIXO! / FICO ATÉ O FIM DOS TEMPOS!
Am Em  Am  G  G7  C Am G7 C
NESTA CEIA DA ALIANÇA, / SOU A VIDA E O SUSTENTO!

[Estrofe 4]
C  G7 C  Em  G7 C
4. O seu Dia permanece, / aos que crêem, sempre visível:
Am Em Am Dm G7 C
pois o Cristo, nossa Páscoa, / é Deus forte e invencível!

[Refrão]
Am Em  Am  G  C
EU PARTI, MAS NÃO VOS DEIXO! / FICO ATÉ O FIM DOS TEMPOS!
Am Em  Am  G  G7  C Am G7 C
NESTA CEIA DA ALIANÇA, / SOU A VIDA E O SUSTENTO!', 'https://www.youtube.com/watch?v=7tt1jiVDrxw', 'Arquidiocese de Goiânia', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/16-mai-2021-ascensao-do-senhor-04258348.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('abddd52e-0396-51cd-a55f-cee9b6d7fca8', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'comunhao', 12, '36d4b5fe-ac2f-5063-bfea-68380879fb93', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('46d04874-e0fb-5eed-af33-a34d8ca46c92', 'Diante do Rei', 'Walmir Alencar', 'A', 'Tom: A

[Primeira Parte]
  A9         E/G#      F#m7                     C#m7
Vem Senhor Jesus! O coração já bate forte ao te ver,
      D7+           Bm7      C#m7        Bm7                 E4/7
A tua graça hoje eu quero receber, sem a benção do Senhor não sei viver.
A9           E/G#         F#m7                        C#m7
Vem Senhor Jesus! Olhar o povo ao teu redor me faz lembrar
       D7+        Bm7           C#m7
A multidão lá no caminho a te esperar
       Bm7             E4/7
Vem ó Santo de Israel passar também neste lugar.

[Refrão]
    D7+            E/D           C#m7          F#m7
É o Rei! A nossa frente está! É feliz quem o adorar.
    D7+           E/D              C#m7               F#m7
É Jesus, o nosso Mestre e Rei! Bem aqui, tão perto se deixa encontrar.
       D7+             A/C#  Bm7      E4/7 A9
Diante do Rei dos reis todo joelho se dobrará.

[Refrão]
    D7+          E/D             C#m7          F#m7
É o Rei! A nossa frente está! É feliz quem o adorar.
    D7+          E/D               C#m7               F#m7
É Jesus, o nosso Mestre e Rei! Bem aqui, tão perto se deixa encontrar.
       D7+             A/C# Bm7       E4/7 A9  F#m7
Diante do Rei dos reis todo joelho se dobrará.
       D7+             A/C# Bm7       E4/7 F#  F#/A#
Diante do Rei dos reis todo joelho se dobrará.
       D7+                  D/E            A9  D7+ ( A9 D7+)
Diante do Rei dos reis todo joelho se dobrará.', 'https://www.youtube.com/watch?v=XUabXix-sls', 'Música Católica', 'https://www.musicacatolica.com.br/vidareluz/cifra/vida-reluz-diante-do-rei/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('af197ae9-c6de-5753-938e-947338a8e3e4', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'pos-comunhao', 13, '46d04874-e0fb-5eed-af33-a34d8ca46c92', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'O Cristo Venceu, Aleluia!', 'Pe. José Cândido da Silva', 'C', 'Tom: C

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 1]
            C              F     C              B7              Em
1. Este é o dia em que o Amor venceu brilhante luz iluminou as trevas
          D            G     F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 2]
            C          F     C           B7            Em
2. Suave aurora veio anunciando que nova era foi inaugurada
            D          G     F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!

[Estrofe 3]
            C            F     C           B7              Em
3. No coração de todos nós renasce a esperança de um novo tempo
            D          G      F Am G
Nós fomos salvos para sempre

[Refrão]
C              Ebº   C   Am  B    Em  F  G  C
Cristo venceu, aleluia!  Ressuscitou, aleluia!
C              Ebº        C    Am  B     Em    F   G C
O Pai lhe deu glória e poder, eis nosso canto, aleluia!', 'https://www.youtube.com/watch?v=IhvoT3DCTvA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/o-cristo-venceu-aleluia/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4de6bfc3-8651-56ae-83b6-0a9584d85f1d', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'pos-comunhao', 14, 'ebaa0b3a-d5c2-58d2-8b91-481f79fc09a0', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'Na Verdade o Cristo Ressuscitou', 'Marcelo Oliveira', 'C', 'Tom: C

[Intro] C  D  Em
        C  D  G

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 1]
      D
1. DESDOBRA-SE NO CÉU
         Em
RESPLANDECENTE AURORA.
      D               D/F#
ALEGRE, EXULTA O MUNDO;
         G
GEMENDO, O INFERNO CHORA.
         Am
POIS EIS QUE O REI, DESCIDO
         Em
À REGIÃO DA MORTE,
         F
ÀQUELES QUE O ESPERAVAM
         B7(4)        B7
CONDUZ À NOVA SORTE.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 2]
      D
2. POR SOB A PEDRA POSTO,
         Em
POR GUARDAS VIGIADO,
      D               D/F#
SEPULTA A PRÓPRIA MORTE
         G
JESUS RESSUSCITADO.
         Am
DA REGIÃO DA MORTE
         Em
ENCERRE O APELO INGENTE:
         F
RESSUSCITOU! EXCLAMA
         B7(4)        B7
O ANJO REFULGENTE.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.

[Estrofe 3]
      D
3. JESUS, PERENE PÁSCOA,
         Em
A TODOS ALEGRAI-NOS.
      D            D/F#
NASCIDOS PARA A VIDA,
         G
DA MORTE LIBERTAI-NOS.
         Am
LOUVOR AO QUE DA MORTE
         Em
RESSUSCITADO VEM,
         F
AO PAI E AO PARÁCLITO
         B7(4)            B7
ETERNAMENTE. AMÉM.

[Refrão]
      C      D              Em
NA VERDADE O CRISTO RESSUSCITOU,
   C     D/F#           G
ALELUIA, CRISTO RESSUSCITOU!
  Am              Em
A ELE O PODER E A GLÓRIA
      F           D
PELOS SÉCULOS ETERNOS,
      F        D/F# G
PELOS SÉCULOS ETER--NOS.', '', 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/perene-pascoa-marcelo-oliveira', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6b5da247-c7ae-554a-9a5c-de3d3e7334fa', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'pos-comunhao', 15, '3c28be3e-f49d-50ba-9abf-edd2dca2a674', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ac1f61c0-62c7-5f94-8a32-6512024e51a5', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'final', 16, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('94060a0f-c82a-5864-8c17-08fb13476c31', 'Anunciaremos Teu Reino', 'Pe. José Weber / Cristóbal Halffter', 'G', 'Tom: G

[Refrão]
G      Em        Am       D
Anunciaremos teu reino Senhor!
    Bm       Em        Am  D   G
Teu Reino, Senhor! Teu reino!

[Estrofe 1]
G        Em          D       G        G7        C D
Reino de paz e de justiça! Reino de vida e verdade!
    Bm       Em          Am D G
Teu Reino, Senhor! Teu reino

[Estrofe 2]
G         Em       D        G           G7
Reino de amor e de graça! Reino que habita em nós
     C D         Bm       Em          Am D  G
Teus filhos! Teu reino, Senhor! Teu reino

[Estrofe 3]
G         Em       D         G         G7
Reino que sofre violência! Reino que não é deste
 C D         Bm       Em          Am D G
Mundo! Teu reino, Senhor! Teu reino

[Estrofe 4]
G         Em       D         G         G7
Reino que já começou! Reino que não terá fim!
     C D         Bm       Em          Am D  G
Teu Reino, Senhor! Teu reino', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/anunciaremos-teu-reino/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c8892be5-1913-5ee9-9eeb-92429841c676', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'final', 17, '94060a0f-c82a-5864-8c17-08fb13476c31', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8704f379-152e-501d-8889-7ddcef422c33', 'Eu Creio Num Mundo Novo', 'Pe. Geraldo Pennock', 'E', 'Tom: E

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 1]
    B7             E           B7       E
Em toda pequena oferta,  na força da união
        A                E    F#           B7
No  pobre  que  se  liberta Eu  vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 2]
     B7              E         B7            E
Na mão que foi estendida, no dom da libertação
A               E         F#         B7
Nascendo uma nova vida, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 3]
      B7         E         B7            E     B7
Nas flores oferecidas e quando se dá perdão
      A           E           F#         B7
Nas dores compadecidas, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 4]
      B7               E          B7                 E
Nos homens que estão unidos/ com outros, partindo o pão
    A         E
Nos fracos fortalecidos
     F#         B7
Eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!', 'https://www.youtube.com/watch?v=8SwkZ_1DYJ4', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-creio-num-mundo-novo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5647432d-79ad-5fa4-aaa9-2be64df317f2', '4e2ff081-cd72-5614-ad19-09b87f828ab3', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '4e2ff081-cd72-5614-ad19-09b87f828ab3'; -- deve dar 19

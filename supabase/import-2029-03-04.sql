-- Repertório 2029-03-04 — 3º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2029/marco/2029-03-04.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('60a1af56-8d7c-572e-8a00-b9f6ccabec3a', '2029-03-04', '19:00', '3º Domingo da Quaresma', 'roxo', '1ª Leitura: Ex 17,3-7 · Salmo: Sl 94(95) — refrão: Hoje não fecheis o vosso coração, mas ouvi a voz do Senhor! · 2ª Leitura: Rm 5,1-2.5-8 · Evangelho: Jo 4,5-42') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c2ba18cc-9817-5603-af97-e5b3d72c993e', 'Convertei-vos e crede no Evangelho', 'CNBB', 'D', 'Tom: D

[Refrão]
       D9        Bm7          Em7 A G
Convertei-vos e crede no Evangelho
      D/F#  G   A  A/C# D  (A)
Eis o tempo favorável
       D/F#       Dm7(5-)    Em7   A7
Convertei-vos e crede no Evangelho
      D/F#       G/B A/C#    D9
Eis o tempo favorável

[Estrofe 1]
    F#m7          Bm7        Em7
Tirarei de vós um coração de pedra
     G            A         D
E porei em vós um coração de carne!

[Estrofe 2]
    F#m7            Bm7      Em7
Dar-vos-ei o meu espírito de vida
    G             A           D
Mudarei a escravidão em liberdade!

[Estrofe 3]
Retomai de coração arrependido
Porque Deus é compassivo e indulgente!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/convertei-vos-e-crede-no-evangelho/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5dd78701-dbcf-596f-9ce6-cd55256a3dc3', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'entrada', 0, 'c2ba18cc-9817-5603-af97-e5b3d72c993e', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8b3c2ca1-d306-5a3f-ba36-231564e58b70', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'entrada', 1, '3ebfeffd-74c5-5e81-bbb8-8f84fa9046d9', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('68c1023f-4f9b-50c9-b09a-8f584b11af4e', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'entrada', 2, 'c5aae7e7-4488-57e9-9da5-0457c9d4343b', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d70e9155-ff67-5c7a-9f2e-2df21e74f724', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1447508-cfeb-5692-bb85-d83396ffaaf4', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'oferendas', 4, '9d3015fe-9f64-5f3f-ac11-fd017a707adc', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1ba87e76-413d-5697-8002-5444bb787af5', 'A Mesa Santa', 'Pe. Almir G. dos Reis', 'A', 'Tom: A

[Intro] D  E  F#m  C#m  D  E7  A

[Estrofe 1]
     A        F#m             C#m
A mesa santa que preparamos
              D       E        A
Mãos que se elevam a Ti, ó Senhor
          F#m               C#m
O pão e o vinho, frutos da Terra
         D        G#       C#
Duro trabalho, carinho e amor

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor

[Estrofe 2]
          F#m          C#m
Flores, espinhos, dor e alegria
             D       E         A
Pais, mães e filhos diante do altar
         F#m           C#m
A nossa oferta em nova festa
         D           G#          C#
A nossa dor vem, Senhor, transformar

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor

[Estrofe 3]
       F#m          C#m
A vida nova, nova família
          D       E         A
Que celebramos aqui tem lugar
     F#m            C#m
Tua bondade vem com fartura
        D     G#         C#
É só saber reunir, partilhar

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor

[Estrofe 4]
     A        F#m             C#m
E nós, unidos, participamos
              D       E        A
Da construção de um mundo melhor
          F#m               C#m
Com os dons colhidos que apresentamos
         D        G#       C#
Bendito seja Deus Pai criador

[Refrão]
 D   E   F#m          C#m
Ô,  ô,  ô, recebe, Senhor
 D   E     E7        A
Ô,  ô,  recebe, Senhor', 'https://www.youtube.com/watch?v=uHYB5oQTco8', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/a-mesa-santa-que-preparamos-845/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('172ebd88-ce36-597b-8d18-dd309ae25f34', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'oferendas', 5, '1ba87e76-413d-5697-8002-5444bb787af5', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
pois é com Ele que contamos!', '', 'Livro de Cantos 2011', 'https://www.yumpu.com/pt/document/view/62208512/livrodecantos2011-110125142845-phpapp02/157', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('71ba7177-e58d-56ae-ab95-0ea6c4f85af7', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'oferendas', 6, '7972b5fe-e235-5bc8-9455-2871f5b157af', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43fb66a2-ddb2-5c84-be45-e798dece35aa', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c90fd24a-042b-5929-a9ed-ef9469ab9135', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d5a2ecd5-7308-5eef-b9e4-0332d130b8d3', 'A Quem Iremos, Senhor?', 'Pe. José Weber', 'E', 'Tom: E

[Refrão]
  E     C#m      A
A QUEM IREMOS, SENHOR?
  F#m   B        B7
A QUEM IREMOS, SENHOR?
   E         C#7             F#m
SÓ TU TENS PALAVRAS DE VIDA ETERNA!
   B7         F#m7     B7    E
SÓ TU TENS PALAVRAS DE VIDA ETERNA! (BIS)

[Estrofe 1]
        E            B            F#m
1. BENDIREI O SENHOR DEUS EM TODO TEMPO,
       F#m6       B               E
SEU LOUVOR ESTARÁ SEMPRE EM MINHA BOCA.
      E          B        F#m
MINHA ALMA SE GLORIA NO SENHOR,
    A          B7           E
QUE OUÇAM OS HUMILDES E SE ALEGREM!

[Estrofe 2]
     E            B             F#m
2. COMIGO ENGRANDECEI AO SENHOR DEUS,
    F#m6        B            E
EXALTEMOS TODOS JUNTOS O SEU NOME!
         E              B              F#m
TODAS AS VEZES QUE O BUSQUEI, ELE ME OUVIU,
     A          B7         E
E DE TODOS OS TEMORES ME LIVROU.

[Estrofe 3]
         E          B         F#m
3. CONTEMPLAI A SUA FACE E ALEGRAI-VOS,
        F#m6         B           E
E VOSSO ROSTO NÃO SE CUBRA DE VERGONHA!
         E            B             F#m
ESTE INFELIZ GRITOU A DEUS, E FOI OUVIDO,
      A           B7            E
E O SENHOR O LIBERTOU DE TODA ANGÚSTIA.

[Estrofe 4]
          E             B       F#m
4. QUAL O HOMEM QUE NÃO AMA SUA VIDA,
     F#m6        B            E
PROCURANDO SER FELIZ TODOS OS DIAS?
 E           B            F#m
AFASTA-TE DO MAL E FAZE O BEM!
          A             B7           E
PROCURA A PAZ E VAI COM ELA EM SEU CAMINHO!', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/a-quem-iremos-senhor-jose-weber/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('22e37802-8c66-5748-93b6-40b8feddf047', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'comunhao', 9, 'd5a2ecd5-7308-5eef-b9e4-0332d130b8d3', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ee031d8e-76d4-5b48-bae2-ddef3c64f030', 'Eu sou o pão vivo descido do céu', 'Carlos Silva', 'F', 'Tom: F

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 1]
F                           C      Dm
1. O PÃO DE DEUS É O QUE DESCEU DO CÉU,
Bb           Dm      F  C
  PARA DAR A VIDA AO MUNDO.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 2]
F                          C       Dm
2. ISTO É O MEU CORPO ENTREGUE POR VÓS.
Bb                        Dm F  C
  ESTE É O CÁLICE DA NOVA ALIAN-ÇA.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 3]
F                          C    Dm
3. SE NÃO COMERDES A CARNE DO FILHO DO HOMEM,
Bb             Dm      F  C
  NÃO TEREIS A VIDA EM VÓ-ÓS.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 4]
F                          C    Dm
4. A MINHA CARNE É VERDADEIRA COMIDA,
Bb                       Dm   F  C
  O MEU SANGUE É VERDADEIRA BEBI-DA.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 5]
F                                 C     Dm
5. QUEM COME A MINHA CARNE E BEBE O MEU SANGUE,
Bb                 Dm   F C
  PERMANECE EM MIM E EU NELE.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!

[Estrofe 6]
F                          C      Dm
6. MEU PAI É QUEM VOS DÁ O PÃO DO CÉU.
Bb                  Dm      F  C
  SÓ EU POSSO DAR A VIDA AO MUNDO.

[Refrão]
   F         Dm      Bb C     F
EU SOU O PÃO VIVO DESCI-DO DO CÉU;
     C      Dm      Gm       C
QUEM DELE COMER VIVERÁ ETERNAMENTE:
  Bb  C7  F
TOMAI E COMEI!', 'https://www.youtube.com/watch?v=fT-qf_Z2h6c', 'Músicas para Missa', 'https://local.musicasparamissa.com.br/musica/eu-sou-o-pao-vivo-carlos-silva/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4e6e1ea6-aabf-59e9-b0cc-916953820ae8', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'comunhao', 10, 'ee031d8e-76d4-5b48-bae2-ddef3c64f030', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
Só a tua graça me basta, serás feliz se me seguir', '', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-sao-joao-paulo-ii/vinde-a-mim/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7d7ab52b-f468-50f1-8bab-0ed13efd0279', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'comunhao', 11, '57c92718-efdd-50b1-aba2-c4287e2380f6', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2c787225-7990-5c82-a093-28689fc9f5aa', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'pos-comunhao', 12, 'f34aa0c9-d5e1-5538-855c-31ed84d6f482', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5a452f04-9697-5425-b1a3-75d3f4d04e23', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'pos-comunhao', 13, '4efe8dcf-5915-5227-83c9-6ec606335f5d', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c01bd4d3-f9cd-5a3c-8765-6ea5814b7440', 'Perdoa-me', 'Comunidade Católica Shalom', 'E', 'Tom: E

[Intro] E  B/D#  F#m7  E
        B/D#  E  B/D#  C#m
        B/D#  F#m7  E9

[Primeira Parte]
E9             B/D#       E9
Senhor, que Te deixaste ferir
E/G#    A      A/C#      E9
Do Teu sangue vem a paz!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 1]
C#m7    B/D#    E4  E
Kyrie eleison
E       B/D#  C#m  B  A
Kyrie eleison
B/D#  E  F#m7  E/G#  A9
Kyrie eleison
C#m7  B  E9
Ooooo

[Segunda Parte]
E9             B/D#       E9
Oh Cristo, elevado na cruz
E/G#    A9     A/C#      E9
És amigo do pecador!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 2]
C#m7    B/D#    E4  E
Christe eleison
E       B/D#  C#m  B  A
Christe eleison
B/D#  E  F#m7  E/G#  A9
Christe eleison
C#m7  B  E9
Ooooo

[Terceira Parte]
E9             B/D#       E9
Senhor, da morte, vencedor
E/G#    A9     A/C#      E9
Verdadeiro Filho de Deus!
F#m7       C#m7       B4  B
Aqui estou, perdoa-me!

[Refrão 1]
C#m7    B/D#    E4  E
Kyrie eleison
E       B/D#  C#m  B  A
Kyrie eleison
B/D#  E  F#m7  E/G#  A9
Kyrie eleison
C#m7  B  E9
Ooooo

[Final]
C#m7  B  E9
C#m7  B  E9', 'https://www.youtube.com/watch?v=pIN2AxACA5E', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2013/09/perdoa-me-comunidade-shalom.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fe50e7c5-babf-5e03-86b5-866a28e0b38e', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'pos-comunhao', 14, 'c01bd4d3-f9cd-5a3c-8765-6ea5814b7440', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
Ajuda também vossos filhos, a carregar nossa cruz', '', 'Cifra Club', 'https://www.cifraclub.com.br/sebastiao-nunes/senhora-das-dores/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('59cf1174-0eb1-5834-aaf1-9d283aec771d', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'final', 15, '2b468f62-c7bb-5f43-b98a-c5bb3494ca58', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
Ouvi nossos rogos, Mãe dos pecadores', '', 'Som e Liturgia', 'https://www.someliturgia.com.br/som-e-liturgia/bendita-sejais-senhora-das-dores/1621/cifra', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('739a74ed-ae55-5e5b-9234-a41fc089685a', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'final', 16, '46fbf7b2-fea9-51b9-b284-7dbe81b4ed1a', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
Ao Deus uno o trino a vítima do seu agrado, Amém', '', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-magnificat/o-mae-de-bondade/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1276cfa0-bfd0-56ee-b1a1-b3b823bc10db', '60a1af56-8d7c-572e-8a00-b9f6ccabec3a', 'final', 17, '8659e50e-9eea-5237-8fd3-f3128334197f', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '60a1af56-8d7c-572e-8a00-b9f6ccabec3a'; -- deve dar 18

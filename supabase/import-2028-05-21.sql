-- Repertório 2028-05-21 — 6º Domingo da Páscoa (branco) — 19 músicas
-- Gerado de repertorio-2028/maio/2028-05-21.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('cbacfb44-5118-5732-8e39-6b7234c57372', '2028-05-21', '19:00', '6º Domingo da Páscoa', 'branco', '1ª Leitura: At 15,1-2.22-29 · Salmo: Sl 66(67) — refrão: Que as nações vos glorifiquem, ó Senhor, que todas as nações vos glorifiquem! · 2ª Leitura: Ap 21,10-14.22-23 · Evangelho: Jo 14,23-29') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2b6d4110-3a9f-5ff4-89aa-62638f235755', 'Vem Espírito Santo', 'Eliana Ribeiro', 'Cm', 'Tom: Cm

[Intro] Cm  Bb/C  Fm7  Gm7  Bb/Ab  Ab
         Bb/Ab  Ab

 Cm       Bb/C   Bb/Ab   Ab
Vem Espírito Santo, vem sobre nós
 Fm7  Gm7         Ab     Bb
Como em Pentecostes possuir o meu ser
 Cm       Bb/C   Bb/Ab   Ab
Vem Espírito Santo, vem sobre nós
 Fm7       Gm7        Ab           Bb
Como a chuva que lava a terra, vem lavar meu viver
 Cm       Bb/C   Bb/Ab   Ab
Vem Espírito Santo, vem sobre nós
 Fm7  Gm7         Ab     Bb
Como em Pentecostes possuir o meu ser
 Cm       Bb/C   Bb/Ab   Ab
Vem Espírito Santo, vem sobre nós
 Fm7       Gm7        Ab           Bb
Como a chuva que lava a terra, vem lavar meu viver

  Eb       Bb/Eb     Ab Bb
Liberta-nos de toda opressão
 Cm         Bb      F/A
Batiza-nos com o óleo da unção
 Ab  Bb Bb/D  Eb        Db  Ab/Db
Reinflama os carismas com fervor
 Gb          Fm      G4   G
Para que possamos transbordar amor

 Cm       Bb/C   Bb/Ab   Ab
Vem Espírito Santo, vem sobre nós
 Fm7  Gm7      Ab        Bb
Como em Pentecostes possuir o meu ser
 Cm       Bb/C   Bb/Ab   Ab
Vem Espírito Santo, vem sobre nós
 Fm7         Gm7       Ab          Bb
Como a chuva que lava a terra, vem lavar meu viver

[Solo] Bb/C  Cm  Fm7  Bb  Bb/D  Eb  G4  G  F', 'https://www.youtube.com/watch?v=-zzQq7LT_iI', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('01b9a507-c868-50f8-8761-ab41c9812e11', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'entrada', 0, '2b6d4110-3a9f-5ff4-89aa-62638f235755', 'Cm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('83786480-65ac-5eba-8fc0-e93aeb9ee8ad', 'Vem, Espírito Santo Vem', 'Comunidade Missões', 'Am', 'Tom: Am

[Intro] Am  G  F

Am            G     F
Vem, Espírito Santo Vem
         F   G  Am
Espírito Santo Vem
         G     F
Espírito Santo Vem
Am      G     F
O prometido do Pai
   F    G   Am
Já está aqui
       G       F
Abra o seu coração
               E4  E
E deixa Deus agir

Am            G     F
Vem, Espírito Santo Vem
         F   G  Am
Espírito Santo Vem
         G     F
Espírito Santo Vem
Am   G        F
Com línguas de fogo
    F   G      Am
Deus vai batizar
  G    F
E sua vida
               E4  E
Deus vai transformar

Am            G     F
Vem, Espírito Santo Vem
         F   G  Am
Espírito Santo Vem
         G     F
Espírito Santo Vem', '', 'Cifra Club', 'https://www.cifraclub.com.br/comunidade-missoes/vem-espirito-santo-vem/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bdcd4b63-7ddc-52d6-838d-e4603bf34efa', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'entrada', 1, '83786480-65ac-5eba-8fc0-e93aeb9ee8ad', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('38f9053e-7f0c-5b78-a831-c5e97d01c3c9', 'Divino Espírito Santo', 'Músicas Católicas', 'A', 'Tom: A

  A             Bm
Divino espírito santo
   E            A  E
Enchei-nos do amor
     A       F#m   Bm
Que fez da Virgem Santa
   E        A    E
A Mãe do Salvador
   A    F#m    E
Ó luz abençoada
 Bm       E    A   E
Mandaste nova vida
 A       F#m     Bm
À Virgem com os Apóstolos
 E         A     E
Em oração unida
 A     F#m   E
Unidos com Maria
           Bm    E    A   E
Te damos nossos corações
 A          F#m    Bm
E humildes ofertamos
   E              A      E
A fé das nossas orações
    A        F#m     E
Ao Pai e ao filho glória!
    Bm    E    A    E
Ao Espírito também
    A     F#m    Bm
Louvor, honra e vitória!
   E             A
Agora e sempre. Amém!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/divido-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1572b836-ae37-5862-bb9e-75d35614c988', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'entrada', 2, '38f9053e-7f0c-5b78-a831-c5e97d01c3c9', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1532f590-cdff-5517-9c6e-d503c3fbea7c', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6350e998-d011-5561-a207-ff039167b333', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7582d07-d637-5c9e-9f57-cfbaadc77db1', 'Bendito Sejas, Senhor Deus', 'Maria de Fátima Oliveira / Giovani Rodrigues', 'Em', 'Tom: Em

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Primeira Parte]
   Em                     B7                              Em
Ó Senhor, neste altar colocamos, com ofertas de pão e de vinho
                       Am              F#7      B7       Em
Alegria, esperança e angústia, que são parte do nosso caminho

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Segunda Parte]
   Em                  B7                         Em
Mesmo quando forçado a partir e deixar sua terra natal
                    Am          F#7       B7      Em
Este povo caminha contigo, com vigor combatendo o mal!

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Terceira Parte]
    Em                     B7                                  Em
Se os estranhos nos vêm perguntar: "povo errante, pra onde tu vais?"
                           Am              F#7       B7      Em
Nós dizemos: "com Deus caminhamos, para o amor, a verdade e a paz!"

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!

[Quarta Parte]
    Em                    B7                              Em
És um Deus peregrino na história, Deus fiel, que caminha à frente
                            Am           F#7         B7     Em
Do teu povo, que luta, à procura do seu chão, com coragem valente

[Refrão]
Em                    Am        B7            Em
Bendito sejas, Senhor Deus, pelo vinho e pelo pão
                   Am       B7           Em
Vão tornar-se no caminho alimento e salvação!', 'https://www.youtube.com/watch?v=WJY495OrqPY', 'Cifra Club', 'https://www.cifraclub.com.br/maria-de-fatima-oliveira-e-giovani-rodrigues/bendito-sejas-senhor-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1b0f4934-8aef-53ec-a8ee-a92cea3c4988', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'oferendas', 5, 'f7582d07-d637-5c9e-9f57-cfbaadc77db1', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2a1d4e4d-093b-5264-b626-2eb3b6a62eef', 'Que Irá Se Tornar Para Nós', 'Walberto Giordano', 'E', 'Tom: E

E              B7      C#m              G#m
Bendito sejas Senhor, Senhor Deus do Universo
A            E       A  B7     E
Pelo pão recebido de Tua bondade,
         B7    C#m           G#m
Fruto da terra e do trabalho humano
     A           E           A        B7        E
Que agora te apresento, que irá se tornar para nós
B7       C#m  G#m       A   B7
O Pão da Vida. O Pão do Céu.
E         B7  C#m         G#m
Bendito sejas Deus para sempre!
A         E    A       B7       E
Bendito sejas Deus para sempre!

E                B7    C#m             G#m
Bendito sejas Senhor, Senhor Deus do Universo
A              E       A  B7     E
Pelo vinho recebido de Tua bondade,
            B7  C#m             G#m
Fruto da videira e do trabalho humano
      A         E            A        B7           E
Que agora te apresento, que irá se tornar para nós
B7            C#m  G#m       A        B7
Vinho de Salvação. Sangue do Senhor.

E               B7    C#m                G#m
Bendito sejas Senhor, Senhor Deus do Universo
A               E     A  B7     E
Pela vida recebida de Tua bondade,
          B7  C#m           G#m
Fruto do amor e de entrega humana.
     A            E        A       B7           E
Que agora te apresento, que irá se tornar para nós
B7         C#m    G#m       A        B7
Tudo para todos. Todos do Senhor.', '', 'Cifra Club', 'https://www.cifraclub.com.br/walberto-giordano/que-ira-se-tornar-para-nos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('722fdca5-9ac3-5b37-9f29-e1fa6d7feaa3', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'oferendas', 6, '2a1d4e4d-093b-5264-b626-2eb3b6a62eef', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e10354e8-8a87-5736-a00a-45c54081841a', 'Bendito Seja Deus Pai', 'Pe. José Cândido da Silva', 'E', 'Tom: E

E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo pão que nós recebe___mos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que traba__lha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

E             G#   C#m     F#m       B          E
Bendito seja Deus Pai, do universo criador
B7    E              G#   C#m     F#m       B7        E   E7
Pelo vinho que nós recebe___mos, foi de graça e com amor
A   B7          G#m   C#m    F#m       B7        E
O homem que traba__lha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir

E             G#   C#m     F#m       B          E
E nós participa___mos da construção do mundo novo
B7    E              G#   C#m     F#m       B7        E   E7
Com Deus que jamais despre___za nossa imensa pequenez
A   B7          G#m   C#m    F#m       B7        E
O homem que traba__lha faz a terra produzir
A       B7          E       C#m       F#m       B7        E
O trabalho multiplica os dons que nós vamos repartir', 'https://www.youtube.com/watch?v=QPXjXRkyW6Y', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2011/09/bendito-sejas-deus-pai-catolicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9c246b82-8de2-521a-9387-e43b28aa788a', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'oferendas', 7, 'e10354e8-8a87-5736-a00a-45c54081841a', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f7045a8e-bbc0-5ab8-a97e-7410d5022f2c', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a338c1cc-e145-5eb0-8661-8f2eba3d366a', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d3ed2d1c-b06f-5704-9e09-e9e7a9622370', 'Todos Ficaram Cheios do Espírito Santo', 'Frei Joel Postma', 'C', 'Tom: C

[Refrão]
C              Gm         Bb      C  Dm
Todos ficaram cheios do Espírito Santo
        Gm   C        F          C   Bb  Gm  C
E proclamavam as maravilhas de Deus! a_lelu_ia!

[Primeira Parte]
            Gm              C
Ó justos, alegrai-vos no Senhor
    Dm          Bb        C
Aos retos fica bem glorificá-lo
               Gm                 C
Dai graças ao Senhor ao som da harpa
    F           Bb            C
Na lira de dez cordas celebrai-o!

[Refrão]
C              Gm         Bb      C  Dm
Todos ficaram cheios do Espírito Santo
        Gm   C        F          C   Bb  Gm  C
E proclamavam as maravilhas de Deus! a_lelu_ia!

[Segunda Parte]
               Gm              C
A palavra do Senhor criou os céus
     Dm             Bb          C
E o sopro de seus lábios, as estrelas
                        Gm         C
Como num odre junta as águas do oceano
      F           Bb                 C
E mantém no seu limite as grandes águas

[Refrão]
C              Gm         Bb      C  Dm
Todos ficaram cheios do Espírito Santo
        Gm   C        F          C   Bb  Gm  C
E proclamavam as maravilhas de Deus! a_lelu_ia!

[Terceira Parte]
           Gm               C
Adore o Senhor a terra inteira
        Dm             Bb          C
E o respeitem os que habitam o universo!
                    Gm            C
Ele falou e toda a terra foi criada
         F               Bb          C
Ele ordenou e as coisas todas existiram

[Refrão]
C              Gm         Bb      C  Dm
Todos ficaram cheios do Espírito Santo
        Gm   C        F          C   Bb  Gm  C
E proclamavam as maravilhas de Deus! a_lelu_ia!

[Quarta Parte]
                  Gm          C
No Senhor nós esperamos confiantes
       Dm            Bb           C
Porque ele é nosso auxílio e proteção!
                   Gm                C
Por isso o nosso coração se alegra nele
           F           Bb          C
Seu santo nome é para nós uma esperança

[Refrão]
C              Gm         Bb      C  Dm
Todos ficaram cheios do Espírito Santo
        Gm   C        F          C   Bb  Gm  C
E proclamavam as maravilhas de Deus! a_lelu_ia!', 'https://www.youtube.com/watch?v=qDXYr0efhaA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/todos-ficaram-cheios-do-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a3496d6f-5c4d-5a87-8b21-d6838f13112b', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'comunhao', 10, 'd3ed2d1c-b06f-5704-9e09-e9e7a9622370', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f86f13ab-6ed2-54b3-baf2-acf9b4a61b56', 'Vem Espírito Santo', 'Cláudio Castro', 'Bb', 'Tom: Bb

Bb
Vem Espírito Santo soprar,
      Gm7
Preencher todos os corações
    Eb                Cm7               F4/7 F7
E a uma só voz, cantaremos louvores à Deus
Vem Espírito Santo queimar,
Como fogo que desce do Céu
É do nosso querer Pentecostes de novo viver
       Eb    F/Eb
Sobre nós vem repousar
       Dm7            Gm7
Nos ungir, nos consagrar
       Cm7          F7          Bb Bb7
Pra levarmos onde for o Teu amor.
       Eb    F/Eb
Sobre nós vem repousar
       Dm            Gm
Nos ungir, nos consagrar
       Cm7    Dm7     Eb   Fsus4        Bb
Pra levarmos onde for o Teu         amor.
       Bb                      Gm7
Então vem, vem, vem, vem com poder
            Eb   Cm7               F4/7 F7 Cm Bb/D Eb F4/7 F7
Vem nos encher Espírito Santo de Deus 2x', '', 'Cifra Club', 'https://www.cifraclub.com.br/claudio-castro/vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f4bb3704-87c7-5cb4-844b-35065c7f4d56', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'comunhao', 11, 'f86f13ab-6ed2-54b3-baf2-acf9b4a61b56', 'Bb', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3230aa44-d249-55cb-a1d1-2cb579030db0', 'Celebremos Nossa Páscoa', 'Coral Palestrina', 'Cm', 'Tom: Cm

[Intro] Cm  Ab  G4  G7

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 1]
    Cm                           Fm
Dai graças ao Senhor, pois ele é bom!
Ab                Fm  G
"Eterna é a sua misericórdia!"

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 2]
        Cm                      Fm
A mão direita do Senhor fez maravilhas
Ab                         Fm   G
A mão direita do Senhor me levantou!

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 3]
         Cm                          Fm
Não morrerei, mas, ao contrário, viverei
Ab                           Fm   G
Para cantar as grandes obras do Senhor

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 4]
  Cm                          Fm
A pedra que os pedreiros rejeitaram
Ab                      Fm  G
Tornou-se agora a pedra angular

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!

[Estrofe 5]
         Cm                        Fm
Este é o dia que o Senhor fez para nós
Ab                  Fm  G
Alegremo-nos e nele exultemos

[Refrão]
    Cm           Fm
Celebremos nossa Páscoa
     G7          Cm
Na pureza, na verdade
   Dm7(5-)  G7 Cm
Aleluia, Aleluia!', 'https://www.youtube.com/watch?v=HP11pCoaKOQ', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/celebremos-nossa-pascoa-comunhao/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('00f3622e-49ad-5e8a-8f26-7e7f4122f156', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'comunhao', 12, '3230aa44-d249-55cb-a1d1-2cb579030db0', 'Cm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('926a760c-fa44-518c-bf2c-2f2f7fa69841', 'Vem, Vem, Vem, Espírito Santo', 'Lara Gaya', 'G', 'Tom: G

[Primeira Parte]
 G         Em7           C
Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
D7  G         Em7           C
   Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
 G         Em7           C
Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer
D7  G         Em7           C
   Vem, vem, vem, Espírito Santo
                    D7               G
Transforma a minha vida, quero renascer

( G7 )

[Refrão]
             C              D/C
Quero abandonar-me em seu amor
       B7                      Em
Encharcar-me em seus rios, Senhor
      C            D              Dm7
Derrubar as barreiras em meu coração
G7              C              D/C
   Quero abandonar-me em seu amor
       B7                      Em
Encharcar-me em seus rios, Senhor
      C            D7             G  D7
Derrubar as barreiras em meu coração', 'https://www.youtube.com/watch?v=GCSBX4PDTAA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-vem-vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8835f2b-00da-5f65-b9a5-ccb7eff984af', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'pos-comunhao', 13, '926a760c-fa44-518c-bf2c-2f2f7fa69841', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cef67ffd-4131-54c0-98fc-4adf7b62ace3', 'Fortalecei-me, Ó Espírito Santo', 'Santo Agostinho', 'D', 'Tom: D

[Intro] D9/F#  G9/F#  D9/G  E7(9)/G#
        D9/F#  G9/F#  D9/G  E7(9)/G#

D9/F#               G9
Respirai em mim ó Espírito Santo
     Em7/9                 A4/9
para que seja santo meu pensar
D9/F#          G9
Impeli-me, ó Espírito Santo
     Em7/9                    A4/9
Para que seja santo o meu agir
D9/F#          G9
Atraí-me, ó Espírito Santo
     Em7/9              A4/9
para que eu ame o que é santo
D9/F#           G9         D9/F#
Fortalecei-me, ó Espírito Santo
D9/F#          G9         Bm7
Protegei-me, ó Espírito Santo
     Em7/9            A4/9
Para que eu proteja o que é santo
     Em7/9            A4/9
Para que jamais eu perca o que é santo
    D9
Aaamém!', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/fortalecei-me-o-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('50d789f9-7f09-5f50-aaf6-b3e9d490d7b7', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'pos-comunhao', 14, 'cef67ffd-4131-54c0-98fc-4adf7b62ace3', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c39ccb3e-ae4c-5508-842e-9e56d9e51dc2', 'Vem Espírito Santo', 'Laércio Oliveira', 'C', 'Tom: C

C9                   G/B   Am7            Em7  F    Em       Dm
Vem espirito santo, Vem espírito santo, vem espírito santo de
        G        (F G)
Deus
 C9                    G/B  Am7             Em7  F
Vem espirito santo, Vem espírito santo, vem espírito santo de Deus
G           C         G/B
Am                        Em   Am7                   Em7  F
Sem ti não somos nada sem ti não somos nada sem o teu amor sem
                       G          C   G/B A#¨
tua unção
Am                       Em     Am7           Em7  F
Por isso te clamamos rogamos e pedimos vem espírito santo de Deus
G                    C', 'https://www.youtube.com/watch?v=aVz2uTOca_o', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bf679de0-cb4f-549b-98be-0772892722ba', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'pos-comunhao', 15, 'c39ccb3e-ae4c-5508-842e-9e56d9e51dc2', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ebe2802c-e9e9-5476-9bc2-050e37a875fb', 'Ide e Anunciai a Meus Irmãos', 'Caminho Neocatecumenal', 'Am', 'Tom: Am

Am
Ide e anunciai a meus irmãos,
         G             Am
Que se dirijam à galiléia.
         E
Que ali me verão,
                Am
Que ali me verão.
                 Dm            Am
Os discípulos foram à galiléia,
                         Dm             Am
Ao monte onde jesus lhes havia indicado.
               E           Am
Quando o viram, o adoraram,
    F            E
E jesus lhes disse:
  C                    G
Foi-me dado todo poder
 C
No céu e na terra
  C                          G
Ide pois, e fazei discípulos
                 C
A todas a nações,
 Am                             E
Batizando-as em nome do pai, do filho
                   Am
E do espírito santo,
 F
Ensinando-lhes a pôr em prática,
                          E Am
Tudo o que eu vos ordenei.

Am
Ide e anunciai a meus irmãos,
          G            Am
Que se dirijam à galiléia.
Am
Eis que eu estou convosco!
                      G
Eis que eu estou convosco!
          Am
Todos os dias
E
Até o fim do mundo,
               Am
Até o fim do mundo.

Am
Ide e anunciai a meus irmãos...
Am
Eis que eu estou convosco!.', '', 'Cifra Club', 'https://www.cifraclub.com.br/caminho-neocatecumenal/ide-e-anunciai-a-meus-irmaos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('69514506-1714-5efe-9fc4-449a26bdc0b0', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'final', 16, 'ebe2802c-e9e9-5476-9bc2-050e37a875fb', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('cf8aaa13-1e62-53da-be93-e2e1eb1e5491', 'Um Só Corpo', 'Comunidade Católica Shalom', 'G', 'Tom: G

Intro: G D/F#   Am Em   C D4 D   G C/G D/G C/G

 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G     C/G D/G C/G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.
 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G     C/G G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.

       Em     D/F#  C/G   G
O teu corpo é ali...men..to
     Em       D       C
Repartido no meio de nós.
G/B  Am       G/B     D4   D
O milagre que nos sustenta
       Am     G/B    D4 D
Nos permite tocar o céu.

Felizes os que vêm...

O teu sangue nos traz a vi..da
Que floresce no lenho da cruz.
Sacrifício que nos transforma,
Realiza em nós a paz.

Felizes os que vêm...

Tua Igreja exultante espe..ra
O banquete que não findará.
No teu corpo e no teu sangue
O mistério do Amor se dá.

 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G     C/G D/G C/G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.
 G    D/F# C       G/B      Am    G/B    D4 D
Fe...lizes os que vêm ao banquete do Senhor!
G      D/F#  Am      Em    C            D4   D   G   C/G G
Em sua mesa somos irmãos. Um só corpo e co..ra..ção.

Instrumental  G D/F# C G/B  Am G/B D  G D/F# Am Em
C              D   G  C/G G
Um só corpo e coração. (bis)', 'https://www.youtube.com/watch?v=VAcsyG2UsIk', 'Música Católica', 'https://www.musicacatolica.com.br/comunidadecatolicashalom/cifra/comunidade-catolica-shalom-um-so-corpo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e565553e-990e-52f9-bd75-181e6405e837', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'final', 17, 'cf8aaa13-1e62-53da-be93-e2e1eb1e5491', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('71e54564-0564-5873-b0c4-416476fb08a8', 'Vem Espírito Santo', 'Wellington de Moraes', 'G', 'Tom: G

Intro: G  G5  C  C/B  D

G                    G5
Vem Espírito Santo
C       C/B         D
Estou a te esperar
G                     G5
Vem Espírito Santo
 C            C/B         D
Preencher esse lugar
G                     G5
Vem Espírito Santo
C        C/B         D
Estou a te esperar
G
Como em Pentecostes
Em
Derrama sobre nós
      C         C/B        D
Teu poder e tua unção
            G
Vem o fogo abrasador
Em
Inflamar meu coração
        C                   Am
Vem curar minhas feridas
              D
Com o toque de tuas mãos      (2x)
      C     C/B           D
Óo  Vem Espírito Santo
      C     C/B          D
Óo  Vem Espírito Santo
       C     C/B          D
Óo  Vem Espírito Santo
      C     C/B          D
Óo  Vem Espírito Santo
                G
Como em Pentecostes....', '', 'Cifra Club', 'https://www.cifraclub.com.br/wellington-de-moraes/vem-espirito-santo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('00f1a078-92c7-5834-869f-bc3b9398baf1', 'cbacfb44-5118-5732-8e39-6b7234c57372', 'final', 18, '71e54564-0564-5873-b0c4-416476fb08a8', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'cbacfb44-5118-5732-8e39-6b7234c57372'; -- deve dar 19

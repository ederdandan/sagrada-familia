-- Repertório 2028-01-09 — Batismo do Senhor (branco) — 19 músicas
-- Gerado de repertorio-2028/janeiro/2028-01-09.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('1dd3c0ce-916b-5ef7-af70-e8520caafc6a', '2028-01-09', '19:00', 'Batismo do Senhor', 'branco', '1ª Leitura: Is 42,1-4.6-7 · Salmo: Sl 28(29) — refrão: Que o Senhor abençoe, com a paz, o seu povo! · 2ª Leitura: At 10,34-38 · Evangelho: Lc 3,15-16.21-22') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('703515a9-c870-59da-9941-ce69eab76c18', 'O Espírito do Senhor Repousa Sobre Mim', 'Pe. José Weber', 'D', 'Tom: D

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 1]
D              G         A7        D
Para dilatar o seu Reino entre as nações,
Bm             Em        A7        D
Para anunciar a Boa-Nova a seus pobres,
D7             G         Em        F#m
Para proclamar a alegria e a paz:
Bm             Em        A7        D
Exulto de alegria em Deus meu Salvador.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 2]
D              G         A7        D
Para dilatar o seu reino entre as nações,
Bm             Em        A7        D
Consolar os corações esmagados pela dor;
D7             G         Em        F#m
Para proclamar sua graça e salvação
Bm             Em        A7        D
E acolher quem sofre e chora sem apoio, sem consolo.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 3]
D              G         A7        D
Para dilatar o seu Reino entre as nações,
Bm             Em        A7        D
Para anunciar libertação e salvação;
D7             G         Em        F#m
Para anunciar seu amor e seu perdão,
Bm             Em        A7        D
E para celebrar sua glória entre os povos.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.', 'https://www.youtube.com/watch?v=_PNrgEpowf0', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/12/10_Batismo_do_Senhor_Ano_A_11-jan-2026.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('45c09a0b-45b7-5b27-bf8e-2556d62fc7fe', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'entrada', 0, '703515a9-c870-59da-9941-ce69eab76c18', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('968602b9-7f0a-5874-a0af-d7d59ff05996', 'Banhados em Cristo', 'Ione Buyst (letra) — arranjo: José Acácio Santana', 'D', 'Tom: D
[Intro] D  F#m  G  D

D              G         D
Banhados em Cristo,
Bm             A7        D
Somos uma nova criatura.
Bm             F#m       G         D
As coisas antigas já se passaram,
Bm             A7        D
Somos nascidos de novo.

D              G         D         G         D         A         D
Aleluia, aleluia, aleluia.

D              G         D
Banhados em Cristo,
Bm             A7        D
Somos uma nova criatura.
Bm             F#m       G         D
As coisas antigas já se passaram,
Bm             A7        D
Somos nascidos de novo.', 'https://www.youtube.com/watch?v=LhRl0bDnaWM', 'Músicas para Missa', 'https://local.musicasparamissa.com.br/musica/banhados-em-cristo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f0b95bff-eab8-5914-9d3f-4999818021ef', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'entrada', 1, '968602b9-7f0a-5874-a0af-d7d59ff05996', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('77d1ecbd-be93-5f32-ab75-7692f62224f3', 'Jesus Se Dirigiu para as Águas do Jordão', 'Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil (música)', 'E', 'Tom: E

[Refrão]
E              F#m       B         C#m
Jesus se dirigiu para as águas do Jordão
A              C#m       F#m       C#m
A justiça é proclamada em seu batismo por João!
A              C#m       F#m       C#m
A justiça é proclamada em seu batismo por João!

[Primeira Parte]
E              F#m       C#m
O Senhor fez o céu e a terra
E              G#m       A         B
Seu poder no amor se encerra!

[Segunda Parte]
E              F#m       C#m
O Senhor reconhece o seu Filho
E              G#m       A         B
Alegrando as nações com seu brilho!

[Terceira Parte]
E              F#m       C#m
O Senhor é fiel a seu povo
E              G#m       A         B
Seu amor nos abriu mundo novo!

[Quarta Parte]
E              F#m       C#m
O Senhor o seu povo recria
E              G#m       A         B
Pelas águas lhe traz alegria!', 'https://www.youtube.com/watch?v=y7sPSK1DdRo', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/jesus-se-dirigiu-para-as-aguas-do-jordao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6799d2b2-d4e4-569e-8849-f63c8e80a2e4', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'entrada', 2, '77d1ecbd-be93-5f32-ab75-7692f62224f3', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('55316ee9-cb76-587a-b299-bcff69b45317', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('50f6e307-86e9-5e40-b522-bb08cefe90df', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a61ceda0-45fa-530d-8e35-efcb63885a05', 'Sabes, Senhor', 'Caminho de Fé', 'D', 'Tom: D

D              Em
Sabes, senhor
A7             D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Queremos nesta hora, diante dos irmãos
B7             Em        A7        D         A7
Comprometer a vida, buscando a união

D              Em
Sabes, senhor
A              D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Sabemos que é difícil, os bens compartilhar
Bm             Em        A7        D         A7
Mas com a tua graça, senhor, queremos dar

D              Em
Sabes, senhor
A7             D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Olhando o teu exemplo, senhor, vamos seguir
Bm             Em        A7        D         A7
Fazendo o bem a todos, sem nada exigir

D              Em
Sabes, senhor
A7             D
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar', 'https://www.youtube.com/watch?v=E2LspKoSLhU', 'Cifra Club', 'https://www.cifraclub.com.br/caminho-de-fe/ofertorio-sabes-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('865d5898-8dbb-5806-ad56-af15c7487679', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'oferendas', 5, 'a61ceda0-45fa-530d-8e35-efcb63885a05', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('00152014-fb58-5c06-aa26-718e57333542', 'De Mãos Estendidas', 'Coral Palestrina', 'Dm', 'Tom: Dm
Forma de execução: Dm com capotraste na 1ª casa (soa Ebm)

[Refrão]
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos

[Estrofe 1]
D7             Gm        C         F
A natureza tão bela, que é louvor, que é serviço
Bb             Gm        A7        Dm
O sol que ilumina as trevas, transformando-as em luz
D7             Gm        C         F
O dia que nos traz o pão e a noite que nos dá repouso
Bb             Gm        A         Dm
Ofertemos ao Senhor o louvor da criação

[Estrofe 2]
D7             Gm        C         F
Nossa vida toda inteira ofertamos ao Senhor
Bb             Gm        A         Dm
Como prova de amizade, como prova de amor
D7             Gm        C         F
Com o vinho e com o pão ofertemos ao Senhor
Bb             Gm        A         Dm
Nossa vida toda inteira, o louvor da criação', 'https://www.youtube.com/watch?v=wwgrRppuuP0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/de-maos-estendidas-liturgicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8f58bd7d-02aa-5cc6-8bc1-13ce7dcfe163', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'oferendas', 6, '00152014-fb58-5c06-aa26-718e57333542', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a324aff9-702f-5085-94d3-009217b1f5a2', 'A Mesa Santa', 'Pe. Almir G. dos Reis (letra) / Fr. Valtair Francisco da Silva (música)', 'A', 'Tom: A
[Intro] D  E  F#m  C#m  D  E7  A

A              F#m       C#m       D         E         A
A mesa santa que preparamos, mãos que se elevam a ti, ó Senhor.
A              F#m       C#m       D         E         A
O pão e o vinho, frutos da terra, duro trabalho, carinho e amor:
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
Flores, espinhos, dor e alegria, pais, mães e filhos diante do altar.
A              F#m       C#m       D         E         A
A nossa oferta em nova festa, a nossa dor vem, Senhor, transformar!
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
A vida nova, nova família, que celebramos, aqui tem lugar.
A              F#m       C#m       D         E         A
Tua bondade vem com fartura; é só saber reunir, partilhar.
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
E nós, unidos, participamos da construção de um mundo melhor,
A              F#m       C#m       D         E         A
Com os dons colhidos que apresentamos bendito seja Deus Pai criador.
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!', 'https://www.youtube.com/watch?v=uHYB5oQTco8', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/06/38_16o_D.T.C._Ano_C_20-jul-2025.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cbc52804-8eaf-5360-9a01-1795bb9adcbb', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'oferendas', 7, 'a324aff9-702f-5085-94d3-009217b1f5a2', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('baae5507-db0c-56b5-b4d5-8d2b830558c2', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7a2da36b-dc06-5a64-ac2c-c5f7c6e358d3', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('df6e704d-e593-5522-892f-64b4cdee6dcb', 'Nas Águas do Jordão', 'Série Povo de Deus', 'Gm', 'Tom: Gm

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!

[Estrofe 1]
Gm             F         Gm
Filhos de Deus, tributai ao Senhor,
D7             Cm        Gm
Tributai-lhe a glória e o poder!
Gm             F         Gm
Dai-lhe a glória devida ao seu nome;
D7             Cm        Gm
Adorai-o com santo ornamento!

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!

[Estrofe 2]
Gm             F         Gm
Eis a voz do Senhor sobre as águas!
D7             Cm        Gm
Eis a voz do Senhor com poder!
Gm             F         Gm
Eis a voz do Senhor majestosa.
D7             Cm        Gm
Sua voz no trovão reboando.

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!

[Estrofe 3]
Gm             F         Gm
Voz de Deus que contorce os carvalhos.
D7             Cm        Gm
No seu templo os fiéis bradam: "Glória!"
Gm             F         Gm
É o Senhor que domina os dilúvios,
D7             Cm        Gm
O Senhor reinará para sempre!

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!', 'https://www.youtube.com/watch?v=je5oVLkb18M', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/12/10_Batismo_do_Senhor_Ano_A_11-jan-2026.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8c8e4f2-485b-51fd-9870-013a9d4c6fbf', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'comunhao', 10, 'df6e704d-e593-5522-892f-64b4cdee6dcb', 'Gm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2071b859-4fa3-5a39-9a9e-19232d6720d1', 'Eu Sou o Pão Vivo Descido do Céu', 'Carlos Silva', 'F', 'Tom: F

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 1]
F              C         Dm
O Pão de Deus é o que desceu do Céu,
Bb             Dm        F         C
Para dar a vida ao mundo.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 2]
F              C         Dm
Isto é o meu corpo entregue por vós.
Bb             Dm        F         C
Este é o cálice da Nova Aliança.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 3]
F              C         Dm
Se não comerdes a carne do Filho do Homem,
Bb             Dm        F         C
Não tereis a vida em vós.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 4]
F              C         Dm
A minha carne é verdadeira comida,
Bb             Dm        F         C
O meu sangue é verdadeira bebida.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 5]
F              C         Dm
Quem come a minha carne e bebe o meu sangue,
Bb             Dm        F         C
Permanece em Mim e Eu nele.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 6]
F              C         Dm
Meu Pai é quem vos dá o Pão do Céu.
Bb             Dm        F         C
Só eu posso dar a vida ao mundo.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.', 'https://www.youtube.com/watch?v=fT-qf_Z2h6c', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/06/38_16o_D.T.C._Ano_C_20-jul-2025.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3ec1adc8-4692-57ac-9b3e-1d8b004526c3', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'comunhao', 11, '2071b859-4fa3-5a39-9a9e-19232d6720d1', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fae2f637-db6c-5408-9ea6-02490b82644d', 'Vem Comigo à Minha Mesa', 'J. Thomaz Filho (letra) / Ir. Míria T. Kolling (música)', 'F', 'Tom: F

F              C7        F
1 - Vem comigo à minha mesa,
D7             Gm
Vem nutrir toda esperança
Bbm            F         Dm
Dar as mãos é descobrir
G7             C7
Que o meu Pai tudo anima e não cansa!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
2 - Vem comigo à minha mesa,
D7             Gm
Vem provar toda a alegria
Bbm            F
De manter a vigilância
Dm             G7        C7
Há surpresa que a vida nos cria!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
3 - Vem comigo à minha mesa,
D7             Gm
Sustentar a persistência
Bbm            F         Dm
Pois não basta dizer sim
G7             C7
E depois não tirar consequência.
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
4 - Vem comigo à minha mesa,
D7             Gm
Vem, aprende a ser pequeno
Bbm            F         Dm
Que o meu Reino é de quem serve,
G7             C7
Mãos à obra! Que fértil terreno!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
5 - Vem comigo à minha mesa,
D7             Gm
Vem buscar força e coragem
Bbm            F         Dm
E acolher e perdoar que o
G7             C7
Meu Pai sabe ouvir tal linguagem!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!', 'https://www.youtube.com/watch?v=QXtW6jmIi8A', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/vem-comigo-a-minha-mesa/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dabb2a6c-aab7-5835-875d-78314c98ae8f', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'comunhao', 12, 'fae2f637-db6c-5408-9ea6-02490b82644d', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c5dea2f5-a9e6-518f-8f89-227f8f9bc8e7', 'Olhem para o Senhor', 'Frei Telles Ramon', 'Em', 'Tom: Em

Em             D#º       Em        Am        D7
Olhem para o Senhor,
G              C         B7
E ficarão felizes!
E7             Am        D#º       Em
Feliz quem prova sua bondade e seu amor,
Am             B7        Em
Sua bondade e seu amor!', 'https://www.youtube.com/watch?v=V8GSR9hYukM', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/12/10_Batismo_do_Senhor_Ano_A_11-jan-2026.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4fe5ba3f-681d-52dd-9847-573a0e0ce92e', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'pos-comunhao', 13, 'c5dea2f5-a9e6-518f-8f89-227f8f9bc8e7', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5a526c2e-3c67-5488-8ab5-f04e5bfb27fd', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'pos-comunhao', 14, '5e212bbf-a33a-5bd6-8d75-418addc567ff', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1ce911d3-49ae-5c69-af45-a701b074bf19', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'pos-comunhao', 15, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3a61cf6b-fd85-5289-9879-97d23f6632d9', 'Quando Jesus Passar', 'Pe. Zezinho', 'D', 'Tom: D

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu telônio ou jogando a rede, sob a figueira ou a caminhar,
D              A7        D         D7        Em        A7        D
Buscando água pra minha sede. Querendo ver meu Senhor passar.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu trabalho e na minha casa, no meu estudo e no meu lazer,
A7             D         D7        Em        A7        D
No compromisso e no meu descanso, no meu direito e no meu dever.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Nos meus projetos olhando em frente, no meu sucesso e na decepção
A7             D         D7        Em        A7        D
No sofrimento que fere a gente, sonhando o sonho de um mundo irmão.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Com meus amigos, com minha gente, com quem da vida já se cansou.
A7             D         D7        Em        A7        D
A semear e a espalhar sementes, na terra onde meu Deus andou.', 'https://www.youtube.com/watch?v=IKt4cNZ_Yl4', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/quando-jesus-passar/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c5e5e46d-a519-5fb8-92cf-f9ddb6bddd52', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'final', 16, '3a61cf6b-fd85-5289-9879-97d23f6632d9', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1c393dea-5442-5127-8394-e00b9f4d3936', 'Vem, Vem Louvar', 'Arlene Hosea / Karter / Pe. Joãozinho, scj', 'C', 'Tom: C

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor

[Estrofe 1]
C              C7        F
Quando Deus envia o seu Espírito
Fm             G         C         F         G
Nos conduz à fé e nos faz cantar o seu louvor.
C              C7        F
Seu amor em cada coração.
Fm             G         C         F         G         C
Nos garante a paz e nos faz cantar o seu louvor.
F              G
(Cante forte ao Senhor)

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor

[Estrofe 2]
C              C7        F
É tão bom estar neste lugar
Fm             G         C         F         G
De alegria e paz que nos faz cantar o seu louvor.
C              C7        F
Eu também sou templo do Senhor
Fm             G         C         F         G         C
E o meu coração vai cantar pra sempre o seu louvor.
F              G
(Cante a glória do Senhor)

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor', '', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1579-vem-vem-louvar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('55cc7151-a334-5d02-a4d6-ca2b24c97c71', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'final', 17, '1c393dea-5442-5127-8394-e00b9f4d3936', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('01df53d7-01fa-53c1-b02d-1d9a6592bb86', 'Irmão Sol com Irmã Luz', 'Waldeci Farias', 'Em', 'Tom: Em

Em             C         Am        B7
Irmão sol com irmã luz, trazendo o dia pela mão
Em             C         Am        B7        E         C#m       F#m       B7
Irmão céu de intenso azul a invadir o coração, Aleluia!

[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!

Em             C         Am        B7
Minha irmã, terra que ao pé dá segurança de chegar
Em             C         Am        B7        E         C#m
Minha irmã, planta que está suavemente a respirar, aleluia!

F#m            B7
[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!

Em             C         Am        B7
Irmã flor que mal se abriu fala do amor que não tem fim
Em             C         Am        B7        E         C#m
Água irmã que nos refaz e sai do chão cantando assim: Aleluia!

F#m            B7
[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!

Em             C         Am        B7
Passarinhos, meus irmãos, com mil canções a ir e vir
Em             C         Am        B7        E
Homens, todos, meus irmãos, que nossa voz se faça ouvir: Aleluia

C#m            F#m       B7
[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!', 'https://www.youtube.com/watch?v=Cl2HGMpRWRQ', 'Cifra Club', 'https://www.cifraclub.com.br/waldeci-farias/irmao-sol/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('46494272-4a8a-5000-a066-fe90abcea92b', '1dd3c0ce-916b-5ef7-af70-e8520caafc6a', 'final', 18, '01df53d7-01fa-53c1-b02d-1d9a6592bb86', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1dd3c0ce-916b-5ef7-af70-e8520caafc6a'; -- deve dar 19

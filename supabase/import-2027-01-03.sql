-- Repertório 2027-01-03 — Epifania do Senhor (Branco) — 19 músicas
-- Gerado de repertorio-2027/janeiro/2027-01-03.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('db0e9c5b-f94b-5147-9be4-7bb672c45900', '2027-01-03', '19:00', 'Epifania do Senhor', 'branco', '1ª Leitura: Is 60,1-6 · Salmo: Sl 71 — refrão: As nações de toda a terra hão de adorar-vos, ó Senhor! · 2ª Leitura: Ef 3,2-3a.5-6 · Evangelho: Mt 2,1-12') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e689f200-d866-5fd6-94b2-9da672aab33e', 'Levanta-te, Jerusalém!', 'Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil (música)', 'D', 'Tom: D

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!

[Estrofe 1]
D            F#m       Bm        F#m
O teu clarão é o bem de todos os povos:
Bm           Em        Em7       A
Vê ao teu redor, levanta os teus olhos!

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!

[Estrofe 2]
D            F#m       Bm        F#m
Tuas mãos se alegrarão com tantos tesouros:
Bm           Em        Em7       A
De além-mar cobrir-te-ão com muito ouro!

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!

[Estrofe 3]
D            F#m       Bm        F#m
No incenso que se eleva, Deus é louvado;
Bm           Em        Em7       A
Na mirra, a certeza: Deus é humanado!

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!', 'https://www.youtube.com/watch?v=Fljj_nlo71c', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/05-jan-2025-epifania-01847602.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('49ad1aad-f5f3-51b8-8afb-6cbd140ed0b3', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'entrada', 0, 'e689f200-d866-5fd6-94b2-9da672aab33e', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5cf6f248-f190-5bd3-92a6-2781ceee6333', 'Guiados pela Estrela', 'Católica', 'F', 'Tom: F
[Intro] F  Bb  C7  F

[Estrofe 1]
F              Gm         C7        F
Guiados pela estrela da nossa fé ardente
F              Gm         C7        F
Iremos ao altar ver Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós.

[Estrofe 2]
F              Gm         C7        F
Reis magos e pastores, governo e governados
F              Gm         C7        F
Conosco vinde ver o Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós.

[Estrofe 3]
F              Gm         C7        F
Conosco vinde ver o Cristo que nasceu,
F              Gm         C7        F
Patrões e operários, o Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós.

[Estrofe 4]
F              Gm         C7        F
Conosco vinde ver o Cristo que nasceu,
F              Gm         C7        F
Os grandes e pequenos, o Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós.', 'https://www.youtube.com/watch?v=M5_dW0uKbOo', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1812-guiados-pela-estrela', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ee2a1d76-a962-5ecf-8992-f7e441b5f675', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'entrada', 1, '5cf6f248-f190-5bd3-92a6-2781ceee6333', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e0eaabc9-be02-5e32-8568-c1f674e31ae6', 'Ouro, Incenso e Mirra', 'Pe. Zezinho', 'E', 'Tom: E
[Intro] E  B7  E

[Estrofe 1]
E              B7        E
São três reis que chegam lá do Oriente
E              B7        E
Para ver um rei que acaba de nascer.
E              B7        E
Dizem que um é branco, o outro, cor de jambo,
B7             E
O outro rei é negro e que vieram ver.
E              B7        E
O novo rei que nasceu, igual estrela no céu! (2x)

[Estrofe 2]
E              B7        E
Dizem que uma estrela muito diferente
E              B7        E
Lá no Oriente se podia ver.
E              B7        E
Falam de um cometa, ninguém sabe ao certo,
B7             E
Mas pelo deserto eles vieram ver.
E              B7        E
O novo rei que nasceu, igual estrela no céu! (2x)

[Refrão]
B              E         B         E
E trazem ouro, incenso e mirra
A              E
Pra festejar o novo rei
B7             E
Que tem poder e majestade,
Que vem do céu, que é de Deus,
Que vai sofrer, que vai morrer,
E que nos libertará. (bis)

[Estrofe 3]
E              B7        E
São milhões de vidas que no Ocidente,
E              B7        E
Que no Oriente sofrem de opressão.
E              B7        E
Têm todas as cores, todos os temores,
B7             E
Todos os rancores desta humilhação.
E              B7        E
Esperam libertação e olham todos pro céu (2x)

[Estrofe 4]
E              B7        E
Dizem que um futuro muito diferente,
E              B7        E
Essa pobre gente ''inda conhecerá.
E              B7        E
Dizem que é seguro, que o futuro é certo,
B7             E
Que anda muito perto, que começa já.
E              B7        E
Olham pro rei que nasceu igual estrela no céu (2x)

[Refrão]
B              E         B         E
E trazem ouro, incenso e mirra
A              E
Pra festejar o novo rei
B7             E
Que tem poder e majestade,
Que vem do céu, que é de Deus,
Que vai sofrer, que vai morrer,
E que nos libertará. (bis)', 'https://www.youtube.com/watch?v=Z08FmJs-8bA', 'Músicas para Missa', 'https://local.musicasparamissa.com.br/musica/ouro-incenso-e-mirra/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6f31ce86-fd7b-5728-a94a-9e682157cdb4', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'entrada', 2, 'e0eaabc9-be02-5e32-8568-c1f674e31ae6', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7981e466-36f4-5ed5-a112-b08ba36126ee', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d7216d5a-7f4f-5ae5-b834-0c52358756af', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('39f8b931-12d5-5217-820a-8e889f2a2e97', 'Daqui do Meu Lugar', 'Pe. Zezinho', 'Bb', 'Tom: Bb
[Intro] Bb  F/A  Gm / Eb  Bb/D  Cm / Eb  Bb/D  Cm  F

[Estrofe 1]
Bb             F/A       Gm
Daqui do meu lugar, eu olho teu altar
Eb             Bb/D      Cm
E fico a imaginar aquele pão aquela refeição
Eb             Bb/D      Cm        F
Partiste aquele pão e o deste aos teus irmãos
Bb             F/A       Gm
Criaste a religião do pão do céu, do pão que vem do céu
Eb             Bb/D      Cm        F
Somos a igreja do pão
Bb             Cm        F         Bb
Do pão repartido e do abraço e da paz (2x)

[Estrofe 2]
Bb             F/A       Gm
Daqui do meu lugar, eu olho o teu altar
Eb             Bb/D      Cm
E fico a imaginar aquela paz aquela comunhão
Eb             Bb/D      Cm        F
Viveste aquela paz, e a deste aos teus irmãos
Bb             F/A       Gm
Criaste a religião do pão da paz, da paz que vem do céu
Eb             Bb/D      Cm        F
Somos a igreja da paz
Bb             Cm        F         Bb
Da paz partilhada e do abraço e do pão (2x)', 'https://www.youtube.com/watch?v=XR6xa2zUjRU', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/daqui-do-meu-lugar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('25909fd1-ad71-56ac-982e-8c1232676320', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'oferendas', 5, '39f8b931-12d5-5217-820a-8e889f2a2e97', 'Bb', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('48fe917f-393a-5667-804d-77a13b898090', 'Os Dons Que Trago Aqui', 'Católica', 'E', 'Tom: E

[Estrofe 1]
E              C#m
Os dons que trago aqui
A              B7
São o que fiz, o que vivi.
E              C#m
O pão que ofertarei,
A              B7
Pouco depois comungarei.
E7             A
Assim, tudo o que é meu,
Am             E
Sinto também que é de Deus.

[Refrão]
C#m            F#m       B7        E
Esforços, trabalhos e sonhos.
A              Am        E
O amor concreto e feliz desse dia.
C#m            F#m       B7        E
Por Cristo, com Cristo e em Cristo,
A              Am        E
Tudo ofertamos ao Pai na alegria.

[Estrofe 2]
E              C#m
Jesus nos quis chamar,
A              B7
Para seguir e ajudar
E              C#m
E aqui nos vai dizer,
A              B7
Como servir e oferecer
E7             A
Deus põe nas minhas mãos,
Am             E
Para eu partir com meus irmãos.

[Refrão]
C#m            F#m       B7        E
Esforços, trabalhos e sonhos.
A              Am        E
O amor concreto e feliz desse dia.
C#m            F#m       B7        E
Por Cristo, com Cristo e em Cristo,
A              Am        E
Tudo ofertamos ao Pai na alegria.', 'https://www.youtube.com/watch?v=RHHUC9lzS0o', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/os-dons-que-trago-aqui/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2d7e019f-ce21-5590-996c-748475f68d93', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'oferendas', 6, '48fe917f-393a-5667-804d-77a13b898090', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('210f3b93-f0ca-5193-83c6-15feb9713a7c', 'Um Coração para Amar', 'Pe. Zezinho', 'G', 'Tom: G

[Estrofe 1]
G              Am
Um coração para amar,
D7             C         G
Pra perdoar e sentir
G7             C
Para chorar e sorrir
D              E
Ao me criar tu me destes
Em             Am
Um coração pra sonhar,
D7             G
Inquieto e sempre a bater
G7             C
Ansioso por entender
D              E
As coisas que tu me deste

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)

[Estrofe 2]
G              Am
Quero que o meu coração,
D7             C         G
Seja tão cheio de paz
G7             C
Que não se sinta capaz,
D              E
De sentir ódio ou rancor
Em             Am
Quero que a minha oração,
D7             G
Possa me amadurecer
G7             C
Leve-me a compreender
D              E
As consequências do amor

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)', 'https://www.youtube.com/watch?v=LadrZqwfq3A', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/157-um-coracao-para-amar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ed4fc998-de12-5582-8cfa-d447be4001cf', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'oferendas', 7, '210f3b93-f0ca-5193-83c6-15feb9713a7c', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('97fbe14d-6de2-5c70-9b31-e0c66ea4caec', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('24449c35-30c2-58f5-b7d3-441d3bfec8f1', 'Vimos a Sua Estrela no Oriente', 'Marcus Vinícius Lima', 'F', 'Tom: F
[Intro] Bb  C7  Am / Gm7  C7  F

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor
Gm             F
E viemos com presentes adorar o Senhor
Bb             C7        F
E viemos com presentes adorar o Senhor
Gm             C         F
E viemos com presentes adorar o Senhor

[Verso 1]
F              C#º       Dm
Dai ao Rei vossos poderes, Senhor Deus,
Gm             C7        F
Vossa justiça ao descendente da realeza!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 2]
F              C#º       Dm
Com justiça Ele governe o vosso povo,
Gm             C7        F
Com equidade Ele julgue os vossos pobres.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 3]
F              C#º       Dm
Das montanhas venha a paz a todo o povo,
Gm             C7        F
E desça das colinas a justiça!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 4]
F              C#º       Dm
Nos seus dias a justiça florirá
Gm             C7        F
E grande paz, até que a lua perca o brilho!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 5]
F              C#º       Dm
De mar a mar estenderá o seu domínio,
Gm             C7        F
E desde o rio até os confins de toda a terra!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 6]
F              C#º       Dm
Os reis de Társis e das ilhas hão de vir
Gm             C7        F
E oferecer-lhes seus presentes e seus dons;

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 7]
F              C#º       Dm
E também os reis de Seba e de Sabá
Gm             C7        F
Hão de trazer-lhe oferendas e tributos.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 8]
F              C#º       Dm
Os reis de toda a terra hão de adorá-lo,
Gm             C7        F
E todas as nações hão de servi-lo.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 9]
F              C#º       Dm
Libertará o indigente que suplica,
Gm             C7        F
E o pobre ao qual ninguém quer ajudar.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 10]
F              C#º       Dm
Seja bendito o seu nome para sempre
Gm             C7        F
E que dure como o sol sua memória.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 11]
F              C#º       Dm
Todos os povos serão nele abençoados,
Gm             C7        F
Todas as gentes cantarão o seu louvor.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor
Gm             F
E viemos com presentes adorar o Senhor
Bb             C7        F
E viemos com presentes adorar o Senhor
Gm             C         F
E viemos com presentes adorar o Senhor', 'https://www.youtube.com/watch?v=DG_q0ciUYLU', 'Músicas para Missa', 'https://local.musicasparamissa.com.br/musica/vimos-a-sua-estrela--marcus-lima/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2f541e2c-cf39-5892-a3df-1efc8ec7751c', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'comunhao', 9, '24449c35-30c2-58f5-b7d3-441d3bfec8f1', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('38671082-0abc-5555-b606-ae130ddcc08c', 'O Senhor Se Manifestou', 'Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil (música)', 'C#m', 'Tom: C#m

[Estrofe 1]
C#m            F#m       C#m
Horizontes em trevas clamaram
C#m            B7        E
Pelos raios de luz chamejantes,
F#m            C#m
E o Senhor, com seu braço estendido,
F#m            B         C#m
Retirou-lhes o véu dominante!

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!

[Estrofe 2]
C#m            F#m       C#m
Eis que a porta do lado do Oriente
C#m            B7        E
Não se fecha, e a todos convida:
F#m            C#m
"Adentrai-vos, já está preparado
F#m            B         C#m
O festim da mais farta comida!"

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!

[Estrofe 3]
C#m            F#m       C#m
Em Belém de Judá se encontram
C#m            B7        E
Mil caminhos e vidas abertas
F#m            C#m
Para a Ceia do Deus humanado:
F#m            B         C#m
Comunhão de culturas diversas!

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!

[Estrofe 4]
C#m            F#m       C#m
Uma estrela dirige o caminho
C#m            B7        E
De quem busca o Astro nascente:
F#m            C#m
Mais que o céu revestido de noite,
F#m            B         C#m
Ver-se-á o esplendor para sempre!

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!', 'https://www.youtube.com/watch?v=IiXRauRn5ww', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/05-jan-2025-epifania-01847602.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('04479edc-3424-500c-9afe-c94645929e5c', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'comunhao', 10, '38671082-0abc-5555-b606-ae130ddcc08c', 'C#m', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Eu Sou o Pão que Vem do Céu', 'Pe. José Cândido da Silva', 'Bm', 'Tom: Bm

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 1]
F#7            Bm        A         D
Nós reconhecemos o Senhor, partindo o pão
C#7            F#m       D         Bm        F#7
Mistério de amor a nossa refeição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 2]
F#7            Bm        A         D
O Senhor Jesus no sacramento nos deixou
C#7            F#m       D         Bm        F#7
Memorial da cruz morte e ressurreição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 3]
F#7            Bm        A         D
Tão grande mistério adoramos, neste altar
C#7            F#m       D         Bm        F#7
Que nossa fé sustente o nosso caminhar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 4]
F#7            Bm        A         D
Ao povo de Deus lá no deserto, sem pão, sem lar
C#7            F#m       D         Bm        F#7
Deus fez cair do céu comida salutar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 5]
F#7            Bm        A         D
Todos se assentaram todos comeram, até fartar
C#7            F#m       D         Bm        F#7
Glória e louvor a Deus que vem nos saciar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 6]
F#7            Bm        A         D
Corpo do Senhor é o pão que temos no altar
C#7            F#m       D         Bm        F#7
E o vinho consagrado é o Sangue Redentor

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver', 'https://www.youtube.com/watch?v=1DuIcBxTSY0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-sou-o-pao-que-vem-do-ceu/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('89589a93-22c4-525c-b499-ce0cbac16867', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'comunhao', 11, 'e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('61cc4b7b-56f2-5a7f-afb2-a1533302d9e4', 'O Nosso Olhar Se Dirige a Jesus', 'Taizé', 'Em', 'Tom: Em

Em             D         G         D         C         D         B7
O nosso olhar se dirige a Jesus,
Em             D         Em        D         Em        C         D         B7        Em
O nosso olhar se mantém no Senhor.', 'https://www.youtube.com/watch?v=pZ-3DiLtUSc', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/05-jan-2025-epifania-01847602.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4a983791-8d6a-55b8-9e4b-2c08acc3a431', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'pos-comunhao', 12, '61cc4b7b-56f2-5a7f-afb2-a1533302d9e4', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'Em Tudo Dai Graças', 'Ministério Santo Sopro', 'G', 'Tom: G
[Intro] G  D9  Em  C

[Primeira Parte]
G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia
G              D
Em tudo daí graças
Em             C9
Daí graças!

G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Segunda Parte]
G              D
Vou esperar com paciência
Em
E humilhar meu coração
C9
Vou aprender a sofrer
Em             D9
As demoras do Senhor
G              D
Sustenta a minha decisão
Em
Pois é na minha fraqueza
C9
Que Tua força manifesta
G              D         Em        C9
Em minha vida

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Terceira Parte]
Em             D9        C9
Conheces as minhas vontades
Em             D9        C9
Sondas o meu interior
Em             D9        C9
Sei que sou quem mais preciso
Em             D9        C9
Permaneço em Teu amor

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9        E
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças, dai graças

[Final] A  E  F#m7  D9', '', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-santo-sopro/em-tudo-dai-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2dafef0f-58ea-5edc-a1e6-52742f428664', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'pos-comunhao', 13, 'a6c286e3-58f0-56e6-bfac-d68865d4c8bc', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Oração de São Francisco', 'Pe. Casimiro Irala, sj', 'Am', 'Tom: Am

Am
Senhor
C              Dm              Am
Fazei-me um instrumento de vossa paz!
Dm             F         Am
Onde houver ódio, que eu leve o Amor
Dm             F         Am
Onde houver ofensas, que eu leve o perdão
C              G         Am
Onde houver discórdia, que eu leve a união
C              Dm        Am
Onde houver dúvidas, que eu leve a fé
Dm             F         Am
Onde houver erros, que eu leve a verdade
Dm             F         Am
Onde houver desespero, que eu leve esperança
C              G         Am
Onde houver tristeza, que eu leve alegria
C              Dm        E
Onde houver trevas, que eu leve a luz

Am
Ó Mestre
C              Am        Dm
Fazei que eu procure mais
Am             E         Am        A7
Consolar, que ser consolado
Dm             C         G
Compreender, que ser compreendido
C              Am
Amar, que ser Amado
E              Am        A7
Pois é dando, que se recebe
Dm             C         G
É perdoando, que se é perdoado
C              E         Am
E é morrendo que se vive
F              E7        Am
Para a vida eterna', 'https://www.youtube.com/watch?v=7QVlNsODVkY', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('28577b79-ab5d-5669-a815-1406e61487e9', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'pos-comunhao', 14, '02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b1324fc4-1c56-5221-a867-8bf1041c05e0', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'cordeiro', 15, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f7b7a6d4-b664-5351-8e4e-3181f782ec13', 'Ó Mãe do Redentor', 'Pe. José Weber', 'D', 'Tom: D
[Intro] G  Bm  A9  D

D              G         D         Bm
Ó Mãe do Redentor, do céu, ó porta,
Em             Bm        A
Ao povo que caiu, socorre e exorta,
Bm7            D         F#m
Pois busca levantar-se, Virgem pura,
Em             Bm        A
Nascendo o Criador da criatura:
G              A         G         Bm        Em
Tem piedade de nós e ouve, suave,
G              Em        A7        D
O anjo te saudando com seu Ave!', 'https://www.youtube.com/watch?v=sOrGvvEhbeM', 'Arquidiocese de Goiânia — Cifras do Folheto', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/05-jan-2025-epifania-01847602.pdf', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e31e5b0b-6413-54f8-b576-ad472ac3cb06', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'final', 16, 'f7b7a6d4-b664-5351-8e4e-3181f782ec13', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f5a0c16-1e5e-5d2c-abdd-0b2255501cbd', 'Hoje É Tempo de Louvar a Deus', 'Mons. Jonas Abib', 'D', 'Tom: D
[Intro] D  G  A

D              G         A
Hoje é tempo de louvar a Deus
D              G         A
Em nós agora habita o Seu Espírito
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)

D              G         A
No meio dos louvores Deus habita
D              G         A
É seu prazer cumprir o que nos diz
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)
D              G         A
Vem louvar', 'https://www.youtube.com/watch?v=Eh7zSfGxvYI', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/hoje-tempo-de-louvar-deus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f2cdf94e-6623-5d92-b66c-614dd4102971', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'final', 17, '8f5a0c16-1e5e-5d2c-abdd-0b2255501cbd', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'Um Novo Caminho', 'Adair Bertoni', 'A', 'Tom: A

E              A         E         A
Hoje o mundo oferece caminhos demais
E              A         C#m
Você chora, você ri.
C              D         E         A         E
Nem sempre é feliz, é feliz
E              A         E         A
O mundo não te satisfaz
E              A         C#m       C         D         E         A         E
Pois sua alma é grande demais. Só Deus pode enchê-la. Pode enchê-la.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalah tirurirurirurirurah

[Estrofe 2]
E              A         E         A
Pois Ele quer transformar sua vida
E              A         C#m       C         D         E         A         E
Alegria e paz encontrarás, quando nele se apoiar. Se apoiar.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah', 'https://www.youtube.com/watch?v=cCAByGND4Pg', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1593-um-novo-caminho', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bcb83f46-77ce-5967-b533-8dfd8a75ee66', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'final', 18, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'db0e9c5b-f94b-5147-9be4-7bb672c45900'; -- deve dar 19

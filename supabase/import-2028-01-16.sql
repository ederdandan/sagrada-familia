-- Repertório 2028-01-16 — 2º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/janeiro/2028-01-16.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('d9a395cb-318e-5ca9-b21b-718dea30b7de', '2028-01-16', '19:00', '2º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 62,1-5 · Salmo: Sl 95(96) — refrão: Cantai ao Senhor Deus um canto novo, manifestai os seus prodígios entre os povos! · 2ª Leitura: 1Cor 12,4-11 · Evangelho: Jo 2,1-11') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8437832-5043-5dc1-b3ab-858bd47e8454', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'entrada', 0, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ca6f8884-516a-5d24-ac6f-ce6373382cee', 'Vem e Segue-me', 'Gen Rosso', 'G', 'Tom: G

G           C                 G
Deixa que o mundo siga pela sua estrada,
         Bm           C           D/C
Deixa que o Homem retorne a sua casa.
        Em               C               G
Deixa que os outros conservem a sua riqueza.
      D   C          G         D  C          G
Mas tu, vem, vem e segue-me. Tuuu vem e segue-me.

         G            C             G
Deixa que o barco abra velas ao vento.
         Bm7           C           D/C
Deixa que encontre afeto quem segue o coração.
        Em               C               G
Deixa que da árvore caiam os frutos maduros.
      D   C          G         D  C          G
Mas tu vem, vem e segue-me. Tuuu vem e segue-me.

E                     A9       E               Bm    A9
E serás luz para os homens, e serás como sal da terra,
E                     A         E
no mundo deserto abrirás uma nova estrada. ( bis)

E           D/F#    E/G#     D/F#                  E
E por esta estrada vai.... vai...., e não te voltes para trás,
D/F#                  E/G#     D/F#                  E
e não te voltes para trás, e não te voltes para trás.', 'https://www.youtube.com/watch?v=wejieTO2_kE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vem-e-segue-me/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f8544194-058a-50d0-b6e9-8996393e07bf', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'entrada', 1, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'Reunidos Aqui', 'Católica Jovem', 'E', 'Tom: E

E
Reunidos aqui
A
Só pra louvar ao Senhor!
B7 E B7
Novamente aqui, em união!
E E7
Algo bom vai acontecer!
A
Algo bom Deus tem para nós!
B7
Reunidos aqui
E A E
Só pra louvar ao Senhor!
B7 E
Reunidos aqui (reunidos aqui)
A
Só pra louvar ao Senhor!
(Só pra louvar ao Senhor)
B7
Novamente aqui (novamente aqui)
E B7
Em união!
E E7
Algo bom vai acontecer!
A
Algo bom Deus tem para nós!
B7
Reunidos aqui (reunidos aqui)
E
Só pra louvar ao Senhor!
A E A E
(Só pra louvar ao Senhor)', 'https://www.youtube.com/watch?v=rjGUnw7Nruk', 'Cifra Club', 'https://www.cifraclub.com.br/catolica-jovem/reunidos-aqui/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('92dc5c4b-f8cb-5197-8467-e21c47f0bde5', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'entrada', 2, '5a5cdb9b-6960-56c4-8acf-7d03c05f9109', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('69057e93-0c1d-51d9-af56-ff7efc061e4c', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1f1f4673-e372-54f6-9fb8-081ba886e88f', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9196b215-af60-5ac9-828b-2b4ba4d86585', 'Tomai, Senhor', 'Maria do Rosário', 'E', 'Tom: E

[Intro] E A E A E

E A E C#m
Tomai, Senhor, e recebei toda a minha liberdade
F# B
A minha memória também
A B G# C#m
O meu entendimento e toda a minha vontade
A B E E7
Tudo o que tenho e possuo Vós me destes com amor
A Am E
Todos os dons que me destes, com gratidão vos devolvo
C#m F#m B E
Disponde deles, Senhor, segundo a Vossa vontade
A E B E
Dai-me somente o vosso amor, a vossa graça
A E B E
Isso me basta nada mais quero pedir', 'https://www.youtube.com/watch?v=XEbB9_ydgVQ', 'Cifra Club', 'https://www.cifraclub.com.br/maria-do-rosario/tomai-senhor-oracao-de-santo-inacioi/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('40858d41-cc58-5dd7-ab78-dc9c8a5c679a', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'oferendas', 5, '9196b215-af60-5ac9-828b-2b4ba4d86585', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4104b387-0dc1-527d-9e23-ba2178244407', 'Não Pediste, Meu Senhor', 'Pe. Zezinho', 'C', 'Tom: C

C Am Dm A5+ G C
O teu Filho quando esteve por aqui muitas vezes, por amor, se antecipou
Am Dm G C
Quando via alguém sofrer interferia muitas vezes a pessoa nem pedia
C Am Dm G C
Mas ao ver o sofrimento de alguém, sobretudo se ninguém o ajudava
Am Dm G C
Dava um jeito de ajudar essa pessoa por amor, Jesus então se antecipava

G F C
Não pediste, meu Senhor, mas eu te trago a minha oferta
Dm G C
Não precisas dos meus bens mas eu preciso me lembrar
G F C
Que me deste o teu amor e a tua graça é mais que certa
Dm G C
Muito grato eu vim deixar a paz que eu tenho em teu altar', 'https://www.youtube.com/watch?v=1nZGuNGbMHY', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/nao-pediste-meu-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d63d436f-cd01-5707-bc64-82cd48d33178', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'oferendas', 6, '4104b387-0dc1-527d-9e23-ba2178244407', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0997704d-d048-5155-ba7a-db1fdded9aa4', 'Por Um Pedaço de Pão', 'Pe. Zezinho', 'F', 'Tom: F

F C7
Por um pedaço de pão e por um pouco de vinho
Gm C7 Bb C7 F
Eu já vi mais de um irmão se desviar do caminho
F7 Bb
Por um pedaço de pão e por um pouco de vinho
Gm F Bb C7 F F7
Eu também vi muita gente encontrar novamente o caminho do céu
Gm F Bb C7 F
Eu também vi muita gente voltar novamente ao convívio de Deus
C7 Bb F
Por um pedaço de pão e um pouquinho de vinho
C7 Bb F
Deus se tornou refeição e se fez o caminho
Dm Gm Bb C7 F
Por um pedaço de pão, por um pedaço de pão
Dm Gm Bb C7 F C7
Por um pedaço de pão, por um pedaço de pão

F C7
Por não ter vinho nem pão, por lhe faltar a comida
Gm C7 Bb C7 F
Eu já vi mais de um irmão desiludido da vida
F7 Bb
E por não dar do seu pão, e por não dar do seu vinho
Gm F Bb C7 F F7
Vi quem dizia ser crente, perder de repente os valores morais
Gm F Bb C7 F
Vi que o caminho da paz só se faz com justiça e direitos iguais

F C7
Por um pedaço de pão e por um pouco de vinho
Gm C7 Bb C7 F
Eu já vi mais de um irmão tornar-se um homem mesquinho
F7 Bb
Por um pedaço de pão e por um pouco de vinho
Gm F Bb C7 F F7
Vejo as nações em conflito e este mundo maldito por não partilhar
Gm F Bb C7 F F7
Vejo metade dos homens morrendo de fome, sem Deus e sem lar', 'https://www.youtube.com/watch?v=HysprPkWYAU', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/por-um-pedaco-de-pao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2143441b-0108-55e3-8f25-c729f81a1a66', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'oferendas', 7, '0997704d-d048-5155-ba7a-db1fdded9aa4', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7299d403-4d23-5379-b152-bf7c797cd953', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('16a13eab-9fda-5028-9232-52947c2d7549', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('aa28a7b9-1c50-5e89-a93a-49518bca0b2b', 'Vinho Novo (Bodas de Caná)', 'Maria Ritta', 'D', 'Tom: D

D                        A
Este foi o início dos sinais de Jesus
      G                      A          A7
Em Caná da Galileia, manifestou a sua glória
          D
Por intermédio de sua mãe
          A
Que percebeu o vinho a faltar
      G                   Em
Seis talhas pediu aos serventes
       A                 A7
E o milagre se deu em Caná
   D                              F#m
Maria, nossas talhas estão tão vazias
      G                        Em
Intercede por nós junto a seu filho
           A                 A7
E faremos tudo o que Ele disser

                 D    A/C#
Refrão: Água em Vinho
        Bm
Pão em Vida
         G       Em
Vem, Senhor Jesus
                    A A7
Tua presença nos sacia
      D                G
Tua graça vem transformar
       Em                       A  A7
Nossas águas, Senhor, em vinho novo
          D
No teu altar', 'https://www.youtube.com/watch?v=hIfrBTqKBho', 'Cifra Club', 'https://www.cifraclub.com.br/maria-ritta/vinho-novo-bodas-de-cana/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3b49e37a-bbee-5955-9c92-e00ca0bb0836', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'comunhao', 10, 'aa28a7b9-1c50-5e89-a93a-49518bca0b2b', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d8fbff59-ca44-597d-a772-834157d75969', 'Vós Sois o Caminho, a Verdade e a Vida', 'Pe. Arcanjo Vigne', 'C', 'Tom: C

[Intro] Am  Em  F  C
        Dm  C/G  G7  C4  C

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Primeira Parte]
     Am         Em
Nós somos caminheiros
     F               C
Que marcham para os céus
   F         C         Dm           G
Jesus é o caminho que nos conduz a Deus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Segunda Parte]
    Am          Em
Da noite da mentira
      F            C
Das trevas para a luz
     F          C        Dm          G
Busquemos a verdade, verdade é só Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Terceira Parte]
   Am        Em
Pecar é não ter vida
   F             C
Pecar é não ter luz
     F            C
Tem vida só quem segue
    Dm          G
Os passos de Jesus

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Quarta Parte]
   Am             Em
Jesus, verdade e vida
    F           C
Caminho que conduz
   F            C
As Igreja peregrina
     Dm            G
Que marcha para a luz

[Refrão]
     C        Am          F   G7   C
Vós sois o Caminho, a Verdade e a Vida
   F          C      G       C
O Pão da Alegria descido do céu

[Final] F  G7  C', 'https://www.youtube.com/watch?v=qxXb6sMiF3Q', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/vos-sois-caminho/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cd14e7d8-b959-5f0e-93b3-7d6231127ede', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'comunhao', 11, 'd8fbff59-ca44-597d-a772-834157d75969', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('538c5d47-70da-51dd-9199-ef38338f6556', 'Fica Conosco', 'Pe. Ezequiel Dal Pozzo', 'D', 'Tom: D

[Intro] D  Em  D/F#  G
        E/G#  G/A  A

     D                 G           D  A  G
Desolados andavam dois pelo caminho
      D                 G              A  A4  A
E falavam da cruz, da morte e da paixão
        G           A
Mergulhados na solidão
         D       D/F#    G
De não ter mais o seu Senhor
        Em        Em/D
Que estrada tão difícil
            A              G/A  A  D
Se apresentava pra trilhar

D  Em  F#m  G        A/G
Fica conosco meu Senhor
       D      A/C#    Bm
Já é tarde, o dia já vai
       Em              A
Fica conosco meu Senhor
   Em   G  A      D  A  G
E então teremos paz

       D                   G                D  A  G
Um estranho aparece e se põe a andar com eles
          D                        G           A  A4  A
Não reconhecem, nem sabem ao certo de onde vem
        G               A
E a pergunta que ele faz
          D     D/F#  G
Os surpreende ainda mais
         Em          Em/D
Você é o único estrangeiro
          A                   G/A  A  D
Que não sabe o que aconteceu?

 D  Em  F#m  G         A/G
Fica conosco meu Senhor
       D      A/C#    Bm
Já é tarde, o dia já vai
       Em          A
Fica conosco meu Senhor
    Em   (G) A    D
E então teremos paz

[Solo] F#m  G  E/G#  D
       F#  G  E/G#  G/A  A

       D                   G             D  A  G
O coração dos dois se aquece a cada passo
          D               G               A  A4  A
Quando atentos escutam tudo o que Ele diz
       G            A
Ao chegarem a Emaús
        D    D/F#   G
Já correndo vão voltar
          Em         Em/D
Pois, ao repartir o pão
                 A           G/A  A  D
Viram que Ele era o salvador

D  Em  F#m  G          A/G
 Fica conosco meu Senhor
       D      A/C#    Bm
Já é tarde, o dia já vai
       Em          A
Fica conosco meu Senhor
    Em   G  A     D  G  Gm  Dm
E então teremos paz', 'https://www.youtube.com/watch?v=yubIIDR3PvI', 'Cifra Club', 'https://www.cifraclub.com.br/padre-ezequiel-dal-pozzo/fica-conosco/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('57c352f7-3a5c-5b34-bf9c-24c0cc429699', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'comunhao', 12, '538c5d47-70da-51dd-9199-ef38338f6556', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6a74511c-b14f-5283-978e-49f820d68835', 'Te Amarei, Senhor', 'Pe. Zezinho', 'G', 'Tom: G

[Intro] G

   G                  C              G
Me chamaste para caminhar na vida contigo
  G                    Em         A7       D   D7
Decidi para sempre seguir-te, não voltar atrás
   G                     C                   G    Em
Me puseste uma brasa no peito, uma flecha na alma
     Am         D                      G
É difícil agora viver sem lembrar-me de ti

    D                     G       Em
Te amarei Senhor, Te amarei, Senhor
         Am
Eu só encontro a paz e a
     D                G
Alegria bem perto de ti

    G                    C                        G
Eu pensei muitas vezes calar e não dar nem resposta
    G                    Em         A7       D   D7
Eu pensei na fuga esconder-me, ir longe de ti
         G                   C                G   Em
Mas tua força venceu e ao final eu fiquei seduzido
      Am              D                      G
E é difícil agora viver sem saudade de ti

     D                   G      Em
Te amarei Senhor, Te amarei Senhor
         Am
Eu só encontro a paz e a
   D                  G
Alegria bem perto de ti

   G                   C                  G
Ó Jesus não me deixe jamais caminhar solitário
       G                 Em         A7     D   D7
Pois conheces a minha fraqueza e o meu coração
      G                 C               G    Em
Vem ensina-me a viver a vida na tua presença
   Am                   D                  G
No amor dos irmãos, na alegria, na paz, na união

      D                   G      Em
Te amarei Senhor, Te amarei Senhor
           Am
   Eu só encontro a paz e a
   D                  G
Alegria bem perto de ti', 'https://www.youtube.com/watch?v=R5qCVNHXqiQ', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/te-amarei-senhor/?instrument=guitar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cc65ce22-5ad5-5749-bb3c-705131053d85', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'pos-comunhao', 13, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bb9b25ff-b48c-5d07-95a8-602126832be5', 'A Voz do Meu Senhor', 'Pe. Zezinho', 'C', 'Tom: C

C                   F     E7      Am    F             C   F     Dm       G7    C
A voz do meu Senhor feriu meu coração / E me fez inquieto por meu povo e minha fé

C             F             E7     Am     F          C     F   G7      C G7 C
Vesti sorriso e dor e me tornei cristão / Dividi meu teto com Jesus de Nazaré

Refrão:
E7          Am   G7           C     E7       Am        G7            C
Nesta santa mesa vim partir o pão / Corpo de Jesus meu Deus e meu irmão /
F        C     F           C G7 C
Na eucaristia vivo a minha vocação.

Nós somos por amor o povo de Jesus / Vamos todos juntos carregar a nossa cruz
Leigos no Senhor, padres ou irmãos / Ou religiosas a cumprir nossa missão
Se Cristo nos chamou, melhor é não fugir / A felicidade é salário do servir
E quem disser um não à voz interior / Vai sentir saudade dos carinhos do Senhor', 'https://www.youtube.com/watch?v=_7ea6l0nRnw', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/a-voz-do-meu-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f7c84533-cbdb-58ed-ae90-56673c1d852b', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'pos-comunhao', 14, 'bb9b25ff-b48c-5d07-95a8-602126832be5', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('21bf3667-981c-58e0-a1f7-23a829a6f0ee', 'Continua, Senhor', 'Pe. Zezinho', 'F', 'Tom: F

 F   C7    F                           C7
Continua Senhor Teu projeto de amor em mim
                                         F
A criação não terminou Tu continuas Criador

 F   C7     F                          C7
Continua Senhor do Teu jeito a me construir,
                        Gm
Barro que sou, terra que sou,
        C7          F
As Tuas mãos me moldarão.

F        D7        Gm
Sei que serei como queres que eu seja,
        C7                  F
Um dia desses vou ser mais Igreja,
         F              Bb             Gm
Um dia desses me converterei, me converterei
   C7            F
E então profetizarei.

 F   C7    F                            C7
Continua Senhor insistindo em me questionar
                                               F
Meu coração já entendeu mas não consegue ser só Teu.

 F   C7     F                        C7
Continua Senhor não me deixes me acomodar,
                        Gm
Chama outra vez mais uma vez
          C7          F
Já fui vencido pelo amor.', 'https://www.youtube.com/watch?v=Ddyt4guSzyw', 'Música Católica', 'https://www.musicacatolica.com.br/padrezezinho/cifra/padre-zezinho-continua-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6875fafe-8102-5170-8ef7-6e9220eae0b4', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'pos-comunhao', 15, '21bf3667-981c-58e0-a1f7-23a829a6f0ee', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('259aa271-ec23-54c2-8045-8023949177b1', 'Mãe do Céu Morena', 'Pe. Zezinho', 'D', 'Tom: D

[Intro]  D  A7/C#  Bm  Bm/A  G  G/F#  Em  Em7  A  A7  G  D

 D            A  D
Mãe do Céu morena
                      G  A  D
Senhora da América lati-i-na
      G                    A
De olhar e caridade tão divina
    A7                       G  D
De cor igual a cor de tantas raças

 D            A  D
Virgem tão serena
                             G  A  D
Senhora destes povos tão sofri-i-dos
    G                       A
Patrona dos pequenos e oprimidos
   A7                      G  D  D7
Derrama sobre nós as tuas graças

   G
Derrama sobre os jovens tua luz
    D                           Bm
Aos pobres vem mostrar o teu Jesus
   Em              A
Ao mundo inteiro traz
        G  A7  D  D7
O teu amor de mãe

  G
Ensina quem tem tudo a partilhar
  D                             Bm
Ensina quem tem pouco a não cansar
  Em          A
E faz o nosso povo
      G  A7  D
Caminhar em paz

( D  Bm  Bm/A  A  D )
( Bm  Bm/A  G  A  D )

 D            A  D
Mãe do Céu morena
                      G  A  D
Senhora da América lati-i-na
      G                    A
De olhar e caridade tão divina
    A7                       G  D
De cor igual a cor de tantas raças

 D            A  D
Virgem tão serena
                             G  A  D
Senhora destes povos tão sofri-i-dos
    G                       A
Patrona dos pequenos e oprimidos
   A7                      G  D  D7
Derrama sobre nós as tuas graças

   G
Derrama a esperança sobre nós
  D                          Bm
Ensina o povo a não calar a voz
   Em           A
Desperta o coração
            G  A7  D  D7
De quem não acordou

  G
Ensina que a justiça é condição
  D                         Bm
De construir um mundo mais irmão
  Em           A
E faz o nosso povo
      G  A7  D  G  Gm  D
Conhecer Je-sus', 'https://www.youtube.com/watch?v=ckyMMXD8Jqc', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/mae-do-ceu-morena/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0e87bb42-b5c7-5cc3-abf7-6a93d59c8987', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'final', 16, '259aa271-ec23-54c2-8045-8023949177b1', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('42e1590f-2f2e-553d-ae3d-fe7e131aa3d6', 'À Senhora Aparecida', 'Pe. Zezinho', 'G', 'Tom: G

[Intro] G  D7  G  D7   G

[Refrão]
G                       E               Am
Venho cantar meu canto, cheio de amor e vida
               D                                  G
Venho louvar aquela a quem chamo "Senhora de Aparecida"
G              E                 Am
Venho louvar Maria mãe do libertador
C              G               D              G
Venho louvar a virgem de cor morena, por seu amor
C              G               D              G   C  G  D7  G
Venho louvar a virgem de cor morena, por seu amor

G                                E             Am
Quero lembrar os fatos que aconteceram naquele dia
                    D                          G
Quando por entre as redes, aquela imagem aparecia
G                E                             Am
Vendo surgir das águas a tosca imagem de negra cor
C           G              D                 G
Agradeceram todos à mãe de Cristo por tanto amor
C           G              D                 G   C  G  D7  G
Agradeceram todos à mãe de Cristo por tanto amor

 G                             E                Am
Quero entender o culto que começou, desde aquele dia
 D                                          G
Muitos não compreendem, dizendo ser uma idolatria
 G              E                             Am
Mas neste simbolismo daquela imagem, de negra cor
 C            G           D              G
Chega-se com Maria ao santuário do Salvador
 C            G           D              G  C G D7 G
Chega-se com Maria ao santuário do salvador

[Refrão]
G                                  E             Am
Torno a lembrar os fatos que agora tocam a tanta gente
                D                              G
Esta senhora humilde, de cor morena, se fez presente
G            E                                Am
Numa nação, aonde imperava a mancha da escravidão
C               G                  D                  G
Nossa senhora escura nos diz que o Cristo nos quer irmãos
C               G                  D                  G  C G D7 G
Nossa senhora escura nos diz que o Cristo nos quer irmãos

G                                  E            Am
Hoje, que eu vejo gente voltar contente de aparecida
                 D                            G
Penso na minha igreja com os pequenos comprometida
G             E                             Am
Penso nas diferenças que ainda ferem o meu país
C                  G               D                G
Peço que a mãe do Cristo conduza o povo ao final feliz
C                  G               D                G  C G D7 G
Peço que a mãe do Cristo conduza o povo ao final feliz

[Refrão]
G                              E            Am
Hoje eu me fiz romeiro sem ilusão e sem utopia
              D                              G
Fui visitar a casa que construíram pra mãe Maria
G               E                            Am
E, no meu jeito simples de entender esta devoção
C                G                 D              G
Virgem morena eu disse: conduz meu povo à libertação
( C  G  D7  G  C  G )', 'https://www.youtube.com/watch?v=oxtflFnXPTk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/-senhora-aparecida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8ea675ce-67a8-5643-b4ab-d77270b69ae9', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'final', 17, '42e1590f-2f2e-553d-ae3d-fe7e131aa3d6', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1d8ac28d-824a-5bbf-b416-9760b3a4c4ce', 'Senhora de Aparecida', 'Pe. Ezequiel Dal Pozzo', 'E', 'Tom: E

E        B7       E
Senhora santa de aparecida
         B7                E
Aos teus pés venho pra lhe prostrar
         B7                 E             B7               E     E7
Sinto-me firme te entrego a vida no meu cuidado, vais me cuidar
         A             E                 B7             E
Tu bens sabes o que se passa da minha história, meu coração
         A             E                 B7
Tu que escolhi, onde perdi, onde ganhei o que foi ilusão

E D/F#   E/G#              E
  Ave    maria, virgem pequena
          B7           E
Orar eu venho ó mãe morena
E7          A           E
Sinto tão forte a tua presença
       F#m
Estás comigo
B7          E
Nunca te ausentas

E        B7       E
Senhora santa de aparecida
         B7                E
Teu aconchego me faz tão bem
         B7             E
O teu abraço cura as feridas
         B7            E   E7
E no silencio já vou além
          A             E
Além das dores e dos problemas
           B7               E
Já vejo a luz que vem do senhor
      A                E
Se parecia tudo tão difícil
         B7                E
Na tua presença encontrei amor

E D/F#   E/G#              E
  Ave    maria, virgem pequena
          B7           E
Orar eu venho ó mãe morena
E7          A           E
Sinto tão forte a tua presença
       F#m
Estás comigo
B7          E
Nunca te ausentas

B7          E
Aparecida e com outros nomes
B7              E
Mãe medianeira e de Nazaré
B7                 E
Imaculada mãe de quem tem fome
B7               E       E7
Consoladora de quem tem fé
          A         E
A nossa igreja te louva e canta
   B7           E
És a senhora mãe de Deus
         A            E             B7              E
Daquele sim veio o filho santo que nos tornou todos filhos teus

E D/F#   E/G#              E
  Ave    maria, virgem pequena
          B7           E
Orar eu venho ó mãe morena
E7          A           E
Sinto tão forte a tua presença
       F#m
Estás comigo
B7          E
Nunca te ausentas', 'https://www.youtube.com/watch?v=LXWRHyLm2Uo', 'Cifra Club', 'https://www.cifraclub.com.br/padre-ezequiel-dal-pozzo/senhora-de-aparecida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f4418dcb-2043-5188-82b1-ac54104ea0e8', 'd9a395cb-318e-5ca9-b21b-718dea30b7de', 'final', 18, '1d8ac28d-824a-5bbf-b416-9760b3a4c4ce', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd9a395cb-318e-5ca9-b21b-718dea30b7de'; -- deve dar 19

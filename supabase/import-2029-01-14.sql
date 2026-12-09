-- Repertório 2029-01-14 — 2º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/janeiro/2029-01-14.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('7a40485b-b213-5434-b19e-7cbe98d42d45', '2029-01-14', '19:00', '2º Domingo do Tempo Comum', 'verde', '1ª Leitura: Is 49,3.5-6 · Salmo: Sl 39(40) — refrão: Eu disse: eis que venho, Senhor, com prazer faço a vossa vontade! · 2ª Leitura: 1Cor 1,1-3 · Evangelho: Jo 1,29-34') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6e36b179-3673-5238-963d-f80d7c8f6fdf', 'Tu És o Messias', 'Pe. José Weber', 'D', 'Tom: D

[Intro] D  Bm7  G
        Em  A7  D

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 1]
      D            Bm              A
1. Ó Senhor, de coração eu vos dou graças
          D          G               Em
Porque ouvistes as palavras dos meus lábios!
  G               A            Em
Perante os vossos anjos vou cantar-vos
               A              D
E ante o vosso templo vou prostrar-me

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 2]
          D           Bm            A
2. Eu agradeço vosso amor, vossa verdade
         D            G             Em
Porque fizestes muito mais que prometestes
        G             A               Em
Naquele dia em que gritei, vós me escutastes
                  A            D
E aumentastes o vigor da minha alma

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 3]
      D              Bm              A
3. Os reis de toda a terra hão de louvar-vos
         D          G              Em
Quando ouvirem, ó Senhor, vossa promessa
          G            A          Em
Hão de cantar vossos caminhos e dirão
                    A            D
"Como a glória do Senhor é grandiosa!"

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 4]
     D             Bm                A
4. Altíssimo é o Senhor, mas olha os pobres
     D         G            Em
E de longe reconhece os orgulhosos
      G          A            Em
Se no meio da desgraça eu caminhar
                       A        D
Vós me fazeis tornar à vida novamente

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo

[Estrofe 5]
         D            Bm       A
5. Completai em mim a obra começada
    D              G           Em
Ó Senhor, vossa bondade é para sempre!
       G            A         Em
Eu vos peço: não deixeis inacabada
                A            D
Esta obra que fizeram vossas mãos

[Refrão]
   D       Bm7     G             Em  A7  D
Tu és o Messias, o Filho do Deus vivo', 'https://www.youtube.com/watch?v=ThYMJhxOKEU', 'Cifra Club', 'https://www.cifraclub.com.br/padre-jose-weber/tu-es-o-messias/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('217ecb72-1044-56bf-87b9-824e7f43a380', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'entrada', 0, '6e36b179-3673-5238-963d-f80d7c8f6fdf', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'Eis-me aqui, Senhor', 'Pe. Pedro Brito Guimarães / Frei Fabreti', 'E', 'Tom: E

Refrão:
E
Eis-me aqui Senhor!
A            E B
Eis-me aqui Senhor!
E              A            B7           E
Pra fazer Tua Vontade pra viver do Teu Amor
               A                         B7
Pra fazer Tua Vontade pra viver do Teu amor
                E
Eis-me aqui Senhor!

E                A             B7
O Senhor é o Pastor que me conduz
                   E      G#m  C#m
Por caminhos nunca vistos me enviou
                    F#m           B7
Sou chamado a ser fermento sal e luz
                  E    A     B7
E por isso respondi: aqui estou!
(refrão)

E                A             B7
Ele pôs em minha boca uma canção
              E         G#m   C#m
Me ungiu como profeta e trovador
                    F#m           B7
Da história e da vida do meu povo
                  E   A     B7
E por isso respondi: aqui estou!
(refrão)

E                A             B7
Ponho a minha confiança no Senhor
                 E        G#m   C#m
Da esperança sou chamado a ser sinal
                    F#m           B7
Seu ouvido se inclinou ao meu clamor
                  E   A     B7
E por isso respondi: aqui estou!
(refrão)

Variação nas estrofes (opcional):
                 C           D
E por isso respondi: aqui estou!', 'https://www.youtube.com/watch?v=ksHn2iZwlkY', 'Música Católica', 'https://www.musicacatolica.com.br/cantosmissa/cifra/eis-me-aqui-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('184bcfd6-175c-574a-a767-49adf1e98cd5', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'entrada', 1, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2d706d6b-1e23-52b8-b9cd-6f11f8fbae36', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'entrada', 2, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ac8341f6-6d79-5feb-bfb7-c916a44b957f', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2b42c02b-3a0c-569f-8292-baef61bed3d3', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ccc9c3f1-6827-5004-aaf5-4fab6e73d346', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'oferendas', 5, '9196b215-af60-5ac9-828b-2b4ba4d86585', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b2b40039-0d07-5372-9254-97638b933839', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'oferendas', 6, '4104b387-0dc1-527d-9e23-ba2178244407', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d8d74969-d422-55aa-bcdb-f339311b927b', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'oferendas', 7, '0997704d-d048-5155-ba7a-db1fdded9aa4', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5c12313c-4935-5572-ac84-bbcff82c57b6', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('84a04a0f-1739-5851-8ff8-3d0a4d025efa', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'Eis o Cordeiro de Deus', 'Marcus Vinícius Lima', 'D', 'Tom: D

[Estrofe 1]
D          Gm       D
Antes de mim, Ele era
          Gm     D
Depois me precederá
  F#m        Bm          F#m           Bm
João dá testemunho que o Verbo se encarnou
      G   Bm    A
E habitou entre nós

[Estrofe 2]
Gm    D
Ele não era o Cristo
             Gm        D
Nem se proclamou um profeta
        F#m      Bm
Mas sua voz no deserto
   F#m      Bm    G  D    A
Prepara o caminho do Senhor!

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Estrofe 3]
Gm     D            Gm      D
O Espírito Santo desceu sobre Jesus
       F#m       Bm
Permaneceu sobre Ele
     F#m       Bm
João viu e atestou
        G   Bm       A
Que Ele é o Filho de Deus!
     Gm         D
É preciso que o Cristo
         Gm     D
Cresça e eu diminua
  F#m      Bm       F#m         Bm
João nos ensina tão grande humildade
G        D      A
Tudo nos vem do céu!

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Refrão]
G        D        A
Eis o Cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Estrofe 4]
A      D
E nos salvar', 'https://www.youtube.com/watch?v=yFLb-WgR3yg', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/621-eis-o-cordeiro-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('564c6c95-c80c-5aab-958e-aca6c1836765', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'comunhao', 10, '8f4b7fba-d86e-558e-88f1-edc3bb9105d8', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5b47f04b-bf0d-519e-9b0b-758c18b76d34', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'comunhao', 11, 'd8fbff59-ca44-597d-a772-834157d75969', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9998937d-2fac-5192-ad8f-81c85a569aa5', 'Eu Vim Para Que Todos Tenham Vida', 'Pe. José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9
        F#m7(5-)  B7  Em

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Primeira Parte]
        Em        C
Reconstrói a tua vida
         Am7            F#m7(5-)
Em comunhão com teu Senhor
        B7
Reconstrói a tua vida
         Em
Em comunhão com teu irmão
        E7         Am7
Onde está o teu irmão
      D7           G
Eu estou presente nele

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Segunda Parte]
       Em            C
Eu passei fazendo o bem
      Am7          F#m7(5-)
Eu curei todos os males
     B7
Hoje és minha presença
         Em
Junto a todo sofredor
      E7            Am7
Onde sofre o teu irmão
      D7           G
Eu estou sofrendo nele

[Refrão]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente

[Terceira Parte]
       Em          C
Entreguei a minha vida
       Am7         F#m7(5-)
Pela salvação de todos
        B7
Reconstrói, protege a vida
        Em
De indefesos e inocentes
      E7            Am7
Onde morre o teu irmão
      D7           G
Eu estou morrendo nele

[Refrão Final]
    Em                        Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em
Que todos tenham vida plenamente
                              Am7
Eu vim para que todos tenham vida
     B7                     Em   B7  Em
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=Cku2pdusoSE', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-vim-para-que-todos-tenham-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7d9d53c-9789-5c61-9f77-45219d14fb8f', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'comunhao', 12, '9998937d-2fac-5192-ad8f-81c85a569aa5', 'Em', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f3aec474-ba8e-51de-8012-93332ec782cd', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'pos-comunhao', 13, '6a74511c-b14f-5283-978e-49f820d68835', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ef81566d-b6b2-55bc-b2ab-198a7dcfa778', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'pos-comunhao', 14, 'bb9b25ff-b48c-5d07-95a8-602126832be5', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('28e1cec2-a548-581b-8ffe-e340e7d573ad', 'Obrigado, Senhor', 'Martin Valverde', 'G', 'Tom: G
Intro: Am7  D7/9  Am7  D7/9

Am7          D7/9 F7+         E7/9-  E7/9+
Cada dia que passa, em cada momento.
Am7               D7/9     Bm7/5-    E7/9+
Sei que vai ao meu lado Senhor e que Tu me amas
Am7                  D7/9 B7          Em7          D9 C9         G/B
Em cada coisa que eu faço, em cada problema Senhor Tu vais aí
Am7      G/B C9               C/D  D9 D/F#
Perto de mim dando-me fortaleza.

Refrão:
    G9          B7            Em7          A7
Obrigado Senhor, cada dia obrigado meu Senhor.
  Am7   G/B   C9 G/B       C/D  C/E Am7 C/D
O sol cada manhã brilha mais.
    G9          B7            Em7          A7
Obrigado Senhor, cada dia obrigado meu Senhor.
  Am7   G/B   C9 C/D        ( G9  F7+  C9  C/D )
O sol cada manhã brilha mais.

Am7         D7/9 F7+      E7/9-    E7/9+
Tu és meu refúgio e minha rocha forte
Am7      D7/9 Bm7/5-        E7/9+
Me leva pela mão por todo este longo caminho
Am7           D7/9 B7   Em7             D9          C9
Mesmo que não seja fácil seguir pela estrada Senhor
G/B       Am7    G/B  C9                C/D D9 D/F#
Me guiarás, me usarás como instrumento Teu

Refrão:
    G9
Obrigado Senhor...
         Am7   G/B   C9 C/D       F7+  Cm7        G9
O sol cada manhã brilha mais, brilha mais.', 'https://www.youtube.com/watch?v=tsap8J8mNzI', 'Música Católica (musicacatolica.com.br)', 'https://www.musicacatolica.com.br/martinvalverde/cifra/martin-valverde-obrigado-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('80a4ccc4-4ca6-52ad-85cd-1dbc51dab1cf', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'pos-comunhao', 15, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('796d95ee-550b-5120-9a4a-bc758a65f532', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'final', 16, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'Sal da Terra', 'Pe. Zezinho', 'C', 'Tom: C

[Solo] C  G  C  G  C
       F  C  G  C
       F  C  G  C

C
Vós sois o sal da terra
Vós sois a luz do mundo
                                                G
Ninguém mais quer o sal quando ele perde o seu sabor
     C                                      G
Ninguém acende a luz para escondê-la logo após
   C       C7      F             G          C
O sal e a luz sou eu, eu sou do povo do Senhor
   C       C7      F             G          C
O sal e a luz sou eu, eu sou do povo do Senhor

 C
Vós sois o sal da terra
Vós sois a luz do mundo
                                              G
Eu quero que esta vida tenha muito mais sabor
     C                                      G
Eu quero que meu povo tenha muito mais amor

 C
Vós sois o sal da terra
Vós sois a luz do mundo
                                         G
Há muito prato insípido num mundo sem sabor
     C                                      G
Há muita escuridão cegando o mundo sem amor

 C
Vós sois o sal da terra
Vós sois a luz do mundo
                                         G
Da vida sem tempero muita gente sofre a dor
   C                                      G
Existe escuridão porque ninguém acende o amor', 'https://www.youtube.com/watch?v=O5b1d0mHy7E', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/sal-da-terra/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('99c1918f-eed8-53b9-be4b-5ce9e6a9e0e5', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'final', 17, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6d999787-79de-5310-8b78-e05f86c9cb3c', '7a40485b-b213-5434-b19e-7cbe98d42d45', 'final', 18, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7a40485b-b213-5434-b19e-7cbe98d42d45'; -- deve dar 19

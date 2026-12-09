-- Repertório 2028-07-16 — 15º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2028/julho/2028-07-16.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('cc1c0279-cbc4-543b-8154-e086b3301fc4', '2028-07-16', '19:00', '15º Domingo do Tempo Comum', 'verde', '1ª Leitura: Dt 30,10-14 · Salmo: Sl 68(69) — refrão: Humildes, buscai a Deus e alegrai-vos: o vosso coração reviverá! · 2ª Leitura: Cl 1,15-20 · Evangelho: Lc 10,25-37') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c198f8a8-44b1-5b85-8fb2-99c20f367204', 'Tua Palavra', 'Pe. Zezinho, SCJ', 'F', 'Tom: F

   Dm       A   Dm
Eu vim para escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm       A   Dm
Eu gosto de escutar
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm         A      Dm
Eu quero entender melhor
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm   A
Tua palavra, tua palavra, tua palavra de amor.

   Dm          A     Dm
O mundo ainda vai viver
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.
D7    Gm     C     F      Bb    A          Dm
Tua palavra, tua palavra, tua palavra de amor.', 'https://www.youtube.com/watch?v=orXD8NT0SUE', 'Cifra Club', 'https://www.cifraclub.com.br/liturgia-em-cancao/tua-palavra-senhor-eu-vim-para-escutar/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('24722761-cca4-5a95-94d8-88ea9406e7b7', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'entrada', 0, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('055af9a8-f010-51c7-9b7c-4252f1f67d65', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'entrada', 1, '8f5a0c16-1e5e-5d2c-abdd-0b2255501cbd', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eafc09aa-bc5b-58b7-bf61-35d5cd78d6eb', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'entrada', 2, 'ca6f8884-516a-5d24-ac6f-ce6373382cee', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d24c1f47-ab5d-5142-b6a9-7e1deaaf92d0', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6d4d8f21-31a0-5332-9b67-333a340fa5e8', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('377938b3-a6c6-59c4-b0d8-817cca2b21ea', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'oferendas', 5, '210f3b93-f0ca-5193-83c6-15feb9713a7c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('534df3df-7a49-5a44-acfc-ada386e6869f', 'Nossos Dons Apresentamos', 'Frei José Moacyr Cadenassi / Adenor Leonardo Terra', 'Dm', 'Tom: Dm
[Intro] Dm  G  Dm  Am  Dm Em  Dm  G Dm

        Dm    G    Dm
Nossos dons apresentamos
           Em     Am
Em memória do Cordeiro
    G    Dm         G
Revivemos os seus passos
        Dm   Am   Dm
Somos povo caminheiro

           F    C    Dm
Eis que o novo nascimento
     G       Dm
Da humana criatura
    F      C     Dm
É sinal da Páscoa nova
      G        Dm/A  Am
Nesta mesa já fulgura!

Dm            G    Dm
É feliz quem persevera
      Em           Am
Na justiça e na verdade
G             Dm    G
Espalhando o bom perfume
       Dm       Am   Dm
E o frescor da caridade!

        Dm    G       Dm
Nossa terra, grande ventre!
      Em        Am
É o lugar da esperança
        G    Dm    G
Somos todos cultivados
     Dm   Am   Dm
No jardim da Aliança!', '', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/nossos-dons-apresentamos/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1111f897-7310-55a6-ad81-069f6ffebcff', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'oferendas', 6, '534df3df-7a49-5a44-acfc-ada386e6869f', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ead6e6dd-a099-5bf4-b975-6a0212718e6e', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'oferendas', 7, '0bfe60fa-851a-5c4e-81b2-fbf367f8eaf8', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('518c5091-a8c5-5643-84b5-ec8bf5737997', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('631632f1-aef9-5814-9a8b-e0e24fa63dc6', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e2e39a9e-46f2-59e6-a5be-378d89026f20', 'Eu Vim Para Que Todos Tenham Vida', 'Reginaldo Veloso / José Weber', 'Em', 'Tom: Em

[Intro] Em  E7  Am9
        F#m7(5-)  B7  Em

[Tab - Intro]
     Em      E7       Am9          F#m7(5-) B7      Em
E|-------------7-12-7-10--8------7-8-7----------------|
B|---------7-9----------------10-------10-8-7---8-7---|
G|---9-8-9------------------------------------------9-|
D|-9------------------------------------------9-------|
A|----------------------------------------------------|
E|----------------------------------------------------|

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
Que todos tenham vida plenamente', 'https://www.youtube.com/watch?v=giow4eYjHtg', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eu-vim-para-que-todos-tenham-vida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b9d895b1-32aa-5df9-9c32-3f29715f6f49', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'comunhao', 10, 'e2e39a9e-46f2-59e6-a5be-378d89026f20', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fb33f31f-0287-51c7-aa60-7b872937ef11', 'O Bom Pastor', 'Frei Fabreti', 'G', 'Tom: G

[Intro] G  G/B  C  D

[Primeira Parte]
      G          G/B
Pelos prados e campinas
      C         G
Verdejantes eu vou
      G/B           C
É o Senhor que me leva
         D
A descansar
            G              G/B
Junto às fontes de águas puras
     C          G
Repousantes eu vou
        G/B         C          D
Minhas forças o Senhor vai animar

[Refrão]
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G  G/B C D
Em minha vida faltará

[Segunda Parte]
      G             G/B
Nos caminhos mais seguros
      C        G
Junto Dele eu vou
      G/B           C
E pra sempre o Seu nome
         D
Eu honrarei
        G           G/B
Se eu encontro mil abismos
         C       G
Nos caminhos eu vou
    G/B            C             D
Segurança sempre tenho em Suas mãos

[Refrão]
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G  G/F
Em minha vida faltará
   C      D        G   Em
Tu és, Senhor, o meu pastor
          Am             D        G G/F
Por isso nada em minha vida faltará
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G
Em minha vida faltará
   C      D       G    Em
Tu és, Senhor, o meu pastor
          Am
Por isso nada
          D        G
Em minha vida faltará', 'https://www.youtube.com/watch?v=ges_S89tSBE', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/thiago-brado-o-bom-pastor.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('38516991-0678-532e-af92-cfee51e6c558', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'comunhao', 11, 'fb33f31f-0287-51c7-aa60-7b872937ef11', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('48b55514-0028-5f46-bf4f-58b890ad9788', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'comunhao', 12, 'fae2f637-db6c-5408-9ea6-02490b82644d', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('976b8fd6-59a3-5a36-993f-93989caef128', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'pos-comunhao', 13, '02fdbaac-ecd8-5d0e-9146-af22802f6755', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'Em Teu Altar', 'Walmir Alencar / Rodrigo Pires', 'E', 'Tom: E

 E9               G#m       E/G#        A             C#m B
Diante de Tua presença me encontro, Senhor, Deus infinito
E                   G#m    E/G#        A
O Teu olhar me acompanha e sabes quem sou
E                   G#m       E/G#     A            C#m B
Ao enxergar Tua grandeza e minha pequenez, eu reconheço
E                     G#m             A9
Que minha história é nada sem o Teu amor

          G#m        C#m
Por isso venho Te buscar
             F#m                       B4      B
Porque eu preciso, meu Deus, em Teus braços estar
G#m             C#m        F#m7                 C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m      A    B/D#    E
Me abandonarei em Ti, Senhor
G#m            A
Em Ti repousarei
   B/D#  A/C#      E
A Tua ternura me acolhe
     G#m               A
Um refúgio seguro encontrei
  G#m      A          B/D#   E
O meu coração venho a Ti render
 G#m                  A
Toma meu ser, meu querer
   B/D#     A/C#       E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  E/G#
Em Teu altar, Senhor

[Solo]
A B/D# E B C#m A D A/C# A9

          G#m         C#m
Por isso venho Te buscar
              F#m                      B4      B
Porque eu preciso, meu Deus, em Teus braços estar
   G#m           C#m         F#m7                C#m B
Morar em Teu coração e entregar-me a Ti, inteiramente
    G#m     A     B/D#    E
Me abandonarei em Ti, Senhor
G#m           A
Em Ti repousarei
   B/D#   A/C#     E
A Tua ternura me acolhe
     G#m                A
Um refúgio seguro encontrei
G#m        A          B/D#   E
O meu coração venho a Ti render
G#m                   A
Toma meu ser, meu querer
   B/D#    A/C#        E
Recebe, Senhor, minha vida
      G#m            A
Como prova viva de amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m  B  F#m7
Em Teu altar, Senhor
            E/G#        A
Me abandonarei no Teu amor
          C#m B  E
Em Teu altar Senhor

[Solo]
A B/D# E B C#m A9', 'https://www.youtube.com/watch?v=5YH0VlUB_c8', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1083-em-teu-altar-walmir-alencar', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('89786e20-f366-5858-b65a-141494a21ef6', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'pos-comunhao', 14, '6e26df61-b6b6-5305-9e9b-1cbf5771d709', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('676725c0-6c07-559e-b7c6-77da385e5a78', 'Crer em Ti', 'Canal da Graça', 'E', 'Tom: E

Intro:  C#m7  B  A9

E		       A9	 		 B7	         C#m7
Creio em Ti, Senhor, mas aumentai a minha fé
G#m7      	       F#m7 		 B7	               E
Creio em Ti, Senhor, mas aumentai a minha fé (2x)

        C9	      D		     E			          C9            D		           E
Submeto minha inteligência e todo o meu ser à Tua vontade, Pai (2x)

E		          A9	 	    B7	                   C#m7
Espero em Ti, Senhor, mas aumentai minha esperança
G#m7      	       F#m7 		     B7	              	           E
Espero em Ti, Senhor, mas aumentai minha esperança (2x)

        C9	      D		     E			          C9            D		           E
Submeto minha inteligência e todo o meu ser à Tua vontade, Pai (2x)

E		A9	 	    B7	             C#m7
Amo-te, Senhor, mas aumentai o meu amor
G#m7                     F#m7 		      B7	              	       E
Amo-te, Senhor, mas aumentai o meu amor (2x)', 'https://www.youtube.com/watch?v=VD6dbCKVZts', 'Música Católica', 'https://www.musicacatolica.com.br/canaldagraca/cifra/canal-da-graca-crer-em-ti/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ee56b110-4732-5e93-a41e-21d9ee074cff', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'pos-comunhao', 15, '676725c0-6c07-559e-b7c6-77da385e5a78', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('83fcd39d-77dd-5298-be78-3dfe0d4e3560', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'final', 16, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('68496aa5-b39c-5e1a-8255-81390c66bb53', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'final', 17, '3d3554a8-2da7-56c5-ac13-2b41d7d7a95e', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bba25d93-bed2-57bf-a1ac-ee4f517b095d', 'cc1c0279-cbc4-543b-8154-e086b3301fc4', 'final', 18, '72946055-a0b5-53da-accc-580e987746c6', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'cc1c0279-cbc4-543b-8154-e086b3301fc4'; -- deve dar 19

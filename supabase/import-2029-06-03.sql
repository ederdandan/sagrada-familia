-- Repertório 2029-06-03 — 9º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/junho/2029-06-03.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('1902f82e-6819-5390-8863-a08e3ff3bf17', '2029-06-03', '19:00', '9º Domingo do Tempo Comum', 'verde', '1ª Leitura: Dt 11,18.26-28.32 · Salmo: Sl 30(31) — refrão: Sede o meu refúgio, Senhor. · 2ª Leitura: Rm 3,21-25a.28 · Evangelho: Mt 7,21-27') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a975d173-30a1-57b1-b465-a0c4c158be81', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'entrada', 0, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7eea15b9-f348-5671-8c7c-85e6d28beb59', 'Ó Pai, Somos Nós o Povo Eleito', 'Pe. José Campos', 'E', 'Tom: E

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 1]
E7                 A        B
Pra viver da sua vida, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 2]
E7                 A           B
Pra ser Igreja peregrina, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 3]
E7                 A         B
Pra ser sinal da salvação, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 4]
E7                 A         B
Pra anunciar o Evangelho, aleluia,
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 5]
E7                 A         B
Pra servir na unidade, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 6]
E7                 A            B
Pra celebrar a sua glória, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 7]
E7                 A              B
Pra construir um mundo novo, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!

[Estrofe 8]
E7                 A             B
Pra caminhar na esperança, aleluia!
             E       B7      E
o Senhor nos enviou, aleluia!

[Refrão]
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!
  E                      F#m
Ó Pai, somos nós o povo eleito,
           B7      E
que Cristo veio reunir!', 'https://www.youtube.com/watch?v=m1Uv46S3gXg', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/182-o-pai-somos-nos-o-povo-eleito', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('395802bb-4f2f-5c34-bac4-80bee06ac033', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'entrada', 1, '7eea15b9-f348-5671-8c7c-85e6d28beb59', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'Alegres Vamos à Casa do Pai', 'Irmã Míria T. Kolling', 'E', 'Tom: E

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 1]
      C#m               F#m
A alegria nos vem do Senhor,
      B7        B7/F#  B7/A  G#m
seu amor nos conduz pela mão
       Fº        C#7        F#m
Ele é luz que ilumina o seu povo,
       Bbm5+      F#7       B7
com segurança lhe dá a salvação

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 2]
    C#m                      F#m
O Senhor nos concede os seus bens,
       B7         B7/F#    B7/A    G#m
nos convida à sua mesa sentar
     Fº      C#7         F#m
E partilha conosco o seu pão,
        Bbm5+     F#7         B7
somos irmãos ao redor deste altar

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor

[Estrofe 3]
     C#m                  F#m
Voltarei sempre à casa do Pai,
        B7       B7/F#  B7/A  G#m
de meu Deus cantarei o louvor
     Fº      C#7      F#m
Só será bem feliz uma vida
              Bbm5+     F#7       B7
que busque em Deus sua fonte de amor

[Refrão]
        E       B7       E  E7
Alegres vamos à casa do Pai
       A                   G#m
e na alegria cantar seu louvor
 C#7       F#m   B7       E    C#m
    Em sua casa, somos felizes
       F#m      B7        E
participamos da ceia do amor', 'https://www.youtube.com/watch?v=vkMUftMaGs8', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/alegres-vamos-a-casa-do-pai/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('df76f3b9-74cb-546e-9396-65c01c487fee', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'entrada', 2, '9b33e764-2ca0-5b48-bc09-c9466a5719d9', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('940195ea-75ae-51b7-a60d-f13ca055c0c7', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('47c5ccb8-68f1-58cd-a635-aeb76dd41ef6', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('38ace66e-dc7c-5624-acf9-31a0841705b5', 'As Nossas Ofertas de Vinho e de Pão', 'Maria de Fátima de Oliveira / André J. Zamur', 'C', 'Tom: C

[Intro] C

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 1]
      Am                  Em
1. O grão que morrera no seio do chão
   F                  C
Renasce no trigo tornando-se pão
  Dm       G        Em       Am
A uva amassada, pisada, moída
    D                 F        G
Ressurge no vinho, sustento da vida

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 2]
     Am                 Em
2. O pão e o vinho são hoje memória
    F                 C
Do novo Cordeiro na sua vitória
  Dm        G         Em         Am
Sinais da aliança da terra e dos céus
    D                    F         G
No corpo e no sangue do Filho de Deus

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição

[Estrofe 3]
      Am                 Em
3. Ao Pai ofertamos também nossa vida
    F                   C
O chão que pisamos, a relva florida
    Dm        G          Em       Am
Os frutos da terra, por nós cultivados
    D                  F        G
Se tornem o corpo do Ressuscitado

[Refrão]
    C       Em       Am        Em
As nossas ofertas de vinho e de pão
  F         C         D7        G
Celebram a glória da ressurreição
    F       G         C
A glória da ressurreição', 'https://www.youtube.com/watch?v=JZkaTIffyK0', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/10/nossa-oferta-de-vinho-e-pao-catolicas.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3af52e9a-5d27-5841-b9a1-705ae8c68ab6', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'oferendas', 5, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'A Nossa Oferta Apresentamos no Altar', 'Maria de Fátima de Oliveira / Frei Joel Postma', 'C', 'Tom: C

[Intro] D#º  C/E  F  C  Dm  G4  C

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm   G        C
1. A chuva molhou a terra
   F         C/E     G4
O homem plantou um grão
    D#º       C/E     F C
A planta deu flor e frutos
     Dm      G7    C
Do trigo se fez o pão

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm      G     C
2. O homem plantou videiras
     F         C/E     G
Cercou-as com seu carinho
    D#º     C/E   F G
Da vinha brotou a uva
    Am     Dm    C
Da uva se fez o vinho

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

     Dm      G      C
3. Os frutos de nossa terra
      F         C/E     G
E as lutas dos filhos teus
   D#º     C/E   F C
Serão pela tua graça
    Dm         G7    C
Pão vivo que vem do céu

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar

    Dm         G      C
4. Recebe, Pai nossas vidas
   F       C/E    G
Unidas ao pão e vinho
   D#º     C/E      F C
E vem conduzir teu povo
   Dm        G7      C
Guiando-o em teu caminho

[Refrão]
C        Em      F    G          Am
A nossa oferta apresentamos no altar
  Dm          Am            Dm G7 C  F G C
E te pedimos vem senhor nos libertar', 'https://www.youtube.com/watch?v=iTc7lodG44s', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/a-nossa-oferta-apresentamos-apresentacao-das-oferendas/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('de4f984a-6dc9-585f-b8cb-95fbb0e012e1', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'oferendas', 6, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('11a6c559-2246-510c-9d03-8b13e0a42ec2', 'Eterna Aliança', 'Mensageiros da Paz', 'D', 'Tom: D
Intro: D  G  D  G  D

D         G
É chegado o momento,
D           G        Em
de ao Senhor me apresentar
G           Em
E livrar-me dos tormentos,
G          A
e na paz eu repousar.

D         G
Somos todos convidados,
D           G        Em
nesta ceia com Jesus
G           Em
Pão e vinho ofertado,
G          A
alimento que traz luz.

D       G     Em    A
Pão que preenche é o corpo do Senhor
D       G     Em    A
Vinho inocente é o sangue salvador
Bm      Bm/A   G
Que derramado por nós perdoou
Bm      Bm/A   G     D   G
Todo pecado que o homem praticou.

D       G
Nesta eterna aliança,
D       G       Em
vamos todos comungar,
G        Em
pela mesma esperança,
G        A
que Jesus irá voltar.', 'https://www.youtube.com/watch?v=-CEiTBgQH6g', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/eterna-alianca', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('35103242-f484-5cb3-8922-7840b3660f9c', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'oferendas', 7, '11a6c559-2246-510c-9d03-8b13e0a42ec2', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7810791d-4975-5816-b60d-4f9eb532146f', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8d8da8f5-4776-58cc-890f-c8aea526fe1d', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6da5158b-38d6-5df6-96e3-da92cb698b88', 'Quem Faz a Vontade de Deus', 'Pe. Jocy Rodrigues', 'Dm', 'Tom: Dm

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 1]
Dm  Am  Dm
1. Vamos juntos dar glória ao Senhor
F  C  F
e a seu nome fazer louvação.
Dm  Am  Dm
Procurei o Senhor, me atendeu,
Gm  Am  Dm
me livrou de uma grande aflição.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 2]
Dm  Am  Dm
2. Olhem todos pra ele e se alegrem,
F  C  F
todo tempo sua boca sorria!
Dm  Am  Dm
Este pobre gritou e ele ouviu,
Gm  Am  Dm
fiquei livre de minha agonia.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 3]
Dm  Am  Dm
3. Acampou na batalha seu anjo,
F  C  F
defendendo seu povo e o livrando.
Dm  Am  Dm
Provem todos, pra ver como é bom
Gm  Am  Dm
o Senhor que nos vai abrigando.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 4]
Dm  Am  Dm
4. Santos todos, adorem o Senhor,
F  C  F
aos que o amam, nenhum mal assalta.
Dm  Am  Dm
Quem é rico, empobrece e tem fome,
Gm  Am  Dm
mas, a quem busca a Deus, nada falta.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 5]
Dm  Am  Dm
5. Ó meus filhos, escutem o que eu digo,
F  C  F
pra aprender o temor do Senhor.
Dm  Am  Dm
Qual o homem que ama sua vida,
Gm  Am  Dm
e a seus dias quer dar mais valor?

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 6]
Dm  Am  Dm
6. Tua língua preserva do mal
F  C  F
e não deixes tua boca mentir.
Dm  Am  Dm
Ama o bem e detesta a maldade,
Gm  Am  Dm
vem a paz procurar e seguir!

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 7]
Dm  Am  Dm
7. Sobre o justo o Senhor olha sempre,
F  C  F
seu ouvido se põe a escutar.
Dm  Gm  Dm
Que teus olhos se afastem dos maus,
Gm  Am  Dm
pois, ninguém deles vai se lembrar.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 8]
Dm  Am  Dm
8. Deus ouviu, quando os justos chamaram
F  C  F
e livrou-os de sua aflição.
Dm  Am  Dm
Está perto de quem se arrepende,
Gm  Am  Dm
ao pequeno ele dá salvação.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 9]
Dm  Am  Dm
9. Para o justo há momentos amargos,
F  C  F
mas vem Deus pra lhe dar proteção.
Dm  Am  Dm
Ele guarda com amor os seus ossos,
Gm  Am  Dm
nenhum deles terá perdição.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!

[Estrofe 10]
Dm  Am  Dm
10. A malícia do ímpio o liquida,
F  C  F
quem persegue o inocente é arrasado.
Dm  Am  Dm
O Senhor a seus servos liberta,
Gm  Am  Dm
quem o abraça, não é castigado.

[Refrão]
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!
Dm  Bb  Gm  A
Quem faz a vontade de Deus, Pai do céu
A7  Dm
é mãe, é irmã é como irmão meu!', '', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/quem-faz-a-vontade-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0e85993a-e876-51a2-a920-ce412cccfcaf', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'comunhao', 10, '6da5158b-38d6-5df6-96e3-da92cb698b88', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('93ad5aa9-5678-5efb-b64f-141342b484c0', 'O Pão da Vida, a Comunhão', 'Pe. José Weber', 'D', 'Tom: D

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 1]
           F#           Bm
LÁ NO DESERTO A MULTIDÃO
         B7             Em
COM FOME SEGUE O BOM PASTOR,
         Bm             F#
COM SEDE BUSCA A NOVA PALAVRA:
          G        F#7     Bm  D
JESUS TEM PENA E REPARTE O PÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 2]
             F#           Bm
NA PÁSCOA NOVA DA NOVA LEI,
        B7            Em
QUANDO AMOU-NOS ATÉ O FIM,
         Bm                      F#
PARTIU O PÃO, DISSE: “ISTO É MEU CORPO
          G      F#7    Bm  D
POR VÓS DOADO: TOMAI, COMEI!”

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 3]
            F#             Bm
SE NESTE PÃO, NESTA COMUNHÃO,
           B7                Em
JESUS, POR NÓS, DÁ A PRÓPRIA VIDA,
         Bm              F#
VAMOS TAMBÉM REPARTIR OS DONS,
       G        F#7     Bm
DOAR A VIDA POR NOSSO IRMÃO.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 4]
               F#             Bm
ONDE HOUVER FOME REPARTE O PÃO
       B7                Em
E TUAS TREVAS HÃO DE SER LUZ;
        Bm              F#
ENCONTRARÁS CRISTO NO IRMÃO,
         G        F#7   Bm
SERÁS BENDITO DO ETERNO PAI.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 5]
            F#                Bm
NÃO É FELIZ QUEM NÃO SABE DAR.
          B7                  Em
QUEM NÃO APRENDE A LIÇÃO DO ALTAR
           Bm          F#
DE ABRIR A MÃO E O CORAÇÃO,
       G        F#7     Bm  D
PARA DOAR-SE NO PRÓPRIO ALTAR.

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO

[Estrofe 6]
            F#                 Bm
ABRI, SENHOR, ESTAS MINHAS MÃOS,
          B7               Em
QUE, PARA TUDO GUARDAR, SE FECHAR!
          Bm            F#
ABRI MINH''ALMA, MEU CORAÇÃO,
       G        F#7    Bm   D
PARA DOAR-ME NO ETERNO DOM!

[Refrão]
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO
O PÃO DA VIDA, A COMUNHÃO,
          A7             D
NOS UNE A CRISTO E AOS IRMÃOS,
        G             D
E NOS ENSINA ABRIR AS MÃOS
        A7              D
PARA PARTIR, REPARTIR O PÃO', 'https://www.youtube.com/watch?v=sq91NWbCivU', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/509-o-pao-da-vida-a-comunhao-18-domingo-ano-a-e-b-corpus-christi', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e863dedc-f8b3-554d-a8c8-8c90fc71aa3e', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'comunhao', 11, '93ad5aa9-5678-5efb-b64f-141342b484c0', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('235ba6a6-e246-52b1-bf05-bbc7291daace', 'Pão da Vida', 'Pe. Marcelo Rossi', 'G', 'Tom: G

[Estrofe 1]
G       Am     Bm           C
Na comunhão, Jesus Se dá no pão,
      G       Em          F   D7
O cordeiro imolado é refeição.
G        Am        Bm         C
Nosso alimento de amor e salvação,
   G             Em           F   D7
Em torno deste altar somos irmãos.

[Refrão] (2x)
         G            Am            Bm   C
O pão da vida és Tu Jesus, o pão do céu.
    G           Am            Bm
O caminho, a verdade, via de amor
       C     D7         G    D7
Dom de Deus, nosso Redentor.

[Estrofe 2]
G      Am         Bm      C
Toma e come, isto é o meu corpo
       G            Em          F    D7
Que do trigo se faz pão, é refeição.
G         Am     Bm             C
Na Eucaristia, o vinho se torna sangue
     G       Em              F    D7
Verdadeira bebida, nossa alegria

[Refrão] (2x)
         G            Am            Bm   C
O pão da vida és Tu Jesus, o pão do céu.
    G           Am            Bm
O caminho, a verdade, via de amor
       C     D7         G    D7
Dom de Deus, nosso Redentor.', 'https://www.youtube.com/watch?v=vrz9u7Z2PmU', 'Música Católica', 'https://www.musicacatolica.com.br/padremarcelorossi/cifra/padre-marcelo-rossi-pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e410897b-e7f9-5c46-80a0-0e28fb4884b2', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'comunhao', 12, '235ba6a6-e246-52b1-bf05-bbc7291daace', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c2af7ba6-1fc8-5129-8732-8fd878299cd6', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'pos-comunhao', 13, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7a8a698d-7f26-55af-b69f-1aa0da7756bd', 'Bom É Louvar o Senhor', 'Pe. Ney Brasil', 'C', 'Tom: C

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 1]
  Am                   Em             F                     C
1. Como tuas obras me alegram, Senhor, os teus prodígios suscitam louvor
 F       G          C        Am          Dm         D          G
Tua presença eu contemplo no céu, olho a terra: também nela estás

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 2]
  Am                 Em           F                  C
2. Tu engrandeces o homem mortal: da natureza ele é rei e senhor
F            G          C          Am         Dm             D
De honra o coroaste, de glória e poder, pouco menos que aos anjos do
G
Céu

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder

[Estrofe 3]
  Am                    Em           F                C
3. Narram os céus o que fez tua mão, todo universo teu nome bendiz
F      G        C        Am           Dm         D      G
A criação é um canto de amor, e esse canto é também meu louvor

[Refrão]
 C       Am       Dm           G          Em         Am
Bom é louvar o Senhor, nosso Deus, cantar salmos ao nome do
 Dm         G
Altíssimo
 C       Am       Dm       G        Em        F   G     C
Com alegria aclamar seu amor, sua glória, bondade e poder', 'https://www.youtube.com/watch?v=l0ZbWYQQvFA', 'Cifra Club', 'https://www.cifraclub.com.br/pe-ney-brasil/bom--louvar-o-senhor-nosso-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d90d952f-b50f-529f-9be4-94d0c48824c0', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'pos-comunhao', 14, '7a8a698d-7f26-55af-b69f-1aa0da7756bd', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'Sempre Te Darei Graças', 'Coral Pequenos Cantores de Curitiba', 'B', 'Tom: B

[Intro] B  F#  G#m
        E  B  F#

B                           F#         G°  G#m                D#m
Graças, sempre te darei graças Senhor,   graças, pelo teu infinito amor
E                         B      C#m            F#            B  B7
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

   E                   F#          D#m      G#m
Jesus, estou em tua mesa de fraterna refeição
C#m                  F#                    B  B7
Fonte de vida, esperança e presença de luz
         E           F#   D#m         G#m
Que me faz ficar contigo e com teu amor
       C#m             F#                E  B/D#
Transborda em meu coração tua paz, Jesus

E                           F#         G°  G#m                D#m
Graças, sempre te darei graças senhor,   graças, pelo teu infinito amor
   E                     B        C#m            F#           B  F#
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

[Solo] B  F#  G#m  E
       B  F#  B7

   E              F#         D#m             G#m
Jesus, eu te agradeço pela tua presença sagrada
    C#m                F#                  B  B7
Tu és verdadeiro alimento no vinho e no pão
       E                 F#            D#m           G#m
Teu corpo e teu sangue saciam toda a sede e toda a fome
      C#m              F#               E  B/D#
Te louvo e te dou graças nesta comunhão

  E                       B           G°  G#m                D#m
Graças, sempre te darei graças senhor,   graças, pelo teu infinito amor
    E                     B       F#                          B  F#
Graças, pois nesta comunhão, és fonte de vida eterna e salvação

[Solo] B  F#  G#m  E
       B  F#  B

  E                   F#         D#m                 G#m
Jesus, és pão vivo do céu, que desceu para a vida do mundo
 C#m           F#                 B       B7
Teu Espírito Santo renova-me e traz a luz
 E                    F#        D#m          G#m
Luz que ilumina os caminhos e conduz a tua igreja
    C#m         F#                E   B/D#
Com fé e confiança, te louvo, Jesus', 'https://www.youtube.com/watch?v=UPKQKcmTKJI', 'Cifra Club', 'https://www.cifraclub.com.br/grupo-de-canto-dalbergia/sempre-te-darei-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('340401e9-cc36-511f-816e-d4b2e3ff7cb1', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'pos-comunhao', 15, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1b3e192b-aa34-5be1-834b-cfa97f8a6621', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'final', 16, '72946055-a0b5-53da-accc-580e987746c6', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a930f526-ae84-59a3-9bf3-0e465430134b', 'Brilhe a Vossa Luz', 'Pe. Ney Brasil', 'C', 'Tom: C

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 1]
                     G7                 C
Vós sois a luz do mundo, a todos aclarai
               G7                    C
Afugentando as trevas, ao pai glorificai!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 2]
                   G7                         C
A vossa luz é o Cristo que dentro em vós está
               G7                C
Via, verdade e vida, ele vos guiará!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 3]
                    G7                   C
Rompendo o jugo iníquo, banindo a opressão
              G7                     C
A vossa luz rebrilha e as trevas fugirão!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!

[Estrofe 4]
                  G7                       C
Ninguém a luz acende deixando-a se esconder
             G7                   C
Vossa luz ilumine, faça a vida vencer!

[Refrão]
C                               G7
Brilhe a vossa luz, brilhe para sempre
                                 C
Sejam luminosas vossas mãos e as mentes
F              C    Dm       G7    C
Brilhe a vossa luz, brilhe a vossa luz
F              C    G7             C
Brilhe a vossa luz, brilhe a vossa luz!', 'https://www.youtube.com/watch?v=3OGNgZgtELw', 'Cifra Club', 'https://www.cifraclub.com.br/pe-ney-brasil/brilhe-a-vossa-luz/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f91ecd3c-c2f7-5253-b963-7873894a33f4', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'final', 17, 'a930f526-ae84-59a3-9bf3-0e465430134b', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'Maria, Mãe dos Caminhantes', 'Pe. Geraldo Pennock', 'F', 'Tom: F

[Refrão]
C7  F  C7            F     F7   Bb    D7         Gm   C7
Maria, mãe dos caminhantes, ensina-nos a caminhar
     F     C7         F                  Gm   C7       F
Nós somos todos viandantes, mas é difícil sempre andar

1.
                      C7                       F
Fizeste longa caminhada, para seguir a Isabel
                     C7                         F
Sabendo-te de Deus morada, após teu sim a Gabriel

2.
                      C7                          F
Depois de dura caminhada, para a cidade de Belém
                      C7                       F
Não encontraste lá pousada, mandaram-te passar além

3.
                        C7                              F
Com fé fizeste a caminhada, levando ao templo teu Jesus
                      C7                          F
Mas lá ouviste da espada, da longa estrada para a cruz

4.
                     C7                           F
De medo foi a caminhada, que para longe te levou
                      C7                         F
Para escapar à vil cilada, que um rei atroz preparou

5.
                         C7                       F
Quão triste foi a caminhada, de volta a Jerusalém
                      C7                       F
Sentindo-te angustiada, na longa busca do teu bem

6.
                     C7                        F
Humilde foi a caminhada, em companhia de Jesus
                      C7                            F
Quando pregava, sem parada, levando aos homens sua luz!

7.
                     C7                          F
De dores foi a caminhada, no fim da vida de Jesus!
                      C7                        F
Mas o seguiste conformada, com ele foste até a cruz!

8.
                 C7                           F
Vitoriosa caminhada, fez finalmente te chegar
                      C7                       F
Ao céu, a meta da jornada, dos que caminham sem parar!

(Repete-se o refrão entre as estrofes)', 'https://www.youtube.com/watch?v=FZFmN5SfR2w', 'Cifra Club (Cantando Louvor a Maria)', 'https://www.cifraclub.com.br/cantando-louvor-a-maria/maria-mae-dos-caminhantes/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6321c268-e15d-507b-98c2-828a21aa9998', '1902f82e-6819-5390-8863-a08e3ff3bf17', 'final', 18, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1902f82e-6819-5390-8863-a08e3ff3bf17'; -- deve dar 19

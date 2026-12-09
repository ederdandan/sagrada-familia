-- Repertório 2029-02-11 — 6º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/fevereiro/2029-02-11.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('1b7106c8-f173-5569-8ecf-70c6cc3771ac', '2029-02-11', '19:00', '6º Domingo do Tempo Comum', 'verde', '1ª Leitura: Eclo 15,16-21 · Salmo: Sl 118(119) — refrão: Feliz o homem sem pecado em seu caminho, que na lei do Senhor Deus vai progredindo! · 2ª Leitura: 1Cor 2,6-10 · Evangelho: Mt 5,17-37') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7f5e26ed-3677-5e1d-ba85-3c485cc70a84', 'A lei do Senhor é perfeita', 'Músicas Católicas', 'E', 'Tom: E

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 1]
C           D               E
A lei do Senhor Deus é perfeita
C    D            E
Conforto para a alma
A        B  G#m B C#m  B
O testemunho do senhor é fiel
A E       A      B
Sabedoria dos humildes

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 2]
C        D          E
É puro o temor do senhor
C   D          E
Imutável para sempre
A            B          C#m   B
Os julgamentos do Senhor são corretos
e justos igualmente

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração

[Estrofe 3]
A         G#m  B    C#m
Mais desejáveis do que o ouro são eles,
do que o ouro refinado
A              G#m    B     C#m  B
Suas palavras são mais doces que o mel,
que o mel que sai dos favos

[Refrão]
E                B         A
A lei do Senhor Deus é perfeita
C#m      B  A
Alegria ao coração
F#m     A   D   B
Alegria ao coração', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/salmo-18-a-lei-do-senhor-deus-e-perfeita/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b5389f4f-57ef-5611-99b8-7f18e59c38be', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'entrada', 0, '7f5e26ed-3677-5e1d-ba85-3c485cc70a84', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3919a10d-f249-5fa6-a94f-a5ac21ba3bd5', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'entrada', 1, 'c198f8a8-44b1-5b85-8fb2-99c20f367204', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fdf681e1-979e-590b-99c4-19c6a281e09a', 'Senhor, Se Tu Me Chamas', 'Frei Luiz Carlos Susin', 'D', 'Tom: D

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G        A
1. Profetas te ouviram e seguiram tua voz;
  Em          A7                  D
Andaram mundo afora e pregaram sem temor.
     G           Em          A7         D
Seus passos tu firmaste sustentando seu vigor.
Bm          Em          A7               D
Profeta tu me chamas: Vê, Senhor, aqui estou.

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G          A
2. Nos passos do teu Filho toda a Igreja também vai,
  Em          A7                  D
Seguindo teu chamado de ser santo qual Jesus.
     G           Em      A7         D
Apóstolos e mártires se deram sem medir;
Bm          Em        A7               D
Apóstolo me chamas: Vê, Senhor, estou aqui.

REFRÃO:
  D             G
Senhor, se Tu me chamas;
 A7        D
Eu quero te ouvir,
 Bm            Em
Se queres que eu te siga,
    A7            D
Respondo: "Eis-me aqui"

               Bm          G        A
3. Os séculos passaram, não passou porém tua voz
  Em          A7                  D
Que chama ainda hoje, que convida a te seguir.
     G           Em          A7         D
Há homens e mulheres que se amam mais que a si.
Bm          Em          A7               D
E dizem com firmeza: Vê, Senhor, estou aqui.', 'https://www.youtube.com/watch?v=5KkzmL3x-4g', 'Música Católica', 'https://musicacatolica.com.br/cantosmissa/cifra/senhor-se-tu-me-chamas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fe741cb0-652f-5710-a5b4-64a41af955bf', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'entrada', 2, 'fdf681e1-979e-590b-99c4-19c6a281e09a', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5c3cdd0f-a213-5f01-beb3-0a5c703a1187', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('56b1d032-7484-5a0b-bae0-acdb369927a9', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('94b52eee-d88e-52e6-84aa-9183d521f90a', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'oferendas', 5, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('db2568da-b2f4-5582-b262-0356f6a60030', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'oferendas', 6, 'e17cf3db-05ab-5bc0-b15e-31f999da7d77', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('269a3488-d480-5f49-9c0b-b79b210ef658', 'Pão e Vinho Apresentamos com Louvor', 'Pe. José Weber', 'C', 'Tom: C

[Intro] C  F  G  C

[Refrão] (2x)
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
1. Pão e vinho, repartidos entre irmãos,
   Dm       G       C     C7
são o laço da unidade do teu povo.
F        G       C       Am
Nossas vidas são também pequenos grãos,
   Dm       G       C
que contigo vão formar o homem novo.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
2. Eis aqui a nossa luta, dia a dia,
   Dm       G       C     C7
pra ganhar com o trabalho nosso pão.
F        G       C       Am
Mas Tu és o alimento da alegria,
   Dm       G       C
que dos pobres fortalece o coração.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!

     G            C       Am
3. Vem, Senhor, vem caminhar à nossa frente,
   Dm       G       C     C7
vem conosco toda a terra transformar.
F        G       C       Am
E no mundo libertado e transparente,
   Dm       G       C
os irmãos à mesma mesa vão sentar.

[Refrão]
C        Dm       G
Pão e vinho apresentamos com louvor
F        G        C
E pedimos o teu Reino: vem, Senhor!', 'https://www.youtube.com/watch?v=JtKWIxq5VO8', 'Músicas de Igreja', 'https://musicasdeigreja.com.br/cifra/P%C3%A3o+e+vinho+apresentamos+com+louvor-1732/t=-1', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('895435e8-9d3a-58a6-a68b-9cbd013500df', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'oferendas', 7, '269a3488-d480-5f49-9c0b-b79b210ef658', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43b84d1a-6093-5506-b88e-211bb0d55bde', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('385be873-b690-5240-84f9-c30b490e3224', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('991db246-ed16-5abe-8e28-eeb78b4be38c', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'comunhao', 10, '9998937d-2fac-5192-ad8f-81c85a569aa5', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d63efa9e-01da-586c-86bb-cd6a7ccb1684', 'Quem Come a Minha Carne e Bebe o Meu Sangue', 'Frei Wanderson Luiz Freitas, O. Carm.', 'G', 'Tom: G

[Refrão]
      G          D/F#     Em          C
Quem come a minha carne e bebe o meu sangue
     Am      Em        C        G
Permanece em mim e eu permaneço Nele

[Estrofe 1]
           G          D/F#              Em  G
1. Feliz o homem sem pecado em seu caminho
      C                             D
Que na lei do Senhor Deus vai progredindo
          G         D/F#          Em     G
Feliz o homem que observa seus preceitos
      C                      D
E de todo coração procura a Deus

[Estrofe 2]
         G         D/F#            Em     G
2. Conservai no coração vossas palavras
   C                              D
A fim de que eu não peque contra vós
     G            D/F#           Em    G
Lembrai-vos da promessa ao vosso servo
       C                        D
Pela qual me cumulastes de esperança!

[Estrofe 3]
             G          D/F#          Em    G
3. O que me anima na aflição é a certeza
        C                         D
Vossa palavra me dá a vida, ó Senhor
   G           D/F#       Em  G
A lei de vossa boca, para mim
       C                            D
Vale mais do que milhões em ouro e prata

[Estrofe 4]
           G           D/F#       Em     G
4. Como é doce ao paladar vossa palavra
           C                          D
Muito mais doce do que o mel na minha boca
         G           D/F#             Em     G
Vossa palavra é uma luz para os meus passos
        C                        D
É uma lâmpada luzente em meu caminho', 'https://www.youtube.com/watch?v=GRNUS1sxfeA', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/quem-come-a-minha-carne-e-bebe-o-meu-sangue/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('783e4f69-a14b-56c0-b76b-45ff0286fd6e', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'comunhao', 11, 'd63efa9e-01da-586c-86bb-cd6a7ccb1684', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'Pão da Vida', 'Eliana Ribeiro', 'D', 'Tom: D

[Intro] D  G/D  Gm/D

D       A/D     G/D
Na comunhão, Jesus
         D
Se dá no pão
      G/D     D/F#         C/G  G/A  A/C#
O cordeiro imolado e refeição
D         A/D
Nosso alimento
    G/D        D
De amor e salvação
    G/D          D/F#         C/G  G/A  A/C#
Em torno deste altar somos irmãos

         D            G/D      A/D   D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C# D            G/D      A/D   D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A    A7  D
Dom de Deus, nosso redentor

[Solo] D  G/D  Gm/D

D        A/D
Toma e come
     G/D       D
Isto é o meu corpo
          G         D/F#         C/G  G/A  A/C#
Que do trigo se faz pão, é refeição
D          A/D
Na Eucaristia
   G/D              D
O Vinho de torna Sangue
      A/D G/D  D/F#      C/G  G/A
Verdadeira bebida, nossa alegria

  A/C#   D             G/D    A/D    D  G/D  A/D
O pão da vida és Tu, Jesus, o pão do céu
      D          G/D          D/F#
O caminho, a verdade, via de amor
         C/G    A7         D   G/B
Dom de Deus, nosso redentor
   A7/C#    D          G/D    A/D    D  A/D  G/D
O pão da vida és Tu, Jesus, o pão do céu
      D         G/D           D/F#
O caminho, a verdade, via de amor
         C/G G/A   A7   D
Dom de Deus, nosso redentor

[Final] D  G/D  Gm/D', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2e125e6e-ebb3-53da-9baa-9e7ae1fccc4f', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'comunhao', 12, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('209a548d-2e69-5c90-a301-77a6f232fd40', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'pos-comunhao', 13, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('eddb9b15-c1d3-5d87-99b5-3b15ed70b209', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'pos-comunhao', 14, '9f411dec-19f4-5beb-83ed-0d2598aa2b7f', 'B', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'Ação de Graças', 'Marquinho Rossi', 'D', 'Tom: D

D        F#m  A7
Sem entender
          D   D#º
Cheguei aqui
   Em            A7
Eu vim porque disseram
        G#°         D
Que era minha obrigação
          F#   A7
Cumpri, assim,
          D   D#°
Minha missão
        Em              A7
Sem atentar que tu me olhavas,
     Em
Me amavas
  A7        G#°  D
Curavas meu coração

         Am       D     Gm
Somente quando eu me calei
             D/F#       D#°  B7
É que em meu coração falou
       Em  A4
A tua voz
A7      D
Que ressoou:

  Am    D        G
O Sacrifício renovado
       B7         Em    C
Muda a vida, muda tudo.
      Bb°        G
A Esperança esquecida,
        E          A7
Muitas vezes já perdida
      D          G
Ressuscita no Altar.

D        F#m  A7
Sem entender
         D    D#°
Cheguei aqui
   Em            A7
Eu vim porque disseram
        G#°          D
Que era minha obrigação
           F#    A7
Cumpri, assim,
         D    D#º
Minha missão
        Em              A7
Sem atentar que tu me olhavas,
        Em
Me amavas
  A7        G#°  D
Curavas meu coração

         Am        D   Gm
Somente quando eu me calei
             D/F#      D#°  B7
É que em meu coração falou
      Em    A4
A tua voz
A7      D
Que ressoou:

        Am     D    G
O Compromisso comungado
  B7             Em
É Vida, se partilhado.
         Bb°        G
O Pão da Vida só refaz,
      E               A7
Transborda, conduz à Paz
        D             G
A vida que estende a mão.

D      F#m   A7
Eu entendi...
  Bb    Gm   D7+
O teu Amor!', '', 'Cifra Club', 'https://www.cifraclub.com.br/marquinho-rossi/acao-de-gracas/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e42d30fa-bbec-524d-aaa0-7624da5a5822', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'pos-comunhao', 15, 'e4a6c18f-1dcd-5f4a-b20f-3b46db52c254', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fe348950-5bed-5045-9ff4-ac599bac8663', 'Estrela da Manhã', 'Melissa e Mateus', 'A', 'Tom: A
Intro: F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#  A
       F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A      D(add9)  F#m  E     A Bm7 D(add9) E
Mãe do meu Senhor, Mãe do Amor
A      D(add9)   F#m  E    A   Bm7 D(add9) E
Mãe Rainha do Céu, Mãe da Igreja
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   (D  D/A)

A       D(add9)  F#m   E    A   Bm7   D(add9) E
Mãe, senhora da Paz, consolo dos pobres
A       D(add9)    F#m   E    A   Bm7 D(add9) E
Mãe, primeiro sacrário, Ó Imaculada
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7/F# A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor
     E              D
Em ti resplandece o Sol da Justiça
    E              F#m  E   D  F#m E D
Bem-Aventurada pra sempre Maria, Maria
       F#m7                  E
Ela é Maria, estrela da manhã
     D(add9)          A  E/G#
Maria, Virgem Mãe de Deus
    F#m7            B7   A/C#
Ela é Maria, porta do Céu
    D    E           A
Maria, Mãe do Redentor

Passagem:  F#m  E/G#  A(add9)  (B  A/C#)  /  F#m  E/G#   D    A', 'https://www.youtube.com/watch?v=nbymKQN3F7U', 'Cifra Club', 'https://www.cifraclub.com.br/melissa-e-mateus/estrela-da-manha/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('25e2d218-d488-505c-9eef-213567d96a7a', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'final', 16, 'fe348950-5bed-5045-9ff4-ac599bac8663', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ccf98009-3cb1-5b1b-b4f6-91449952461b', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'final', 17, '50a84740-7bf8-55e8-87df-86847a174a48', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b09bc44d-9e87-594b-88de-b12b6da409ee', '1b7106c8-f173-5569-8ecf-70c6cc3771ac', 'final', 18, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1b7106c8-f173-5569-8ecf-70c6cc3771ac'; -- deve dar 19

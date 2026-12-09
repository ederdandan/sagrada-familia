-- Repertório 2028-03-12 — 2º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2028/marco/2028-03-12.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('18bbac8b-9f33-5447-ab6f-3d08862c8f1f', '2028-03-12', '19:00', '2º Domingo da Quaresma', 'roxo', '1ª Leitura: Gn 15,5-12.17-18 · Salmo: Sl 26(27) — refrão: O Senhor é minha luz e salvação. · 2ª Leitura: Fl 3,17-4,1 ou mais breve 20-4,1 · Evangelho: Lc 9,28-36') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7c77d6c0-54d9-5bfd-beae-d791fdde5f08', 'Transfigurado', 'Marcelo Oliveira — letra: Missal Romano', 'Em', 'Tom: Em

Intro: Em D C B
       Em B7(5+) B7

    Em     D     C    G      C         B7
O ESPÍRITO SANTO APARECEU NA NUVEM LUMINOSA
Em         D   C        D    G            D/F#   E7(4) E7
E A VOZ DO PAI SE FEZ OUVIR: ESTE É O MEU FILHO AMADO,
Am         D  D/F# G      D/F# Em       C   D      Em
NELE DEPOSITEI     TODO O MEU AMOR. ESCUTAI-O. ESCUTAI-O.

       C       Em       D
1. A BELEZA DA GLÓRIA CELESTE
       G         D        Em  E7
QUE A IGREJA ESPERANDO PROCURA,
         Am        Em      D
CRISTO A MOSTRA NO ALTO DO MONTE,
     F                       D   D#°
ONDE MAIS QUE O SOL CLARO FULGURA.

    Em     D     C    G      C         B7
O ESPÍRITO SANTO APARECEU NA NUVEM LUMINOSA
Em         D   C        D    G            D/F#   E7(4) E7
E A VOZ DO PAI SE FEZ OUVIR: ESTE É O MEU FILHO AMADO,
Am         D  D/F# G      D/F# Em       C   D      Em
NELE DEPOSITEI     TODO O MEU AMOR. ESCUTAI-O. ESCUTAI-O.

        C          Em       D
2. ESTE FATO É NOS TEMPOS NOTÁVEL:
     G        D       Em E7
ANTE PEDRO, TIAGO E JOÃO,
       Am        Em     D
CRISTO FALA A MOISÉS E ELIAS
        F             D   D#°
SOBRE A SUA FUTURA PAIXÃO.

    Em     D     C    G      C         B7
O ESPÍRITO SANTO APARECEU NA NUVEM LUMINOSA
Em         D   C        D    G            D/F#   E7(4) E7
E A VOZ DO PAI SE FEZ OUVIR: ESTE É O MEU FILHO AMADO,
Am         D  D/F# G      D/F# Em       C   D      Em
NELE DEPOSITEI     TODO O MEU AMOR. ESCUTAI-O. ESCUTAI-O.

        C         Em          D
3. TESTEMUNHAS DA LEI, DOS PROFETAS
     G       D        Em    E7
E DA GRAÇA ESTANDO PRESENTES,
        Am          Em       D
SOBRE O FILHO, DEUS PAI TESTEMUNHA,
        F                D     D#°
VINDO A VOZ DUMA NUVEM LUZENTE.

    Em     D     C    G      C         B7
O ESPÍRITO SANTO APARECEU NA NUVEM LUMINOSA
Em         D   C        D    G            D/F#   E7(4) E7
E A VOZ DO PAI SE FEZ OUVIR: ESTE É O MEU FILHO AMADO,
Am         D  D/F# G      D/F# Em       C   D      Em
NELE DEPOSITEI     TODO O MEU AMOR. ESCUTAI-O. ESCUTAI-O.

         C       Em        D
4. COM A FACE BRILHANTE DE GLÓRIA,
       G       D         Em  E7
CRISTO HOJE MOSTROU NO TABOR
       Am          Em       D
O QUE DEUS TEM NO CÉU PREPARADO
          F                   D   D#°
AOS QUE O SEGUEM, VIVENDO NO AMOR.

    Em     D     C    G      C         B7
O ESPÍRITO SANTO APARECEU NA NUVEM LUMINOSA
Em         D   C        D    G            D/F#   E7(4) E7
E A VOZ DO PAI SE FEZ OUVIR: ESTE É O MEU FILHO AMADO,
Am         D  D/F# G      D/F# Em       C   D      Em
NELE DEPOSITEI     TODO O MEU AMOR. ESCUTAI-O. ESCUTAI-O.

    C   D      G    C D Em
ESCUTAI-O. ESCUTAI-O.', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/transfigurado-marcelo-oliveira/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('917f3c3e-8f5f-50e5-8c93-389d5317fac2', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'entrada', 0, '7c77d6c0-54d9-5bfd-beae-d791fdde5f08', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'O Senhor é minha luz e salvação', 'Católicas', 'F', 'Tom: F

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)

     Dm                     Am
O Senhor é minha luz e salvação
   Bb              C  C#º
De quem eu terei medo?
     Dm                        C/E
O Senhor é a proteção da minha vida
        Bb   Gm       C7
Perante quem eu tremerei?

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F
O Senhor é minha luz e salvação

     Dm                      Am
Ao Senhor eu peço apenas uma coisa
       Bb              C
E é só isto que eu desejo
  Dm                      Am
Habitar no santuário do Senhor
   Bb              C  C#º
Por toda a minha vida
     Dm                   C/E
Saborear a suavidade do Senhor
          Bb   Gm       C7
E contemplá-lo no seu templo

     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F
O Senhor é minha luz e salvação

              Dm                      Am
Sei que a bondade do Senhor eu hei de ver
    Bb          C  C#º
Na terra dos viventes
     Dm                   C/E
Espera no Senhor e tem coragem
  Bb   Gm     C7
Espera no Senhor!
     F           Cm         Bb
O Senhor é minha luz e salvação
     Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas-2/salmo-26-27-o-senhor-e-minha-luz-e-salvacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d97f410a-17fa-5dc5-82ce-30dc6b68051c', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'entrada', 1, 'a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'O Senhor É Minha Luz', 'Pe. Jocy Rodrigues', 'Bm', 'Tom: Bm

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 1]
                    Em
1. O Senhor é minha luz,
      A          D
ele é minha salvação.
Bm                   F#
O que é que eu vou temer?
                  Bm
Deus é minha proteção.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.
Em               Bm
Ele guarda minha vida,
F#                   Bm
eu não vou ter medo, não.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 2]
                       Em
2. Quando os maus vêm avançando,
     A           D
procurando me acuar,
Bm                F#
desejando ver meu fim,
              Bm
querendo me matar,
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.
Em           Bm
inimigos opressores
F#                Bm
é que vão se liquidar.

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 3]
                       Em
3. Se um exército se armar
       A            D
contra mim, não temerei.
Bm               F#
Meu coração está firme,
            Bm
e firme ficarei.
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!
Em                Bm
Se estourar uma batalha,
F#                 Bm
mesmo assim, confiarei!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!

[Estrofe 4]
                     Em
4. Sei que eu hei de ver,
             A         D
um dia, a bondade do Senhor:
Bm                 F#
lá, na terra dos viventes,
               Bm
viverei no seu amor.
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!
Em                     Bm
Espera em Deus! Cria coragem!
F#                         Bm
Espera em Deus que é teu Senhor!

[Refrão]
Bm               Em
O Senhor é minha luz,
F#               Bm
ele é minha salvação,
              F#
que poderei temer?
                 Bm
Deus, minha proteção!', 'https://www.youtube.com/watch?v=4As0uVJO1-o', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/o-senhor-e-minha-luz-10-domingo-do-tempo-comum/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('28d6d8e6-b330-52dd-a39d-2d58cb01d1b4', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'entrada', 2, 'c8a4077b-21b5-56cb-b328-e14312c9dc6b', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7458ff9f-10a6-5f4c-8149-f3ebf83e21aa', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('688b8f7d-35b4-53b2-9580-5bd009734ca9', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'oferendas', 4, '11a6c559-2246-510c-9d03-8b13e0a42ec2', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c66c68ff-8fb2-589d-8738-43b468b9cf2c', 'Este Sacrifício de Louvor', 'Pe. Ney Brasil Pereira', 'F', 'Tom: F
[Refrão]
F         Bb          Gm
Este sacrifício de louvor
C/Bb Am    Bb   C7       F
Aceitai benignamente, Senhor!

[Primeira Parte]
 Dm      G          Em           Am
Que poderei retribuir ao Senhor Deus
          Dm7           Bb     C7     F
Por tudo aquilo que Ele fez em meu favor?

[Refrão]

[Segunda Parte]
 Dm       G         Em         Am
Elevo o cálice da minha salvação
    Dm7          Bb    C7   F
Invocando o nome santo do Senhor

[Refrão]

[Terceira Parte]
 Dm       G              Em          Am
Vou cumprir minhas promessas ao Senhor
      Dm7          Bb   C7  F
Na presença de seu povo reunido

[Refrão]

[Quarta Parte]
 Dm          G            Em           Am
Por isso oferto um sacrifício de louvor
    Dm7          Bb    C7   F
Invocando o nome santo do Senhor', 'https://www.youtube.com/watch?v=IgJoocSWysg', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/este-sacrificio-de-louvor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4ea862eb-bee2-5868-a021-353a1f4f723b', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'oferendas', 5, 'c66c68ff-8fb2-589d-8738-43b468b9cf2c', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'Em Tuas Mãos', 'Comunidade Católica Palavra Viva', 'C', 'Tom: C

C                 G/B       F7+                 G
Venho oferecer ao meu Senhor, junto com o vinho e o pão,
      Am          Em       Dm                 G       Am
O desejo de cada dia, servi-lo de todo coração, e pra sempre ao
       Em          Dm                  G
teu lado estar, e só a Ele então adorar.

C                 G/B   Am7                 F7+
Toma ó Pai minha vida, está segura em tuas mãos
C                    G/B   Am7                 F7+
Cumpra a tua vontade e faça o que está em teu coração.

C                 G/B       F7+                    G
Todos os meus sonhos e planos coloco hoje, aqui, a teus pés,
       Am       Em      Dm                  G
E minha alma eu derramo, como prova do meu amor por Ti.
     Am              Em       Dm
E assim pra sempre hei de cantar, tua glória diante do teu
     G
altar.

C                 G/B   Am7                 F7+
Toma ó Pai minha vida, está segura em tuas mãos
C                    G/B   Am7                 F7+
Cumpra a tua vontade e faça o que está em teu coração.', 'https://www.youtube.com/watch?v=SRo89IHRyKk', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/07/em-suas-maos-com-palavra-viva.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('78ffc718-89a7-58da-9dec-dcc7c49f653d', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'oferendas', 6, 'ed71a4d6-3e7e-587a-808c-bd1ee664ed12', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b40178a0-0dbc-50be-9fcb-cf5b0637e873', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('47338a56-8cf5-517e-9dbd-26adbc20da18', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5b7cfb1c-7a03-52e9-bab0-0fa6ac5a4f73', 'Tu És a Luz, Senhor', 'Reginaldo Veloso', 'D', 'Tom: D
[Refrão]
D       Em     A
Tu és a luz, Senhor,
Bm       D      F#m
Do meu andar, Senhor,
Bm       Em      G
Do meu lutar, Senhor,
 D        E7    A
Força do meu sofrer.
D       Em      A
Em tuas mãos, Senhor,
G7+     D
Quero viver.

[Estrofe 1]
   D       D7    Em
1. Meu coração penetras
A               D
E lês meus pensamentos;
D       D#º      Em
Se luto ou se descanso,
A      A7/C#    D
Tu vês meus movimentos;
D               Em/G   A/G
De todas minhas palavras
A          A7  D
Tu tens conhecimento.

[Refrão]

[Estrofe 2]
   D           D7      Em
2. Quisesse eu me esconder
A              D
Do teu imenso olhar,
D      D#º  Em
Subir até o céu,
A        A7/C#   D
Na terra me entranhar,
D        Em/G   A/G
Atrás do horizonte
A       A7      D
Lá iria te encontrar!

[Refrão]

[Estrofe 3]
   D           D7     Em
3. Por trás e pela frente
A                    D
Teu ser me envolve e cerca,
D       D#º      Em
O teu saber me encanta,
A           A7/C#   D
Me excede e me supera,
D           Em/G A/G
Tua mão me acompanha,
A         A7    D
Me guia e me acoberta!

[Refrão]

[Estrofe 4]
   D           D7     Em
4. Se a luz do sol se fosse,
A               D
Que escuridão seria!…
D            D#º     Em
Se as trevas me envolvessem,
A      A7/C#  D
O que adiantaria?…
D         Em/G    A/G
Pra ti, Senhor, a noite
A       A7   D
É clara como dia!

[Refrão]

[Estrofe 5]
   D         D7     Em
5. As fibras do meu corpo
A               D
Teceste e entrançaste;
D       D#º      Em
No seio de minha mãe
A        A7/C#    D
Bem cedo me formaste;
D         Em/G   A/G
Melhor do que ninguém
A       A7       D
Me conheceste e amaste!

[Refrão]

[Estrofe 6]
   D       D7       Em
6. Teus planos insondáveis!
A                 D
Sem fim, tuas maravilhas!
D         D#º   Em
Contá-las eu quisera,
A        A7/C#  D
Mas quem o poderia?
D       Em/G    A/G
Como da praia a areia,
A         A7 D
Só tu as saberias!

[Refrão]

[Estrofe 7]
   D              D7    Em
7. Que os maus da terra sumam,
A             D
Pereçam os violentos,
D          D#º    Em
Que tramam contra ti
A         A7/C#  D
Com vergonhoso intento;
D      Em/G   A/G
Abusam do teu nome
A        A7        D
Pra seus planos sangrentos.

[Refrão]

[Estrofe 8]
   D          D7  Em
8. Mas vê meu coração
A                D
E minha angústia sentes.
D             D#º  Em
Olha, Senhor, meus passos,
A         A7/C# D
Se sou erradamente,
D        Em/G  A/G
Me bota no caminho
A       A7      D
Da vida para sempre.', '', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/tu-es-a-luz-senhor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c53b4b9a-4809-5df6-8237-e21b3f73a599', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'comunhao', 9, '5b7cfb1c-7a03-52e9-bab0-0fa6ac5a4f73', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d94790b5-4c4f-5039-8f84-f4cf717ebb53', 'Eu sou o caminho, a verdade e a vida', 'José Acácio Santana', 'F', 'Tom: F

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 1]
F                          C7  F
1. NINGUÉM CHEGARÁ AO PAI, SE NÃO POR MIM,
C   F C   F
PORQUE EU SOU O CAMINHO.

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 2]
F                              C7  F
2. AS PALAVRAS QUE EU PROCLAMO NÃO SÃO MI-NHAS,
C        F        C   F
SÃO DO PAI QUE HABITA EM MIM;

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 3]
F                    C7  F
3. QUEM ME AMA GUARDARÁ MINHA PALA-VRA,
C     F    C   F
NELE O PAI FARÁ MORA-DA

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!

[Estrofe 4]
F                            C7  F
4. EM MEU NOME O PAI ENVIARÁ O SANTO ESPÍRITO,
C      F       C   F
PARA VOS LEMBRAR DE TU-DO.

[Refrão]
F   C7   Dm C7        F    Bb  C7
EU SOU O  CAMI-NHO, A VERDADE E A VIDA!
Dm  C7  Bb          F Dm     C  F
EU SOU O CAMINHO, A VERDADE E A VI-DA!', 'https://www.youtube.com/watch?v=4Lfm9KJ-RA4', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/eu-sou-o-caminho-a-verdade-e-a-vida-jose-acacio/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('273bfb5d-e0a6-54cd-92c8-5cc432117fb2', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'comunhao', 10, 'd94790b5-4c4f-5039-8f84-f4cf717ebb53', 'F', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('adbd5602-5565-5f3c-bebe-f9f45d642a16', 'O Senhor é a minha luz e salvação', 'Católicas', 'F', 'Tom: F

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)

[Estrofe 1]
Dm                     Am
O Senhor é minha luz e salvação
Bb              C  C#º
De quem eu terei medo?
Dm                        C/E
O Senhor é a proteção da minha vida
Bb   Gm       C7
Perante quem eu tremerei?

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F
O Senhor é minha luz e salvação

[Estrofe 2]
Dm                      Am
Ao Senhor eu peço apenas uma coisa
Bb              C
E é só isto que eu desejo
Dm                      Am
Habitar no santuário do Senhor
Bb              C  C#º
Por toda a minha vida
Dm                   C/E
Saborear a suavidade do Senhor
Bb   Gm       C7
E contemplá-lo no seu templo

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F
O Senhor é minha luz e salvação

[Estrofe 3]
Dm                      Am
Sei que a bondade do Senhor eu hei de ver
Bb          C  C#º
Na terra dos viventes
Dm                   C/E
Espera no Senhor e tem coragem,
Bb   Gm       C7
Espera no Senhor!

[Refrão]
F           Cm         Bb
O Senhor é minha luz e salvação
Gm           C7         F    C7
O Senhor é minha luz e salvação. (Bis)', '', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas-2/salmo-26-27-o-senhor-e-minha-luz-e-salvacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6ebd146c-7534-56f2-968b-9759a65a4efa', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'comunhao', 11, 'adbd5602-5565-5f3c-bebe-f9f45d642a16', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0d105e7a-04b7-5ccb-a5e3-1a25937933f3', 'Louvarei a Deus', 'Taizé', 'Am', 'Tom: Am
Am      D      Am    F   G    C    E
Louvarei a Deus, seu nome bendizendo
Am      D      Am    F   G    Am   E7
Louvarei a Deus, à vida nos conduz

Louvarei a Deus, seu nome bendizendo
Louvarei a Deus, à vida nos conduz', 'https://www.youtube.com/watch?v=fKn9hNCTkx4', 'Cifra Club', 'https://www.cifraclub.com.br/taize/louvarei-a-deus/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d1143b89-63ae-5ac6-930f-9dff6a1a90ca', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'pos-comunhao', 12, '0d105e7a-04b7-5ccb-a5e3-1a25937933f3', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6c638243-b688-5f01-afa3-23392056ec27', 'Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma', 'Esther Bimbato', 'Am', 'Tom: Am
[Refrão]
              Am                       Dm
Senhor meu Deus, a vós elevo a minha alma!
              G                        Am
Senhor meu Deus, a vós elevo a minha alma!

[Estrofe 1]
                   A7            Dm
Mostrai-me, ó Senhor, vossos caminhos
       G                        Am
E fazei-me conhecer a vossa estrada!
                      A7           Dm
Vossa verdade me oriente e me conduza
          E                         Am
Porque sois o Deus da minha salvação!

[Refrão]

[Estrofe 2]
                A7          Dm
O Senhor é piedade e retidão
          G                        Am
E reconduz ao bom caminho os pecadores
                   A7           Dm
Ele dirige os humildes na justiça
         E                         Am
E aos pobres Ele ensina o seu caminho

[Refrão]

[Estrofe 3]
             A7                       Dm
Verdade e amor são os caminhos do Senhor
             G                           Am
Para quem guarda sua Aliança e seus preceitos
                     A7                Dm
O Senhor se torna íntimo aos que o temem
         E                    Am
E lhes dá a conhecer sua Aliança', 'https://www.youtube.com/watch?v=asBensGd430', 'Cifra Club', 'https://www.cifraclub.com.br/esther-bimbato/salmo-24-senhor-meu-deus-a-vos-elevo-a-minha-alma/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ccb3d401-a027-57f1-b1e4-80752eff9f39', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'pos-comunhao', 13, '6c638243-b688-5f01-afa3-23392056ec27', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d45de58c-cb77-58eb-b0d0-164f7db3968f', 'A Ti, Senhor, Elevo a Minha Alma (Salmo 25)', 'GAD', 'Dm', 'Tom: Dm
[Intro] Dm  C  Bb
        Gm  A7  Dm  D7

       Gm7(9) C7M                F7M
A Ti Senhor       elevo a minha alma
Bb7M                   Eb7M
     Deus meu em Ti confio
A7                    Dm    C
   Não seja eu envergonhado
Bb                   Gm  A7
   Nem exultem sobre mim
           Dm    D7
Os meus inimigos
       Gm7(9) C7M                F7M
A Ti Senhor       elevo a minha alma
Bb7M                   Eb7M
     Deus meu em Ti confio
A7                    Dm    C
   Não seja eu envergonhado
Bb                   Gm  A7
   Nem exultem sobre mim
           Dm    D7
Os meus inimigos

     Gm7              C7
Com efeito dos que em Ti esperam
          F
Ninguém será envergonhado
       Bb7M
Envergonhados serão
           Gm7   A7
Os que sem causa
         A7(5+)     Dm7  D7
Procedem traiçoeiramente
     Gm7              C7
Com efeito dos que em Ti esperam
          F
Ninguém será envergonhado
       Bb7M
Envergonhados serão
           Gm7   A7
Os que sem causa
         A7(5+)     Dm7  D7
Procedem traiçoeiramente

         Gm   C7                   F
Faz-me Senhor   conhecer os Teus caminhos
Bb7M                  Eb7M  A7
     Ensina-me Tuas veredas
                  Dm       D7
Guia-me na Tua verdade e ensina-me
             Gm7  C7               F
Pois Tu és o Deus   da minha salvação
Bb7M                       Eb7M  A7
     Em que eu espero todo dia
A7(5+)    Dm
Todos os dias', '', 'Cifra Club', 'https://www.cifraclub.com.br/gad/salmo-25-a-ti-senhor-elevo-a-minha-alma/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d5093ac6-7150-5661-82cc-256bcec21d9b', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'pos-comunhao', 14, 'd45de58c-cb77-58eb-b0d0-164f7db3968f', 'Dm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fb62628d-112d-5f04-8a3a-c41cb01f25c0', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'final', 15, '01df53d7-01fa-53c1-b02d-1d9a6592bb86', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('194be78d-62b7-5e94-bf97-73dd269e81a8', 'Tu És a Razão da Jornada', 'José Acácio Santana', 'D', 'Tom: D

[Intro] D7  G  A7  G  D
        D7  G  D  A7  D

[Estrofe 1]
    D              A7
Um dia escutei teu chamado
        Bm                A G D
Divino recado batendo no coração
      G                  D
Deixei deste mundo as promessas e
          A7                 G A D
Fui bem depressa no rumo da Tua mão!

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 2]
   D             A7
Os anos passaram ligeiro
          Bm                  A  G  D
Me fiz um obreiro do reino de paz e amor
    G                 D
Nos mares do mundo navego
                 A7                   G A D
E às redes me entrego, tornei-me teu pescador

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim

[Estrofe 3]
  D                A7
Embora tão fraco e pequeno
         Bm                     A    G  D
Caminho sereno com a força que vem de ti
    G                D
E a cada momento que passa
             A7                G A7 D
Revivo esta graça de ser teu sinal aqui

[Refrão]
     D7              G
Tu és a razão da jornada
               A7        G       D
Tu és minha estrada meu guia meu fim
    D7                  G
No grito que vem do teu povo
             A         G         D   A7
Te escuto de novo, chamando por mim', 'https://www.youtube.com/watch?v=Cck20G-xgdI', 'Cifra Club', 'https://www.cifraclub.com.br/jose-acacio-santana/tu-es-razao-da-jornada/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f5ada7d4-6ed9-55e8-bc25-d0917eeb8b81', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'final', 16, '194be78d-62b7-5e94-bf97-73dd269e81a8', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ab08fe01-4d7f-5aec-890e-a1cac8f50d59', '18bbac8b-9f33-5447-ab6f-3d08862c8f1f', 'final', 17, 'a11cc5f5-f910-56b3-852e-1c9ccbe8b109', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '18bbac8b-9f33-5447-ab6f-3d08862c8f1f'; -- deve dar 18

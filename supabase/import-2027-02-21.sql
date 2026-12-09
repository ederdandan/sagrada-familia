-- Repertório 2027-02-21 — 2º Domingo da Quaresma (roxo) — 18 músicas
-- Gerado de repertorio-2027/fevereiro/2027-02-21.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('dd073090-e508-5474-942c-2d1eb21b093c', '2027-02-21', '19:00', '2º Domingo da Quaresma', 'roxo', '1ª Leitura: Gn 22,1-2.9a.10-13.15-18 · Salmo: Sl 115(116B),10.15.16-17.18-19 (R. Sl 114,9) — refrão: Andarei na presença de Deus, junto a ele na terra dos vivos. · 2ª Leitura: Rm 8,31b-34 · Evangelho: Mc 9,2-10') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
O Senhor é minha luz e salvação. (Bis)', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/catolicas-2/salmo-26-27-o-senhor-e-minha-luz-e-salvacao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7e51a8d9-9670-51f5-ad8c-d036af410bff', 'dd073090-e508-5474-942c-2d1eb21b093c', 'entrada', 0, 'a853ed19-f1ff-59e4-a68a-677ebe752a8e', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
ESCUTAI-O. ESCUTAI-O.', NULL, 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/transfigurado-marcelo-oliveira/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f2f47ac8-a675-58a1-ae1d-d0fd6434416f', 'dd073090-e508-5474-942c-2d1eb21b093c', 'entrada', 1, '7c77d6c0-54d9-5bfd-beae-d791fdde5f08', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6052bdc-0f94-5fc4-afcc-04344a9a5b85', 'dd073090-e508-5474-942c-2d1eb21b093c', 'entrada', 2, '3f6520a2-7c4c-5b00-b458-339d75ea90cc', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d09ac8b0-77d9-5a1f-8b90-3c2446638eb7', 'dd073090-e508-5474-942c-2d1eb21b093c', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('06fff7b2-01df-5389-9922-55de160fe620', 'Este Sacrifício de Louvor', 'Pe. Ney Brasil', 'F', 'Tom: F

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Primeira Parte]
 Dm      G          Em           Am
Que PODEREI RETRIBUIR AO SENHOR DEUS
          Dm7           Bb     C7     F
Por TUDO AQUILO QUE ELE FEZ EM MEU FAVOR?

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Segunda Parte]
 Dm       G         Em         Am
Elevo O CÁLICE DA MINHA SALVAÇÃO
    Dm7          Bb    C7   F
Invocando O NOME SANTO DO SENHOR

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Terceira Parte]
 Dm       G              Em          Am
Vou CUMPRIR MINHAS PROMESSAS AO SENHOR
      Dm7          Bb   C7  F
Na PRESENÇA DE SEU POVO REU-NIDO

[Refrão]
F         Bb          Gm
Este SACRIFÍCIO DE LOUVOR
C/Bb Am    Bb   C7       F
Acei-tai BENIGNAMENTE, SENHOR!

[Quarta Parte]
 Dm          G            Em           Am
Por ISSO OFERTO UM SACRIFÍCIO DE LOUVOR
    Dm7          Bb    C7   F
Invocando O NOME SANTO DO SENHOR', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/este-sacrificio-de-louvor/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8f145519-b68d-5c7c-9f58-e3222e62a377', 'dd073090-e508-5474-942c-2d1eb21b093c', 'oferendas', 4, '06fff7b2-01df-5389-9922-55de160fe620', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8934a856-7af2-576c-ab78-9d40a9becffc', 'A Mesa Santa que Preparamos', 'Pe. Almir G. dos Reis / Fr. Valtair Francisco da Silva', 'Gm', 'Tom: Gm

Gm             Dm
A MESA SANTA QUE PREPARAMOS,
             Eb      F        Bb
MÃOS QUE SE ELEVAM A TI, Ó SENHOR
          Gm               Dm
O PÃO E O VINHO, FRUTOS DA TERRA,
        Eb       A        D7
DURO TRABALHO, CARINHO E AMOR.

[Refrão]
      Gm           Dm
Ô, Ô, Ô, RECEBE SENHOR
   F7         Bb
Ô, Ô RECEBE SENHOR
      Gm           Dm
Ô, Ô, Ô, RECEBE SENHOR
   F7         Bb
Ô, Ô RECEBE SENHOR

[Estrofe 2]
          Gm               Dm
FLORES, ESPINHOS, DOR E ALEGRIA,
             Eb       F         Bb
PAIS, MÃES E FILHOS DIANTE DO ALTAR.
          Gm            Dm
A NOSSA OFERTA EM NOVA FESTA,
        Eb         A            D7
A NOSSA DOR, VEM SENHOR TRANSFORMAR

[Refrão]
      Gm           Dm
Ô, Ô, Ô, RECEBE SENHOR
   F7         Bb
Ô, Ô RECEBE SENHOR
      Gm           Dm
Ô, Ô, Ô, RECEBE SENHOR
   F7         Bb
Ô, Ô RECEBE SENHOR

[Estrofe 3]
       Gm           Dm
A VIDA NOVA, NOVA FAMÍLIA,
        Eb      F         Bb
QUE CELEBRAMOS AQUI TEM LUGAR.
       Gm              Dm
TUA BONDADE VEM COM FARTURA
       Eb     A         D7
É SÓ SABER REUNIR, PARTILHAR.

[Refrão]
      Gm           Dm
Ô, Ô, Ô, RECEBE SENHOR
   F7         Bb
Ô, Ô RECEBE SENHOR
      Gm           Dm
Ô, Ô, Ô, RECEBE SENHOR
   F7         Bb
Ô, Ô RECEBE SENHOR', NULL, 'Cantemos a Missa', 'https://cantemosamissa.com/musica/200-a-mesa-santa-que-preparamos', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('98aa704b-e627-5ec2-94a9-62d04240f3bd', 'dd073090-e508-5474-942c-2d1eb21b093c', 'oferendas', 5, '8934a856-7af2-576c-ab78-9d40a9becffc', 'Gm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'Tudo é Teu, Senhor', 'Fr. Luiz Turra', 'G', 'Tom: G

G        D        G
Com o sinal do pão, com o sinal do vinho;
        D        G
vamos apresentar: conquistas do caminho.
G7       C        D        G
Tudo é teu, Senhor, acolhe nosso amor. (2x)

G        D        G
Conosco o mundo está, com seu progresso novo;
        D        G
com sua dor também, e a vida do teu povo.
G7       C        D        G
Tudo é teu, Senhor, acolhe nosso amor. (2x)', NULL, 'Hinário da Paróquia Catedral São João Batista', 'https://cantos.psjb.org.br/home?pagina=4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('74749e5c-f191-565c-9a22-b9277b568c7e', 'dd073090-e508-5474-942c-2d1eb21b093c', 'oferendas', 6, 'f5b4ad7d-8d58-57f4-9f17-a5e8dd2e62f2', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8c928f20-6c30-51ec-b7dc-b5648f9e7485', 'dd073090-e508-5474-942c-2d1eb21b093c', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('58a773ac-cecd-5998-8da3-abe6213b12d6', 'dd073090-e508-5474-942c-2d1eb21b093c', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('83e02798-41c7-5ad3-a734-dc941f5a35a0', 'Fica conosco, Senhor', 'Pe. João Carlos', 'G', 'Tom: G
[Intro] G  C  G  C

[Primeira Parte]
   G
Andavam pensando, tão tristes
                  Am
De Jerusalém a Emaús
                        D
Os dois seguidores de Cristo
                C         G  D
Logo após o episódio da cruz
     G
Enquanto assim vão conversando
                     C
Jesus se chegou devagar
     Am                 D
De que vocês vão palestrando
         C         D          G  D
E ao Senhor não puderam enxergar

[Refrão]
 G
Fica conosco, Senhor
   Em                 Am  Dm
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Segunda Parte]
     G
Não sabes então, forasteiro
                  Am
Aquilo que aconteceu
                     D
Foi preso Jesus nazareno
                  C      G  D
Redentor que esperou Israel
     G
Os chefes a morte tramaram
                     C
Do Santo Profeta de Deus
   Am               D
O justo foi crucificado
       C        D       G  D
A esperança do povo morreu

[Refrão]
 G
Fica conosco, Senhor
   Em                 Am  Dm
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Terceira Parte]
      G
Três dias enfim se passaram
                      Am
Foi tudo uma doce ilusão
                          D
Um susto, as mulheres pregaram
                     C           G
Não encontraram Seu corpo mais, não
D     G
  Disseram que Ele está vivo
                         C
Que disso souberam em visão
   Am                D
Estava o sepulcro vazio
        C          D         G  D
Mas do Mestre ninguém sabe, não

[Refrão]
 G
Fica conosco, Senhor
   Em                 Am  Dm
É tarde e a noite já vem
 Am               D
Fica conosco, Senhor
       Am        D        G  C  D
Somos Teus seguidores também

[Interlúdio] G  C  A  D

[Quarta Parte]
   A
Jesus foi então relembrando
      F#m                Bm
Pro Cristo na glória entrar
                      E
Profetas já tinham falado
               D         A  E
Sofrimentos devia enfrentar
   A
E pelo caminho afora
                  D
Ardia-lhes o coração
   Bm                 E
Falava-lhes das escrituras
    D         E      A  E
Explicando a Sua missão

[Refrão]
 A
Fica conosco, Senhor
   F#m                Bm  Em
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        A  D  E
Somos Teus seguidores também

[Quinta Parte]
    A
Chegando afinal ao destino
   F#m               Bm
Jesus fez que ia passar
                      E
Mas eles demais insistiram
                    D       A  E
Vem, Senhor, vem conosco ficar
    A
Sentado com eles à mesa
                         D
Deu graças e o pão repartiu
     Bm                        E
Dos dois foi tão grande a surpresa
        D           E          A  E
Jesus Cristo, o Senhor, ressurgiu

[Refrão]
 A
Fica conosco, Senhor
   F#m                Bm  Em
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       D         E        A  E
Somos Teus seguidores também
 A
Fica conosco, Senhor
   F#m                Bm  Em
É tarde e a noite já vem
 Bm               E
Fica conosco, Senhor
       Bm        E        F  G  A
Somos Teus seguidores também', 'https://www.youtube.com/watch?v=tliXqsPJ6sM', 'Cifra Club', 'https://www.cifraclub.com.br/padre-joao-carlos/fica-conosco-senhor/simplificada.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9428f18-b229-5fbb-bae9-62ee172b57e4', 'dd073090-e508-5474-942c-2d1eb21b093c', 'comunhao', 9, '83e02798-41c7-5ad3-a734-dc941f5a35a0', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ff2384f8-9007-5393-afac-f6c778cc539b', 'Como És Lindo', 'Vida Reluz', 'D', 'Tom: D

[Intro] D  Bm  G  A

[Primeira Parte]
     D
Que bom, Senhor
             Bm    G
Ir ao Teu encontro
               A           D
Poder chegar e adentrar a Tua casa
    Bm        F#m
Sentar-me contigo
   G                  A4
E partilhar da mesma mesa

[Refrão]
 D    F#m
Te olhar
 Bm   F#m
Te tocar
   G             A4            D    A/C#
E Te dizer: Meu Deus, como és lindo
 Bm   F#m
Te olhar
 Bm   F#m
Te tocar
   G             A4            D
E Te dizer: Meu Deus, como és lindo

[Segunda Parte]
   D
Ó meu Senhor
 F#m             Bm  G
Sei que não sou nada
                A             D
Sem merecer, fizeste em mim Tua morada
A/C#      Bm      F#m
     Mas, ao receber-Te
    G          A
Perfeita comunhão se cria

[Refrão 2]
 D      F#m
Sou em Ti
Bm     F#m
És em mim
     G              A             D
Minh''alma diz: Meu Deus, como és lindo
A/C#  Bm     F#m
     Sou em Ti
Bm     F#m
És em mim
     G              A             D    A
Minh''alma diz: Meu Deus, como és lindo

[Final] D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A
        D  F#m  Bm  F#m
        G  A  D  A  D', 'https://www.youtube.com/watch?v=YdKLScXHX5o', 'Cifra Club', 'https://www.cifraclub.com.br/vida-reluz/como-es-lindo/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b76609a5-89a6-5985-9275-69f85f5cfe56', 'dd073090-e508-5474-942c-2d1eb21b093c', 'comunhao', 10, 'ff2384f8-9007-5393-afac-f6c778cc539b', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('22903bba-b482-581f-8ca9-c3d714f15931', 'O Senhor é o meu pastor', 'Daiana Máximo — letra: Lecionário', 'G', 'Tom: G

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)

G                        Em
 O SENHOR É O PASTOR QUE ME CONDUZ;
       C9            D
NÃO ME FALTA COISA ALGUMA.
G                        Em
 PELOS PRADOS E CAMPINAS VERDEJANTES
       C9        D
ELE ME LEVA A DESCANSAR.
G                          Em
 PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA,
     C9              D
E RESTAURA AS MINHAS FORÇAS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                       Em
 ELE ME GUIA NO CAMINHO MAIS SEGURO,
      C9           D
PELA HONRA DO SEU NOME.
G                             Em
 MESMO QUE EU PASSE PELO VALE TENEBROSO,
       C9         D
NENHUM MAL EU TEMEREI;
G                           Em
ESTAIS COMIGO COM BASTÃO E COM CAJADO;
        C9        D
ELES ME DÃO A SEGURANÇA!

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                         Em
 PREPARAIS À MINHA FRENTE UMA MESA,
      C9          D
BEM À VISTA DO INIMIGO,
G                     Em
 E COM ÓLEO VÓS UNGIS MINHA CABEÇA;
      C9          D
O MEU CÁLICE TRANSBORDA.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA.

G                          Em
 FELICIDADE E TODO BEM HÃO DE SEGUIR-ME
    C9           D
POR TODA A MINHA VIDA;
G                       Em
E, NA CASA DO SENHOR, HABITAREI
      C9         D
PELOS TEMPOS INFINITOS.

    G                         Em
O SENHOR É O PASTOR QUE ME CONDUZ;
        C9                       D
PARA AS ÁGUAS REPOUSANTES ME ENCAMINHA. (BIS)', NULL, 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/salmo-22-o-senhor-e-o-pastor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3f97de45-89aa-51fb-bde9-7a3dcd341f30', 'dd073090-e508-5474-942c-2d1eb21b093c', 'comunhao', 11, '22903bba-b482-581f-8ca9-c3d714f15931', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1b7a295f-2cb7-548d-8dff-8c225a1e560b', 'dd073090-e508-5474-942c-2d1eb21b093c', 'pos-comunhao', 12, '676725c0-6c07-559e-b7c6-77da385e5a78', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2eefa6e3-eb9d-50a4-bd1d-5ec40b8b4fad', 'Meu Senhor e Meu Deus', 'Eugênio Jorge', 'D', 'Tom: D

D          G7+        A/B     Em7       A7
Meu Senhor e meu Deus (3x)
F#m7       Bm7        Em7       A7
Eu creio, mas aumenta a minha fé (2x)
G          D/F#       G         D/F#
Dá-me uma fé viva, dá-me uma fé nova
G          D/F#       Em7       A7
Traduzida na vida, testemunhada no amor pelos irmãos (2x)', NULL, 'Caderno de Cifras 445 — Cantos e Louvores (Magnificat)', 'https://pt.scribd.com/doc/62639665/Caderno-de-Cifras-445-Cantos-e-Louvores-Para-Grupos-de-Oracao-MAGNIFICAT-2008', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3f6a722f-d531-540d-b9d3-90ed5583183f', 'dd073090-e508-5474-942c-2d1eb21b093c', 'pos-comunhao', 13, '2eefa6e3-eb9d-50a4-bd1d-5ec40b8b4fad', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c7a8d885-3d7a-5063-9789-c48b567e3fe0', 'Creio em Ti, Senhor', 'Louvemos', 'C', 'Tom: C

C7M                 Em   F            Dm
Creio em ti senhor, mesmo sem sentir
F      G    C7M    Am   Dm                 G
Mesmo sem ouvir sua voz falando em meu coração
C7M              Em   F               Dm
Eu sei que estás aqui presente em meu viver
F    G   C7M    Am     Dm   G7     C7M  C7
se fazendo refeição no vinho e no pão

F        C7M    Am    Dm     G7   C  C7
Eu te recebi Senhor, nesta comunhão
F    G    C7M  Am       Dm           G C7
Sacramento de Amor creio mesmo sem emoção
F        C7M    Am    Dm     G7   C  C7
Eu te recebi Senhor, nesta comunhão
F    G    C7M  Am       Dm        G  C7M
Sacramento de Amor creio mesmo sem emoção

C7M                     Em    F                    Dm
Os ouvidos podem falhar, os olhos podem me enganar
F     G  C7M  Am      Dm                  G
Mas a fé no coração os sentidos vem completar
C7M         Em       F               Dm
Fé é acreditar naquilo que não se vê
F    G   C7M   Am        Dm      G7     C7M C7
Pela fé eu creio sim que estás dentro de mim', NULL, 'Kyrie Chords', 'https://kyriechords.com.br/app/songs/louvemos/creio-em-ti-senhor', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('261c37e1-7d05-5a02-b829-d88eb53592d8', 'dd073090-e508-5474-942c-2d1eb21b093c', 'pos-comunhao', 14, 'c7a8d885-3d7a-5063-9789-c48b567e3fe0', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('dd70f61d-d15f-5cc3-ac73-aa9f65292f12', 'dd073090-e508-5474-942c-2d1eb21b093c', 'final', 15, 'fe348950-5bed-5045-9ff4-ac599bac8663', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f9b50427-b27c-5258-bee0-c3698dcbd0b0', 'Ave Maria, Cheia de Graça', 'CNBB (Hinário Litúrgico)', 'Cm', 'Tom: Cm

[Intro]
Cm  F  Bb  Cm
Cm  F  Ab  Bb  Cm

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 1]
Cm        Gm     Cm
LOUVAI, É BOM CANTAR
         Gm    Cm
MERECE O NOSSO DEUS
      Gm    Cm
JERUSALÉM RENOVA
Eb         F      Gm
E JUNTA OS FILHOS SEUS
Cm       F     Cm
DOS CORAÇÕES FERIDOS
Fm           Gm       Cm
QUEM CUIDA É DEUS DOS CÉUS!

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 2]
Cm        Gm     Cm
SÃO QUANTAS AS ESTRELAS
         Gm    Cm
QUEM É QUE VAI SABER
      Gm    Cm
QUEM SABE O NOME DELAS
Eb         F      Gm
SÓ ELE TEM PODER
Cm       F     Cm
LEVANTA OS HUMILHADOS
Fm           Gm       Cm
OS MAUS VAI ABATER.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 3]
Cm        Gm     Cm
CANTAI A NOSSO DEUS
         Gm    Cm
AO SOM DE VIOLÕES
      Gm    Cm
COM NUVENS COBRE O CÉUS
Eb         F      Gm
E DESFAZ OS TORRÕES
Cm       F     Cm
E FAZ BROTAR NOS CAMPOS
Fm           Gm       Cm
AS ERVAS E OS FEIJÕES.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 4]
Cm        Gm     Cm
FORNECE O ALIMENTO
         Gm    Cm
ÀS AVES E ANIMAIS
      Gm    Cm
NA FORÇA DOS GUERREIROS
Eb         F      Gm
MEU DEUS NÃO SE COMPRAZ
Cm       F     Cm
QUEM TEME E NELE ESPERA
Fm           Gm       Cm
LHE AGRADA MUITO MAIS.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.

[Estrofe 5]
Cm        Gm     Cm
AO DEUS DO CÉU LOUVEMOS
         Gm    Cm
E AO QUE VEM CANTEMOS
      Gm    Cm
E AO DIVINO, ENTÃO
Eb         F      Gm
A NOSSA LOUVAÇÃO
Cm       F     Cm
OS TRÊS QUE SÃO UM DEUS
Fm           Gm       Cm
EXALTE O POVO SEU.

[Refrão]
        Cm   Fm       Cm     Fm       Cm
AVE MARIA, CHEIA DE GRAÇA, MÃE DO SENHOR
Fm         Cm Ab         G              Cm
BENDITA ÉS TU ENTRE AS MULHERES, DIZ ISABEL
                  Fm       Cm   Fm       Cm
TODAS AS GENTES CELEBRAM HOJE O TEU LOUVOR
           Cm      Bb     Eb         Gm      Cm
TU ÉS NA TERRA A VIRGEM BELA QUE ENCANTA O CÉU.', NULL, 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1690-ave-maria-cheia-de-graca', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('75586aa1-bf1a-53f6-8bb9-272f171a0838', 'dd073090-e508-5474-942c-2d1eb21b093c', 'final', 16, 'f9b50427-b27c-5258-bee0-c3698dcbd0b0', 'Cm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('74a750bf-e7fd-521e-b997-617227224169', 'Maria Imaculada', 'Lindemberg Alves', 'Am', 'Tom: Am

Intro: Am  Am/G  F  E
       Am  Am/G  F  E

Am                Dm
Maria Imaculada Senhora da Conceição
      Dm      Am
Tu és agraciada porque
        E            Am   A7
Trouxeste a salvação
      Dm      Am
Tu és agraciada porque
        E            Am
Trouxeste a salvação

Dm             Am         E
Ó Maria tu recebeste a visita de
              Am A7  Dm
Um anjo do céu, Imaculada
            Am           E7
Foste escolhida pra Mãe do
              Am A7
Filho de Deus
     Dm            Am
Imaculada foste escolhida pra
     E7               Am
Mãe do filho de Deus', 'https://www.youtube.com/watch?v=BXOMIy4QiBw', 'E-Chords', 'https://www.e-chords.com/keyboards/lindemberg-alves/imaculada-conceicao', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3d31fda2-ad77-54a0-bad2-b28d40e980b6', 'dd073090-e508-5474-942c-2d1eb21b093c', 'final', 17, '74a750bf-e7fd-521e-b997-617227224169', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'dd073090-e508-5474-942c-2d1eb21b093c'; -- deve dar 18

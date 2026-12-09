-- Semana de exemplo 2026-12-15 — 3ª feira da 3ª Semana do Advento (roxo) — 8 músicas
-- Gerado de repertorio-semana-exemplo/json/2026-12-15.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('b39039c8-2db2-59dc-ad9b-8cc2ad256287', '2026-12-15', '19:00', '3ª feira da 3ª Semana do Advento', 'roxo', '1ª Leitura: Sf 3,1-2.9-13 · Salmo: Sl 33(34) — refrão: Este infeliz gritou a Deus e foi ouvido. · Evangelho: Mt 21,28-32') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('767d90f6-719f-5b11-913b-fd871b0bc2df', 'Alegrai-vos, Ele está bem perto', 'Joseph Gelineau', 'A', 'Tom: A

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 1:
                A              G               A
Foste amigo, Senhor, da tua terra
          Em             A                  D
Libertaste os cativos de Jacó
          G              Em                Bm
Perdoaste o pecado de teu povo
            A      G                 A
Encobriste toda a sua falta
                   D           Em              Bm
Não guardaste rancor contra nós
            Em             G             A
Acalmaste o furor da tua ira

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 2:
          A                   G                   A
Restaura-nos, ó Deus e Salvador
       Em                  A                      D
Esquece a tua mágoa contra nós
           G      Em              Bm
Ficarás irritado para sempre?
              Em         G                  A
Guardarás tua cólera sem fim?

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)

Estrofe 3:
                A          G                 A
Não darás tua vida novamente
               Em                 A                  D
Ao teu povo que em ti se alegrará?
            G                Em               Bm
Mostra-nos, Senhor, tua bondade
        Em                 G              A
Concede-nos a tua salvação!

Refrão:
A           Em                     A
Alegrai-vos: Ele está bem perto
  D             G            Em                 A
Sim, alegrai-vos mais no Senhor! (2x)', 'https://www.youtube.com/watch?v=OV8WAgauFKA', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=OV8WAgauFKA', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('23091360-3eaf-586a-bf90-e2695dabe685', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'entrada', 0, '767d90f6-719f-5b11-913b-fd871b0bc2df', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c3914f25-2a1a-5b11-a4f0-323629aaa33d', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'ato-penitencial', 1, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1a84d652-941d-52a7-8da4-d7255418fb09', 'As Nossas Mãos Se Abrem', 'José Raimundo Galvão', 'D', 'Tom: D

[Intro] D  Em  F#m7(5-)  G  A

[1ª parte]
    D      Em     Bm
As nossas mãos se abrem
 A                  D
Mesmo na luta e na dor
          Em    F#m
E trazem pão e vinho
 E                 A
Para esperar o Senhor

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém

[2ª parte]
    D      Em       Bm
As nossas mãos se elevam
 A                  D  A
Para num gesto de amor
    D  Em    Bm
Retribuir a vida
  E                     A
Que vem das mãos do Senhor

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém

[Interlúdio] D  Em  F#m7(5-)  G  A

[3ª parte]
    D      Em        Bm
As nossas mãos se encontram
 A                  D
Na mais fraterna união
         Em    Bm
Façamos deste mundo
E                  A
A grande "casa do pão"

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém

[4ª parte]
    D      Em      Bm
As nossas mãos sofridas
     A                D
Nem sempre têm o que dar
             F#m    C#m
Mas vale a própria vida
 E                     B
De quem prossegue a lutar

[Refrão]
 G           D
Deus ama os pobres
A                  D
E se fez pobre também
 G        D
Desceu à terra
Em        A         D
E fez pousada em Belém', 'https://www.youtube.com/watch?v=h-QR5H31Rp0', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/as-nossas-maos-se-abrem/simplificada/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('05166369-e0fa-51e6-ae1d-8e30bba1cad3', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'oferendas', 2, '1a84d652-941d-52a7-8da4-d7255418fb09', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0ee5e922-576c-5e3b-bea0-36b3d0d872bd', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'santo', 3, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fd862e4d-5ee6-5afe-9005-aaf3535772cd', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'cordeiro', 4, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Em Vosso Meio Está Alguém', 'Pe. José Weber', 'Am', 'Tom: Am

Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 1]
Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 2]
Am           Em             Am
BENDIREI O SENHOR DEUS EM TODO O TEMPO,
       Am         Em              Am
SEU LOUVOR ESTARÁ SEMPRE EM MINHA BOCA.
      Am         Em       Am
MINHA ALMA SE GLORIA NO SENHOR;
    F          G            Am
QUE OUÇAM OS HUMILDES E SE ALEGREM!

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 3]
Am           Em            Am
COMIGO ENGRANDECEI AO SENHOR DEUS,
    Am          Em           Am
EXALTEMOS TODOS JUNTOS O SEU NOME!
         Am             Em              Am
TODAS AS VEZES QUE O BUSQUEI, ELE ME OUVIU,
     F          G          Am
E DE TODOS OS TEMORES ME LIVROU.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 4]
Am         Em        Am
CONTEMPLAI A SUA FACE E ALEGRAI-VOS,
        Am           Em          Am
E VOSSO ROSTO NÃO SE CUBRA DE VERGONHA!
         Am           Em            Am
ESTE INFELIZ GRITOU A DEUS, E FOI OUVIDO,
      F           G             Am
E O SENHOR O LIBERTOU DE TODA ANGÚSTIA.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.

[Estrofe 5]
Am          Em        Am
PROVAI E VEDE QUÃO SUAVE É O SENHOR!
        Am            Em           Am
FELIZ O HOMEM QUE TEM NELE O SEU REFÚGIO!
   Am        Em             Am
OS RICOS EMPOBRECEM, PASSAM FOME,
            F          G              Am
MAS AOS QUE BUSCAM O SENHOR NÃO FALTA NADA.

         Am     F    Em
EM VOSSO MEIO ESTÁ ALGUÉM
      F            Em Am
QUE VIRÁ DEPOIS DE MIM
      F       Dm   G
E QUE VÓS NÃO CONHECEIS.

[Refrão]
Em        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.
Am        Am          Em
  NÃO SOU DIGNO DE SERVI-LO
Am      F     Dm    G
  E DESATAR SUAS SANDÁLIAS.', 'https://www.youtube.com/watch?v=dlke0E3C-r4', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1483-em-vosso-meio-esta-alguem-3-domingo-do-advento-ano-c', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a331592f-9b6b-55b6-91dc-b5ae7ccbb090', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'comunhao', 5, '6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8044c908-1f09-5d3c-b532-190cfa4f1b50', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'pos-comunhao', 6, '28e1cec2-a548-581b-8ffe-e340e7d573ad', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'Imaculada, Maria de Deus', 'Frei Fabreti — letra: José Thomaz Filho', 'G', 'Tom: G
Intro: G  C  D
       G  C  G

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 1:
                               C
Um coração que era sim para a vida
        D                        G
Um coração que era sim para o irmão
        C                    G
Um coração que era sim para Deus
 E7       Am7       D           G
Reino de Deus renovando este chão

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 2:
                           C
Olhos abertos pra sede do povo
           D                   G
Passo bem firme que o medo desterra
           C                     G
Mãos estendidas que os tronos renegam
 E7       Am7         D7        G
Reino de Deus que renova esta terra

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

Estrofe 3:
                                C
Faça-se, ó Pai, vossa plena vontade
               D                  G
Que os nossos passos se tornem memória
          C               G
Do amor fiel que Maria gerou
 E7       Am7     D7          G
Reino de Deus atuando na História

Refrão:
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz', 'https://www.youtube.com/watch?v=McjfV4cizfA', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1034-imaculada-maria-de-deus', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e41dc81d-1430-5fc4-a33e-ee5f872bc867', 'b39039c8-2db2-59dc-ad9b-8cc2ad256287', 'final', 7, 'ae7a3f7a-48c2-5793-99d6-9851912f1e5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'b39039c8-2db2-59dc-ad9b-8cc2ad256287'; -- deve dar 8

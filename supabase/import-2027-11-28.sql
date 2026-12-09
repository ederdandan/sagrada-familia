-- Repertório 2027-11-28 — 1º Domingo do Advento (roxa) — 18 músicas
-- Gerado de repertorio-2027/novembro/2027-11-28.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('352bf4aa-363d-5062-913c-b9933bf43891', '2027-11-28', '19:00', '1º Domingo do Advento', 'roxo', '1ª Leitura: Jr 33, 14-16 · Salmo: Sl 24(25) — refrão: Senhor meu Deus, a vós elevo a minha alma! · 2ª Leitura: 1Ts 3, 12-4, 2 · Evangelho: Lc 21, 25-28. 34-36') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('09e14549-fe8e-5077-a5b9-9110ac290303', 'Vem, Senhor, Nossa Esperança', 'Banda Capella', 'A', 'Tom: A
Intro: A Bm7 E A

A          Bm7        E       A
Desperta o mundo, a esperança vem

D        E     C#m7     F#m
Surge em nós a vida e a luz

B7            E
O povo clama, vem nos salvar

B7                 E
Ao nosso encontro, vem Jesus!

A            C#m7
Vem, Senhor, vem nos salvar

D                A
Nossa esperança, vem renovar

Bm7          A
Vem, Senhor, vem, Senhor

B7             E
Estamos a te esperar   (2x)

A          Bm7       E       A
O povo se alegra, o Senhor virá

D        E        C#m7   F#m
A sua promessa se cumprirá

B7                  E
A terra se enche de vida e paz

B7                  E
O Deus que nos ama, a nós virá', '', 'PDF do ministério (ENTRADA_-_VEM_SENHOR_NOSSA_ESPERANCA_12.pdf)', '', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d65ec0a8-2f9d-521e-ac26-efd57372ec5f', '352bf4aa-363d-5062-913c-b9933bf43891', 'entrada', 0, '09e14549-fe8e-5077-a5b9-9110ac290303', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0c7813cc-eddd-5426-8a53-b3c04c59e047', 'Ó vem, Senhor, não tardes mais', 'Zé Vicente', 'Dm', 'Tom: Dm
[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Primeira Parte]
  Gm         C      Bb        F
Ó vem, como chega a brisa do vento
    Gm         Dm       E7          A7
Trazendo aos pobres justiça e bom tempo!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Segunda Parte]
   Gm          C        Bb        F
Ó vem, como a chuva que chega no chão
    Gm      Dm       E7        A7
Trazendo fartura de vida e de pão!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Terceira Parte]
   Gm         C      Bb        F
Ó vem, como chega a luz que faltou
    Gm    Dm        E7       A7
Só Tua palavra nos salva, Senhor!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Quarta Parte]
  Gm         C      Bb        F
Ó vem, como chega a carta querida
    Gm       Dm       E7      A7
Bendito carteiro do Reino da Vida!

[Refrão]
   Dm                 A7   Dm
Ó vem, Senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Quinta Parte]
  Gm         C      Bb        F
Ó vem, como chega o filho esperado
   Gm      Dm     E7       A7
Caminha conosco, Jesus, Bem amado!

[Refrão]
   Dm                 A7   Dm
Ó vem, senhor, não tardes mais!
 Gm    Dm        A7       Dm
Vem saciar nossa sede de paz!

[Sexta Parte]
  Gm         C      Bb     F
Ó vem, como chega o libertador
     Gm       Dm         E7     A7
Das mãos do inimigo nos salva, Senhor', 'https://www.youtube.com/watch?v=jAIea2kDu2c', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/o-vem-senhor-nao-tardes-mais/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('60e78375-d9eb-56ec-bf69-fa39e25380ec', '352bf4aa-363d-5062-913c-b9933bf43891', 'entrada', 1, '0c7813cc-eddd-5426-8a53-b3c04c59e047', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'Preparai o Caminho', 'Marcelo Oliveira', 'G', 'Tom: G
[Intro] Em D C  G/B
       Am D/F# G G4 G

[Estrofe 1]
      Am                   D
1. O ISAÍAS, PROFETA, ESCREVEU:
          G     G/B      C
EIS QUE ENVIO O MEU MENSAGEIRO;
     Am                 D
PREPARANDO, À FRENTE, CAMINHO
       Em       D         C    D
PARA O FILHO DO DEUS VERDADEIRO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 2]
        Am                  D
2. NO DESERTO, O BATISTA SURGIU,
      G     G/B      C
O BATISMO ERA O QUE ELE PREGAVA;
   Am                 D
SEU BATISMO ERA DE CONVERSÃO
     Em       D           C
E PERDÃO PARA QUEM SE ACHEGAVA.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 3]
        Am              D
3. DA JUDEIA E DE JERUSALÉM,
      G          G/B       C
TODOS VINHAM PRA TER COM JOÃO;
     Am                D
CONFESSAVAM ALI SEUS PECADOS,
    Em       D         C   D
BATIZAVAM-SE LÁ NO JORDÃO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 4]
         Am                   D
4. EU PROCLAMO QUE, DEPOIS DE MIM,
     G     G/B      C
OUTRO MAIS PODEROSO VIRÁ;
   Am                D
A CORREIA DE SUAS SANDÁLIAS
        Em       D     C   D
NÃO SOU DIGNO DE DESAMARRAR.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!

[Estrofe 5]
      Am                D
5. EU BATIZO APENAS COM ÁGUA,
     G           G/B      C
MAS AQUELE QUE ESTAIS ESPERANDO
  Am               D
É AQUELE QUE BATIZARÁ
      Em       D      C    D
TODOS VÓS NO ESPÍRITO SANTO.

[Refrão]
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am  Am/G      F   D/F#
CLAMA A VOZ DO  PRECURSOR!
G    Em      C          D
PREPARAI O CAMINHO DO SENHOR,
D#º    Em     D      C    G/B
ENDIREITAI AS SUAS VEREDAS,
        Am     D/F#  G  G4 G
CLAMA A VOZ DO PRECURSOR!', 'https://www.youtube.com/watch?v=WAXPko97cZs', 'Músicas para Missa', 'https://musicasparamissa.com.br/musica/preparai-o-caminho-marcelo-oliveira/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7c16ef58-fde0-54de-adba-3d7ccdcafe7e', '352bf4aa-363d-5062-913c-b9933bf43891', 'entrada', 2, '34fbc187-0ef3-57c6-94fc-fb25c952ad3c', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('23c8ceae-9478-52dd-9be6-52bdcc5ab19c', '352bf4aa-363d-5062-913c-b9933bf43891', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('090685b7-0154-557a-8fab-e31d6f311bc2', 'Senhor, Recebe a Nossa Oferta', 'Américo Soares Fonseca', 'E', 'Tom: E

[Intro] E  B7  F#m  B7  E  A  E  B7  E

[Refrão]
B7        E                                B7
Senhor recebe a nossa oferta
                     F#m        B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E          B7     E
Venha, oh Senhor, nos renovar

[Estrofe 1]
            E
1. Da terra brotou o trigo
                                                      B7
Das mãos do homem veio o pão
Trazemos os frutos da vida
                                             E
Com fé e amor no coração

[Refrão]
B7      E                                  B7
   Senhor recebe a nossa oferta
                   F#m          B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E           B7     E
Venha, oh Senhor, nos renovar

[Estrofe 2]
              E
2. Da vinha colhemos as uvas
                                                   B7
Que se transformaram em vinho
Ofertamos nossas vidas
                                               E
Vem conduzir nosso caminho

[Refrão]
B7       E                                  B7
   Senhor recebe a nossa oferta
                    F#m         B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E           B7     E
Venha, oh Senhor, nos renovar

[Estrofe 3]
              E
3. Neste tempo de esperança
                                              B7
Preparamos nosso coração
Esperamos tua chegada
                                       E
Com amor e conversão

[Refrão]
B7       E                                  B7
   Senhor recebe a nossa oferta
                    F#m         B7        E
O pão e o vinho sobre o altar
          E         E7          A
Vigilantes te esperamos
                              E           B7     E
Venha, oh Senhor, nos renovar

[Estrofe 4]
              E
4. Recebe, Senhor, nossas lutas
                                                  B7
Nosso trabalho e nosso amor
Que o pão e o vinho ofertados
                                            E
Sejam sinais do teu amor

[Refrão]
Senhor recebe a nossa oferta
O pão e o vinho sobre o altar
Vigilantes te esperamos
Venha, oh Senhor, nos renovar', 'https://www.youtube.com/watch?v=hfSzHaa5uWM', 'YouTube — descrição do vídeo', 'https://www.youtube.com/watch?v=hfSzHaa5uWM', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9acb3020-bb5a-5a27-90d6-4886aff4df6d', '352bf4aa-363d-5062-913c-b9933bf43891', 'oferendas', 4, '090685b7-0154-557a-8fab-e31d6f311bc2', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('59be9e4e-9bdf-5cad-b096-d7372159b546', '352bf4aa-363d-5062-913c-b9933bf43891', 'oferendas', 5, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'Recebe, Senhor, Nossa Vida', 'Eliana Ribeiro (Ofertório JMJ Rio 2013)', 'C', 'Tom: C
Intro: C  Am7  Dm7  G7

[Estrofe 1]
  C
É teu o que somos
                  Am7
E tudo que temos, ó Senhor
    Dm7
Pra reconhecer
               G7
Que só tu és o Salvador
C                   Am7
Pra retribuir e ofertar
Dm7
Com o pão e o vinho
      G                F
Nossa vida em teu altar

[Refrão]
C
Recebe Senhor nossa vida,
Am7         F
Palavras e ações
C
Seguimos fazendo discípulos
   Am7        F
Em todas as nações
  Dm7
Recebe Senhor nossa oferta
F
É de coração
Dm7
E com todo amor,
      Fm        C   Am7 C Am7
Somos teus, ó Senhor

[Estrofe 2]
C
Nós somos teus,
                 Am7
Somos milhões de mil lugares
Dm7
Jovens na igreja
              G7
Uma só fé nos corações
C
Recebe nosso sim
        Am7
E compromisso
Dm7
De fazer discípulos
      G              F
Entre todas as nações
[Refrão]

[Estrofe 3]
C
A alegria
                    Am7
Nos nossos sonhos e atitudes
Dm7
Toda energia
               G7
Do nosso ser e nosso amor
C
Recebe nossa fé
       Am7
E juventude
Dm7
Oferendas vivas
         G         F
Do teu altar Senhor
[Refrão]

[Estrofe 4]
C
Nessa jornada
           Am7
Buscando a tua vontade
Dm7
No santuário
              G7
Do nosso Cristo Redentor
C
Recebe a tua igreja
      Am7
Em unidade
Dm7
Culturas tão diversas,
    G            F
Uma só identidade
[Refrão]

[Estrofe 5]
C
Todos os frutos
                 Am7
De nosso esforço e trabalho
Dm7
Oferecemos com o vinho
  G7
E com o pão
C
Juntos de mãos dadas
       Am7
Com a igreja
Dm7
Plantamos semente
     G7          F
Pra evangelização
[Refrão]', 'https://www.youtube.com/watch?v=aTItDWL3xBU', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/191-recebe-senhor-nossa-vida-eliana-ribeiro', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6acbc5d1-7f92-5571-b2cd-6780b6fd56af', '352bf4aa-363d-5062-913c-b9933bf43891', 'oferendas', 6, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('27f04b72-7bad-56e3-9223-b4ba59217291', '352bf4aa-363d-5062-913c-b9933bf43891', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cde82053-4a50-5779-b2c3-8c75ee042ec4', '352bf4aa-363d-5062-913c-b9933bf43891', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'Vem, ó Senhor, com o Teu povo caminhar', 'Fátima de Oliveira e Pe. José Weber', 'G', 'Tom: G

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 1:
            D7                                       G
A boa nova proclamai com alegria
                      Em                                          D7
Deus vem a nós, ele nos salva e nos recria
           Am                                   D7
E o deserto vai florir e se alegrar
                Am                 D7                    G
Da terra seca, flores, frutos vão brotar (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 2:
                    D7                                     G
Eis nosso Deus, e Ele vem para salvar
                 Em                                         D7
Com sua força vamos juntos caminhar
            Am                                           D7
E construir um mundo novo e libertado
          Am                    D7                  G
do egoísmo, da injustiça e do pecado (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 3:
                  D7                                        G
Uma voz clama no deserto com vigor:
                 Em                                        D7
preparai hoje os caminhos do Senhor
                Am                                       D7
Tirai do mundo a violência e ambição
                       Am                  D7                         G
que não nos deixa ver no outro o nosso irmão (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 4:
          D7                                                 G
Distribuí os vossos bens com igualdade,
                 Em                                   D7
fazei na terra germinar fraternidade
                   Am                                         D7
O Deus da vida marchará com o seu povo
                     Am              D7                       G
e homens novos viverão um mundo novo (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)

Estrofe 5:
                    D7                                          G
Vem, ó Senhor, ouve o clamor de tua gente
                  Em                                                 D7
que luta e sofre, porém crê que estás presente
                Am                                   D7
Não abandones o teu povo Deus fiel
                      Am                         D7                 G
porque teu nome é Deus conosco, Emanuel (2x)

Refrão:
G                   Em                     E7               Am
Vem, ó Senhor, com o teu povo caminhar
                       D7                                                 G
Teu corpo e sangue, vida e força vem nos dar (2x)', 'https://www.youtube.com/watch?v=owToYKM5if4', 'Músicas de Missa — descrição do vídeo no YouTube', 'https://www.youtube.com/watch?v=owToYKM5if4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4af7ec68-2013-5eef-8950-7afc1394de19', '352bf4aa-363d-5062-913c-b9933bf43891', 'comunhao', 9, 'e4bcd5cd-bcec-54f8-995a-c5e85ae76d5c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4ed2f62c-0d49-52a9-9026-5d66da1bfc57', '352bf4aa-363d-5062-913c-b9933bf43891', 'comunhao', 10, '6aaa227a-4394-5d02-9dc8-388f0f9c04fe', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Dizei, Gritai aos Corações Desanimados', 'Reginaldo Veloso', 'Bm', 'Tom: Bm

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 1]
Bm       F#m Bm             F#m      Bm
LOUVA, JERUSALÉM, LOUVA O SENHOR TEU DEUS:
            F#m  Bm    D       E   F#m
TUAS PORTAS REFORÇOU E OS TEUS ABENÇOOU.
Bm     E      Bm    Em       F#m    Bm    A  Bm
TE CUMULOU DE PAZ E O PÃO DO CÉU TE TRAZ.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 2]
Bm    F#m      Bm           F#m     Bm
SUA PALAVRA, ENVIA, CORRE VELOZ SUA VOZ.
         F#m     Bm   D        E         F#m
DA NÉVOA DESCE O VÉU, UNINDO A TERRA E O CÉU.
Bm        E     Bm       Em      F#m     Bm     A  Bm
AS NUVENS SE DESMANCHAM, O VENTO SOPRA E AVANÇA.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 3]
Bm      F#m     Bm       F#m  Bm
AO POVO REVELOU PALAVRAS DE  AMOR.
      F#m     Bm    D      E     F#m
A SUA LEI NOS DEU E O MANDAMENTO SEU.
Bm          E    Bm    Em    F#m  Bm   A  Bm
COM NINGUÉM FEZ ASSIM, AMOU ATÉ O FIM.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 4]
Bm       F#m   Bm             F#m   Bm
A VIRGEM MÃE SERÁ, UM FILHO À LUZ DARÁ;
           F#m Bm  D       E       F#m
SEU NOME: EMANUEL "CONOSCO DEUS DO CÉU".
Bm       E    Bm  Em      F#m  Bm   A  Bm
O MAL DESPREZARÁ, O BEM ESCOLHERÁ.

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!

[Estrofe 5]
Bm        F#m    Bm             F#m     Bm
AO PAI DO CÉU LOUVEMOS E AO QUE VEM, CANTEMOS.
       F#m     Bm   D       E    F#m
E AO DIVINO, ENTÃO, A NOSSA LOUVAÇÃO!
Bm           E      Bm    Em     F#m  Bm   A  Bm
OS TRÊS, QUE SÃO UM DEUS, EXALTE POVO SEU!

[Refrão]
Bm  Em      Bm   Em    Bm
DIZEI, GRITAI AOS CORAÇÕES DESANIMADOS:
Em         Bm            F#                 Bm
NÃO TENHAM MEDO! CRIEM CORAGEM, QUE DEUS JÁ VEM!
          Em           Bm    Em      Bm
DEUS DE VOCÊS, ELE VEM VINDO PARA JULGAR.
               A       D     F#m      Bm   G A
DIVINO PRÊMIO, CONSIGO TRAZ, VEM LIBERTAR!', 'https://www.youtube.com/watch?v=astbtjPf3O8', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/1479-dizei-gritai-aos-coracoes-3-domingo-do-advento-ano-a', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cdfaf97b-3298-54cd-a7df-5f33b79ab8c8', '352bf4aa-363d-5062-913c-b9933bf43891', 'comunhao', 11, 'f9f1b671-7ace-57d8-8892-3b0b5f0d93ce', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('366fbabc-3187-5fe8-8bf0-aa4ae6727f6f', '352bf4aa-363d-5062-913c-b9933bf43891', 'pos-comunhao', 12, '6c638243-b688-5f01-afa3-23392056ec27', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7085145b-d6e3-5e5e-8c4e-e90c038ff946', '352bf4aa-363d-5062-913c-b9933bf43891', 'pos-comunhao', 13, 'd45de58c-cb77-58eb-b0d0-164f7db3968f', 'Dm', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e005a9b4-6be9-5007-87e4-d14b43f456e8', 'Criai em Mim um Coração que Seja Puro', 'Carlos Tocco e Paulinho de Jesus (Canção Nova)', 'C', 'Tom: C
[Intro] A9  Am  A4  Am  Dm7  D9(7)  A4/D  Am/D  G4  G5  Dm/G  C5  C  Bm7  E7

A9            Am               Dm7             Dm7/C
Criai em mim um coração que seja puro
G4              G                C     Bm7  E7
Dai-me de novo um espírito  decidido
A9            Am               Dm7             Dm7/C
Ó Senhor, não me afasteis de Vossa face
G4          G                    C       G4          G
Nem retireis de mim o vosso Santo Espírito

   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro
   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro

A9              Am           Dm7          Dm7/C
Dai-me de novo a alegria de ser salvo
G4           G                         C     Bm7  E7
E confirmai-me com um espírito generoso
A9        Am             Dm7                 Dm7/C
Ensinarei vosso caminho aos transviados
G4        G                C        G4    G
E para vós se voltarão os pecadores

   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro
   C           Em7             Dm7            G4  G
Criai em mim um coração que seja  puro

       Am              A4          Bm7  E7
Da morte como pena libertai-me
    G4                   G               C         C5
E minha língua exaltará vossa justiça
F9               F                   C/E
Abre meus lábios, ó Senhor
               Dm               Dm7/C        G4  G  E
E minha boca anunciará vosso louvor!

[Solo] A9  Am  A4  Am  Dm7  D9(7)  A4/D  Am/D  G4  G5  Dm/G  C5  C  Bm7  E7
A9  D4  Dm  D5(9)  D5  Am/D  G4  G  G6  G7 C5  C  G  G9  G

  C5           Em             Dm7              G4  G
Criai em mim um coração que seja  puro
  C5           Em             Dm7              G4  G
Criai em mim um coração que seja  puro

[Final] C5  C  C9  C  C5', 'https://www.youtube.com/watch?v=3OcXKArnJJ4', 'YouTube — descrição do vídeo (Canção Nova)', 'https://www.youtube.com/watch?v=3OcXKArnJJ4', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('248dce5c-5e60-5ebe-927d-6a62a3dbe8fc', '352bf4aa-363d-5062-913c-b9933bf43891', 'pos-comunhao', 14, 'e005a9b4-6be9-5007-87e4-d14b43f456e8', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'Ó vem, ó vem, Emanuel', 'D.R.', 'E', 'Tom: E

A               E               F#m
Ó vem, ó vem, Emanuel!
A            B7                 E
És esperança de Israel!
Bm              A               E
Promessa de libertação,
B7                                     E
Vem nos trazer a salvação.
                        A
Refrão: Dai glória a Deus,
       Bm           C#m  F#m
Louvai, povo fiel.
                 E                    A       E
Virá em breve o Emanuel! (2x)

A               E                 F#m
2. Ó vem aqui nos animar,
A                 B7                   E
As nossas vidas despertar.
Bm                     A                       E
Dispersas as sombras do temor,
B7                                           E
Vem pra teu povo, ó Salvador.

Refrão: Dai glória a Deus, louvai, povo fiel. Virá em breve o Emanuel! (2x)

A                E                 F#m
3. Ó vem, Rebento de Jessé,
A                   B7                     E
e aos filhos teus renova a fé.
Bm                 A                    E
Que possam o mal dominar
B7                                 E
e sobre a morte triunfar.

Refrão: Dai glória a Deus, louvai, povo fiel. Virá em breve o Emanuel! (2x)

A                 E                   F#m
4. Vem, esperança das nações,
A                  B7                 E
habita em nossos corações.
Bm           A                     E
Toda discórdia se desfaz.
B7                                      E
Tu és, Senhor, o Rei da paz!

Refrão: Dai glória a Deus, louvai, povo fiel. Virá em breve o Emanuel! (2x)', 'https://www.youtube.com/watch?v=7qNo4oh6NLc', 'Cantos Litúrgicos', 'https://www.cantosliturgicos.com.br/2026/12/07/o-vem-o-vem-emanuel/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('28829774-edb1-5afb-9a23-839b71428d0a', '352bf4aa-363d-5062-913c-b9933bf43891', 'final', 15, '6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0d2a7852-93b2-509f-a385-20d0cb718969', 'Eis o Tempo de Conversão', 'Pe. José Weber', 'D', 'Tom: D
[Intro] D  G  A7  D
        Bm  Em7  A7  D
        D7  G  G/A  D9/F#
        Bm  A7(4/9)  A7(9)  D

[Refrão]
D/F#   Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D
Eis o dia da salvação
D/F#       G      A/G      D/F#
Ao Pai voltemos, juntos andemos
Bm     Em7      A7    D
Eis o tempo de conversão!
D/F#   Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D
Eis o dia da salvação
D/F#       G      A/G      D/F#
Ao Pai voltemos, juntos andemos
Bm     Em7      A7    D
Eis o tempo de conversão!

[Primeira Parte]
      D/F#         Am
Os caminhos do Senhor
     B7            Em
São verdade, são amor
     Em/D         A/C#
Dirigi os passos meus
          A          D
Em vós espero, ó Senhor!
      D/F#         Dm7
Ele guia ao bom caminho
        D#°           Em
Quem errou e quer voltar
       Em7         A/C#
Ele é bom, fiel e justo
     A              D
Ele busca e vem salvar

[Refrão]
D/F#   Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D
Eis o dia da salvação
 D/F#      G      A4       Bm
Ao Pai voltemos, juntos andemos
Bm/E   A4       A7     D
Eis o tempo de conversão!

[Segunda Parte]
     D/F#
Viverei com o Senhor
    B7          Em
Ele é o meu sustento
       Em7         A/C#
Eu confio, mesmo quando
       A              D
Minha dor não mais aguento
       D/F#          Cº
Tem valor aos olhos seus
        B7           Em
Meu sofrer e meu morrer
      Em/D        A/C#
Libertai o vosso servo
      A         D
E fazei-o reviver!

[Refrão]
D      Bm       A7    D
Eis o tempo de conversão
Bm     Em     A7   D/F#
Eis o dia da salvação
D7         G      Em       A
Ao Pai voltemos, juntos andemos
D      G        A7    D
Eis o tempo de conversão!', 'https://www.youtube.com/watch?v=oRXYKTxPSnw', 'Cifra Club', 'https://www.cifraclub.com.br/cnbb/eis-o-tempo-de-conversao/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5e527023-9251-51de-88de-28933f434f6b', '352bf4aa-363d-5062-913c-b9933bf43891', 'final', 16, '0d2a7852-93b2-509f-a385-20d0cb718969', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0799df17-40fe-5130-bacb-dce5b5424742', '352bf4aa-363d-5062-913c-b9933bf43891', 'final', 17, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '352bf4aa-363d-5062-913c-b9933bf43891'; -- deve dar 18

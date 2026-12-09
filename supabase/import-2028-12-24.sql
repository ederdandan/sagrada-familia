-- Repertório 2028-12-24 — 4º Domingo do Advento (roxo) — 18 músicas
-- Gerado de repertorio-2028/dezembro/2028-12-24.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('911f6464-e6fb-553b-aed0-f916289620a8', '2028-12-24', '19:00', '4º Domingo do Advento', 'roxo', '1ª Leitura: Is 7,10-14 · Salmo: Sl 23(24) — refrão: O rei da glória é o Senhor onipotente; abri as portas para que ele possa entrar! · 2ª Leitura: Rm 1,1-7 · Evangelho: Mt 1,18-24') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'Céus, deixai cair o orvalho', 'Ruzye (Cantando Antífonas)', 'C', 'Tom: C

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!

  F                                G
1. Os céus proclamam a glória do Senhor,
       F                       G
E o firmamento, a obra de suas mãos;

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!

  F                               G
2. O dia ao dia transmite esta mensagem,
F                              G
A noite à noite publica esta notícia.

C              G      Am    A
Céus, deixai cair o orvalho,
Dm          F     G
Nuvens, chovei o justo;
C    G    Am
Abra-se a terra,
  F       G    C
E brote o Salvador!', 'https://www.youtube.com/watch?v=0Ry646bweMQ', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1173-ceus-deixai-cair-o-orvalho-advento', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ce5c03fe-427e-5d75-9005-409e36c4b3b4', '911f6464-e6fb-553b-aed0-f916289620a8', 'entrada', 0, '5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('7b818130-37ed-5d27-9937-64a9fe1aa4e3', 'Das alturas orvalhem os céus', 'Reginaldo Veloso', 'Am', 'Tom: Am

Intro: Bm7(5-)  E7  Am

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7             E7
E germine o Deus Salvador
      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
1. Foste amigo, antigamente
        F   G     Am7  A/C#
Desta terra que amaste,
Dm7     Bm7(5-)  Am
Deste povo que escolheste;
B7         E7
Sua sorte melhoraste,
Dm7     Bm7(5-)  Am
Perdoaste seus pecados,
Bm7(5-)  E7     Am
Tua ira acalmaste.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
2. Escutemos suas palavras,
        F   G     Am7  A/C#
É de paz que vai falar;
Dm7     Bm7(5-)  Am
Paz ao povo, a seus fiéis,
B7         E7
A quem dele se achegar.
Dm7     Bm7(5-)  Am
Está perto a salvação
Bm7(5-)  E7     Am
E a glória vai voltar.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
3. Eis: amor, fidelidade
        F   G     Am7  A/C#
Vão unidos se encontrar;
Dm7     Bm7(5-)  Am
Bem assim, justiça e paz
B7         E7
Vão beijar-se e se abraçar.
Dm7     Bm7(5-)  Am
Vai brotar fidelidade
Bm7(5-)  E7     Am
E a justiça se mostrar.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador

      Am7      G   Am7
4. E virão os benefícios
        F   G     Am7  A/C#
Do Senhor a abençoar,
Dm7     Bm7(5-)  Am
E os frutos de amor
B7         E7
Desta terra vão brotar.
Dm7     Bm7(5-)  Am
A justiça diante dele
Bm7(5-)  E7     Am
E a paz o seguirá.

      Am      E7/B      Am
Das alturas orvalhem os céus
       Dm7         E7      Am7
E as nuvens, que chovam justiça
    Bm7(5-)    E7      Am7
Que a terra se abra ao amor
      B7     E7       Am
E germine o Deus Salvador', 'https://www.youtube.com/watch?v=y45hWHf6CsI', 'Cifra Club', 'https://www.cifraclub.com.br/reginaldo-veloso/das-alturas-orvalhem-os-ceus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fbe09e51-f5a0-5491-a20a-85b53c1bf5cd', '911f6464-e6fb-553b-aed0-f916289620a8', 'entrada', 1, '7b818130-37ed-5d27-9937-64a9fe1aa4e3', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9c8daf21-fdfb-5dac-93a0-1fd2589b35be', 'Que Germine o Salvador', 'Pe. Silvio Milanez', 'D', 'Tom: D

      D        G      D
O Senhor está pra chegar
       Bm7      A7    D
Já se cumpre a profecia
         D      G    D
E o seu reino então será
  Bm7      A7    D D7
Liberdade e alegria
        G     A9    F#m  Bm
E as nações enfim recebem
     Em    A9   D
Salvação a cada dia
      A9      A7         D
Das alturas orvalhem os céus
       A9         A7         D  D7
E das nuvens que chova a justiça!
      G         A9      F#m Bm
Que a terra se abra ao amor
     Em     A9         D  A7
E germine o Deus Salvador

        D    G     D
Vem de novo restaurar-nos
       Bm7   A7    D
De que lado estarás?
     D      A7    D
Indignado contra nós?
    Bm7  A7     D D7
E a vida não darás?
      G    A9  F#m Bm
Salvação e alegria
      Em       A9     D
Outra vez não nos trará?
      A9      A7         D
Das alturas orvalhem os céus
       A9         A7         D  D7
E das nuvens que chova a justiça!
      G         A9      F#m Bm
Que a terra se abra ao amor
     Em     A9         D  A7
E germine o Deus salvador

     D     G     D
Escutemos sua palavra
     Bm7     A7     D
É de paz que vai falar
        D          A7    D
Paz ao povo e aos seus fiéis
    Bm7    A7   D  D7
A quem dele se achegar
      G       A7  F#m Bm
Está perto a salvação
     Em     A7    D
E a glória vai voltar

      A9      A7         D
Das alturas orvalhem os céus
       A9         A7         D  D7
E das nuvens que chova a justiça!
      G         A9      F#m Bm
Que a terra se abra ao amor
     Em     A9         D  A7
E germine o Deus Salvador', 'https://www.youtube.com/watch?v=wMZAX2ykzpQ', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/que-germine-o-salvador/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('599f1adf-3396-5a31-8f5e-a8b12cfca0c6', '911f6464-e6fb-553b-aed0-f916289620a8', 'entrada', 2, '9c8daf21-fdfb-5dac-93a0-1fd2589b35be', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7af04993-af61-5010-ba79-85801fdaabd4', '911f6464-e6fb-553b-aed0-f916289620a8', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('260a9063-3a85-51b0-b60e-3624f4851a9a', '911f6464-e6fb-553b-aed0-f916289620a8', 'oferendas', 4, '38ace66e-dc7c-5624-acf9-31a0841705b5', 'C', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0802aac5-1aa4-5dd6-8d76-8fbf58d39c1b', '911f6464-e6fb-553b-aed0-f916289620a8', 'oferendas', 5, '090685b7-0154-557a-8fab-e31d6f311bc2', 'E', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('30ce5e26-ebd6-51f2-b681-7fb91a55dc91', '911f6464-e6fb-553b-aed0-f916289620a8', 'oferendas', 6, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5cc1d233-ec71-57f7-8d20-4a9c6254ff0e', '911f6464-e6fb-553b-aed0-f916289620a8', 'santo', 7, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('683acac2-b3e0-5d3c-8c59-2eb69cb986ee', '911f6464-e6fb-553b-aed0-f916289620a8', 'cordeiro', 8, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3ecb84a4-5b2e-5936-8bda-d1a334d9f31a', 'A Anunciação (4° Domingo do Advento)', 'Marcelo Oliveira', 'G', 'Tom: G

[Intro] Eb  F  G

G                   D/F#
O Anjo Gabriel foi enviado
    F                   C
À Galileia, para Nazaré
    Eb                      Bb
À virgem prometida em casamento
        F                    D  C/E  D/F#
A um homem cujo nome era José

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                       D/F#
Davi tinha José por descendente
   F                         C
Maria, assim a virgem se chamava
   Eb                            Bb
O anjo entrou onde ela estava e disse
   F                         D     C/E  D/F#
“Alegra-te, tu és cheia de graça!”

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                           D/F#
Maria perturbou-se com as palavras
   F                     C
“O que significava a saudação?”
    Eb                         Bb
“De ti virá, por graça do Altíssimo
   F                        D    C/E  D/F#
Aquele que do mundo é redenção!”

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                          D/F#
“E saibas que Isabel, tua parenta
   F                    C
Um filho na velhice concebeu
 Eb                               Bb
Já está no sexto mês a que era estéril
  F                           D   C/E  D/F#
Pois nada é impossível para Deus!”

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

G                           D/F#
Maria disse ao anjo, quando soube
     F                     C
Que iria ser a mãe do Salvador
 Eb                              Bb
Conforme tua palavra, em mim se faça
F                       D    C/E  D/F#
Está aqui a serva do Senhor!

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus

[Refrão]
G               A/G
O anjo disse a Maria
    C         D     G     G7     C
Tu vais conceber e dar à luz um filho
   G     Em    Am7  D    G
E lhe porás o nome de Jesus', 'https://www.youtube.com/watch?v=Bmoz1g-EYbY', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-oliveira-catolico/a-anunciacao-4-domingo-do-advento/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9b5d08d9-2448-5b71-b0ca-3f7be6c4f06b', '911f6464-e6fb-553b-aed0-f916289620a8', 'comunhao', 9, '3ecb84a4-5b2e-5936-8bda-d1a334d9f31a', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'Eu Não Sou Digno', 'Pe. Zezinho, SCJ', 'G', 'Tom: G
Intro: Am7 D7 C#º G
       E7 Am7 C G D7 G

G Am7 D7
EU NÃO SOU DIGNO, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNO
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA,
Dm7 G7 C C#º
PORQUE ÉS TÃO SANTO E EU PECADOR.
G Am D7 G
EU NEM ME ATREVO A TE PEDIR ESTE FAVOR

G Am7 D7
EU NÃO SOU DIGNA, Ó MEU SENHOR.
C G
EU NÃO SOU DIGNA
Am7 D7
DE QUE TU ENTRES, Ó MEU SENHOR.
C G
NA MINHA CASA.
Dm7 G7 C C#º
MEU CORAÇÃO É TÃO PECADOR
G Am D7 G
QUE NEM ME ATREVO A TE PEDIR ESTE FAVOR

D7 G
MAS SE DISSERES UMA PALAVRA,
D Am7 D7 G
A MINHA CASA SE TRANSFOR..MA....RÁ
D7 G
UMA PALAVRA É SUFICIENTE,
Am D7 G
SUAVEMENTE ELA NOS SALVARÁ.', 'https://www.youtube.com/watch?v=iY1Rddu_tj8', 'Conexão+', 'https://conexao-catolica.vercel.app/musicas/eu-nao-sou-digno', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4354c1cf-f9ca-5f41-a657-454185e21033', '911f6464-e6fb-553b-aed0-f916289620a8', 'comunhao', 10, '6219c1f2-32b0-5c9a-abc7-3ba8ce837729', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1e33464b-c0b9-5311-9a70-0f79c0496e36', '911f6464-e6fb-553b-aed0-f916289620a8', 'comunhao', 11, 'e8463048-cb9b-57d3-a3fe-df6c3cec10bd', 'Bm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2eb07ed3-1036-5772-9322-64f0856b09f9', 'Graças Te Dou', 'Kellen Cristine', 'E', 'Tom: E

Intro: B/C# C#m B/A A Bsus4

C#m                 G#m                   A
Senhor! Me ensina a ter um coração muito grato
B             A
Por toda vida Graças Te dou!
B                    A
Por morrer na cruz em meu lugar
B             A
Para me salvar Graças Te dou!
B                 A
Pelo Teu amor que tens por mim
B               A      B
Pela Tua Graça que não tem fim Senhor!

(Refrão)
E     A          E         B
Graças Te dou Senhor, pelo ar que respiro
C#m   A          E   B
Graças Te dou Senhor, pelo alimento
E     A          E      B
Graças Te dou Senhor, pela vida eterna
C#m   A          E     B
Graças Te dou Senhor, pelo Teu amor
A             E           B
Te dou Graças, pelas bênçãos recebidas (2x)
A                     E      B
Te dou Graças Senhor, pelo o que há vir

(Refrão, um tom acima)
F#    B          F#          C#
Graças Te dou Senhor, pelo ar que respiro
D#m   B          F#     C#
Graças Te dou Senhor, pelo alimento
D#m   B           F#      C#
Graças Te dou Senhor, pela vida eterna
D#m   B          F#   C#       B
Graças Te dou Senhor, pelo Teu amor por mim
F#        C#      B     (F#)
Pelo Teu amor por mim Senhor', '', 'Cifra Club', 'https://www.cifraclub.com.br/kellen-cristine/gracas-te-dou/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2867819e-68e3-558b-a9d9-4c243c865303', '911f6464-e6fb-553b-aed0-f916289620a8', 'pos-comunhao', 12, '2eb07ed3-1036-5772-9322-64f0856b09f9', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('abf5f466-870c-58bd-9f2f-0f4fad36c8e6', '911f6464-e6fb-553b-aed0-f916289620a8', 'pos-comunhao', 13, '6c638243-b688-5f01-afa3-23392056ec27', 'Am', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ab1f31a3-dc27-5651-a3b7-cf0319ceb123', '911f6464-e6fb-553b-aed0-f916289620a8', 'pos-comunhao', 14, 'e005a9b4-6be9-5007-87e4-d14b43f456e8', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ea9dcc4a-0ba6-5fb5-9bdc-28b57bf2f52e', '911f6464-e6fb-553b-aed0-f916289620a8', 'final', 15, '0d2a7852-93b2-509f-a385-20d0cb718969', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('610c3da8-ab7c-5cb3-a08b-85d1cc63b7e8', '911f6464-e6fb-553b-aed0-f916289620a8', 'final', 16, 'a3ec8474-edc2-550f-ab2f-ec987fdcb1e5', 'A', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7c19f19-e1cb-5306-a381-aeb7326f5713', '911f6464-e6fb-553b-aed0-f916289620a8', 'final', 17, 'f7b7a6d4-b664-5351-8e4e-3181f782ec13', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '911f6464-e6fb-553b-aed0-f916289620a8'; -- deve dar 18

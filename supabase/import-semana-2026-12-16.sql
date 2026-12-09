-- Semana de exemplo 2026-12-16 — 4ª feira da 3ª Semana do Advento (roxo) — 8 músicas
-- Gerado de repertorio-semana-exemplo/json/2026-12-16.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('11bdf9de-9e60-5bf6-b727-c6c64388bfe3', '2026-12-16', '19:00', '4ª feira da 3ª Semana do Advento', 'roxo', '1ª Leitura: Is 45,6-8.18.21-25 · Salmo: Sl 84(85) — refrão: Que os céus lá do alto derramem o orvalho, que chova das nuvens o justo esperado! · Evangelho: Lc 7,19-23') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f9a0d0bb-1279-57e1-960c-c6773fa6144a', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'entrada', 0, '7b818130-37ed-5d27-9937-64a9fe1aa4e3', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a6ff8709-9d3f-5a40-9679-b868e47a9745', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'ato-penitencial', 1, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'É Dom de Amor', 'João de Araújo (letra) / Ir. Míria T. Kolling (música)', 'Am', 'Tom: Am

[Intro] Dm  Am  E7  Am  A7

      Am                  Dm
1. Do céu vai descer o cordeiro!
  E         E7        Am
É dom, puro dom, salvação!
     Am       A7        Dm
No altar do penhor verdadeiro
   Am        E7      A   E7
Também vamos ser oblação

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

      Am                   Dm
2. Na terra já brota a esperança
    E        E7         Am
E a graça de deus vem dizer
      Am      A7      Dm
Que o povo da nova aliança
   Am     E7        A    E7
Também oferenda vai ser

[Refrão]
A      F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am  E7 Am
Mais que fruto é dom de amor!

     Am                  Dm
3. Irmãos na fé viva exultante
   E        E7         Am
Partilham o pão sempre mais
   Am        A7        Dm
E campos já mais verdejantes
   Am        E7        A    E7
Também já se tornam trigais!

[Refrão]
A       F#m         C#m
Eis, Senhor, a tua vinha
D                     A    A7
Frutos mil te traz, Senhor
Dm                 A     F#m
Mas teu povo que caminha
         Bm      E7      Am
Mais que fruto é dom de amor!', 'https://www.youtube.com/watch?v=UR4RUO7ez-8', 'Cifra Club', 'https://www.cifraclub.com.br/coral-palestrina/e-dom-de-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('87d955fa-0811-5c1d-8469-3a812de17556', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'oferendas', 2, 'b7bc4235-e87e-5db1-8b47-73c12e6ec79a', 'Am', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('12728843-1571-5630-92a0-5f88e860d70f', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'santo', 3, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ebb87f45-6a83-5708-926a-578e452b710b', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'cordeiro', 4, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'És Tu o Messias', 'Pe. José Weber (José Henrique Weber)', 'Bm', 'Tom: Bm

[Intro] Bm  G7M  F#7  Bm

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 1]
D            G       A
Por que os povos agitados se revoltam?
D            Bm          A
Por que tramam as nações projetos vãos?
D            G       A
Por que os reis de toda terra se reúnem
Bm         A7          D
Contra o Deus onipotente e o seu Ungido?

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 2]
D            G       A
"Vamos quebrar suas correntes", dizem eles,
D            Bm          A
"E lançar longe de nós o seu domínio!"
D            G       A
Ri-se deles o que mora lá nos céus;
Bm         A7          D
Zomba deles o Senhor onipotente.

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 3]
D            G       A
Ele, então, em sua ira os ameaça,
D            Bm          A
E em seu furor os faz tremer, quando lhes diz:
D            G       A
"Fui eu mesmo que escolhi este meu Rei,
Bm         A7          D
E em Sião, meu monte santo, o consagrei!"

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 4]
D            G       A
Foi assim que me falou o Senhor Deus:
D            Bm          A
"Tu és meu Filho, e eu hoje te gerei!
D            G       A
Podes pedir-me, e em resposta eu te darei
Bm         A7          D
Por tua herança os povos todos e as nações."

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?

[Estrofe 5]
D            G       A
E agora, poderosos, entendei;
D            Bm          A
Soberanos, aprendei esta lição:
D            G       A
Com temor servi a Deus, rendei-lhe glória
Bm         A7          D
E prestai-lhe homenagem com respeito!

[Refrão]
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?
Bm      F#m     A       Em  Bm
És tu o Messias que deve chegar
     F#           Bm
Ou é outro o esperado?', 'https://www.youtube.com/watch?v=6NhD1Z6WIN4', 'Cantos Litúrgicos', 'https://www.cantosliturgicos.com.br/2026/12/02/es-tu-o-messias-coro-paulus/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8eb1f4cb-d95d-5107-8497-2047bacfb038', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'comunhao', 5, 'b0684339-9e6e-58c8-bc80-d1427ce6cb56', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('fcf5a115-8ca4-5a5b-bd01-5ddea3b2227c', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'pos-comunhao', 6, 'd45de58c-cb77-58eb-b0d0-164f7db3968f', 'Dm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4c9cb027-ab12-514e-bda3-26a6d322bec1', 'Maria de Nazaré', 'Padre Zezinho', 'E', 'Tom: E

    E        A       B7        E
1-Maria de Nazaré, Maria me cativou.
                       A    B7               E
Fez mais forte a minha fé, e por filho me adotou
 E7                 A
Às vezes eu paro e fico a pensar.
 B7                E
E sem perceber me vejo a rezar
  C#m            F#m
E meu coração se põe a cantar.
B7                 E
Para a virgem de Nazaré
  E7             A
Menina que Deus amou e escolheu.
   B                        E
Pra mãe de Jesus o filho de Deus
  C#m               F#m
Maria que o povo inteiro elegeu.
   B              E
Senhora e mãe do céu.
 E    B     B7   E    E7     A    B       E
Ave Maria, Ave Maria, Ave Maria, Mãe de Jesus
    E                 A     B7            E
2- Maria que eu quero bem, Maria do puro amor.
               A         B7             E
Igual a você ninguém Mãe pura do meu Senhor
   E7                  A
Em cada mulher que a terra criou
    B7            E
Um traço de Deus Maria deixou.
   C#m           F#m
Um sonho de mãe Maria plantou,
   B7                E
Pro mundo encontrar a paz.
  E7              A           B7             E
Maria que fez o Cristo falar Maria que fez Jesus caminhar
 C#m         F#m                  B7           E
Maria que só viveu pra seu Deus  Maria do povo meu', 'https://www.youtube.com/watch?v=odo3QEDVCFA', 'O Canto na Missa – Blog do Jura (folhetosdecanto.com)', 'https://www.folhetosdecanto.com/2014/10/maria-nazare-cativou-forte-fe.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e2b91b7a-ef5d-5a01-8feb-72cd9fbd50f5', '11bdf9de-9e60-5bf6-b727-c6c64388bfe3', 'final', 7, '4c9cb027-ab12-514e-bda3-26a6d322bec1', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '11bdf9de-9e60-5bf6-b727-c6c64388bfe3'; -- deve dar 8

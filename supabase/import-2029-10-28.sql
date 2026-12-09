-- Repertório 2029-10-28 — 30º Domingo do Tempo Comum (verde) — 19 músicas
-- Gerado de repertorio-2029/outubro/2029-10-28.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('3f455c03-0110-5822-8bf1-c0b3b7a1436c', '2029-10-28', '19:00', '30º Domingo do Tempo Comum', 'verde', '1ª Leitura: Ex 22,20-26 · Salmo: Sl 17(18) — refrão: Eu vos amo, ó Senhor, sois minha força e salvação. · 2ª Leitura: 1Ts 1,5-10 · Evangelho: Mt 22,34-40') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('248dd978-4bec-5bab-8c34-6927ceef3780', 'Deus é Amor', 'Pe. Ezequiel Dal Pozzo', 'E', 'Tom: E

[Intro] E  A  B7  E  C#m  F#m  B7  E  B7  E  B7

         E    B7        E
Em cada passo, no meu caminhar
         A           C#m                B7
Sei que Deus em seu amor irá me acompanhar
       B7          E   B/D# C#m
Nele espero, nele quero ficar.
    F#m                    A          B7
Sua luz é como o sol, que não se apagará.
E quem ama essa luz refletirá.

  E                A        C#m          B7
Deus é amor e quem ama permanece em seu amor.
 B7              E    B/D# C#m
Mesmo o mais distante coração,
    F#m             B7         E   B7
Se abrindo a esse amor renascerá.

 E            B7
Como a chuva cai
       A             E
E não passa sem dar vida ao chão.
             A             B7                     E
Quero ser sinal daquele grande coração que me criou.

 E             A             E
Quero compreender cada vez mais,
      A           E           B7
O mistério que envolve cada coisa.
        A              B7            E   B/D#  C#m
Para em tudo ver a presença e a grandeza do amor,
          F#m  B7               E  B7
Que me formou, que me projetou

 E            B7
Repartir os dons
            A             E           B7
Com as pessoas, as quais Deus me confiar.
       E             A               B7
Gritar alto: Deus é amor, sem me cansar de anunciar
               E
A Ele testemunhar.
              A            E
Ajudar as pessoas a descobrir,
     A               E                  B7
O sentido que está além e por trás das coisas.
       A           B7           E   B/D#  C#m
Somos feitos para juntos construirmos a união.
           F#m  B7
Somos comunhão.
               E  B7
Somos todos irmãos.', '', 'Música Católica', 'https://www.musicacatolica.com.br/padreezequieldalpozzo/cifra/padre-ezequiel-dal-pozzo-deus-amor/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7024aa23-9b17-5c44-86f7-bae9361cd959', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'entrada', 0, '248dd978-4bec-5bab-8c34-6927ceef3780', 'E', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bc391f07-509d-5680-bc7f-36ca93042bd0', 'Amai-vos', 'Marcos Pavan', 'G', 'Tom: G

[Intro] G  C  Am  D  G  C  Am  D

[Refrão] (2x)
  G                             C                  Am
Amai-vos uns aos outros eis o novo mandamento  Amai-vos uns
             D                  G                    C  Am
Aos outros sem ressentimento Amai-vos uns aos outros      e
        D
Sejam felizes

            C              D          G           Em
Que seja assim no meio de vós amor comum sem intenção amar
  C                Am                D              C
Amar a quem te acompanha e te quer feliz  Também assim aqui e
  D            G           Em        C               Am
Agora abrir o coração perdoar amar amar a quem te magoa e ter
        D
Quer infeliz

(Refrão)

[Solo] C  D  G  Em  C  Am  D  G', '', 'Cifra Club', 'https://www.cifraclub.com.br/marcos-pavan/amai-vos/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('88058ff2-bbf3-5979-a629-8d23dc233062', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'entrada', 1, 'bc391f07-509d-5680-bc7f-36ca93042bd0', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0278f711-89a8-5393-92e0-44e5c415e2cc', 'Cantai ao Senhor um Cântico Novo', 'Pe. Jonas Abib', 'Gm', 'Tom: Gm
[Intro] Gm  Dm  A7  Dm

[Estrofe 1]
Dm             A7
Cantai ao Senhor um cântico novo
Dm
Cantai ao Senhor um cântico novo
D7             Gm
Cantai ao Senhor um cântico novo
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 2]
Dm             A7
Porque Ele fez, Ele faz maravilhas
Dm
Porque Ele fez, Ele faz maravilhas
D7             Gm
Porque Ele fez, Ele faz maravilhas
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 3]
Dm             A7
É Ele quem dá o Espírito Santo!
Dm
É Ele quem dá o Espírito Santo!
D7             Gm
É Ele quem dá o Espírito Santo!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 4]
Dm             A7
Jesus é o Senhor! Amém Aleluia!
Dm
Jesus é o Senhor! Amém Aleluia!
D7             Gm
Jesus é o Senhor! Amém Aleluia!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 5]
Dm             A7
Louvai o Senhor! Amém Aleluia!
Dm
Louvai o Senhor! Amém Aleluia!
D7             Gm
Louvai o Senhor! Amém Aleluia!
Dm             A7        Dm
Louvai o Senhor! Louvai o Senhor!
Dm             A7        Dm        A7        Dm
Louvai o Senhor! Louvai o Senhor!', 'https://www.youtube.com/watch?v=R1_smH9qX7o', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1560-cantai-ao-senhor-um-cantico-novo-pe-jonas-abib', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9b29fc9e-8389-5d85-9751-8cf63f76860f', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'entrada', 2, '0278f711-89a8-5393-92e0-44e5c415e2cc', 'Gm', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('01bf625e-0d9c-5467-915e-3282e5becb84', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'ato-penitencial', 3, '37425b2b-96eb-5c57-bc4b-070e4d7db9af', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d0b5ac85-8a0d-574c-85d5-8e814a0284ed', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'gloria', 4, '87ba10dc-6a30-5456-9dfe-be5e92ea95fb', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9bf86afa-bcc8-5bf2-997a-24c2183524f0', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'oferendas', 5, '210f3b93-f0ca-5193-83c6-15feb9713a7c', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4a2238ec-f448-5952-967f-94c20c6bccb4', 'Nossa Oferta de Amor', 'Comunidade Católica Shalom', 'D', 'Tom: D

[Intro] Bm G/B   D A/C#   Bm G/B   D A/C#   Em   D/F#   G

 D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A     Em   D/F#   G
Como o grão de trigo cai e morre para frutificar

 D              A              G
Dons que se consagram neste altar
    D           A       G
O Eterno vem o tempo tocar
     Bm         G       D         A    Em
Sacrifício de amor que sempre se renovará
          D/F#              G                  A   A#°
Como no Altar da Cruz, o milagre da vida se fará

[Refrão]
     Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G         D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)

    Bm   G   D    A      Bm   G   D  A/C#   Em   D/F#   G
De amo...o...o...or, de amo...o...o...or

[Refrão]
     Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G         D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)

    Bm  G   D  A/C#    Bm  G    D   A
De amor (Ô...Ô...Ô) de amor (Ô....Ô...Ô)
     Bm G   D  A/C#     Bm G   D   A   Em   D/F#   G
De amor (Ô...Ô...Ô) de amor (Ô...Ô...Ô)

[Final] Em   D/F#   G', 'https://www.youtube.com/watch?v=JRq3SiX2yt0', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/missionario-shalom-nossa-oferta-de-amor.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1111ec15-1ae7-5ed8-9c3a-9f7164d30eb2', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'oferendas', 6, '4a2238ec-f448-5952-967f-94c20c6bccb4', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f24fa452-0d0c-57c2-819d-16fbfc21f7b9', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'oferendas', 7, 'd70878f2-cd5c-5b22-8695-c692b0ce0e1c', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b77300da-165f-5a6d-a5d8-1fa1d302266a', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'santo', 8, 'f8eb5750-4dd9-5422-a19a-65985bbcb6c5', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('55497277-3196-562b-9d8c-62538845ef90', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'cordeiro', 9, '9235f466-66c8-5d61-8dc7-5318913dfbc1', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c50dbd91-2d7c-5921-a312-93d8c3f3b867', 'Como o Pai Me Amou', 'José Miguel Cubeles', 'D', 'Tom: D

[Refrão]
C        Em       Am
Como o Pai me amou,
F        Dm       G
eu vos tenho amado.
C        G        Am
Permanecei no meu amor,
F        G        C
permanecei no meu amor.

[Estrofe 1]
Am       Em
Se guardarem minhas palavras
F        G        C
e se amarem como irmãos,
Em       Am
partilharão com alegria
F        Dm       G
o dom da fraternidade.

[Estrofe 2]
Se fizerem o que vos mando
e se amarem a verdade,
frutos dareis em abundância,
meu amor manifestar-se-á.

[Estrofe 3]
Não vereis amor tão grande
como aquele que vos dei.
Por vós darei a minha vida,
amai-vos como Eu vos amei.

[Estrofe 4]
Se forem firmes no caminho,
seguindo sempre a verdade,
partilharão meu pleno gozo,
de amar como o Pai me amou.

[Refrão]
C        Em       Am
Como o Pai me amou,
F        Dm       G
eu vos tenho amado.
C        G        Am
Permanecei no meu amor,
F        G        C
permanecei no meu amor.', '', 'Cancioneiro MMaría (Yumpu)', 'https://www.yumpu.com/pt/document/view/12723298/mmaria-musicas-maravilhas-missao-mariamusicasinfo/43', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cbfecc1e-bfa6-5612-ad5a-d7ee3dddc5e9', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'comunhao', 10, 'c50dbd91-2d7c-5921-a312-93d8c3f3b867', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('77770172-69b3-50ec-9d46-5d7fafae0e97', 'Com Amor Eterno Eu Te Amei', 'Irmã Míria T. Kolling', 'Em', 'Tom: Em

Refrão:
Em              G                 B7    Em               C              B7
Com amor eterno eu te amei, dei a minha vida por amor
E7      Am               B7               Em
Agora, vai, também ama o teu irmão
Am     Em                 B7               Em
Agora, vai, também ama o teu irmão

Estrofe 1:
D7                                                    G
Já não somos servos, mas os teus amigos
Am                          Em              F#7        B7  Em
à tua mesa nos sentamos pra comermos deste pão

Estrofe 2:
D7                                                 G
Que nossa amizade se estenda a todos
Am                        Em              F#7     B7   Em
pois o Cristo nos ensina que o amor é dom total

Estrofe 3:
D7                                                G
Terá recompensa até um copo d''água
Am                        Em           F#7         B7  Em
O amor que é verdadeiro se traduz em gesto e vida

Estrofe 4:
D7                                             G
Cristo, partilhando sua graça e vida
Am                           Em          F#7      B7        Em
quer que, unidos, a vivamos sempre entre os irmãos

Estrofe 5:
D7                                                G
Se permanecermos no amor de Cristo
Am                        Em               F#7        B7 Em
viveremos sua mensagem de esperança e alegria

Estrofe 6:
D7                                      G
O pão da alegria nos alimentou
Am                          Em              F#7        B7    Em
que ele seja nossa força e nos sustente a caminhada', 'https://www.youtube.com/watch?v=S2VqnBbQ9Is', 'Cifra Club', 'https://www.cifraclub.com.br/irma-miria-t-kolling/com-amor-eterno-eu-te-amei/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ece2ff84-ccf0-56bf-8343-a8cd606e2b8c', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'comunhao', 11, '77770172-69b3-50ec-9d46-5d7fafae0e97', 'Em', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3b6a9804-ffa4-5071-92c4-42be953a5e65', 'Eu Sou o Pão da Vida', 'Padre Cícero Roberto Vieira', 'G', 'Tom: G
[Intro]
 G  Em  C9  D
 C9  D  G  C9

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G C9
Quem come deste pão, não morrerá
G    Em                   C9   D
Eu sou o amor de Deus revelado
            C9 D        G    Am Bm
Dou-me para que sejas curado

[Primeira Parte]
C9     D             G  Bm Em
Todo aquele que come deste pão
C9       D          G     Am Bm
E o que bebe deste cálice
C9   D      G  Bm  Em
Viverá para sempre
  C9    D         G   C9
E eu o ressuscitarei

[Refrão]
G    Em         C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G     Em                  C9   D
Eu sou o amor de Deus revelado
            C9 D        G     Am Bm
Dou-me para que sejas curado

[Segunda Parte]
C9     D             G   Bm Em
Todo aquele a qual o Pai atrair
  C9       D
Virá até mim
           G     D      Em  Em7
E eu me darei a ele no pão

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G     Em                  C9   D
Eu sou o amor de Deus revelado
            C9 D        G     Am Bm
Dou-me para que sejas curado

[Terceira Parte]
C9     D                G Bm Em
Todo aquele que vem até mim
C9      D        G    Am Bm
Não sentirá mais fome
C9     D               G Bm Em
Todo aquele que crê em mim
C9      D         G    C9
Não sentirá mais sede

[Refrão]
G      Em       C9   D
Eu sou o Pão da Vida
                C9  D         G  C9
Quem come deste pão, não morrerá
G    Em                   C9   D
Eu sou o amor de Deus revelado
            C9 D        G   C9  G
Dou-me para que sejas curado', '', 'Cifra Club', 'https://www.cifraclub.com.br/padre-cicero-roberto-vieira/eu-sou-o-pao-da-vida/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('3aa7b303-1bf1-51d8-bdcf-7d099f51e3ce', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'comunhao', 12, '3b6a9804-ffa4-5071-92c4-42be953a5e65', 'G', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('717fe022-0d9d-542a-bdbb-ca7e69301b01', 'Magnificat', 'Irmã Míria T. Kolling', 'D', 'Tom: D

[Refrão]
D           A/E     D/F# D
O Senhor fez em mim maravi---lhas,
  Am7   B7      Em Gm    D     A7      D
E santo é o seu no-me, e santo é o seu nome!
   G A7 D   Bm7   Em7 A7 D
Magnifi-cat!   Magnifi-cat!

[Estrofe 1]
       Bm         F#m       G   B7
Glorifica minha alma ao Senhor,
      Em       E7       G#º A7
De alegria eu exulto em Deus,
D          Am7 D7        G        Gm
Pois sobre mim quis derramar seu amor:
D        E7       A
Canto os louvores seus!

[Estrofe 2]
        Bm        F#m     G  B7
De sua serva ele viu a pobreza,
     Em     E7        G#º A7
E chamada serei de bendita,
D        Am7  D7    G      Gm
Feliz eu sou, amada pelo Senhor,
D          E7       A
Meu Deus e meu Salvador.

[Estrofe 3]
       Bm       F#m         G  B7
Seu amor para sempre se estende
      Em     E7           G#º A7
Sobre todos aqueles que o temem;
D       Am7  D7    G          Gm
É compaixão, misericórdia sem fim,
D        E7     A
Para com o povo seu!

[Estrofe 4]
     Bm        F#m        G  B7
Manifesta o poder do seu braço,
    Em        E7         G#º-A7
Orgulhosos, soberbos, dispersa,
D          Am7   D7         G        Gm
Derruba os maus, o humilde eleva aos céus:
D            E7      A
Senhor da história é Deus!

[Estrofe 5]
        Bm     F#m       G  B7
Deus sacia de bens os famintos,
       Em      E7        G#º A7
Mas despede os ricos sem nada;
D      Am7 D7       G        Gm
De coração acolhe o seu servidor,
D       E7          A
Fiel ao seu grande amor!

[Estrofe 6]
           Bm         F#m      G B7
Glória ao Deus dos pequenos e pobres,
       Em     E7      G#º A7
Que confiam a ele sua vida,
D          Am7 D7     G        Gm
Pois cumprirá sua promessa de paz,
D         E7     A
Por todas as gerações!

[Refrão]
D           A/E     D/F# D
O Senhor fez em mim maravi---lhas,
  Am7   B7      Em Gm    D     A7      D
E santo é o seu no-me, e santo é o seu nome!
   G A7 D   Bm7   Em7 A7 D
Magnifi-cat!   Magnifi-cat!', '', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/554-magnificat-irma-miria-kolling', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c62179fa-d7d9-5a26-b2b5-5418ba2f8e5e', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'pos-comunhao', 13, '717fe022-0d9d-542a-bdbb-ca7e69301b01', 'D', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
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
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2744c28b-f86f-561e-a4aa-2954a23c8741', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'pos-comunhao', 14, 'bb9b25ff-b48c-5d07-95a8-602126832be5', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('28ac643a-e6d3-5b23-9e5e-d7c490704eba', 'O Senhor É Meu Pastor (Salmo 23)', 'Chamados a Viver', 'D', 'Tom: D

Refrão:
D            G
O Senhor é meu pastor
A             D
Nada me faltará
Bm           Em
Me dá descanso junto as águas
A
Refrigera a alma
D            G
E me leva a repousar
A            D
Em pastos verdejantes
Bm         Em
E mantém na justiça
A              D
Por amor do seu nome
(Refrão 2x)

Estrofe 1:
G                                     A
E ainda que eu ande pelo vale da escuridão
D
Da morte
G                D
Eu não temerei mal nenhum
E                 A
Pois sempre estas comigo
D                  G
Bondade e misericórdia
A              D
Certamente me segurião
Bm         Em
E habitarei no Senhor
A           D
Para Sempre Amém', '', 'Cifra Club', 'https://www.cifraclub.com.br/chamados-a-viver/o-senhor--meu-pastor-salmo-23/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e860a46a-8f8b-58ea-9013-5ce37c34117d', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'pos-comunhao', 15, '28ac643a-e6d3-5b23-9e5e-d7c490704eba', 'D', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0d1a6af5-f511-56ab-b3c0-d11de32935c6', 'Ide Pelo Mundo', 'Pe. José Cândido da Silva', 'A', 'Tom: A

[Refrão]
A   E       A  E    A E       A  A7
  Ide  pelo mundo,  ide pelo mundo
        D   E         C#m  F#7
E anunciai,    e anunciai
      Bm       E        A
O Evangelho a toda criatura
A   E       A  E    A E       A  A7
  Ide  pelo mundo,  ide pelo mundo
        D   E         C#m  F#7
E anunciai,    e anunciai
      Bm       E        A
O Evangelho a toda criatura

[Estrofe 1]
 (E7)        A                   C#m  (F#7)
 1. Eu vós envio, servidores do Reino
         Bm      E                 A
Onde estiverdes    eu convosco estarei
(E7)          A                  C#m  (F#7)
     Eu vos envio, despojados de tudo
       Bm    E                A
Só levareis     a bagagem do amor

[Estrofe 2]
(E7)         A                 C#m  (F#7)
2.  Eu vos envio, promotores da paz
           Bm  E               A
Ministros sois   da reconciliação
(E7)          A                C#m   (F#7)
    Eu vos envio, mensageiros alegres
           Bm     E                 A
Quem encontrardes    tratareis com amor

[Estrofe 3]
 (E7)          A                  C#m  (F#7)
3.   Eu vos envio, testemunhas da vida
          Bm   E                A
Clamor supremo,  vocação universal
(E7)          A                   C#m   (F#7)
    Eu dou a todos vida plena e fecunda
          Bm    E                A
Sinais de morte   combatei, é o mal

[Estrofe 4]
 (E7)          A                   C#m  (F#7)
4.   Eu vos envio, construtores do amor
        Bm    E                   A
Fazei irmãos,   Deus é o Pai, proclamai
(E7)        A                 C#m  (F#7)
    Cidade viva, um só povo formai
        Bm     E                 A
Um só batismo,   só um Senhor adorai', '', 'Cifra Club', 'https://www.cifraclub.com.br/pe-jose-candido-da-silva/ide-pelo-mundo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('37dab3b5-8b8d-5313-b9cd-0359d133856e', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'final', 16, '0d1a6af5-f511-56ab-b3c0-d11de32935c6', 'A', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8f6d059f-4ffd-5c2c-a4a1-b721a90a9098', 'À Senhora Aparecida', 'Pe. Zezinho', 'G', 'Tom: G
[Intro] G  D7  G  D7   G

[Refrão]
G                       E               Am
Venho cantar meu canto, cheio de amor e vida
               D                                  G
Venho louvar aquela a quem chamo "Senhora de Aparecida"
G              E                 Am
Venho louvar Maria mãe do libertador
C              G               D              G
Venho louvar a virgem de cor morena, por seu amor
C              G               D              G   C  G  D7  G
Venho louvar a virgem de cor morena, por seu amor

[Estrofe 1]
G                                E             Am
Quero lembrar os fatos que aconteceram naquele dia
                    D                          G
Quando por entre as redes, aquela imagem aparecia
G                E                             Am
Vendo surgir das águas a tosca imagem de negra cor
C           G              D                 G
Agradeceram todos à mãe de Cristo por tanto amor
C           G              D                 G   C  G  D7  G
Agradeceram todos à mãe de Cristo por tanto amor

[Refrão]

[Estrofe 2]
 G                             E                Am
Quero entender o culto que começou, desde aquele dia
 D                                          G
Muitos não compreendem, dizendo ser uma idolatria
 G              E                             Am
Mas neste simbolismo daquela imagem, de negra cor
 C            G           D              G
Chega-se com Maria ao santuário do Salvador
 C            G           D              G  C G D7 G
Chega-se com Maria ao santuário do salvador

[Refrão]

[Estrofe 3]
G                                  E             Am
Torno a lembrar os fatos que agora tocam a tanta gente
                D                              G
Esta senhora humilde, de cor morena, se fez presente
G            E                                Am
Numa nação, aonde imperava a mancha da escravidão
C               G                  D                  G
Nossa senhora escura nos diz que o Cristo nos quer irmãos
C               G                  D                  G  C G D7 G
Nossa senhora escura nos diz que o Cristo nos quer irmãos

[Refrão]

[Estrofe 4]
G                                  E            Am
Hoje, que eu vejo gente voltar contente de aparecida
                 D                            G
Penso na minha igreja com os pequenos comprometida
G             E                             Am
Penso nas diferenças que ainda ferem o meu país
C                  G               D                G
Peço que a mãe do Cristo conduza o povo ao final feliz
C                  G               D                G  C G D7 G
Peço que a mãe do Cristo conduza o povo ao final feliz

[Refrão]

[Estrofe 5]
G                              E            Am
Hoje eu me fiz romeiro sem ilusão e sem utopia
              D                              G
Fui visitar a casa que construíram pra mãe Maria
G               E                            Am
E, no meu jeito simples de entender esta devoção
C                G                 D              G
Virgem morena eu disse: conduz meu povo à libertação
( C  G  D7  G  C  G )', 'https://www.youtube.com/watch?v=oxtflFnXPTk', 'Cifra Club', 'https://www.cifraclub.com.br/padre-zezinho/-senhora-aparecida/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6768b548-8d5b-56c1-ac16-1856a6069b20', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'final', 17, '8f6d059f-4ffd-5c2c-a4a1-b721a90a9098', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8704f379-152e-501d-8889-7ddcef422c33', 'Eu Creio Num Mundo Novo', 'Pe. Geraldo Pennock', 'E', 'Tom: E

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 1]
    B7             E           B7       E
Em toda pequena oferta,  na força da união
        A                E    F#           B7
No  pobre  que  se  liberta Eu  vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 2]
     B7              E         B7            E
Na mão que foi estendida, no dom da libertação
A               E         F#         B7
Nascendo uma nova vida, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 3]
      B7         E         B7            E     B7
Nas flores oferecidas e quando se dá perdão
      A           E           F#         B7
Nas dores compadecidas, eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!

[Estrofe 4]
      B7               E          B7                 E
Nos homens que estão unidos/ com outros, partindo o pão
    A         E
Nos fracos fortalecidos
     F#         B7
Eu vejo ressurreição!

[Refrão]
E                                 B          E
Eu creio num mundo novo  pois Cristo ressuscitou!
E                                      B              E
Eu vejo  sua  luz  no  povo    por  isso  alegre  estou!', 'https://www.youtube.com/watch?v=8SwkZ_1DYJ4', 'Cifra Club', 'https://www.cifraclub.com.br/catolicas/eu-creio-num-mundo-novo/imprimir.html', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('929446e6-b7ac-5fa3-9db6-e528698183b6', '3f455c03-0110-5822-8bf1-c0b3b7a1436c', 'final', 18, '8704f379-152e-501d-8889-7ddcef422c33', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '3f455c03-0110-5822-8bf1-c0b3b7a1436c'; -- deve dar 19

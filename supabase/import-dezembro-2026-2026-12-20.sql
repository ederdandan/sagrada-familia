-- Repertório 2026-12-20 — 4º Domingo do Advento (roxo) — 28 músicas
-- Gerado de repertorio-dezembro/2026-12-20.json. Idempotente: pode rodar de novo.
begin;
insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('49e7f520-0a99-5b6a-b515-ca85703f6483', '2026-12-20', '19:00', '4º Domingo do Advento', 'roxo', '1ª Leitura: 2Sm 7,1-5.8b-12.14a.16 | Salmo 88(89) — refrão: Ó Senhor, eu cantarei eternamente o vosso amor! | 2ª Leitura: Rm 16,25-27 | Evangelho: Lc 1,26-38 (Anunciação)') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('3e00d429-8a0b-5154-9f7e-30c0400b6959', 'Ouve-se na terra um grito', 'Pe. José Raimundo Galvão', 'Bm', 'Tom: Bm

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.

   Bm                G          D
1- É um só canto de amor e esperança
 G                  Em       Bm
Que a terra mãe, germinando contém
A7                 Bm
A ti, Senhor, nós clamamos
G     Em     F#    Bm
Vem, Senhor Jesus, vem.

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.

    Bm            G                 D
2- Mesmo se as guerras destroem a terra
 G                Em       Bm
Pondo em perigo a paz e o bem
A7                    Bm
Que a nossa voz não se canse
G     Em    F#     Bm
Vem, Senhor Jesus, vem.

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.

   Bm                G      D
3- Vem reunir hoje as tuas Igrejas
G           Em         Bm
A tua prece rezamos, também
A7                   Bm
O nosso amor sempre espere
G     Em    F#      Bm
Vem, Senhor Jesus, vem.

Bm                          G               Bm
Ouve-se na terra um grito / Do povo um grande clamor
  G             A                 G         F#
Senhor, abre os céus / Que as nuvens chovam o Salvador.', 'https://www.youtube.com/watch?v=6G9WrCDzVtE', 'Folheto de Cantos Cifrado — Missa 4º Domingo do Advento (O Canto na Missa — Blog do Jura)', 'https://www.folhetosdecanto.com/2026/11/folheto-de-cantos-cifrado-missa-4.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('64d69ce2-f753-57e5-952d-7363f68b148d', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'entrada', 0, '3e00d429-8a0b-5154-9f7e-30c0400b6959', 'Bm', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'Céus, deixai cair o orvalho', 'Ruzye (Cantando Antífonas)', 'C', 'Tom: C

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
E brote o Salvador!', 'https://www.youtube.com/watch?v=0Ry646bweMQ', 'Cantemos a Missa', 'https://cantemosamissa.com/musica/1173-ceus-deixai-cair-o-orvalho-advento') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9c0e39b0-ec41-5084-aeba-8f972f26772f', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'entrada', 1, '5b1f0693-0cfc-50bf-811a-c63e7dd3ea28', 'C', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('7b818130-37ed-5d27-9937-64a9fe1aa4e3', 'Das alturas orvalhem os céus', 'Reginaldo Veloso', 'Am', 'Tom: Am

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
E germine o Deus Salvador', 'https://www.youtube.com/watch?v=y45hWHf6CsI', 'Cifra Club', 'https://www.cifraclub.com.br/reginaldo-veloso/das-alturas-orvalhem-os-ceus/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7eb1f927-6693-5f6f-b3f9-0fe3fa26507a', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'entrada', 2, '7b818130-37ed-5d27-9937-64a9fe1aa4e3', 'Am', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('c6507e09-b27a-5b5a-8e48-dca6b5395468', 'Senhor, vem salvar teu povo', 'Pe. José Weber', 'Em', 'Tom: Em

Em  Am  Em  G  Am
1. Senhor, vem salvar teu povo das trevas da escravidão.
Em  C  D  Bm  Em
Só tu és nossa esperança, és nossa libertação.
Em  Am7  D7  G
Refrão: Vem, Senhor! Vem nos salvar.
Em  Am  B7  Em
Com teu povo, vem caminhar! (bis)

Em  Am  Em  G  Am
2. Contigo o deserto é fértil, a terra se abre em flor;
Em  C  D  Bm  Em
da rocha brota água viva, da treva nasce esplendor.
Em  Am7  D7  G
Refrão: Vem, Senhor! Vem nos salvar.
Em  Am  B7  Em
Com teu povo, vem caminhar! (bis)

Em  Am  Em  G  Am
3. Tu marchas à nossa frente, és força, caminho e luz.
Em  C  D  Bm  Em
Vem logo salvar teu povo, não tardes, Senhor Jesus!
Em  Am7  D7  G
Refrão: Vem, Senhor! Vem nos salvar.
Em  Am  B7  Em
Com teu povo, vem caminhar! (bis)', 'https://www.youtube.com/watch?v=UWNlyTpqOhQ', 'Arquidiocese de Goiânia — Cifras do Folheto Comunhão e Participação', 'https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/12-dez-2021-3º-domingo-do-advento-ano-c-02353381.pdf') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a768fb44-402e-5ffc-8d13-f33b1838911b', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'entrada', 3, 'c6507e09-b27a-5b5a-8e48-dca6b5395468', 'Em', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'Ó vem, ó vem, Emanuel', 'D.R.', 'E', 'Tom: E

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

Refrão: Dai glória a Deus, louvai, povo fiel. Virá em breve o Emanuel! (2x)', 'https://www.youtube.com/watch?v=7qNo4oh6NLc', 'Cantos Litúrgicos', 'https://www.cantosliturgicos.com.br/2026/12/07/o-vem-o-vem-emanuel/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1483d0dc-9dba-574c-8a11-308acae21edf', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'entrada', 4, '6ec9da40-3d9a-580d-9ed6-87bcae393d33', 'E', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('049effd7-940f-5fbc-ba6d-374979e4c733', 'Kyrie Eleison (Como a ovelha perdida)', 'Nicodemos Costa (Comunidade Católica Shalom)', 'G', 'Tom: G

Intro: G  D/F#  Em  Bm  C  G/B  C  G/B  Am  G  G4

G                D/F#
Como a ovelha perdida
Em               Bm
Pelo pecado ferida
Am7              C
Eu te suplico perdão
Ebº      Em     D/F#
Ó bom pastor
G       D/F#  Em  Bm  C
Kyrie eleison, Kyrie eleison,
G/B  Am  C  G/B  Am7  G  G4
Kyrie ele-e-e-ison

G                D/F#
Como o ladrão perdoado
D/F#             Bm
Encontro o paraíso ao teu lado
Am7
Lembra-te de mim
C       Ebº    Em     D/F#
Pecador por tua cruz
G       D/F#  Em  Bm  C
Christe eleison, Christe eleison,
G/B  Am  C  G/B  Am7  G  G4
Christe ele-e-e-ison

G                D/F#
Como a pecadora caída
Em               Bm
Derramo aos teus pés minha vida
Am7              C
Vê as lágrimas do meu coração
Ebº      Em     D/F#
E salva-me!
G       D/F#  Em  Bm  C
Kyrie eleison, Kyrie eleison,
G/B  Am  C  G/B  Am7  G  G4
Kyrie ele-e-e-ison', 'https://www.youtube.com/watch?v=A2OoqfQiiq0', 'Som e Liturgia', 'https://www.someliturgia.com.br/comunidade-shalom/kyrie-eleison/12/cifra') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('177274bd-8b70-558c-a0f7-eb048789bcec', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'ato-penitencial', 5, '049effd7-940f-5fbc-ba6d-374979e4c733', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('a43db165-b10c-56a3-a2bd-071754507af4', 'Estar em Tuas Mãos', 'Comunidade Católica Shalom', 'F#m', 'Tom: F#m

[Intro] F#m  D  A  E
         F#m  D  A  E

[Primeira Parte]
F#m7                   D7M
     Mão na Terra e o coração
  A         C#7(4)
Além deste céu
F#m7                   D7M
     E a semente que brota é
  A              E
Um germe de eternidade
        F#m7       D/F#       A/E  E
Vai brotando, crescendo, esperando
     F#m7     D/F#      A/E  E
É a vida que vem despontar
         D      A/C#       Bm      A      E
E este trigo maduro, a colheita o recolherá

[Refrão]
               A       B/A  D/A
Estar em Tuas mãos, ó Pai
              A  E/G#
E a vida ofertar
    F#m7     F#m7/E    D  A/C#  Bm
No pão e no vinho a Ti
     A          E
E o céu se abrirá
               A     B/A   D/A
Estar em Tuas mãos, Senhor
               A  E/G#
E a vida entregar
   F#m7      F#m7/E  D  A/C#  Bm
A minha oblação em  Ti
 A       E            F#m7  D
Se perderá, frutificará
  A       E    F#m7    D    A       E
Frutificará, frutificará, frutificará!

[Segunda Parte]
F#m7                D7M          A        C#7(4)
     Da videira a flor não restará, passará
F#m7               D7M        A        E
     E o fruto da terra surgirá, brotará
      F#m7     D/F#       A/E  E
Pela força do vento, da chuva
      F#m7         D/F#     A/E  E
E do Sol que traz vida e calor
      D        A/C#         Bm      A     E
Cada dia, crescendo e aprendendo a recomeçar

[Refrão Final]
               A       B/A  D/A
Estar em Tuas mãos, ó Pai
              A  E/G#
E a vida ofertar
    F#m7     F#m7/E    D  A/C#  Bm
No pão e no vinho a Ti
     A          E
E o céu se abrirá
               A     B/A   D/A
Estar em Tuas mãos, Senhor
               A  E/G#
E a vida entregar
   F#m7      F#m7/E  D  A/C#  Bm
A minha oblação em  Ti
 A       E            F#m7  D
Se perderá, frutificará
  A       E    F#m7    D    A       E
Frutificará, frutificará, frutificará!', 'https://www.youtube.com/watch?v=TZe3-5rb3c4', 'Universo Litúrgico', 'https://www.universoliturgico.com.br/2010/06/estar-em-tuas-maos-com-shalom.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('80c9f672-ed53-5f91-b043-8ca44b45d5cb', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'oferendas', 6, 'a43db165-b10c-56a3-a2bd-071754507af4', 'F#m', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('2dee340d-dc82-5eff-983d-4ac8d78bac63', 'Recebe, ó Pai', 'Logos7 (Waldete Alves de Oliveira)', 'G', 'Tom: G

[Intro] G  D  Em  C
        G  D  C  D

[Refrão]
G                 D
Recebe, ó Pai, o que trazemos ao Teu altar
Em                 C
Nossa vida, nosso pão, nosso amar
G                   D
Tudo é Teu, tudo vem de Tuas mãos
Em               C       D
Recebe, Senhor, nossa oferta em oração

[Primeira Parte]
G                 D
Do trigo que a terra fez brotar
Em                   C
Do suor que aprendemos a ofertar
G                  D
Trazemos o fruto do nosso viver
Em                C       D
O pouco que somos, confiamos a Ti, Senhor Deus

[Segunda Parte]
G                    D
Neste pão, colocamos o nosso caminhar
Em                  C
Neste vinho, as dores que aprendemos a amar
G                  D
Que sejam transformados por Teu imenso amor
Em                 C        D
Como o coração que se entrega ao Teu querer, Senhor

[Terceira Parte]
G                  D
Recebe, ó Pai, nosso tempo e labor
Em                   C
Nossas quedas, conquistas, cansaço e ardor
G                    D
Une à oferta do Filho no santo altar
Em                  C        D
Faz da nossa vida um dom a se entregar

[Refrão Final]
G                 D
Recebe, ó Pai, o que trazemos ao Teu altar
Em                 C
Nossa vida, nosso pão, nosso amar
G                   D
Tudo é Teu, tudo vem de Tuas mãos
Em               C       D       G
Recebe, Senhor, nossa oferta em oração

[Final] G  D  Em  C  G  D  G', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/logos7/recebe-o-pai/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('97205962-109c-56e0-a854-0e98f6defed4', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'oferendas', 7, '2dee340d-dc82-5eff-983d-4ac8d78bac63', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('9b9766fe-3a6e-5c55-ba28-81e6f15139e7', 'É Prova de Amor', 'Frei Luiz Turra (Luiz Turra)', 'F', 'Tom: F

[Estrofe 1]
    F                 C           F
É prova de amor, junto à mesa partilhar
    Dm          Gm          C           F   F7
É sinal de humildade, nossos dons apresentar

[Refrão]
    Bb          Bbm          F         Dm
Acolhei as oferendas deste vinho e deste pão
     Gm          C          F   F7
E o nosso coração também
    Bb                   Bbm       F          Dm
Senhor que vos doastes totalmente por amor
    Gm          C          Bb   F
Fazei de nós o que convém!

[Estrofe 2]
    F                  C           F
Quem vive para si, empobrece seu viver
    Dm           Gm             C           F   F7
Quem doar a própria vida, vida nova há de colher

[Refrão]
    Bb          Bbm          F         Dm
Acolhei as oferendas deste vinho e deste pão
     Gm          C          F   F7
E o nosso coração também
    Bb                   Bbm       F          Dm
Senhor que vos doastes totalmente por amor
    Gm          C          Bb   F
Fazei de nós o que convém!

[Estrofe 3]
     F             C                  F
Oferta é bem servir, por amor a nosso irmão
      Dm          Gm          C         F   F7
É reunir-se nesta mesa é celebrar a redenção

[Refrão]
    Bb          Bbm          F         Dm
Acolhei as oferendas deste vinho e deste pão
     Gm          C          F   F7
E o nosso coração também
    Bb                   Bbm       F          Dm
Senhor que vos doastes totalmente por amor
    Gm          C          Bb   F
Fazei de nós o que convém!', 'https://www.youtube.com/watch?v=LDXzvhteCM8', 'Cifra Club', 'https://www.cifraclub.com.br/frei-luiz-turra/-prova-de-amor/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d8838ce2-fdff-51a7-94d5-ae6d64db22e3', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'oferendas', 8, '9b9766fe-3a6e-5c55-ba28-81e6f15139e7', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('51dfd2b5-f8be-59e8-b27e-c3af4184ea20', 'Bendito Sejais, Senhor', 'Hinário Litúrgico da CNBB (letra: Frei José Moacyr Cadenassi; música: Pe. Ney Brasil)', 'G', 'Tom: G

[Intro]
G  D  Em
C  Am  D

[Estrofe 1]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELO PÃO,
   Bm   Am   D
BENDITO PELO VINHO
   C               Bm Em
BENDITO SEJAIS, TAMBÉM
     Am    C    D G
PELA GRAÇA NO CAMINHO!

[Estrofe 2]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELA FÉ,
   Bm   Am   D
BENDITO PELA IGREJA,
   C               Bm Em
BENDITO SEJAIS, TAMBÉM,
     Am    C    D G
PELA FORÇA NA PELEJA!

[Estrofe 3]
   G      B7      Em
BENDITO SEJAIS, SENHOR,
      C               D
PELOS DONS QUE APRESENTAMOS,
   Bm   C    D
BENDITO PELO AMOR,
   Bm   C    D
BENDITO PELA VIDA,
   C               Bm Em
BENDITO SEJAIS, TAMBÉM,
     Am      C    D G
PELAS NOSSAS MÃOS UNIDAS!', 'https://www.youtube.com/watch?v=drGFWzo7WsA', 'Cantemos a Missa', 'https://www.cantemosamissa.com/musica/86-bendito-sejais-senhor-cantos-do-hinario-liturgico-da-cnbb') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5db1dc6d-bca9-5b18-bf47-18c0e15f7c51', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'oferendas', 9, '51dfd2b5-f8be-59e8-b27e-c3af4184ea20', 'G', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b0ae7af9-34b8-50c9-b3fb-55f462c6c157', 'Nossa Oferta de Amor', 'Ministério Missionário Shalom (Comunidade Católica Shalom)', 'D', 'Tom: D

[Intro] Bm  G/B  D  A/C#  Bm  G/B  D  A/C#  Em  D/F#  G

[Estrofe 1]
 D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A           Em   D/F#   G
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
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)
    Bm   G   D    A      Bm   G   D  A/C#   Em   D/F#   G
De amo...o...o...or, de amo...o...o...or

[Estrofe 2] (repete a Estrofe 1)
 D             A              G
Vidas que se ofertam neste altar
  D         A       G
Para novas vidas gerar
        Bm            G    D      A           Em   D/F#   G
Como o grão de trigo cai e morre para frutificar
 D              A              G
Dons que se consagram neste altar
    D           A       G
O Eterno vem o tempo tocar
     Bm         G       D         A    Em
Sacrifício de amor que sempre se renovará
          D/F#              G                  A   A#°
Como no Altar da Cruz, o milagre da vida se fará

[Refrão Final]
     Bm       G          D           A4 A
Hoje nossa pobreza se encontra no altar
      Bm      G         D   A4 A
Com a Tua grandeza, Senhor!
      Bm      G       D           A4 A
Nossa vida perdida no vinho e no pão
      Bm      G         A4 A
Eis a nossa oferta de amor (bis)
    Bm   G   D  A/C#    Bm  G    D   A
De amor (Ô...Ô...Ô) de amor (Ô....Ô...Ô)
     Bm G   D  A/C#     Bm G   D   A   Em   D/F#   G
De amor (Ô...Ô...Ô) de amor (Ô...Ô...Ô)', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/missionario-shalom/nossa-oferta-de-amor/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ceec8c52-9ab6-56a4-a490-ba5bc1f69c5f', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'oferendas', 10, 'b0ae7af9-34b8-50c9-b3fb-55f462c6c157', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('54832505-e97b-5a69-af87-21c90819c85f', 'Santo, Senhor Deus do Universo', 'Santa Missa Jovem', 'C', 'Tom: C

Intro: C  Em  F  G

C             Am      Dm              G7
Santo, santo, santo, Senhor Deus do universo
   C                Am       F        G  G#º
O céu e a terra proclamam a vossa glória
  C     Am           F     G
Hosana nas alturas, Hosana
  C     Am           F     G
Hosana nas alturas, Hosana
    C               Am    Dm         G
Bendito aquele que vem em nome do Senhor
    C               Am     F         G  G#º
Bendito aquele que vem em nome do Senhor
   C    Am          F     G
Hosana nas alturas, Hosana
   C    Am           F     G
Hosana nas alturas, Hosana', 'https://www.youtube.com/watch?v=ysj8Sub2q2A', 'Cifra Club', 'https://www.cifraclub.com.br/santa-missa-jovem/santo-senhor-deus-do-universo/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9a4d4ff1-d46e-54ce-9d99-3bb0365e96d4', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'santo', 11, '54832505-e97b-5a69-af87-21c90819c85f', 'C', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('ba4f39ff-b76f-5851-9a96-043c2090ce82', 'Cordeiro de Deus (Cordeiro-04)', 'Missal Romano (texto litúrgico)', 'G', 'Tom: G

G           C                 G            C
Cordeiro de Deus que tirais o pecado do mundo,
              D
tende piedade
G           C                 G            C
Cordeiro de Deus que tirais o pecado do mundo
              D
tende piedade, piedade de nós
              G   C            G   C            G   C
E dai-nos a paz,  e dai-nos a paz,  e dai-nos a paz,
             D                  G
Senhor Jesus, E dai-nos a paz', 'https://www.youtube.com/watch?v=Re1mVehKmCQ', 'Folheto de Cantos Cifrado — Missa 4º Domingo do Advento (O Canto na Missa — Blog do Jura)', 'https://www.folhetosdecanto.com/2026/11/folheto-de-cantos-cifrado-missa-4.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b1b12b91-bfe4-5e9e-9acf-fbff337682c5', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'cordeiro', 12, 'ba4f39ff-b76f-5851-9a96-043c2090ce82', 'G', 0, NULL) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('3ecb84a4-5b2e-5936-8bda-d1a334d9f31a', 'A Anunciação (4° Domingo do Advento)', 'Marcelo Oliveira', 'G', 'Tom: G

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
E lhe porás o nome de Jesus', 'https://www.youtube.com/watch?v=Bmoz1g-EYbY', 'Cifra Club', 'https://www.cifraclub.com.br/marcelo-oliveira-catolico/a-anunciacao-4-domingo-do-advento/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4335a24b-8084-5e90-a1c5-13fa9e366880', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'comunhao', 13, '3ecb84a4-5b2e-5936-8bda-d1a334d9f31a', 'G', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'Pão da Vida', 'Eliana Ribeiro', 'D', 'Tom: D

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

[Final] D  G/D  Gm/D', 'https://www.youtube.com/watch?v=A8PkvOph3iA', 'Cifra Club', 'https://www.cifraclub.com.br/eliana-ribeiro/pao-da-vida/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('7777d170-01f0-5ff7-bf9f-b3350d497162', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'comunhao', 14, '6b3bab1d-5665-536b-96e3-a1b6b12795bd', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('d856c829-6158-52b7-8c10-7efe5e1a565b', 'Eu Sou o Pão da Vida', 'Padre Kleber Tostes', 'C', 'Tom: C

C               Dm
Eu sou o Pão da Vida!
 Am                            Em
Aquele que crê em mim não terá fome
    F             G     C    G/B  Am
Aquele que crê em mim jamais terá sede
 Dm   G7       C
Disse Jesus às gerações!

 C                   Dm  Am           Em
Quando se come deste pão e se bebe do vinho
F         G    C  G/B Am  Dm    G7             C
Fica me amando em oração, e esperando a minha volta

          Am              Em
Podes confiar, Eu estou aqui
              F  G7          C
Pra te resgatar, és um filho meu!

          Am                Em
Prova de amor já dei pra você
  F           G7               C
Quando numa cruz eu me entreguei!', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/padre-kleber-tostes/eu-sou-o-pao-da-vida/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c7a6c4f1-45f0-5418-8f26-7e6aa759606e', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'comunhao', 15, 'd856c829-6158-52b7-8c10-7efe5e1a565b', 'C', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('c9a42c55-c8a4-527c-9d40-d659f702404c', 'Quem Come a Minha Carne', 'Cristiane e Marcos da Matta', 'E', 'Tom: E

[Refrão]
      E           F#m     B7          E
Quem come a minha carne e bebe o meu sangue
C#m         F#m   B7             E              F#m
Tem a vida eterna diz o Senhor: e Eu o ressuscitarei
  B7             E      E7              A     B7       E
E Eu o ressuscitarei, e Eu o ressuscitarei no último dia

[Primeira Parte]
    E           F#m      B7               E
O Senhor é meu pastor,  nada pode me faltar
   E   E7     A Am    E      B7       E
Em verdes pastagens,  Ele me faz repousar

[Segunda Parte]
       E             F#m     B7                    E
Me conduz às águas frescas, e minhas forças restaura
    E     E7      A Am    E     B7         E
Me guia a bons caminhos,  pelo amor de seu nome

[Terceira Parte]
     E              F#m   B7               E
Se caminho em vale escuro, nada terei a temer
        E      E7    A Am     E      B7           E
Pois estás sempre comigo,   tranquilizando o meu ser

[Quarta Parte]
      E            F#m   B7                  E
Um banquete em tua mesa, preparas diante de mim
     E      E7     A  Am E       B7          E
E me unges com perfume,   a minha taça transborda

[Quinta Parte]
       E          F#m   B7                    E
Sua bondade e seu amor, sem fim vão me acompanhar
     E   E7     A Am      E             B7       E
E na casa do Senhor,     pra sempre eu irei habitar', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/marcos-da-matta-e-cristiane-da-matta/quem-come-a-minha-carne/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b7e089f2-43ce-5825-ab37-4ab6abb6ab7f', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'comunhao', 16, 'c9a42c55-c8a4-527c-9d40-d659f702404c', 'E', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('479434a6-1308-59b7-ae7d-41684918cd04', 'Eis o Cordeiro de Deus', 'Marcus Lima', 'D', 'Tom: D

D          Gm       D
  Antes de mim, ele era
          Gm     D
Depois me precederá
  F#m        Bm
João dá testemunho
      F#m           Bm
Que o verbo se encarnou
      G   Bm    A
E habitou entre nós

        Gm    D
Ele não era o Cristo
             Gm        D
Nem se proclamou um profeta
        F#m      Bm
Mas sua voz no deserto
   F#m      Bm    G  D   A
Prepara o caminho do Senhor!

[Refrão]
G        D        A
Eis o cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

    Gm     D            Gm      D
O Espírito Santo desceu sobre jesus
       F#m       Bm
Permaneceu sobre ele
     F#m       Bm
João viu e atestou
        G   Bm       A
Que ele é o filho de Deus!

     Gm         D
É preciso que o Cristo
         Gm     D
Cresça e eu diminua
  F#m      Bm       F#m         Bm
João nos ensina tão grande humildade
G        D      A
Tudo nos vem do céu!

[Refrão]
G        D        A
Eis o cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar

[Refrão]
G        D        A
Eis o cordeiro de Deus
    Bb°              Bm
Que tira o pecado do mundo!
G               Bb°
Com seu corpo e sangue
F#7       Bm  A  G
Vem alimentar a nós
  A      D
E nos salvar', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/marcus-lima/eis-o-cordeiro-de-deus/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5bdf7e39-6eb6-58ab-9b55-57b800068da6', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'comunhao', 17, '479434a6-1308-59b7-ae7d-41684918cd04', 'D', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'O Cântico de Maria', 'Walmir Alencar (Ministério Adoração e Vida)', 'F', 'Tom: F

Intro: F9 F4 F F9 F4 F Dm C Bb

F                Dm7         F/C
A minha alma engrandece e glorifica ao Senhor
Bb                  Gm7            C/E
Meu espírito se alegra em Deus, meu Salvador
Bb             C9/E   C      Bb9       Gm         C/E
Meu Salvador, Meu Salvador, Meu Salvador, Meu Salvador

F             Dm                      F/C
Ele olhou minha pequenez, fez-me bendita entre as nações
Bb                      Gm7       C/E
Realizou em mim maravilhas, o Poderoso
Bb9      C9/E  C    Bb9  Gm7      C/E
Poderoso, Poderoso, Poderoso, Poderoso

F           Dm             F/C
A sua misericórdia é de geração em geração
Bb                    Gm7          C
Sobre os que temem Aquele, cujo nome é Santo
Bb9      C9/E  C  Bb9  Gm7      C
É Santo, É Santo, É Santo, É Santo

Bb9
Agiu com poder, com o seu braço forte
C/E                   C
Orgulhosos dispersou, poderosos destronou
Bb9                 Gm7
Exaltou os humildes, saciou os famintos
Bb/C
Despediu os ricos sem nada
Bb9
Lembrou-se do amor a Israel, o seu servo
C9/E               C
Conforme prometeu a nossos pais, em favor
Bb9                   Gm7
De Abraão e sua posteridade, para todo o sempre
Bb/C
Para todo o sempre (2x)

Bb7M(9)    C9/E    C    Bb7M(9)   Gm7      C
Para sempre, Para sempre, Para sempre, Para sempre
Bb9         C9/E    C           Bb9   Gm7       C
Meu Salvador, Poderoso, cujo nome é Santo para sempre!
Gm7          C       Gm7   C      Gm7      C
Para sempre, Para sempre, sempre', 'https://www.youtube.com/watch?v=d6YA9xWcU1M', 'Cifra Club', 'https://www.cifraclub.com.br/ministerio-adoracao-vida/o-cantico-de-maria/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0d608fd9-d14d-5e7a-a9c6-c9ed680bf1d2', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'pos-comunhao', 18, '276a1d31-8c7b-5dc3-a306-d6c5c7bbc12b', 'F', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('bb292b10-764d-5819-ac6c-d4f6fab686df', 'Magnificat - Cântico de Maria', 'Marcelo Oliveira', 'D', 'Tom: D

Intro: D C G D (bis)

D G C G
C       G                  D
Manifestou o poder do seu braço
C         G                 D
Desconcertou os corações assoberbados
C            G            D
Derrubou do trono os poderosos
C    G        D      D A/C#
Exaltou os humildes

(Refrão)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D    D A/C#
Meu espírito exulta de alegria
Bm                F#m
Minha alma glorifica o Senhor
C               G           D   C
Meu espírito exulta de alegria
G              D                     C
Em Deus, meu Salvador. Meu espírito exulta. (3x)

(Verso 1)
C          G             D
Saciou os indigentes de bens
C            G               D
Despediu os ricos de mãos vazias
C   G        D    C            G         D
Acolheu a Israel, lembrado de sua misericórdia
C         G           D
Conforme prometera a nossos pais
C         G         D        C G D
Em favor da posteridade de Abraão

(Refrão)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D    D A/C#
Meu espírito exulta de alegria
Bm                F#m
Minha alma glorifica o Senhor
C               G           D   C
Meu espírito exulta de alegria
G              D                     C
Em Deus, meu Salvador. Meu espírito exulta. (3x)

(Refrão final)
Bm                F#m
Minha alma glorifica o Senhor
C               G           D
Meu espírito exulta de alegria', NULL, 'Cifras Católicas', 'https://cifrascatolicas.com.br/marcelo-oliveira/magnificat-cantico-de-maria') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('14904594-1c81-515f-8ef9-45842f3c66fb', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'pos-comunhao', 19, 'bb292b10-764d-5819-ac6c-d4f6fab686df', 'D', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('301b28ee-b563-5c98-8874-3e46a29bd594', 'Magnificat', 'Ministério Amor e Adoração', 'E', 'Tom: E

Intro: C#m A B C#m A B
       C#m A E

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador (2x)

A              B              A
Porque ele olhou minha pequenez
B               E/G#
Fez-me bendita entre as nações
A              B
Realizou em mim maravilhas
A        B          A         B         E/G#
Os poderosos derrubou, os humildes exaltou
A            B     A/C#
O seu nome é santo
F#m     E/G#       A               B
Sua misericórdia se estende de geração em geração

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador (2x)

A     B          A             B               E/G#
Os famintos saciou, de mãos vazias os ricos deixou
A               B
Acolheu Israel, seu servidor
A      B          A         B        E/G#
Como aos nossos pais prometera a Abraão
A               B
Em favor dos seus filhos para sempre
F#m      E/G#      A              B
Sua misericórdia se estende de geração em geração

Solo: E B/D# D A/C# E F#m G A

E                  B
A minha alma engrandece ao senhor
C#m      A        B           G#m      A     B
O meu espírito exulta em Deus, meu salvador

Final: C#m A B
       C#m A E', 'https://www.youtube.com/watch?v=1f_1N6_rw8M', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/ministerio-amor-e-adoracao-magnificat.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a9be223f-603f-558c-8de1-6767bd4bf4e3', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'pos-comunhao', 20, '301b28ee-b563-5c98-8874-3e46a29bd594', 'E', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('7065b260-2d19-53da-a3f5-cfad05450dc2', 'Te louvo, meu Senhor', 'J. Thomaz Filho e Fr. Fabreti', 'F', 'Tom: F

F                      Am               Bb                    C
1. Te louvo, meu Senhor, pois olhastes para mim
F                    Am                G7                       C
Caídos e humilhados têm sempre o teu favor
A                         Dm            Gm                   C
Se eu não tinha nada, bastou-me dizer sim
Am               Dm                Bb                         C
És meu socorro, meu Deus, meu Salvador

F                   F7           Bb     Bbm                    F                     G7                  C
Teu amor sempre faz maravilhas, a quem se faz menor, estende tua mão
F                     F7           Bb   Bbm                F                               G C F
És a luz dos teus filhos e filhas, vigor de quem não fecha o coração

F                        Am             Bb                    C
2. Te louvo, meu Senhor, o teu nome é sem igual
F                          Am            G7                      C
Fizeste grandes coisas em mim que nada sou
A                      Dm            Gm                  C
O teu nome é santo, supera todo o mal
Am                            Dm            Bb                       C
E onde houver bondade, tua mão já transbordou

[Refrão: Teu amor sempre faz maravilhas...]

F                       Am                Bb                   C
3. Te louvo, meu Senhor, pois assim é teu poder
F                        Am         G7                       C
Dispersa os prepotentes, acolhe quem sofreu
A                   Dm               Gm                        C
Fere os poderosos, mas nutre e faz crescer
Am                    Dm          Bb               C
Quem se reconhece pequeno filho teu

[Refrão: Teu amor sempre faz maravilhas...]

F                     Am                  Bb              C
4. Te louvo, meu Senhor, que promessa é pra cumprir
F                  Am         G7                       C
Famintos conheceram a graça dos teus bens
A              Dm               Gm                 C
Ricos lá se foram sem nada conseguir
Am               Dm            Bb                C
Com misericórdia teu povo tu manténs

[Refrão: Teu amor sempre faz maravilhas...]', 'https://www.youtube.com/watch?v=czONWGi1LSw', 'Palco Católico', 'https://www.palcocatolico.com.br/cifra/te-louvo-meu-senhor.html/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b6a40e8e-69fe-5e0d-b54e-bc333b4b5a60', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'pos-comunhao', 21, '7065b260-2d19-53da-a3f5-cfad05450dc2', 'F', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('2eb07ed3-1036-5772-9322-64f0856b09f9', 'Graças Te Dou', 'Kellen Cristine', 'E', 'Tom: E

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
Pelo Teu amor por mim Senhor', NULL, 'Cifra Club', 'https://www.cifraclub.com.br/kellen-cristine/gracas-te-dou/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('75e0ab39-9c96-5a54-8394-8395fbc48410', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'pos-comunhao', 22, '2eb07ed3-1036-5772-9322-64f0856b09f9', 'E', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('b364d60b-2d1a-54ff-9511-a1b7ab01ef0a', 'Como o sol nasce da aurora', 'Letra: Armindo Trevisan / Música: Reginaldo Veloso', 'Em', 'Tom: Em

Antífona:
Em                                D       Em
Como o sol nasce da aurora, de Maria nascerá
  C                Am       B7            Em
Aquele que a terra seca, em jardim converterá
   Am                          B7              Em
Ó Belém, abre teus braços, ao Pastor que a ti virá
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

1.
  Am                      Em   Am                    Em
Ouve, ó Pastor do teu povo, vem do alto céu onde estás
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

2.
  Am                      Em   Am                    Em
Vem, teu rebanho salvar, mostra o amor que lhe tens
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

3.
  Am                      Em   Am                    Em
Salva e protege esta vinha, foi tua mão que a plantou
         E7     Am            B7         Em
Emanuel, Deus conosco, vem ao nosso mundo, vem!

(Repete-se a antífona no fim)
Final: (Em  Am  Em)', 'https://www.youtube.com/watch?v=7HPjH19ndGA', 'Cifra Club (Músicas Católicas) — versão simplificada-2', 'https://www.cifraclub.com.br/catolicas/como-o-sol-nasce-da-aurora/simplificada-2/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('40a253ad-f122-529f-93ae-546ca6e65663', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'final', 23, 'b364d60b-2d1a-54ff-9511-a1b7ab01ef0a', 'Em', 0, 'Opção 1') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('4861591d-7a29-564a-8135-0688e494f9bf', 'Imaculada, Maria de Deus', 'Música: Frei Fabreti; letra: José Thomaz Filho', 'G', 'Tom: G

[Intro] G  C  D
        G  C  G

[Refrão]
G                  C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

[Primeira Parte]
                               C
Um coração que era sim para a vida
        D                        G
Um coração que era sim para o irmão
        C                    G
Um coração que era sim para Deus
 E7       Am7       D           G
Reino de Deus renovando este chão

[Refrão]
                    C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

[Segunda Parte]
                           C
Olhos abertos pra sede do povo
           D                   G
Passo bem firme que o medo desterra
           C                     G
Mãos estendidas que os tronos renegam
 E7       Am7         D7        G
Reino de Deus que renova esta terra
( G  C  D )
( G  C  G )

[Refrão]
                    C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz

[Terceira Parte]
                                C
Faça-se, ó Pai, vossa plena vontade
               D                  G
Que os nossos passos se tornem memória
          C               G
Do amor fiel que Maria gerou
 E7       Am7     D7          G
Reino de Deus atuando na História

[Refrão]
                    C
Imaculada Maria de Deus
         D          C       G
Coração pobre, acolhendo Jesus
                    C
Imaculada Maria do povo
           D           D7           G
Mãe dos aflitos que estão junto à cruz', 'https://www.youtube.com/watch?v=McjfV4cizfA', 'Cifra Club (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/imaculada-maria-de-deus/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ca250e2a-bb06-519b-8cc9-3c201b9b4073', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'final', 24, '4861591d-7a29-564a-8135-0688e494f9bf', 'G', 0, 'Opção 2') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'Maria, Mãe dos Caminhantes', 'Pe. Geraldo Pennock', 'F', 'Tom: F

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

(Repete-se o refrão entre as estrofes)', 'https://www.youtube.com/watch?v=FZFmN5SfR2w', 'Cifra Club (Cantando Louvor a Maria)', 'https://www.cifraclub.com.br/cantando-louvor-a-maria/maria-mae-dos-caminhantes/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('97715d9f-9e44-5b23-992a-a2069d348379', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'final', 25, '80419c93-73e8-5e11-b3c8-5d11d72d4a85', 'F', 0, 'Opção 3') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('f04e1c58-1bba-5e53-aa38-2898cf64c971', 'Consagração a Nossa Senhora', 'Fátima Garibelli', 'A', 'Tom: A

  A                     C#m
Ó, minha Senhora e também minha Mãe
Bm        E7          A             F#m
Eu me ofereço inteiramente, todo a vós
Bm    E7       A         F#m7
E em prova da minha devoção
Bm           E7          A    E
Eu hoje lhe dou meu coração

    A                              C#m
Consagro a vós meus olhos, meus ouvidos, minha boca
 Bm          E7        A            F#7
Tudo o que sou desejo que a vós pertença
   Bm         E7        A            F#m
Incomparável mãe, guardai-me e defendei-me
 Bm                   E7          A       F#7
Como filho e propriedade vossa, amém
      Bm            E7           F      G     A
Como filho e propriedade vossa, amém', 'https://www.youtube.com/watch?v=PYfi4cCJRF8', 'Cifra Club (Músicas Católicas)', 'https://www.cifraclub.com.br/catolicas/consagracao--nossa-senhora/consagracao-a-nossa-senhora/imprimir.html') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9d1cbcc0-8272-5169-b3b6-a6ddee9a1a83', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'final', 26, 'f04e1c58-1bba-5e53-aa38-2898cf64c971', 'A', 0, 'Opção 4') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('e1bb73f6-4099-54d9-ad26-99cb72c07a00', 'Ave Maria dos Noivos', 'Pe. Zezinho (Padre José Fernandes de Oliveira, SCJ)', 'G', 'Tom: G

G                     D7
Ave Maria, cheia de graça
Am7            D7            G
Deus está contigo, e bendita és
G
Entre as mulheres
       G7   C       C#º     G
E bendito é quem te fez mulher
         Am7     D7      G
e em teu ventre quis nascer
D7           C      D     G
Santa Maria, mãe do nosso Deus
D7            Am7       D7      G
Santa Maria a quem Deus tanto amou
G         D         Am7   C    G
Roga por nós, que embora pecadores
          G
Também juramos agora e sempre
Amar-nos um ao outro
Amar-nos um ao outro
      G        D7      G
Como Jesus teu filho amou
G C G C  G  G C G
 Amém, amém, amém!', 'https://www.youtube.com/watch?v=SFeJhhDJbqg', 'Cifra Club (Padre Zezinho)', 'https://www.cifraclub.com.br/padre-zezinho/ave-maria-dos-noivos/') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e617b4db-4dec-503a-922f-b8f41fb6c16f', '49e7f520-0a99-5b6a-b515-ca85703f6483', 'final', 27, 'e1bb73f6-4099-54d9-ad26-99cb72c07a00', 'G', 0, 'Opção 5') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '49e7f520-0a99-5b6a-b515-ca85703f6483'; -- deve dar 28

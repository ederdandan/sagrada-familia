-- 3 músicas dos PDFs enviados por Eder em 09/12/2026, como opções na missa de 13/12/2026
-- Textos extraídos dos PDFs (com texto; OCR não foi necessário). Idempotente.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('5c3ee2cb-b8be-5e1d-b7fc-1195340e1533', 'Senhor que vieste salvar', NULL, 'D', 'Tom: D

   D         A7      Bm
Senhor que vieste salvar
        G          A7 D D7
Os corações arrependidos

   G Gm     D Bm     Em   A7     D D7
Piedade, piedade, pieda...de de nós
   G Gm     D Bm     Em   A7     D A7
Piedade, piedade, pieda...de de nós

    D          A7      Bm
Ó Cristo que vieste chamar
       G          A7   D D7
Os pecadores humilha-ados

   G Gm     D Bm     Em   A7     D D7
Piedade, piedade, pieda...de de nós
   G Gm     D Bm     Em   A7     D A7
Piedade, piedade, pieda...de de nós

   D               A7      Bm
Senhor que intercedeis por nós
              G             A7 D   D7
Junto a Deus Pai que nos perdoa

   G Gm     D Bm     Em   A7     D D7
Piedade, piedade, pieda...de de nós
   G Gm     D Bm     Em   A7     D
Piedade, piedade, pieda...de de nós', NULL, 'PDF do ministério (Senhor_que_vieste_salvar_11.pdf)', NULL) on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, fonte = excluded.fonte;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ac4b274f-3feb-5919-bacc-4bac25bef073', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'ato-penitencial', 28, '5c3ee2cb-b8be-5e1d-b7fc-1195340e1533', 'D', 0, 'Opcional') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('001191a5-ebb0-5675-a619-478bf1485163', 'Aleluia', NULL, 'Gm', 'Tom: Gm

Gm   Dm      Gm
Aleluia, aleluia!
    Dm          Gm
Aleluia, aleluia!


     Cm    Bb    Cm
O Espírito consagrou-me

            Bb    Cm
O Espírito consagrou-me


             Dm Gm
E mandou-me anunciar

      Cm     Dm Gm
E mandou-me anunciar


 Cm    Gm   Dm     Gm
Boa nova para os pobres!


 Cm    Gm   Dm     Gm
Boa nova para os pobres!


Gm   Dm      Gm
Aleluia, aleluia!
    Dm          Gm
Aleluia, aleluia!', NULL, 'PDF do ministério (EVANGELHO-1_13.pdf)', NULL) on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, fonte = excluded.fonte;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('0aae611b-a58e-5396-b170-708c7666c149', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'aclamacao', 29, '001191a5-ebb0-5675-a619-478bf1485163', 'Gm', 0, 'Opcional') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url) values ('09e14549-fe8e-5077-a5b9-9110ac290303', 'Vem, Senhor, Nossa Esperança', 'Banda Capella', 'A', 'Tom: A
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
O Deus que nos ama, a nós virá', NULL, 'PDF do ministério (ENTRADA_-_VEM_SENHOR_NOSSA_ESPERANCA_12.pdf)', NULL) on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, fonte = excluded.fonte;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c9e71dfa-65bb-5852-b82f-3ceddc483e71', '99d9ce6a-03cf-5862-a4a8-c02b51152b99', 'entrada', 30, '09e14549-fe8e-5077-a5b9-9110ac290303', 'A', 0, 'Opcional') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;

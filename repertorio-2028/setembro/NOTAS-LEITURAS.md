# Setembro/2028 — notas de montagem

## Calendário (conferido em `js/liturgy.js` via `diaLiturgico`, 09/12/2026)

| Data | Título | Cor | Ciclo | Glória |
|---|---|---|---|---|
| 03/09/2028 | 22º Domingo do Tempo Comum | verde | C | sim |
| 10/09/2028 | 23º Domingo do Tempo Comum | verde | C | sim |
| 17/09/2028 | 24º Domingo do Tempo Comum | verde | C | sim |
| 24/09/2028 | 25º Domingo do Tempo Comum | verde | C | sim |

Nenhuma correção de calendário: os 4 domingos e cores batem com o pedido e
com o cálculo local. Páscoa 2028 = 16/04 (conferido em `liturgy.js`).

## Leituras — a API não cobre 2028

Verificado em 09/12/2026: `https://liturgia.up.railway.app/v2/?dia=D&mes=9&ano=2028`
e `/v3/` retornam `{"erro":"Não encontramos nenhuma liturgia para esta data"}`
para 03, 10, 17 e 24/09/2028 (e até para 01/01/2028). A API cobre 2024–2027.

Solução adotada (mesmo ciclo C, mesmos domingos):

- **22º, 23º e 25º OT**: textos copiados **byte a byte** da API nas datas
  equivalentes do ciclo C em 2025 — 31/08/2025 (22º), 07/09/2025 (23º) e
  21/09/2025 (25º) — salvas aqui como `api-2025-08-31.json`,
  `api-2025-09-07.json` e `api-2025-09-21.json`. O validador
  (`validar_setembro.py`) confere `leituras_completas` contra esses arquivos.
- **24º OT**: em 2025 esse domingo caiu em 14/09, dia da Exaltação da Santa
  Cruz, então a API não tem nenhuma data de ciclo C com essas leituras.
  Textos transcritos do roteiro da Missa de 11/09/2022 (24º Domingo do Tempo
  Comum, Ano C), Missionárias Servas do Espírito Santo, mesma tradução CNBB
  da API:
  http://msabrasil.msaperu.org/arquivo/Liturgia/24%C2%BA%20Domingo%20do%20Tempo%20Comum%20-%20Ano%20C%20-%20110922.pdf
  Referências: Ex 32,7-11.13-14; Sl 50(51); 1Tm 1,12-17; Lc 15,1-32.
  A referência do salmo segue o valor que a própria API dá para o Sl 51
  (Quarta-feira de Cinzas, 05/03/2025): "Sl 50(51)". As estrofes do salmo
  conferem palavra por palavra com as da API para a Quarta-feira de Cinzas.

### Pendência — forma breve do evangelho do 24º OT

A referência "Lc 15,1-32 ou 1-10" segue o padrão da API para forma
longa/breve (ex.: "Lc 16,1-13 ou 10-13" no 25º). A forma breve **"1-10" é
inferência do padrão do Lecionário, não foi copiada da API** (o PDF traz só
a forma longa, que é o texto incluído no JSON). Confirmar quando a API
passar a cobrir 2028.

## Músicas — 76 slots, 60 únicas, 0 novas

Todas as 60 músicas já existiam no repo (dezembro/2026 ou 2027) e foram
copiadas com o objeto exato; os SQLs reutilizam os IDs existentes — nenhuma
música nova, nenhum ID novo. Não foi usado nada de meses-irmãos de 2028.

### Variantes divergentes unificadas (regra: mais ocorrências; desempate: arquivo mais recente)

| Música | Variante usada | Variantes descartadas |
|---|---|---|
| O Povo de Deus (Pe. Zezinho) | 1916 car., Cifra Club (06, 06 e 11/2027) | 1935 car., Música Católica (05/2027) — só muda alinhamento de acordes e "(2x)" |
| Eu Não Sou Digno (Pe. Zezinho) | 1384 car. (06/2027, com Estrofe 2 e Refrão) | 1080 car. (05/2027, sem Estrofe 2) |
| Oração de São Francisco (Pe. Irala) | 1029 car. (6 ocorrências, até 11/2027) | 1186 car. (só 01/2027) — só muda espaçamento de acordes |
| Sal da Terra (Pe. Zezinho) | 1191 car. (6 ocorrências, até 11/2027) | 1188 car. (só 05/2027) — só faltam linhas em branco |
| Convertei-vos e Crede no Evangelho (Fr. Luiz Turra) | 931 car. (03/2027, com [Refrão]/[Verso]) | 558 car. (01/2027, só refrão) |
| Eu Vim Para Que Todos Tenham Vida (Pe. José Weber) | 2258 car. (4 ocorrências, até 11/2027) | 3776 car. (só 03/2027) |

As variantes escolhidas são também as dos arquivos mais recentes do repo, ou
seja, os SQLs de setembro/2028 **não alteram** o conteúdo que já está no
banco para esses IDs (o último import de 2027 já as deixou assim).

### Troca feita para evitar divergência

"Nossa Oferta de Amor" (Comunidade Católica Shalom) tem **3 transcrições
diferentes** no repo (998, 1470 e 2526 caracteres) e foi **trocada** por
"Minha Oferta" (Elisabete do Prado, 4 ocorrências idênticas) na missa de
03/09. A divergência tripla continua no repo e precisa de decisão do
coordenador (qual das 3 é a certa — a de 2526 car., da Cantemos a Missa, é a
única sem YouTube e parece a mais completa).

### Outras divergências pré-existentes no repo (não usadas neste mês)

"Vem, Vem, Vem, Espírito Santo" (Lara Gaya): 1018 car. (05, 08 e 09/2027) vs
621 car. simplificada (03/2027) — vale a de maio, conforme instrução do
pedido. Demais divergências listadas na saída de `build_setembro.py`
("Bendito Seja Deus Pai", "Maria, Mãe dos Caminhantes", "Minha Oferta"
— Voz de Deus, "Nasceu o Salvador", "Nossa Oferta na Trindade Santa",
"Ofertas Singelas", "Senhor, vem salvar teu povo", "Um Só Corpo",
"À Senhora Aparecida").

## Sem YouTube confirmado — 12 de 76

- 03/09: Tudo é Teu, Senhor (oferendas); Vinde a Mim (comunhão); Em Tudo Dai Graças (pos-comunhao)
- 10/09: Toma, Senhor, Minha Vida (oferendas); Tomaste nos Ombros a Cruz (oferendas); Se o Grão de Trigo Não Morrer (comunhao); Santa Cruz (pos-comunhao)
- 17/09: Deus É Rico em Misericórdia (comunhao); Perdão, Senhor (pos-comunhao); Ide por Todo o Mundo (final)
- 24/09: Bendize, Ó Minha Alma, ao Senhor (pos-comunhao); Vem, Vem Louvar (final)

## Validação

- `validar_setembro.py`: 105 checks OK, 0 falhas (19 músicas/missa, 3 por
  momento variável, fixos byte a byte iguais a `_fixos.json`, todas com
  fonte/fonte_url, conteúdos começando com "Tom: ", leituras conferidas).
- Verificação dos SQLs (`/tmp/verificar_sql.py`): 39 inserts por arquivo
  (1 missa + 19 musicas + 19 itens), cor 'verde', sem coluna `oficial`,
  `origem='web'`, posições 0–18, item IDs determinísticos, conteúdo das
  musicas idêntico ao JSON.
- Nada importado no Supabase, nada publicado.

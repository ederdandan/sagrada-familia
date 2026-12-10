# Níveis de dificuldade da cifra — Acervo Sagrada Família

Análise gerada em 2026-12-09 a partir do banco ao vivo (tabela `musicas`, 450 músicas).
Classificação calculada da cifra (`conteudo`) pela função `nivelCifra()` em `js/music.js`
— o nível é calculado, não cadastrado: música nova ou editada ganha o nível sozinha.

## Critérios exatos usados

Extração: só as linhas de cifra (linhas em que ao menos 75% dos tokens são acordes,
regra que o app já usava em `isChordLine`). A letra é ignorada. Acordes contam uma
vez cada (distintos). Pestana no violão: F, F#, Gb, G#, Ab, Bb, B, Eb, Db, C# e as
menores Bm, F#m, Cm, C#m, G#m, D#m, Fm, Gm, A#m, Bbm, Ebm. Notas por acorde:
tríade = 3 notas, com 7ª ou 6ª = 4, com 9ª/11ª/13ª = 5. Mudança de tom = mais de
um "Tom:" diferente na cifra (nenhuma música do acervo tem — 0 casos).

- **Simples**: até 5 acordes diferentes, só maiores/menores básicos, sem pestana,
  sem 7ª, sem extensão (9ª, 6ª, sus, dim, aug, add) e sem inversão.
- **Intermediária**: 6 a 8 acordes diferentes, ou poucos acordes com pestana e/ou 7ª.
- **Difícil**: 12+ acordes diferentes, ou 6+ pestanas, ou 2+ extensões, ou 4+
  inversões, ou mudança de tom — ou 9+ acordes combinados com complexidade
  (4+ pestanas, 1+ extensão ou 2+ inversões).

Ajuste registrado: os limites literais combinados no início (9+ acordes OU 1 extensão
OU 2 inversões, sozinhos) marcavam 55% do acervo como difícil — uma única sus4 ou
dois baixos de passagem (G/B, D/F#) não tornam a música difícil. Com os limites
ajustados, a distribuição ficou 3% / 59% / 37%.

## Contagem por nível

| Nível | Músicas | % |
|---|---|---|
| Simples | 15 | 3,3% |
| Intermediária | 267 | 59,3% |
| Difícil | 168 | 37,3% |
| **Total** | **450** | **100%** |

Cobertura: 450 de 450 músicas tiveram acordes reconhecíveis na cifra (100%).
Nenhuma música ficou sem nível.

## As 15 simples

| Título | Autor | Tom | Acordes | Pestanas | Ext. | Inv. | Notas máx. |
|---|---|---|---|---|---|---|---|
| Aclamação para a Benção dos Ramos | Coral Palestrina | G | 3 | 0 | 0 | 0 | 3 |
| Amai-vos | Marcos Pavan | G | 5 | 0 | 0 | 0 | 3 |
| Bendito sejas Tu | José Alves | G | 4 | 0 | 0 | 0 | 3 |
| Cordeiro de Deus (Cordeiro-04) | Missal Romano (texto litúrgico) | G | 3 | 0 | 0 | 0 | 3 |
| Fico Feliz | Padre Marcelo Rossi | D | 3 | 0 | 0 | 0 | 3 |
| Glória ao Pai Criador | Músicas Católicas | G | 5 | 0 | 0 | 0 | 3 |
| Glória, Glória a Deus nos Altos Céus | Músicas Católicas | D | 3 | 0 | 0 | 0 | 3 |
| Hoje É Tempo de Louvar a Deus | Mons. Jonas Abib | D | 3 | 0 | 0 | 0 | 3 |
| Nasceu Em Belém, a Casa do Pão | — | G | 4 | 0 | 0 | 0 | 3 |
| Recebe, ó Pai | Logos7 (Waldete Alves de Oliveira) | G | 4 | 0 | 0 | 0 | 3 |
| Sagrada Família | Jonny (Jonny Mendes) | G | 3 | 0 | 0 | 0 | 3 |
| Santa Maria, Eu Quero Te Agradecer (Ação de Graças) | Irmã Míria T. Kolling | A | 3 | 0 | 0 | 0 | 3 |
| Senhor, meu Deus, a vós elevo a minha alma | Músicas para Missa | Am | 3 | 0 | 0 | 0 | 3 |
| Vem, Vem, Vem, Espírito Santo | Lara Gaya | G | 5 | 0 | 0 | 0 | 3 |
| Vinde a mim | Ministério São João Paulo II | D | 3 | 0 | 0 | 0 | 3 |

## As 168 difíceis

| Título | Autor | Tom | Acordes | Pestanas | Ext. | Inv. | Notas máx. | Motivo |
|---|---|---|---|---|---|---|---|---|
| A Anunciação (4° Domingo do Advento) | Marcelo Oliveira | G | 12 | 3 | 0 | 3 | 4 | 12 acordes diferentes |
| A Barca (Pescador de Homens) | Cesáreo Gabarain | C | 16 | 4 | 5 | 4 | 5 | 16 acordes diferentes; 5 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| A Festa dos Dons | João de Araújo (letra) / André J. Zamur (música) | C | 11 | 3 | 1 | 0 | 4 | 11 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| A Força da Eucaristia | Irmã Míria T. Kolling | G | 12 | 2 | 1 | 0 | 4 | 12 acordes diferentes |
| A Nossa Oferta Apresentamos no Altar | Maria de Fátima de Oliveira / Frei Joel Postma | C | 10 | 1 | 1 | 1 | 4 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| A Quem Iremos, Senhor? | Pe. José Weber | E | 9 | 7 | 1 | 0 | 4 | 7 pestanas |
| À Santíssima Trindade | Coral Palestrina | G | 11 | 2 | 0 | 2 | 4 | 11 acordes diferentes; 2 inversões |
| A Ti, Senhor, Elevo a Minha Alma (Salmo 25) | GAD | Dm | 16 | 8 | 2 | 0 | 5 | 16 acordes diferentes; 8 pestanas; 2 extensões (9ª, 6ª, sus, dim…) |
| Abençoa | Benedikt Enderle e Valerio Ciprì (Gen Rosso) | A | 12 | 7 | 0 | 1 | 3 | 12 acordes diferentes; 7 pestanas |
| Ação de Graças | Marquinho Rossi | D | 19 | 7 | 5 | 1 | 4 | 19 acordes diferentes; 7 pestanas; 5 extensões (9ª, 6ª, sus, dim…) |
| Alegra-te, Jerusalém | Reginaldo Veloso e Eurivaldo Ferreira | D | 11 | 3 | 1 | 0 | 5 | 11 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Alegres Vamos à Casa do Pai | Irmã Míria T. Kolling | E | 13 | 10 | 2 | 2 | 4 | 13 acordes diferentes; 10 pestanas; 2 extensões (9ª, 6ª, sus, dim…) |
| Amar-Te Mais | Nicodemos Costa (intérprete: Davidson Silva) | G | 8 | 0 | 3 | 2 | 4 | 3 extensões (9ª, 6ª, sus, dim…) |
| Anunciamos o Rei | Comunidade Palavra Viva | F# | 12 | 7 | 0 | 0 | 4 | 12 acordes diferentes; 7 pestanas |
| As Nossas Mãos Se Abrem | José Raimundo Galvão | D | 10 | 5 | 0 | 0 | 4 | 10 acordes diferentes; 5 pestanas |
| As Sementes que Me Deste | José Acácio Santana | D | 10 | 1 | 0 | 2 | 4 | 10 acordes diferentes; 2 inversões |
| Ave Maria, Cheia de Graça | CNBB (Hinário Litúrgico) | Cm | 8 | 7 | 0 | 0 | 3 | 7 pestanas |
| Bem-aventurados | Ocimar de Paula | C | 10 | 1 | 0 | 2 | 4 | 10 acordes diferentes; 2 inversões |
| Bem-Aventurados os que têm um coração de pobre | Frei Joel Postma | E | 7 | 6 | 0 | 0 | 4 | 6 pestanas |
| Bendito Seja Deus Pai | Pe. José Cândido da Silva | E | 9 | 6 | 0 | 0 | 4 | 6 pestanas |
| Bendito Seja Deus Pai | Pe. José Cândido da Silva | E | 9 | 6 | 0 | 0 | 4 | 6 pestanas |
| Bendito Seja Deus Pai | Frei Wanderson Luiz Freitas | G | 14 | 4 | 1 | 1 | 4 | 14 acordes diferentes |
| Bendito Sejas, Ó Rei da Glória | Pe. José Cândido da Silva | Fm | 9 | 6 | 0 | 0 | 4 | 6 pestanas |
| Bendito Sejas, Senhor | Frei Fabretti | C | 11 | 2 | 1 | 0 | 4 | 11 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Cantai ao Senhor Deus um Canto Novo! | Delphim Porto / Pe. José Weber | A | 21 | 11 | 4 | 5 | 4 | 21 acordes diferentes; 11 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| Cantarei Eternamente | Comunidade Católica Shalom | G | 17 | 5 | 6 | 1 | 4 | 17 acordes diferentes; 6 extensões (9ª, 6ª, sus, dim…) |
| Com Pedro e Com Paulo | Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil Pereira (música) | D | 9 | 0 | 0 | 2 | 4 | 9 acordes diferentes; 2 inversões |
| Consagração a Nossa Senhora | Fátima Garibelli | A | 10 | 6 | 0 | 0 | 4 | 6 pestanas |
| Convertei-vos e crede no Evangelho | CNBB | D | 12 | 2 | 1 | 3 | 4 | 12 acordes diferentes |
| Convertei-vos, Voltai a Mim! | Pe. Ney Brasil Pereira | D | 10 | 2 | 1 | 0 | 4 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Crer em Ti | Canal da Graça | E | 9 | 5 | 2 | 0 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Criai em Mim um Coração que Seja Puro | Carlos Tocco e Paulinho de Jesus (Canção Nova) | C | 30 | 3 | 7 | 5 | 5 | 30 acordes diferentes; 7 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| Cristo Ressuscitou, o Sertão Se Abriu em Flor | Reginaldo Veloso | F | 10 | 5 | 0 | 2 | 3 | 10 acordes diferentes; 5 pestanas; 2 inversões |
| Cristo Vence | Tradicional (D.R.) | F | 9 | 4 | 2 | 0 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Daqui do Meu Lugar | Pe. Zezinho | Bb | 7 | 7 | 0 | 2 | 3 | 7 pestanas |
| Das alturas orvalhem os céus | Reginaldo Veloso | Am | 10 | 3 | 0 | 2 | 4 | 10 acordes diferentes; 2 inversões |
| Deixai Vir a Mim as Criancinhas | Aldemar Pinheiro | C | 9 | 3 | 3 | 2 | 4 | 3 extensões (9ª, 6ª, sus, dim…) |
| Deus É Rico em Misericórdia | Frei Telles Ramon / Adenor Leonardo Terra | Bm | 12 | 7 | 0 | 0 | 4 | 12 acordes diferentes; 7 pestanas |
| Diante do Rei | Walmir Alencar | A | 12 | 5 | 2 | 5 | 4 | 12 acordes diferentes; 2 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| É Bom Estarmos Juntos | Ir. Míria T. Kolling | Bb | 11 | 6 | 0 | 1 | 4 | 6 pestanas |
| Eis o tempo de conversão | Pe. José Weber | D | 23 | 3 | 5 | 7 | 5 | 23 acordes diferentes; 5 extensões (9ª, 6ª, sus, dim…); 7 inversões |
| Eis o Tempo de Conversão | Pe. José Weber | D | 23 | 3 | 5 | 7 | 5 | 23 acordes diferentes; 5 extensões (9ª, 6ª, sus, dim…); 7 inversões |
| Eis os Dons | Marcelo Oliveira | D | 10 | 2 | 0 | 3 | 4 | 10 acordes diferentes; 3 inversões |
| Eis-me aqui, Senhor | Pe. Pedro Brito Guimarães / Frei Fabreti | E | 9 | 5 | 0 | 0 | 4 | 9 acordes diferentes; 5 pestanas |
| Em Procissão Vão o Pão e o Vinho | D. Carlos Alberto Navarro (Clamor Celeste) | F | 13 | 8 | 3 | 1 | 5 | 13 acordes diferentes; 8 pestanas; 3 extensões (9ª, 6ª, sus, dim…) |
| Em Teu Altar | Walmir Alencar / Rodrigo Pires | E | 14 | 7 | 2 | 3 | 4 | 14 acordes diferentes; 7 pestanas; 2 extensões (9ª, 6ª, sus, dim…) |
| Em Tudo Dai Graças | Ministério Santo Sopro | G | 9 | 1 | 2 | 0 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Envia-me, Senhor | Juventude Missionária | D | 12 | 6 | 0 | 1 | 3 | 12 acordes diferentes; 6 pestanas |
| És Tu o Messias | Pe. José Weber (José Henrique Weber) | Bm | 10 | 4 | 0 | 0 | 4 | 10 acordes diferentes; 4 pestanas |
| Escuta, Senhor, a Voz do Povo Teu | Frei Telles Ramon / Fr. Wanderson Luiz Freitas | Em | 11 | 4 | 0 | 1 | 4 | 11 acordes diferentes; 4 pestanas |
| Estar em Tuas Mãos | Comunidade Católica Shalom | F#m | 15 | 6 | 0 | 7 | 4 | 15 acordes diferentes; 6 pestanas; 7 inversões |
| Estrela da Manhã | Melissa e Mateus | A | 14 | 6 | 2 | 4 | 4 | 14 acordes diferentes; 6 pestanas; 2 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Eu Confio em Vós | Pe. Reginaldo Manzotti | G | 26 | 6 | 7 | 10 | 4 | 26 acordes diferentes; 6 pestanas; 7 extensões (9ª, 6ª, sus, dim…); 10 inversões |
| Eu Não Sou Digno | Pe. Zezinho, SCJ | G | 10 | 1 | 1 | 0 | 4 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Eu Não Sou Digno | Pe. Zezinho | G | 13 | 1 | 3 | 0 | 5 | 13 acordes diferentes; 3 extensões (9ª, 6ª, sus, dim…) |
| Eu Não Sou Digno | Pe. Zezinho | G | 13 | 1 | 3 | 0 | 5 | 13 acordes diferentes; 3 extensões (9ª, 6ª, sus, dim…) |
| Eu Sou o Bom Pastor | Frei Wanderson Luiz Freitas | G | 17 | 4 | 2 | 7 | 4 | 17 acordes diferentes; 2 extensões (9ª, 6ª, sus, dim…); 7 inversões |
| Eu Vim para que Todos Tenham Vida | Reginaldo Veloso / Pe. José Weber | Em | 9 | 2 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Eu Vim Para Que Todos Tenham Vida | Pe. José Weber | Em | 9 | 2 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Eu Vim Para Que Todos Tenham Vida | Pe. José Weber | Em | 9 | 2 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Eu Vim Para Que Todos Tenham Vida | Reginaldo Veloso / José Weber | Em | 9 | 2 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Família | Ministério Restauração da Fé | G | 11 | 2 | 2 | 3 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Família | Régis Danese | G | 16 | 1 | 3 | 8 | 4 | 16 acordes diferentes; 3 extensões (9ª, 6ª, sus, dim…); 8 inversões |
| Família de Nazaré | Marcelo Leite e Ana Cláudia Santos (intérprete: Bruna Marques) | E | 9 | 5 | 1 | 2 | 5 | 9 acordes diferentes; 5 pestanas; 1 extensão (9ª, 6ª, sus, dim…); 2 inversões |
| Famílias | Jonny (Jonny Mendes) | D | 12 | 2 | 1 | 5 | 4 | 12 acordes diferentes; 5 inversões |
| Fica Conosco | Pe. Ezequiel Dal Pozzo | D | 16 | 4 | 0 | 6 | 3 | 16 acordes diferentes; 6 inversões |
| Fica Conosco, Senhor | Pe. João Carlos | G | 35 | 7 | 5 | 10 | 4 | 35 acordes diferentes; 7 pestanas; 5 extensões (9ª, 6ª, sus, dim…); 10 inversões |
| Fortalecei-me, Ó Espírito Santo | Santo Agostinho | D | 9 | 1 | 8 | 4 | 5 | 8 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Glória ao Pai e ao Filho e ao Espírito Santo | Delphim Rezende Porto | Em | 9 | 3 | 2 | 1 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Graças Te Dou | Kellen Cristine | E | 11 | 9 | 1 | 2 | 3 | 9 pestanas |
| Graças, Pai | Pe. Fábio de Melo | E | 20 | 10 | 5 | 9 | 4 | 20 acordes diferentes; 10 pestanas; 5 extensões (9ª, 6ª, sus, dim…); 9 inversões |
| Guardai-me, ó Deus | Comunidade Católica Shalom | C | 13 | 6 | 2 | 1 | 4 | 13 acordes diferentes; 6 pestanas; 2 extensões (9ª, 6ª, sus, dim…) |
| Hoje a Luz visita o mundo | Fr. Telles Ramon, O. de M. (letra) / Daniel De Angeles (música) | D | 12 | 3 | 1 | 2 | 4 | 12 acordes diferentes |
| Hosana ao Filho de Davi | José Alves | E | 10 | 2 | 0 | 3 | 4 | 10 acordes diferentes; 3 inversões |
| Ide Anunciai | Eliana Ribeiro | Dm | 7 | 2 | 2 | 0 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Ide por Todo o Mundo | Renato Caron | C | 9 | 1 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Ide por Todo o Mundo | Músicas Católicas | C | 9 | 1 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Ide Por Todo o Mundo | Músicas Católicas | C | 9 | 1 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Ide, Anunciai | Eliana Ribeiro | Dm | 7 | 2 | 2 | 0 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Kyrie Eleison (Como a ovelha perdida) | Nicodemos Costa (Comunidade Católica Shalom) | G | 10 | 2 | 1 | 2 | 4 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 2 inversões |
| Mãe do Céu Morena | Pe. Zezinho | D | 12 | 3 | 0 | 3 | 4 | 12 acordes diferentes |
| Mãe do Meu Senhor | Comunidade Católica Missão Maria de Nazaré | C | 30 | 10 | 4 | 7 | 4 | 30 acordes diferentes; 10 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 7 inversões |
| Magnificat | Ministério Amor e Adoração | E | 11 | 5 | 0 | 3 | 3 | 11 acordes diferentes; 5 pestanas; 3 inversões |
| Magnificat | Irmã Míria T. Kolling | D | 17 | 6 | 1 | 2 | 4 | 17 acordes diferentes; 6 pestanas |
| Maria, Mãe da Igreja | Rafael Porto | G | 9 | 2 | 0 | 2 | 3 | 9 acordes diferentes; 2 inversões |
| Mesa da Partilha | Alex N. Luz | Bb | 12 | 10 | 0 | 2 | 4 | 12 acordes diferentes; 10 pestanas |
| Meu Senhor e Meu Deus | Eugênio Jorge | D | 9 | 2 | 1 | 2 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 2 inversões |
| Minha Oferta | Voz de Deus | A | 34 | 20 | 14 | 8 | 5 | 34 acordes diferentes; 20 pestanas; 14 extensões (9ª, 6ª, sus, dim…); 8 inversões |
| Minha Oferta | Voz de Deus | A | 34 | 20 | 14 | 8 | 5 | 34 acordes diferentes; 20 pestanas; 14 extensões (9ª, 6ª, sus, dim…); 8 inversões |
| Misericórdia, ó Senhor, pois pecamos | Salmodiai ao nosso Deus | C | 9 | 2 | 1 | 1 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Nasceu o Salvador | Marcus Lima | F# | 21 | 19 | 1 | 9 | 4 | 21 acordes diferentes; 19 pestanas; 9 inversões |
| Nasceu o Salvador | Não confirmado | D | 20 | 6 | 4 | 5 | 4 | 20 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| Nasceu o Salvador | Marcus Lima | F# | 21 | 19 | 1 | 9 | 4 | 21 acordes diferentes; 19 pestanas; 9 inversões |
| Nasceu-nos hoje um menino | Reginaldo Veloso (letra) / Silvio Milanez (música) | Bm | 11 | 6 | 0 | 1 | 4 | 6 pestanas |
| Nossa Oferta | Comunidade Católica Shalom | A | 17 | 6 | 4 | 4 | 5 | 17 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Nossa Oferta de Amor | Comunidade Católica Shalom | D | 10 | 1 | 1 | 3 | 3 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 3 inversões |
| Nossa Oferta de Amor | Comunidade Católica Shalom | D | 10 | 1 | 1 | 3 | 3 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 3 inversões |
| Nossa Oferta de Amor | Ministério Missionário Shalom (Comunidade Católica Shalom) | D | 10 | 1 | 1 | 3 | 3 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 3 inversões |
| Novo Amanhecer | Comunidade Católica Shalom | C | 21 | 4 | 3 | 4 | 4 | 21 acordes diferentes; 3 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| O Cântico de Maria | Walmir Alencar (Ministério Adoração e Vida) | F | 15 | 10 | 4 | 4 | 5 | 15 acordes diferentes; 10 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| O Cristo Venceu, Aleluia! | Pe. José Cândido da Silva | C | 9 | 4 | 1 | 0 | 4 | 9 acordes diferentes; 4 pestanas; 1 extensão (9ª, 6ª, sus, dim…) |
| O Insulto Me Partiu o Coração | Monges da Abadia da Ressurreição | G#m | 8 | 6 | 1 | 0 | 4 | 6 pestanas |
| Ó Mãe de bondade | Ministério Magnificat | D | 13 | 3 | 5 | 3 | 5 | 13 acordes diferentes; 5 extensões (9ª, 6ª, sus, dim…) |
| Ó Mãe do Redentor | Pe. José Weber | D | 9 | 3 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Ó Meu Deus, Trindade Santa | Irmã Míria T. Kolling | D | 13 | 6 | 1 | 0 | 4 | 13 acordes diferentes; 6 pestanas |
| O Povo de Deus | Pe. Zezinho | Bb | 6 | 6 | 0 | 0 | 4 | 6 pestanas |
| O Povo de Deus | Pe. Zezinho | Bb | 7 | 6 | 0 | 0 | 4 | 6 pestanas |
| O Senhor É a Força de Seu Povo | André Zamur | G | 15 | 4 | 2 | 5 | 4 | 15 acordes diferentes; 2 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| O Senhor é a minha luz e salvação | Católicas | F | 10 | 5 | 1 | 1 | 4 | 10 acordes diferentes; 5 pestanas; 1 extensão (9ª, 6ª, sus, dim…) |
| O Senhor é minha luz e salvação | Católicas | F | 10 | 5 | 1 | 1 | 4 | 10 acordes diferentes; 5 pestanas; 1 extensão (9ª, 6ª, sus, dim…) |
| O Senhor Ressurgiu | Pe. Ney Brasil | Eb | 11 | 10 | 0 | 0 | 4 | 10 pestanas |
| O Senhor Se Manifestou | Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil (música) | C#m | 9 | 7 | 0 | 1 | 4 | 7 pestanas |
| O Senhor Subiu ao Céu | Reginaldo Veloso | Dm | 13 | 5 | 0 | 0 | 4 | 13 acordes diferentes |
| Obrigado, Senhor | Eugênio Jorge | C | 11 | 1 | 0 | 2 | 4 | 11 acordes diferentes; 2 inversões |
| Obrigado, Senhor | Martin Valverde | G | 17 | 4 | 7 | 4 | 5 | 17 acordes diferentes; 7 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Oferta de Amor | Willen Soares | G | 16 | 1 | 1 | 4 | 4 | 16 acordes diferentes; 4 inversões |
| Ofertas Singelas | Pe. Silvino Turco | D | 11 | 3 | 2 | 1 | 5 | 2 extensões (9ª, 6ª, sus, dim…) |
| Ofertas Singelas | Pe. Silvino Turco | D | 11 | 3 | 2 | 1 | 5 | 2 extensões (9ª, 6ª, sus, dim…) |
| Ofertório | Maria do Rosário | Em | 13 | 6 | 0 | 0 | 4 | 13 acordes diferentes; 6 pestanas |
| Pão da Vida | Eliana Ribeiro | D | 12 | 1 | 0 | 9 | 4 | 12 acordes diferentes; 9 inversões |
| Pão da Vida (Na Comunhão, Jesus Se Dá no Pão) | Católica Jovem | E | 10 | 4 | 2 | 1 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Pão do Céu | Banda Rezza | G | 16 | 3 | 6 | 5 | 4 | 16 acordes diferentes; 6 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| Pão e Vinho | Ministério Amor e Adoração | A | 16 | 6 | 4 | 4 | 4 | 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Pão e Vinho | Carlos Tocco e Thiago Tomé | A | 16 | 6 | 4 | 4 | 4 | 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Pão e Vinho | Carlos Tocco e Thiago Tomé (Ministério Amor e Adoração) | A | 16 | 6 | 4 | 4 | 4 | 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Pão e Vinho | Carlos Eduardo da Silva / Thiago Tomé | A | 16 | 6 | 4 | 4 | 4 | 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Perdoa-me | Comunidade Católica Shalom | E | 13 | 6 | 2 | 3 | 4 | 13 acordes diferentes; 6 pestanas; 2 extensões (9ª, 6ª, sus, dim…) |
| Peregrinos de Esperança (Hino Oficial do Jubileu 2025) | Antonio Cartageno / Pierangelo Sequeri / Francesco Meneghello | F | 20 | 6 | 3 | 7 | 4 | 20 acordes diferentes; 6 pestanas; 3 extensões (9ª, 6ª, sus, dim…); 7 inversões |
| Povos, Batei Palmas | C. Silva | Eb | 6 | 6 | 0 | 0 | 3 | 6 pestanas |
| Preparai o Caminho | Marcelo Oliveira | G | 11 | 1 | 1 | 3 | 3 | 11 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 3 inversões |
| Provai e vede quão suave é o Senhor | Flávio Cardoso Matias | C | 13 | 3 | 0 | 4 | 4 | 13 acordes diferentes; 4 inversões |
| Purifica-me, Senhor | Pe. João Carlos | C | 16 | 2 | 0 | 3 | 4 | 16 acordes diferentes |
| Que Germine o Salvador | Pe. Silvio Milanez | D | 9 | 3 | 1 | 0 | 4 | 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Recebe, Senhor, nossos dons | Leandro Dim | E | 11 | 5 | 2 | 1 | 4 | 2 extensões (9ª, 6ª, sus, dim…) |
| Sacramento da Comunhão | Diácono Nelsinho Corrêa (intérprete: Eliana Ribeiro) | G | 17 | 2 | 1 | 5 | 4 | 17 acordes diferentes; 5 inversões |
| Sacramento da Comunhão | Ana Lúcia, Dalvimar Gallo e Diácono Nelsinho Corrêa | D | 23 | 7 | 6 | 6 | 5 | 23 acordes diferentes; 7 pestanas; 6 extensões (9ª, 6ª, sus, dim…); 6 inversões |
| Sacrário Teu | Ministério Eterna Aliança (letra: Rita Cristine Volcan) | E | 23 | 14 | 9 | 4 | 4 | 23 acordes diferentes; 14 pestanas; 9 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Sagrada Família | Rodrigo Ferreira e Daniel Stavarengo (Banda Louvor e Glória) | D | 18 | 4 | 2 | 5 | 4 | 18 acordes diferentes; 2 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| Salmo 22 — O Senhor é o Pastor que me Conduz | Comunidade Católica Shalom | D | 14 | 4 | 6 | 2 | 5 | 14 acordes diferentes; 6 extensões (9ª, 6ª, sus, dim…) |
| Santa Cruz | Irmã Kelly Patrícia | Em | 13 | 3 | 0 | 1 | 3 | 13 acordes diferentes |
| Sempre Te Darei Graças | Coral Pequenos Cantores de Curitiba | B | 9 | 7 | 1 | 1 | 4 | 7 pestanas |
| Senhor, vem salvar teu povo | Pe. José Weber | Em | 18 | 12 | 0 | 0 | 4 | 18 acordes diferentes; 12 pestanas |
| Senhora das Dores | Sebastião Nunes | A | 11 | 6 | 0 | 2 | 4 | 6 pestanas |
| Te louvo, meu Senhor | J. Thomaz Filho e Fr. Fabreti | F | 11 | 5 | 0 | 0 | 4 | 11 acordes diferentes; 5 pestanas |
| Toma, Senhor, Minha Vida | Glaucio Luiz e Marcia Valéria | E | 15 | 7 | 4 | 1 | 5 | 15 acordes diferentes; 7 pestanas; 4 extensões (9ª, 6ª, sus, dim…) |
| Tomai, Senhor | Maria do Rosário | E | 9 | 5 | 0 | 0 | 4 | 9 acordes diferentes; 5 pestanas |
| Tomaste nos Ombros a Cruz | Dom André Martins (Abadia da Ressurreição) | Em | 10 | 4 | 0 | 0 | 4 | 10 acordes diferentes; 4 pestanas |
| Transfigurado | Marcelo Oliveira — letra: Missal Romano | Em | 13 | 4 | 2 | 1 | 4 | 13 acordes diferentes; 2 extensões (9ª, 6ª, sus, dim…) |
| Trindade Santa (Dunga) | Dunga | Em | 13 | 2 | 4 | 0 | 4 | 13 acordes diferentes; 4 extensões (9ª, 6ª, sus, dim…) |
| Trindade Santa (Kyrios Dei) | Kyrios Dei | Em | 24 | 9 | 3 | 4 | 5 | 24 acordes diferentes; 9 pestanas; 3 extensões (9ª, 6ª, sus, dim…); 4 inversões |
| Tu És a Luz, Senhor | Reginaldo Veloso | D | 14 | 2 | 2 | 3 | 4 | 14 acordes diferentes; 2 extensões (9ª, 6ª, sus, dim…) |
| Tu És Pedro | Marcelo Oliveira | D | 12 | 2 | 1 | 4 | 4 | 12 acordes diferentes; 4 inversões |
| Tu Nos Atraíste | Nicodemos Costa / Cristiano Pinheiro / Leonardo Biondo / Wilde Fabio / Leozany / Fernando Martins | D | 22 | 10 | 2 | 5 | 4 | 22 acordes diferentes; 10 pestanas; 2 extensões (9ª, 6ª, sus, dim…); 5 inversões |
| Tudo o Que Tenho | Banda Em Nome do Pai | E | 10 | 6 | 1 | 5 | 4 | 6 pestanas; 5 inversões |
| Tudo Posso | Celina Borges | G | 15 | 4 | 1 | 4 | 4 | 15 acordes diferentes; 4 inversões |
| Um Só Corpo | Comunidade Católica Shalom | G | 10 | 0 | 0 | 4 | 3 | 4 inversões |
| Um Só Corpo | Comunidade Católica Shalom | G | 10 | 0 | 0 | 4 | 3 | 4 inversões |
| Vem Comigo à Minha Mesa | J. Thomaz Filho (letra) / Ir. Míria T. Kolling (música) | F | 11 | 3 | 1 | 0 | 4 | 11 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Vem e Segue-me | Gen Rosso | G | 12 | 2 | 1 | 3 | 4 | 12 acordes diferentes |
| Vem Espírito Santo | Cláudio Castro | Bb | 14 | 12 | 1 | 2 | 4 | 14 acordes diferentes; 12 pestanas |
| Vem Espírito Santo | Eliana Ribeiro | Cm | 18 | 16 | 0 | 6 | 4 | 18 acordes diferentes; 16 pestanas; 6 inversões |
| Vem Espírito Santo | Laércio Oliveira | C | 10 | 1 | 1 | 1 | 4 | 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…) |
| Vem, Espírito Santo | Comunidade Católica Shalom | F# | 10 | 7 | 2 | 2 | 5 | 7 pestanas; 2 extensões (9ª, 6ª, sus, dim…) |
| Vida e Bíblia | Fr. Luiz Turra | F# | 20 | 16 | 5 | 8 | 5 | 20 acordes diferentes; 16 pestanas; 5 extensões (9ª, 6ª, sus, dim…); 8 inversões |
| Vimos a Sua Estrela no Oriente | Marcus Vinícius Lima | F | 10 | 6 | 1 | 1 | 4 | 6 pestanas |
| Vinde a Mim | Lucinha Rodrigues | D | 14 | 5 | 1 | 3 | 4 | 14 acordes diferentes |
| Vinde, Adoremos a Deus | Gílson Celerino | Bb | 11 | 7 | 0 | 0 | 4 | 7 pestanas |
| Vós Nos Destes, Senhor | Frei Wanderson Luiz | Eb | 13 | 9 | 3 | 1 | 4 | 13 acordes diferentes; 9 pestanas; 3 extensões (9ª, 6ª, sus, dim…) |

## Nível de cada cópia nas 42 duplicadas (título + tom iguais)

Para decidir qual versão manter: em geral, prefira a cópia mais usada em missas
(ver analise-duplicadas-2026-12-09.md) e, em caso de empate, a de nível mais baixo —
a banda toca a versão simples/intermediária com mais facilidade. Atenção: "Família"
em G provavelmente são duas músicas diferentes com o mesmo nome.

### 1. A Mesa Santa · Tom A (2x)

- **Intermediária** — Pe. Almir G. dos Reis · 8 acordes
- **Intermediária** — Pe. Almir G. dos Reis (letra) / Fr. Valtair Francisco da Silva (música) · 6 acordes

### 2. À Senhora Aparecida · Tom G (2x)

- **Intermediária** — Pe. Zezinho · 6 acordes
- **Intermediária** — Pe. Zezinho · 6 acordes

### 3. Alegres vamos à casa do Pai · Tom D (2x)

- **Intermediária** — Ir. Míria T. Kolling · 7 acordes
- **Intermediária** — CNBB · 7 acordes

### 4. Bem-aventurados · Tom C (2x)

- **Difícil** — Ocimar de Paula · 10 acordes · 10 acordes diferentes; 2 inversões
- **Intermediária** — Marcos da Matta e Cristiane da Matta · 5 acordes

### 5. Bendito Seja Deus Pai · Tom E (2x)

- **Difícil** — Pe. José Cândido da Silva · 9 acordes · 6 pestanas
- **Difícil** — Pe. José Cândido da Silva · 9 acordes · 6 pestanas

### 6. Brilhe a Vossa Luz · Tom C (2x)

- **Intermediária** — Pe. Ney Brasil · 4 acordes
- **Intermediária** — CNBB · 4 acordes

### 7. Convertei-vos e crede no Evangelho · Tom D (3x)

- **Difícil** — CNBB · 12 acordes · 12 acordes diferentes
- **Intermediária** — Fr. Luiz Turra · 7 acordes
- **Intermediária** — Fr. Luiz Turra · 7 acordes

### 8. Cordeiro de Deus · Tom G (2x)

- **Intermediária** — Marcelo Oliveira — letra: Missal Romano · 5 acordes
- **Intermediária** — Marcelo Oliveira · 5 acordes

### 9. De mãos estendidas · Tom Dm (2x)

- **Intermediária** — Coral Palestrina · 9 acordes
- **Intermediária** — Coral Palestrina · 8 acordes

### 10. Eis o Cordeiro de Deus · Tom D (2x)

- **Intermediária** — Marcus Lima · 8 acordes
- **Intermediária** — Marcus Vinícius Lima · 8 acordes

### 11. Eis o tempo de conversão · Tom D (2x)

- **Difícil** — Pe. José Weber · 23 acordes · 23 acordes diferentes; 5 extensões (9ª, 6ª, sus, dim…); 7 inversões
- **Difícil** — Pe. José Weber · 23 acordes · 23 acordes diferentes; 5 extensões (9ª, 6ª, sus, dim…); 7 inversões

### 12. Este Sacrifício de Louvor · Tom F (2x)

- **Intermediária** — Pe. Ney Brasil · 10 acordes
- **Intermediária** — Pe. Ney Brasil Pereira · 10 acordes

### 13. Eu Não Sou Digno · Tom G (3x)

- **Difícil** — Pe. Zezinho, SCJ · 10 acordes · 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)
- **Difícil** — Pe. Zezinho · 13 acordes · 13 acordes diferentes; 3 extensões (9ª, 6ª, sus, dim…)
- **Difícil** — Pe. Zezinho · 13 acordes · 13 acordes diferentes; 3 extensões (9ª, 6ª, sus, dim…)

### 14. Eu Sou a Videira · Tom D (2x)

- **Intermediária** — CNBB · 6 acordes
- **Intermediária** — Marcelo Oliveira · 8 acordes

### 15. Eu Sou o Pão da Vida · Tom G (2x)

- **Intermediária** — Padre Cícero Roberto Vieira · 7 acordes
- **Intermediária** — Agnus Dei · 10 acordes

### 16. Eu sou o pão vivo descido do céu · Tom F (2x)

- **Intermediária** — Carlos Silva · 6 acordes
- **Intermediária** — Carlos Silva · 6 acordes

### 17. Eu Vim para que Todos Tenham Vida · Tom Em (4x)

- **Difícil** — Reginaldo Veloso / Pe. José Weber · 9 acordes · 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)
- **Difícil** — Pe. José Weber · 9 acordes · 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)
- **Difícil** — Pe. José Weber · 9 acordes · 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)
- **Difícil** — Reginaldo Veloso / José Weber · 9 acordes · 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)

### 18. Família · Tom G (2x)

- **Difícil** — Ministério Restauração da Fé · 11 acordes · 2 extensões (9ª, 6ª, sus, dim…)
- **Difícil** — Régis Danese · 16 acordes · 16 acordes diferentes; 3 extensões (9ª, 6ª, sus, dim…); 8 inversões

### 19. Fica conosco, Senhor · Tom G (2x)

- **Intermediária** — Pe. João Carlos · 11 acordes
- **Difícil** — Pe. João Carlos · 35 acordes · 35 acordes diferentes; 7 pestanas; 5 extensões (9ª, 6ª, sus, dim…); 10 inversões

### 20. Glória ao Pai Criador · Tom G (2x)

- **Intermediária** — Músicas Católicas · 5 acordes
- **Simples** — Músicas Católicas · 5 acordes

### 21. Glória, Glória a Deus nos Altos Céus · Tom D (2x)

- **Intermediária** — Músicas Católicas · 5 acordes
- **Simples** — Músicas Católicas · 3 acordes

### 22. Ide por Todo o Mundo · Tom C (3x)

- **Difícil** — Renato Caron · 9 acordes · 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)
- **Difícil** — Músicas Católicas · 9 acordes · 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)
- **Difícil** — Músicas Católicas · 9 acordes · 9 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…)

### 23. Imaculada, Maria de Deus · Tom G (2x)

- **Intermediária** — Frei Fabreti — letra: José Thomaz Filho · 6 acordes
- **Intermediária** — Música: Frei Fabreti; letra: José Thomaz Filho · 6 acordes

### 24. Maria, Mãe dos Caminhantes · Tom F (2x)

- **Intermediária** — Pe. Geraldo Pennock · 6 acordes
- **Intermediária** — Pe. Geraldo Pennock · 6 acordes

### 25. Minha Oferta · Tom A (2x)

- **Difícil** — Voz de Deus · 34 acordes · 34 acordes diferentes; 20 pestanas; 14 extensões (9ª, 6ª, sus, dim…); 8 inversões
- **Difícil** — Voz de Deus · 34 acordes · 34 acordes diferentes; 20 pestanas; 14 extensões (9ª, 6ª, sus, dim…); 8 inversões

### 26. Minha Vida Tem Sentido · Tom D (2x)

- **Intermediária** — Pe. Zezinho · 5 acordes
- **Intermediária** — Pe. Zezinho, SCJ · 5 acordes

### 27. Nasceu o Salvador · Tom F# (2x)

- **Difícil** — Marcus Lima · 21 acordes · 21 acordes diferentes; 19 pestanas; 9 inversões
- **Difícil** — Marcus Lima · 21 acordes · 21 acordes diferentes; 19 pestanas; 9 inversões

### 28. Nossa Oferta de Amor · Tom D (4x)

- **Difícil** — Comunidade Católica Shalom · 10 acordes · 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 3 inversões
- **Intermediária** — Comunidade Católica Shalom · 8 acordes
- **Difícil** — Comunidade Católica Shalom · 10 acordes · 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 3 inversões
- **Difícil** — Ministério Missionário Shalom (Comunidade Católica Shalom) · 10 acordes · 10 acordes diferentes; 1 extensão (9ª, 6ª, sus, dim…); 3 inversões

### 29. Nossa Oferta na Trindade Santa · Tom F (2x)

- **Intermediária** — Coral Palestrina · 8 acordes
- **Intermediária** — Coral Palestrina · 8 acordes

### 30. O Povo de Deus · Tom Bb (2x)

- **Difícil** — Pe. Zezinho · 6 acordes · 6 pestanas
- **Difícil** — Pe. Zezinho · 7 acordes · 6 pestanas

### 31. Oferta de Amor · Tom G (2x)

- **Difícil** — Willen Soares · 16 acordes · 16 acordes diferentes; 4 inversões
- **Intermediária** — Ministério Koinonya de Louvor · 6 acordes

### 32. Ofertas Singelas · Tom D (2x)

- **Difícil** — Pe. Silvino Turco · 11 acordes · 2 extensões (9ª, 6ª, sus, dim…)
- **Difícil** — Pe. Silvino Turco · 11 acordes · 2 extensões (9ª, 6ª, sus, dim…)

### 33. Oração de São Francisco · Tom Am (4x)

- **Intermediária** — Pe. Irala · 8 acordes
- **Intermediária** — Padre Marcelo Rossi · 8 acordes
- **Intermediária** — Pe. Casimiro Irala, sj · 8 acordes
- **Intermediária** — Pe. Irala · 8 acordes

### 34. Pão da Vida · Tom G (4x)

- **Intermediária** — Não confirmado · 5 acordes
- **Intermediária** — Ministério Príncipe da Paz · 8 acordes
- **Intermediária** — Músicas Católicas · 5 acordes
- **Intermediária** — Pe. Marcelo Rossi · 7 acordes

### 35. Pão e Vinho · Tom A (4x)

- **Difícil** — Ministério Amor e Adoração · 16 acordes · 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões
- **Difícil** — Carlos Tocco e Thiago Tomé · 16 acordes · 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões
- **Difícil** — Carlos Tocco e Thiago Tomé (Ministério Amor e Adoração) · 16 acordes · 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões
- **Difícil** — Carlos Eduardo da Silva / Thiago Tomé · 16 acordes · 16 acordes diferentes; 6 pestanas; 4 extensões (9ª, 6ª, sus, dim…); 4 inversões

### 36. Reunidos aqui · Tom G (2x)

- **Intermediária** — Padre Marcelo Rossi · 4 acordes
- **Intermediária** — Padre Marcelo Rossi · 5 acordes

### 37. Sal da Terra · Tom C (2x)

- **Intermediária** — Pe. Zezinho · 4 acordes
- **Intermediária** — Pe. Zezinho · 4 acordes

### 38. Senhor, vem salvar teu povo · Tom Em (2x)

- **Difícil** — Pe. José Weber · 18 acordes · 18 acordes diferentes; 12 pestanas
- **Intermediária** — Pe. José Weber · 9 acordes

### 39. Um Só Corpo · Tom G (2x)

- **Difícil** — Comunidade Católica Shalom · 10 acordes · 4 inversões
- **Difícil** — Comunidade Católica Shalom · 10 acordes · 4 inversões

### 40. Vem, Senhor, Nossa Esperança · Tom A (2x)

- **Intermediária** — sem autor · 8 acordes
- **Intermediária** — Banda Capella · 7 acordes

### 41. Vem, Vem, Vem, Espírito Santo · Tom G (3x)

- **Simples** — Lara Gaya · 5 acordes
- **Intermediária** — Lara Gaya · 10 acordes
- **Intermediária** — Católica Jovem · 8 acordes

### 42. Vinde a mim · Tom D (3x)

- **Simples** — Ministério São João Paulo II · 3 acordes
- **Difícil** — Lucinha Rodrigues · 14 acordes · 14 acordes diferentes
- **Intermediária** — Grupo Chamas · 8 acordes

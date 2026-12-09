# Santos do dia — lista completa (365 dias)

Fonte: API de liturgia https://liturgia.up.railway.app/v2/ varrida para todos os 365 dias de 2026 em 09/12/2026 (bruto em `api-2026.json`, só título/cor). Conferido contra o Calendário Romano + Brasil e contra `FIXAS` em `js/liturgy.js`.

## Regras da lista

- Um santo por dia; mapa `MM-DD → [nome, slug]` em `js/santos.js`.
- Entram só os dias em que a API nomeia a celebração (memória obrigatória ou festa de santo) **mais 7 festas/memórias obrigatórias que em 2026 caíram no domingo e a API escondeu atrás do título dominical**: 25/01 Conversão de São Paulo, 22/02 Cátedra de São Pedro, 26/07 Joaquim e Ana, 04/10 Francisco de Assis, 18/10 São Lucas, 13/12 Santa Luzia, 27/12 São João Apóstolo.
- **Não entram**: solenidades e festas do Senhor (já têm imagem em `assets/solenidades/web/` ou o `santoDoDia()` bloqueia rank S/FS); dias de semana sem celebração própria (193 dias — ficam com a rosácea, decisão do Eder em 09/12/2026); memoriais **facultativos** que a API de 2026 não nomeia (ex.: São Sebastião 20/01, São José Operário 01/05, Perpétua e Felicidade 07/03, João de Deus 08/03, Juan Diego 09/12, Loreto 10/12, Dâmaso 11/12) — podem ser acrescentados numa revisão futura a partir do calendário impresso, 1 linha no mapa + 1 imagem cada.
- Festas móveis (Páscoa, Ascensão, Pentecostes, Trindade, Corpus Christi, Sagrado Coração, Cristo Rei) continuam resolvidas pelo calendário em `js/liturgy.js`, não pelo mapa.
- Mesmo santo em dois dias reutiliza a mesma imagem: 29/08 Martírio de São João Batista reutiliza `joao-batista` (solenidade); 22/02 Cátedra de São Pedro reutiliza a amostra de São Pedro; 01/10 Santa Teresa do Menino Jesus reutiliza a amostra de Santa Teresinha.
- Nomes marianos normalizados para a forma 'Nossa Senhora ...' (como dezembro fez com Guadalupe); Santa Dulce dos Pobres é o nome litúrgico oficial (a API traz 'Santa Dulce Lopes Pontes').

## Contagem

- **84 dias com santo no mapa** (janeiro 8, fevereiro 5, março 0, abril 2, maio 4, junho 6, julho 11, agosto 14, setembro 8, outubro 9, novembro 9, dezembro 8).
- **6 já feitos** (dezembro, commit e5ce676).
- **3 reutilizam imagem existente** (São Pedro, São João Batista, Santa Teresinha).
- **75 imagens novas a gerar** no estilo mosaico aprovado.
- **193 dias sem santo** → rosácea (decisão do Eder).
- Solenidades/festas do Senhor com imagem própria: 19 em `assets/solenidades/web/`.

## Tabela completa

| Data | Santo | Slug | Origem |
|---|---|---|---|
| 02/01 | Santos Basílio Magno e Gregório Nazianzeno | `santos-basilio-magno-e-gregorio-nazianzeno` | api |
| 17/01 | Santo Antão | `santo-antao` | api |
| 21/01 | Santa Inês | `santa-ines` | api |
| 24/01 | São Francisco de Sales | `sao-francisco-de-sales` | api |
| 25/01 | Conversão de São Paulo | `sao-paulo` | domingo |
| 26/01 | Santos Timóteo e Tito | `santos-timoteo-e-tito` | api |
| 28/01 | Santo Tomás de Aquino | `santo-tomas-de-aquino` | api |
| 31/01 | São João Bosco | `sao-joao-bosco` | api |
| 05/02 | Santa Águeda | `santa-agueda` | api |
| 06/02 | São Paulo Miki e companheiros | `sao-paulo-miki-e-companheiros` | api |
| 10/02 | Santa Escolástica | `santa-escolastica` | api |
| 14/02 | Santos Cirilo e Metódio | `santos-cirilo-e-metodio` | api |
| 22/02 | Cátedra de São Pedro | `sao-pedro` | domingo (reutiliza: amostra-sao-pedro) |
| 25/04 | São Marcos | `sao-marcos` | api |
| 29/04 | Santa Catarina de Sena | `santa-catarina-de-sena` | api |
| 02/05 | Santo Atanásio | `santo-atanasio` | api |
| 14/05 | São Matias | `sao-matias` | api |
| 25/05 | Nossa Senhora, Mãe da Igreja | `nossa-senhora-mae-da-igreja` | api |
| 26/05 | São Filipe Néri | `sao-filipe-neri` | api |
| 01/06 | São Justino | `sao-justino` | api |
| 03/06 | São Carlos Lwanga e companheiros | `sao-carlos-lwanga-e-companheiros` | api |
| 05/06 | São Bonifácio | `sao-bonifacio` | api |
| 09/06 | São José de Anchieta | `sao-jose-de-anchieta` | api |
| 11/06 | São Barnabé | `sao-barnabe` | api |
| 13/06 | Imaculado Coração de Maria | `imaculado-coracao-de-maria` | api |
| 03/07 | São Tomé | `sao-tome` | api |
| 09/07 | Santa Paulina | `santa-paulina` | api |
| 11/07 | São Bento | `sao-bento` | api |
| 15/07 | São Boaventura | `sao-boaventura` | api |
| 16/07 | Nossa Senhora do Carmo | `nossa-senhora-do-carmo` | api |
| 17/07 | Bem-aventurado Inácio de Azevedo e companheiros | `bem-aventurado-inacio-de-azevedo-e-companheiros` | api |
| 22/07 | Santa Maria Madalena | `santa-maria-madalena` | api |
| 25/07 | São Tiago | `sao-tiago` | api |
| 26/07 | Santos Joaquim e Ana | `santos-joaquim-e-ana` | domingo |
| 29/07 | Santos Marta, Maria e Lázaro | `santos-marta-maria-e-lazaro` | api |
| 31/07 | Santo Inácio de Loyola | `santo-inacio-de-loyola` | api |
| 01/08 | Santo Afonso Maria de Ligório | `santo-afonso-maria-de-ligorio` | api |
| 04/08 | São João Maria Vianney | `sao-joao-maria-vianney` | api |
| 08/08 | São Domingos | `sao-domingos` | api |
| 10/08 | São Lourenço | `sao-lourenco` | api |
| 11/08 | Santa Clara | `santa-clara` | api |
| 13/08 | Santa Dulce dos Pobres | `santa-dulce-dos-pobres` | api |
| 14/08 | São Maximiliano Kolbe | `sao-maximiliano-kolbe` | api |
| 20/08 | São Bernardo | `sao-bernardo` | api |
| 21/08 | São Pio X | `sao-pio-x` | api |
| 22/08 | Nossa Senhora Rainha | `nossa-senhora-rainha` | api |
| 24/08 | São Bartolomeu | `sao-bartolomeu` | api |
| 27/08 | Santa Mônica | `santa-monica` | api |
| 28/08 | Santo Agostinho | `santo-agostinho` | api |
| 29/08 | São João Batista | `joao-batista` | api (reutiliza: solenidade-joao-batista) |
| 03/09 | São Gregório Magno | `sao-gregorio-magno` | api |
| 08/09 | Natividade de Nossa Senhora | `natividade-de-nossa-senhora` | api |
| 15/09 | Nossa Senhora das Dores | `nossa-senhora-das-dores` | api |
| 16/09 | Santos Cornélio e Cipriano | `santos-cornelio-e-cipriano` | api |
| 21/09 | São Mateus | `sao-mateus` | api |
| 23/09 | São Pio de Pietrelcina | `sao-pio-de-pietrelcina` | api |
| 29/09 | Santos Miguel, Gabriel e Rafael | `santos-miguel-gabriel-e-rafael` | api |
| 30/09 | São Jerônimo | `sao-jeronimo` | api |
| 01/10 | Santa Teresa do Menino Jesus | `santa-teresa-do-menino-jesus` | api (reutiliza: amostra-santa-teresinha) |
| 02/10 | Santos Anjos da Guarda | `santos-anjos-da-guarda` | api |
| 03/10 | Santos Mártires de Cunhaú | `santos-martires-de-cunhau` | api |
| 04/10 | São Francisco de Assis | `sao-francisco-de-assis` | domingo |
| 07/10 | Nossa Senhora do Rosário | `nossa-senhora-do-rosario` | api |
| 15/10 | Santa Teresa de Jesus | `santa-teresa-de-jesus` | api |
| 17/10 | Santo Inácio de Antioquia | `santo-inacio-de-antioquia` | api |
| 18/10 | São Lucas | `sao-lucas` | domingo |
| 28/10 | Santos Simão e Judas | `santos-simao-e-judas` | api |
| 04/11 | São Carlos Borromeu | `sao-carlos-borromeu` | api |
| 10/11 | São Leão Magno | `sao-leao-magno` | api |
| 11/11 | São Martinho de Tours | `sao-martinho-de-tours` | api |
| 12/11 | São Josafá | `sao-josafa` | api |
| 17/11 | Santa Isabel da Hungria | `santa-isabel-da-hungria` | api |
| 19/11 | Santos Roque González e companheiros | `santos-roque-gonzalez-e-companheiros` | api |
| 21/11 | Apresentação de Nossa Senhora | `apresentacao-de-nossa-senhora` | api |
| 24/11 | Santo André Dung-Lac e companheiros | `santo-andre-dung-lac-e-companheiros` | api |
| 30/11 | Santo André | `santo-andre` | api |
| 03/12 | São Francisco Xavier | `sao-francisco-xavier` | api (reutiliza: feito-dezembro) |
| 07/12 | Santo Ambrósio | `santo-ambrosio` | api (reutiliza: feito-dezembro) |
| 12/12 | Nossa Senhora de Guadalupe | `nossa-senhora-guadalupe` | api (reutiliza: feito-dezembro) |
| 13/12 | Santa Luzia | `santa-luzia` | domingo |
| 14/12 | São João da Cruz | `sao-joao-da-cruz` | api (reutiliza: feito-dezembro) |
| 26/12 | Santo Estêvão | `santo-estevao` | api (reutiliza: feito-dezembro) |
| 27/12 | São João, Apóstolo | `sao-joao-apostolo` | domingo |
| 28/12 | Santos Inocentes | `santos-inocentes` | api (reutiliza: feito-dezembro) |

## Status por mês

| Mês | Dias | Status |
|---|---|---|
| janeiro | 8 | publicado (sf-v1.9.19) |
| fevereiro | 5 | publicado (sf-v1.9.19) |
| março | 0 | nada a fazer |
| abril | 2 | publicado (sf-v1.9.20) |
| maio | 4 | 3 publicados (sf-v1.9.20); Mãe da Igreja resolvida pelo calendário (Páscoa + 50) em js/liturgy.js |
| junho | 6 | 5 publicados (sf-v1.9.20); Imaculado Coração de Maria resolvido pelo calendário (Páscoa + 69) em js/liturgy.js — exceto em 2028, quando 24/06 é a solenidade da Natividade de São João Batista e o Imaculado Coração fica deslocado |
| julho | 11 | publicado (sf-v1.9.21) |
| agosto | 14 | publicado (sf-v1.9.21); 29/08 reutiliza joao-batista da solenidade |
| setembro | 8 | publicado (sf-v1.9.21) |
| outubro | 9 | publicado (sf-v1.9.22); 01/10 reutiliza a amostra de Santa Teresinha |
| novembro | 9 | publicado (sf-v1.9.22) |
| dezembro | 8 | completo — publicado (sf-v1.9.22); faltavam 13/12 Santa Luzia e 27/12 São João Apóstolo |

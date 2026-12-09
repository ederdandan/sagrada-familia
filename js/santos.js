// Santos do dia com imagem em mosaico (assets/santos/web/<slug>.jpg).
// Mapa MM-DD → [nome, slug]. Lotes de dezembro/2026, janeiro e
// fevereiro, estilo aprovado pelo ministério; os demais meses entram
// aqui quando forem gerados. Lista completa e regras em
// santos-lista-365.md (84 dias com santo; março não tem nenhum).
// Só santos de data fixa. Festas móveis e solenidades continuam sendo
// resolvidas por diaLiturgico/solenidadeDoDia em js/liturgy.js — este
// mapa nunca substitui uma solenidade nem um domingo privilegiado.
// Exceção documentada: Nossa Senhora Mãe da Igreja (25/05 em 2026) e
// Imaculado Coração de Maria (13/06 em 2026) são festas MÓVEIS — as
// imagens foram geradas (assets/santos/web/nossa-senhora-mae-da-igreja.jpg
// e imaculado-coracao-de-maria.jpg) mas NÃO entram neste mapa fixo, pois
// em 2027 elas caem noutras datas (25/05/2027 é 3ª feira do Tempo Comum
// e 13/06/2027 é domingo). Precisam de resolução pelo calendário.
export const SANTOS = {
  // Janeiro
  '01-02': ['Santos Basílio Magno e Gregório Nazianzeno', 'santos-basilio-magno-e-gregorio-nazianzeno'],
  '01-17': ['Santo Antão', 'santo-antao'],
  '01-21': ['Santa Inês', 'santa-ines'],
  '01-24': ['São Francisco de Sales', 'sao-francisco-de-sales'],
  '01-25': ['Conversão de São Paulo', 'sao-paulo'],
  '01-26': ['Santos Timóteo e Tito', 'santos-timoteo-e-tito'],
  '01-28': ['Santo Tomás de Aquino', 'santo-tomas-de-aquino'],
  '01-31': ['São João Bosco', 'sao-joao-bosco'],
  // Fevereiro
  '02-05': ['Santa Águeda', 'santa-agueda'],
  '02-06': ['São Paulo Miki e companheiros', 'sao-paulo-miki-e-companheiros'],
  '02-10': ['Santa Escolástica', 'santa-escolastica'],
  '02-14': ['Santos Cirilo e Metódio', 'santos-cirilo-e-metodio'],
  '02-22': ['Cátedra de São Pedro', 'sao-pedro'],
  // Abril
  '04-25': ['São Marcos', 'sao-marcos'],
  '04-29': ['Santa Catarina de Sena', 'santa-catarina-de-sena'],
  // Maio
  '05-02': ['Santo Atanásio', 'santo-atanasio'],
  '05-14': ['São Matias', 'sao-matias'],
  '05-26': ['São Filipe Néri', 'sao-filipe-neri'],
  // Junho
  '06-01': ['São Justino', 'sao-justino'],
  '06-03': ['São Carlos Lwanga e companheiros', 'sao-carlos-lwanga-e-companheiros'],
  '06-05': ['São Bonifácio', 'sao-bonifacio'],
  '06-09': ['São José de Anchieta', 'sao-jose-de-anchieta'],
  '06-11': ['São Barnabé', 'sao-barnabe'],
  // Julho
  '07-03': ['São Tomé', 'sao-tome'],
  '07-09': ['Santa Paulina', 'santa-paulina'],
  '07-11': ['São Bento', 'sao-bento'],
  '07-15': ['São Boaventura', 'sao-boaventura'],
  '07-16': ['Nossa Senhora do Carmo', 'nossa-senhora-do-carmo'],
  '07-17': ['Bem-aventurado Inácio de Azevedo e companheiros', 'bem-aventurado-inacio-de-azevedo-e-companheiros'],
  '07-22': ['Santa Maria Madalena', 'santa-maria-madalena'],
  '07-25': ['São Tiago', 'sao-tiago'],
  '07-26': ['Santos Joaquim e Ana', 'santos-joaquim-e-ana'],
  '07-29': ['Santos Marta, Maria e Lázaro', 'santos-marta-maria-e-lazaro'],
  '07-31': ['Santo Inácio de Loyola', 'santo-inacio-de-loyola'],
  // Agosto
  '08-01': ['Santo Afonso Maria de Ligório', 'santo-afonso-maria-de-ligorio'],
  '08-04': ['São João Maria Vianney', 'sao-joao-maria-vianney'],
  '08-08': ['São Domingos', 'sao-domingos'],
  '08-10': ['São Lourenço', 'sao-lourenco'],
  '08-11': ['Santa Clara', 'santa-clara'],
  '08-13': ['Santa Dulce dos Pobres', 'santa-dulce-dos-pobres'],
  '08-14': ['São Maximiliano Kolbe', 'sao-maximiliano-kolbe'],
  '08-20': ['São Bernardo', 'sao-bernardo'],
  '08-21': ['São Pio X', 'sao-pio-x'],
  '08-22': ['Nossa Senhora Rainha', 'nossa-senhora-rainha'],
  '08-24': ['São Bartolomeu', 'sao-bartolomeu'],
  '08-27': ['Santa Mônica', 'santa-monica'],
  '08-28': ['Santo Agostinho', 'santo-agostinho'],
  '08-29': ['São João Batista', 'joao-batista'],
  // Setembro
  '09-03': ['São Gregório Magno', 'sao-gregorio-magno'],
  '09-08': ['Natividade de Nossa Senhora', 'natividade-de-nossa-senhora'],
  '09-15': ['Nossa Senhora das Dores', 'nossa-senhora-das-dores'],
  '09-16': ['Santos Cornélio e Cipriano', 'santos-cornelio-e-cipriano'],
  '09-21': ['São Mateus', 'sao-mateus'],
  '09-23': ['São Pio de Pietrelcina', 'sao-pio-de-pietrelcina'],
  '09-29': ['Santos Miguel, Gabriel e Rafael', 'santos-miguel-gabriel-e-rafael'],
  '09-30': ['São Jerônimo', 'sao-jeronimo'],
  // Outubro
  '10-01': ['Santa Teresa do Menino Jesus', 'santa-teresa-do-menino-jesus'],
  '10-02': ['Santos Anjos da Guarda', 'santos-anjos-da-guarda'],
  '10-03': ['Santos Mártires de Cunhaú', 'santos-martires-de-cunhau'],
  '10-04': ['São Francisco de Assis', 'sao-francisco-de-assis'],
  '10-07': ['Nossa Senhora do Rosário', 'nossa-senhora-do-rosario'],
  '10-15': ['Santa Teresa de Jesus', 'santa-teresa-de-jesus'],
  '10-17': ['Santo Inácio de Antioquia', 'santo-inacio-de-antioquia'],
  '10-18': ['São Lucas', 'sao-lucas'],
  '10-28': ['Santos Simão e Judas', 'santos-simao-e-judas'],
  // Novembro
  '11-04': ['São Carlos Borromeu', 'sao-carlos-borromeu'],
  '11-10': ['São Leão Magno', 'sao-leao-magno'],
  '11-11': ['São Martinho de Tours', 'sao-martinho-de-tours'],
  '11-12': ['São Josafá', 'sao-josafa'],
  '11-17': ['Santa Isabel da Hungria', 'santa-isabel-da-hungria'],
  '11-19': ['Santos Roque González e companheiros', 'santos-roque-gonzalez-e-companheiros'],
  '11-21': ['Apresentação de Nossa Senhora', 'apresentacao-de-nossa-senhora'],
  '11-24': ['Santo André Dung-Lac e companheiros', 'santo-andre-dung-lac-e-companheiros'],
  '11-30': ['Santo André', 'santo-andre'],
  // Dezembro/2026
  '12-03': ['São Francisco Xavier', 'sao-francisco-xavier'],
  '12-07': ['Santo Ambrósio', 'santo-ambrosio'],
  '12-12': ['Nossa Senhora de Guadalupe', 'nossa-senhora-guadalupe'],
  '12-13': ['Santa Luzia', 'santa-luzia'],
  '12-14': ['São João da Cruz', 'sao-joao-da-cruz'],
  '12-26': ['Santo Estêvão', 'santo-estevao'],
  '12-27': ['São João, Apóstolo', 'sao-joao-apostolo'],
  '12-28': ['Santos Inocentes', 'santos-inocentes'],
};

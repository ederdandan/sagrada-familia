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
  // Dezembro/2026
  '12-03': ['São Francisco Xavier', 'sao-francisco-xavier'],
  '12-07': ['Santo Ambrósio', 'santo-ambrosio'],
  '12-12': ['Nossa Senhora de Guadalupe', 'nossa-senhora-guadalupe'],
  '12-14': ['São João da Cruz', 'sao-joao-da-cruz'],
  '12-26': ['Santo Estêvão', 'santo-estevao'],
  '12-28': ['Santos Inocentes', 'santos-inocentes'],
};

// Santos do dia com imagem em mosaico (assets/santos/web/<slug>.jpg).
// Mapa MM-DD → [nome, slug]. Lote de dezembro/2026, estilo aprovado
// pelo ministério; os demais meses entram aqui quando forem gerados.
// Só santos de data fixa. Festas móveis e solenidades continuam sendo
// resolvidas por diaLiturgico/solenidadeDoDia em js/liturgy.js — este
// mapa nunca substitui uma solenidade nem um domingo privilegiado.
export const SANTOS = {
  '12-03': ['São Francisco Xavier', 'sao-francisco-xavier'],
  '12-07': ['Santo Ambrósio', 'santo-ambrosio'],
  '12-12': ['Nossa Senhora de Guadalupe', 'nossa-senhora-guadalupe'],
  '12-14': ['São João da Cruz', 'sao-joao-da-cruz'],
  '12-26': ['Santo Estêvão', 'santo-estevao'],
  '12-28': ['Santos Inocentes', 'santos-inocentes'],
};

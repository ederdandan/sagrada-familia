// Santos do dia com imagem em mosaico (assets/santos/web/<slug>.jpg).
// Mapa MM-DD → [nome, slug]. Lotes de dezembro/2026, janeiro e
// fevereiro, estilo aprovado pelo ministério; os demais meses entram
// aqui quando forem gerados. Lista completa e regras em
// santos-lista-365.md (84 dias com santo; março não tem nenhum).
// Só santos de data fixa. Festas móveis e solenidades continuam sendo
// resolvidas por diaLiturgico/solenidadeDoDia em js/liturgy.js — este
// mapa nunca substitui uma solenidade nem um domingo privilegiado.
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
  // Dezembro/2026
  '12-03': ['São Francisco Xavier', 'sao-francisco-xavier'],
  '12-07': ['Santo Ambrósio', 'santo-ambrosio'],
  '12-12': ['Nossa Senhora de Guadalupe', 'nossa-senhora-guadalupe'],
  '12-14': ['São João da Cruz', 'sao-joao-da-cruz'],
  '12-26': ['Santo Estêvão', 'santo-estevao'],
  '12-28': ['Santos Inocentes', 'santos-inocentes'],
};

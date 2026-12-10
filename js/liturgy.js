// Liturgia: calendário calculado no aparelho (funciona offline) + leituras da mesma API
// usada em ederdandan.github.io/liturgia-do-dia (https://liturgia.up.railway.app/v2/).
// O cálculo local garante cor e tempo litúrgico sem internet; a API, quando responde,
// confirma o título, a cor e traz as leituras do dia.

import { CONFIG } from './config.js';
import { SANTOS } from './santos.js';

const DAY = 86400000;
const D = (y, m, d) => Date.UTC(y, m, d); // milissegundos UTC, evita horário de verão
const dow = (t) => new Date(t).getUTCDay();
const tFromISO = (iso) => { const [y, m, d] = iso.split('-').map(Number); return D(y, m - 1, d); };

export const CORES = {
  verde: { nome: 'Verde', hex: '#2E7D4F' },
  roxo: { nome: 'Roxo', hex: '#6A3D9A' },
  branco: { nome: 'Branco', hex: '#7A5C14' },
  vermelho: { nome: 'Vermelho', hex: '#B3261E' },
  rosa: { nome: 'Rosa', hex: '#C2577F' },
};

export function pascoa(y) {
  const a = y % 19, b = Math.floor(y / 100), c = y % 100, d = Math.floor(b / 4), e = b % 4;
  const f = Math.floor((b + 8) / 25), g = Math.floor((b - f + 1) / 3);
  const h = (19 * a + b - d - g + 15) % 30, i = Math.floor(c / 4), k = c % 4;
  const l = (32 + 2 * e + 2 * i - h - k) % 7, m = Math.floor((a + 11 * h + 22 * l) / 451);
  const mes = Math.floor((h + l - 7 * m + 114) / 31), dia = ((h + l - 7 * m + 114) % 31) + 1;
  return D(y, mes - 1, dia);
}

/** 1º Domingo do Advento: quarto domingo antes do Natal. */
export function advento1(y) {
  const natal = D(y, 11, 25);
  const w = dow(natal);
  return natal - (w === 0 ? 7 : w) * DAY - 21 * DAY;
}

/** Epifania no Brasil: domingo entre 2 e 8 de janeiro. */
function epifania(y) {
  for (let d = 2; d <= 8; d++) if (dow(D(y, 0, d)) === 0) return D(y, 0, d);
}
/** Batismo do Senhor: domingo após a Epifania (segunda-feira se a Epifania cair em 7 ou 8). */
function batismo(y) {
  const ep = epifania(y);
  const dia = new Date(ep).getUTCDate();
  return dia >= 7 ? ep + DAY : ep + 7 * DAY;
}
function sagradaFamilia(y) {
  for (let d = 26; d <= 31; d++) if (dow(D(y, 11, d)) === 0) return D(y, 11, d);
  return D(y, 11, 30);
}
const domingoEntre = (y, m, d1, d2) => { for (let d = d1; d <= d2; d++) if (dow(D(y, m, d)) === 0) return D(y, m, d); };

const ORD = (n) => `${n}º`;

// Celebrações fixas (rank: S = solenidade, FS = festa do Senhor, F = festa)
const FIXAS = {
  '01-01': ['Santa Maria, Mãe de Deus', 'branco', 'S'],
  '01-25': ['Conversão de São Paulo', 'branco', 'F'],
  '02-02': ['Apresentação do Senhor', 'branco', 'FS'],
  '02-22': ['Cátedra de São Pedro', 'branco', 'F'],
  '03-19': ['São José, Esposo da Virgem Maria', 'branco', 'S'],
  '03-25': ['Anunciação do Senhor', 'branco', 'S'],
  '04-25': ['São Marcos, Evangelista', 'vermelho', 'F'],
  '06-24': ['Natividade de São João Batista', 'branco', 'S'],
  '07-03': ['São Tomé, Apóstolo', 'vermelho', 'F'],
  '07-25': ['São Tiago, Apóstolo', 'vermelho', 'F'],
  '08-06': ['Transfiguração do Senhor', 'branco', 'FS'],
  '08-10': ['São Lourenço, Diácono e Mártir', 'vermelho', 'F'],
  '09-14': ['Exaltação da Santa Cruz', 'vermelho', 'FS'],
  '09-21': ['São Mateus, Apóstolo e Evangelista', 'vermelho', 'F'],
  '09-29': ['Santos Miguel, Gabriel e Rafael', 'branco', 'F'],
  '10-12': ['Nossa Senhora da Conceição Aparecida', 'branco', 'S'],
  '10-18': ['São Lucas, Evangelista', 'vermelho', 'F'],
  '11-02': ['Comemoração de Todos os Fiéis Defuntos', 'roxo', 'S'],
  '11-09': ['Dedicação da Basílica do Latrão', 'branco', 'FS'],
  '11-30': ['Santo André, Apóstolo', 'vermelho', 'F'],
  '12-08': ['Imaculada Conceição da Virgem Maria', 'branco', 'S'],
  '12-12': ['Bem-aventurada Virgem Maria de Guadalupe', 'branco', 'F'],
  '12-25': ['Natal do Senhor', 'branco', 'S'],
  '12-26': ['Santo Estêvão, Primeiro Mártir', 'vermelho', 'F'],
  '12-27': ['São João, Apóstolo e Evangelista', 'branco', 'F'],
  '12-28': ['Santos Inocentes, Mártires', 'vermelho', 'F'],
};

/**
 * Calcula o dia litúrgico para 'AAAA-MM-DD'.
 * Retorna { titulo, tempo, cor, rank, semana, domingo, cicloDominical, gloria, aleluia, credo, especial }
 */
export function diaLiturgico(iso) {
  const t = tFromISO(iso);
  const date = new Date(t);
  const y = date.getUTCFullYear();
  const isSun = dow(t) === 0;
  const P = pascoa(y), A1 = advento1(y), A1prev = advento1(y - 1);
  const natal = D(y, 11, 25);
  const bat = batismo(y), ep = epifania(y);
  const cinzas = P - 46 * DAY, ramos = P - 7 * DAY, pentecostes = P + 49 * DAY;
  const anoLit = t >= A1 ? y + 1 : y;
  const ciclo = ['C', 'A', 'B'][anoLit % 3];
  const domingoRef = t - dow(t) * DAY;

  let r = { tempo: 'comum', cor: 'verde', rank: isSun ? 'D' : 'féria', titulo: '', semana: null, especial: null };

  if (t >= A1 && t < natal) {
    const sem = Math.floor((domingoRef - A1) / (7 * DAY)) + 1;
    r = { ...r, tempo: 'advento', cor: 'roxo', semana: sem, titulo: isSun ? `${ORD(sem)} Domingo do Advento` : `${cap(wd(t))} da ${ORD(sem)} Semana do Advento` };
    if (isSun && sem === 3) { r.cor = 'rosa'; r.especial = 'Gaudete'; }
  } else if (t >= natal || t <= bat) {
    r = { ...r, tempo: 'natal', cor: 'branco', titulo: isSun ? 'Domingo do Tempo do Natal' : 'Tempo do Natal' };
    const sf = t >= natal ? sagradaFamilia(y) : sagradaFamilia(y - 1);
    if (t === sf) r = { ...r, titulo: 'Sagrada Família de Jesus, Maria e José', rank: 'FS', especial: 'Festa do padroeiro do ministério' };
    if (t === ep) r = { ...r, titulo: 'Epifania do Senhor', rank: 'S' };
    if (t === bat) r = { ...r, titulo: 'Batismo do Senhor', rank: 'FS' };
    if (t === natal) r = { ...r, titulo: 'Natal do Senhor', rank: 'S' };
  } else if (t < cinzas) {
    const ref = new Date(ep).getUTCDate() >= 7 ? ep : ep + 7 * DAY;
    const sem = Math.floor((domingoRef - ref) / (7 * DAY)) + 1;
    r = { ...r, semana: sem, titulo: isSun ? `${ORD(sem)} Domingo do Tempo Comum` : `${cap(wd(t))} da ${ORD(sem)} Semana do Tempo Comum` };
  } else if (t < ramos) {
    const q1 = cinzas + 4 * DAY;
    const sem = t < q1 ? 0 : Math.floor((domingoRef - q1) / (7 * DAY)) + 1;
    r = { ...r, tempo: 'quaresma', cor: 'roxo', semana: sem, titulo: t === cinzas ? 'Quarta-feira de Cinzas' : sem === 0 ? `${cap(wd(t))} depois das Cinzas` : isSun ? `${ORD(sem)} Domingo da Quaresma` : `${cap(wd(t))} da ${ORD(sem)} Semana da Quaresma` };
    if (isSun && sem === 4) { r.cor = 'rosa'; r.especial = 'Laetare'; }
  } else if (t < P) {
    const n = (t - ramos) / DAY;
    const nomes = ['Domingo de Ramos e da Paixão do Senhor', 'Segunda-feira Santa', 'Terça-feira Santa', 'Quarta-feira Santa', 'Quinta-feira Santa — Ceia do Senhor', 'Sexta-feira da Paixão do Senhor', 'Sábado Santo — Vigília Pascal'];
    const cores = ['vermelho', 'roxo', 'roxo', 'roxo', 'branco', 'vermelho', 'branco'];
    r = { ...r, tempo: 'semana-santa', cor: cores[n], titulo: nomes[n], rank: 'S' };
  } else if (t <= pentecostes) {
    const sem = Math.floor((domingoRef - P) / (7 * DAY)) + 1;
    r = { ...r, tempo: 'pascoa', cor: 'branco', semana: sem, titulo: isSun ? (sem === 1 ? 'Domingo da Páscoa na Ressurreição do Senhor' : `${ORD(sem)} Domingo da Páscoa`) : (sem === 1 ? `${cap(wd(t))} da Oitava da Páscoa` : `${cap(wd(t))} da ${ORD(sem)} Semana da Páscoa`) };
    if (t === P + 42 * DAY) r = { ...r, titulo: 'Ascensão do Senhor', rank: 'S' };
    if (t === pentecostes) r = { ...r, titulo: 'Domingo de Pentecostes', cor: 'vermelho', rank: 'S', especial: 'Sequência obrigatória' };
    if (sem === 1) r.rank = 'S';
  } else {
    const cristoRei = A1 - 7 * DAY;
    const sem = 34 - Math.round((cristoRei - domingoRef) / (7 * DAY));
    r = { ...r, semana: sem, titulo: isSun ? `${ORD(sem)} Domingo do Tempo Comum` : `${cap(wd(t))} da ${ORD(sem)} Semana do Tempo Comum` };
    const especiais = [
      [P + 56 * DAY, 'Santíssima Trindade', 'branco', 'S'],
      [P + 60 * DAY, 'Santíssimo Corpo e Sangue de Cristo', 'branco', 'S'],
      [P + 68 * DAY, 'Sagrado Coração de Jesus', 'branco', 'S'],
      [domingoEntre(y, 5, 28, 31) ?? domingoEntre(y, 6, 1, 4), 'São Pedro e São Paulo, Apóstolos', 'vermelho', 'S'],
      [domingoEntre(y, 7, 15, 21), 'Assunção de Nossa Senhora', 'branco', 'S'],
      [domingoEntre(y, 10, 1, 7), 'Todos os Santos', 'branco', 'S'],
      [cristoRei, 'Nosso Senhor Jesus Cristo, Rei do Universo', 'branco', 'S'],
    ];
    for (const [d, titulo, cor, rank] of especiais) if (t === d) r = { ...r, titulo, cor, rank };
  }

  // Celebrações de data fixa
  const mmdd = iso.slice(5);
  const fixa = FIXAS[mmdd];
  if (fixa && !['12-25'].includes(mmdd)) {
    const [titulo, cor, rank] = fixa;
    const privilegiado = isSun && ['advento', 'quaresma', 'semana-santa', 'pascoa'].includes(r.tempo);
    const domComum = isSun && r.tempo === 'comum';
    const naoSubstitui = r.rank === 'S' || (r.rank === 'FS' && rank === 'F');
    const aplica = mmdd === '12-08' ? !(isSun) : !privilegiado && !naoSubstitui && (!domComum || rank !== 'F') && !(r.tempo === 'semana-santa');
    if (aplica) r = { ...r, titulo, cor, rank };
  }

  const festivo = ['S', 'FS', 'F'].includes(r.rank);
  r.domingo = isSun;
  r.cicloDominical = ciclo;
  r.gloria = (isSun && !['advento', 'quaresma'].includes(r.tempo) && r.tempo !== 'semana-santa') || festivo || r.tempo === 'natal' || (r.tempo === 'pascoa' && r.semana === 1) || /Quinta-feira Santa|Vigília/.test(r.titulo);
  if (/Sexta-feira da Paixão|Fiéis Defuntos|Ramos/.test(r.titulo)) r.gloria = false;
  r.aleluia = !['quaresma'].includes(r.tempo) && !(r.tempo === 'semana-santa' && !/Vigília/.test(r.titulo));
  r.credo = isSun || r.rank === 'S';
  return r;
}

function wd(t) {
  return ['domingo', 'segunda-feira', 'terça-feira', 'quarta-feira', 'quinta-feira', 'sexta-feira', 'sábado'][dow(t)];
}
function cap(s) { return s.charAt(0).toUpperCase() + s.slice(1); }

// Solenidades com imagem em mosaico (assets/solenidades/<slug>.png).
// O título vem de diaLiturgico, que já resolve precedências (domingos
// privilegiados, transferências etc.), então a imagem só aparece quando
// a celebração do dia é mesmo a solenidade.
const SOLENIDADES = [
  ['Santa Maria, Mãe de Deus', 'maria-mae-de-deus'],
  ['São José, Esposo da Virgem Maria', 'sao-jose'],
  ['Anunciação do Senhor', 'anunciacao'],
  ['Natividade de São João Batista', 'joao-batista'],
  ['Imaculada Conceição da Virgem Maria', 'imaculada'],
  ['Natal do Senhor', 'natal'],
  ['Sagrada Família de Jesus, Maria e José', 'sagrada-familia'],
  ['Epifania do Senhor', 'epifania'],
  ['Batismo do Senhor', 'batismo'],
  ['Domingo da Páscoa na Ressurreição do Senhor', 'pascoa'],
  ['Ascensão do Senhor', 'ascensao'],
  ['Domingo de Pentecostes', 'pentecostes'],
  ['Santíssima Trindade', 'trindade'],
  ['Santíssimo Corpo e Sangue de Cristo', 'corpus-christi'],
  ['Sagrado Coração de Jesus', 'sagrado-coracao'],
  ['São Pedro e São Paulo, Apóstolos', 'pedro-e-paulo'],
  ['Assunção de Nossa Senhora', 'assuncao'],
  ['Todos os Santos', 'todos-os-santos'],
  ['Nosso Senhor Jesus Cristo, Rei do Universo', 'cristo-rei'],
];
/** Retorna { slug, nome } da solenidade do dia, ou null. */
export function solenidadeDoDia(iso) {
  const lit = diaLiturgico(iso);
  const hit = SOLENIDADES.find(([titulo]) => titulo === lit.titulo);
  return hit ? { slug: hit[1], nome: lit.titulo } : null;
}

// Festas móveis com imagem de santo (assets/santos/web/<slug>.jpg).
// Não entram no mapa fixo MM-DD de js/santos.js porque a data muda todo
// ano: são resolvidas aqui pelo cálculo da Páscoa (pascoa(y)).
// [deslocamento em dias a partir da Páscoa, nome, slug]
// - Mãe da Igreja: segunda-feira depois de Pentecostes (Páscoa + 50).
// - Imaculado Coração de Maria: sábado depois do Sagrado Coração (Páscoa + 69).
// Conferido: ICM 13/06/2026, 05/06/2027, 24/06/2028, 09/06/2029; sempre sábado.
// Precedência: a festa móvel (ciclo temporal) vence o santo fixo do mapa
// quando caem no mesmo dia (ex.: ICM 05/06/2027 x São Bonifácio 06-05;
// Mãe da Igreja 05/06/2028 x São Bonifácio 06-05).
const MOVEIS = [
  [50, 'Nossa Senhora, Mãe da Igreja', 'nossa-senhora-mae-da-igreja'],
  [69, 'Imaculado Coração de Maria', 'imaculado-coracao-de-maria'],
];

/**
 * Retorna { slug, nome } do santo do dia, ou null.
 * Lê o mapa MM-DD em js/santos.js (só santos de data fixa) e a tabela
 * MOVEIS acima (festas móveis, calculadas a partir da Páscoa). Nunca
 * substitui uma solenidade, uma festa do Senhor nem um domingo: nesses
 * dias o santo fica deslocado e a tela mostra a celebração do dia.
 */
export function santoDoDia(iso) {
  const t = tFromISO(iso);
  const y = new Date(t).getUTCFullYear();
  const P = pascoa(y);
  const movel = MOVEIS.find(([dias]) => t === P + dias * DAY);
  const hit = movel ? [movel[1], movel[2]] : SANTOS[iso.slice(5)];
  if (!hit) return null;
  if (solenidadeDoDia(iso)) return null;
  const lit = diaLiturgico(iso);
  if (lit.domingo || lit.rank === 'S' || lit.rank === 'FS' || lit.tempo === 'semana-santa') return null;
  return { slug: hit[1], nome: hit[0] };
}

// ------------------------------------------------------------------ momentos da missa e rubricas
export const MOMENTOS = [
  ['ambientacao', 'Ambientação'],
  ['entrada', 'Entrada'],
  ['ato-penitencial', 'Ato Penitencial'],
  ['gloria', 'Glória'],
  ['salmo', 'Salmo Responsorial'],
  ['aclamacao', 'Aclamação ao Evangelho'],
  ['oferendas', 'Apresentação das Oferendas'],
  ['santo', 'Santo'],
  ['cordeiro', 'Cordeiro de Deus'],
  ['comunhao', 'Comunhão'],
  ['pos-comunhao', 'Pós-Comunhão / Ação de Graças'],
  ['final', 'Canto Final / Mariano'],
];
export const nomeMomento = (id, extras = []) => {
  const ex = extras.find((x) => (x.slug || x[0]) === id);
  if (ex) return ex.nome || ex[1];
  return (MOMENTOS.find((m) => m[0] === id) || [id, id])[1];
};

/**
 * Lista ordenada de momentos de uma missa: os 12 fixos mais os momentos
 * personalizados cadastrados pelo ministério (ex.: Entrada da Bíblia,
 * Entrada da Vela), cada um logo depois do momento indicado no cadastro.
 * `extras` é a lista de { slug, nome, apos_momento, ordem }.
 */
export function momentosCompletos(extras = []) {
  const lista = MOMENTOS.map(([id, nome]) => [id, nome]);
  const ordenados = [...extras].sort((a, b) => (a.ordem || 0) - (b.ordem || 0) || String(a.nome).localeCompare(String(b.nome)));
  const desloc = {};
  for (const ex of ordenados) {
    const slug = ex.slug || ex[0];
    const nome = ex.nome || ex[1];
    if (lista.some(([id]) => id === slug)) continue;
    const apos = ex.apos_momento || 'entrada';
    const base = lista.findIndex(([id]) => id === apos);
    const k = desloc[apos] || 0;
    lista.splice(base >= 0 ? base + 1 + k : lista.length, 0, [slug, nome]);
    desloc[apos] = k + 1;
  }
  return lista;
}
/** Posição de um momento na lista completa (para ordenar o palco e o PDF). */
export const ordemMomento = (id, extras = []) => {
  const i = momentosCompletos(extras).findIndex(([mid]) => mid === id);
  return i < 0 ? 999 : i;
};
/** Chave de ordenação de um item da missa (para palco, PDF e slides).
    Um item de momento personalizado pode ter `apos_momento` escolhido
    naquela missa: ele fica logo depois de todos os cantos daquele
    momento (índice + 0.5). Sem override, vale a posição do próprio momento. */
export function ordemItem(item, extras = []) {
  const lista = momentosCompletos(extras).map(([id]) => id);
  if (item.apos_momento) {
    const a = lista.indexOf(item.apos_momento);
    if (a >= 0) return a + 0.5;
  }
  const b = lista.indexOf(item.momento);
  return b < 0 ? 999 : b;
}
/** Chave de ordenação de uma estação na página da missa. Se algum item
    da estação tiver `apos_momento` válido, a estação vai para lá (usa o
    do item oficial, ou do primeiro, se não houver oficial). */
export function ordemEstacao(mid, itens, extras = []) {
  const lista = momentosCompletos(extras).map(([id]) => id);
  const base = lista.indexOf(mid);
  const com = (itens || []).filter((i) => i.momento === mid && i.apos_momento && lista.includes(i.apos_momento));
  if (com.length) {
    const oficial = com.find((i) => i.oficial) || com[0];
    return lista.indexOf(oficial.apos_momento) + 0.5;
  }
  return base < 0 ? 999 : base;
}

/** Alertas de rubrica por momento: [{ nivel: 'proibido'|'atencao'|'dica', texto }] */
export function rubricas(lit) {
  const a = {};
  const add = (m, nivel, texto) => (a[m] ||= []).push({ nivel, texto });
  if (!lit) return a;
  if (!lit.gloria) {
    const motivo = lit.tempo === 'advento' ? 'no Advento' : lit.tempo === 'quaresma' ? 'na Quaresma' : 'nesta celebração';
    add('gloria', 'proibido', `Não se canta o Glória ${motivo}.`);
  } else if (lit.tempo === 'semana-santa' && /Quinta-feira/.test(lit.titulo)) {
    add('gloria', 'dica', 'Glória solene com toque de sinos; depois, sinos e instrumentos silenciam até a Vigília.');
  }
  if (!lit.aleluia) {
    add('aclamacao', 'proibido', 'Sem “Aleluia”: use uma aclamação quaresmal, por exemplo “Louvor e glória a ti, Senhor”.');
  }
  if (lit.tempo === 'quaresma' && !lit.especial) add('ambientacao', 'atencao', 'Quaresma: instrumentos só para sustentar o canto; evite solos e introduções longas.');
  if (lit.especial === 'Laetare') add('ambientacao', 'dica', 'Domingo Laetare: permitidos flores e instrumentos com mais liberdade.');
  if (lit.tempo === 'advento') add('ambientacao', 'atencao', 'Advento: alegria contida, sem antecipar o Natal; instrumentos com moderação.');
  if (lit.especial === 'Gaudete') add('ambientacao', 'dica', 'Domingo Gaudete: a alegria da proximidade do Senhor pode transparecer mais.');
  if (lit.tempo === 'pascoa' && lit.domingo) add('ato-penitencial', 'dica', 'Nos domingos da Páscoa, o ato penitencial pode ser substituído pelo rito de aspersão.');
  if (/Ramos/.test(lit.titulo)) add('entrada', 'atencao', 'Domingo de Ramos: a procissão com ramos substitui o canto de entrada e o ato penitencial.');
  if (/Pentecostes/.test(lit.titulo)) add('aclamacao', 'atencao', 'Sequência de Pentecostes (“Vinde, Espírito Santo”) antes da aclamação.');
  if (lit.tempo === 'pascoa' && lit.semana === 1 && lit.domingo) add('aclamacao', 'atencao', 'Sequência pascal antes da aclamação ao Evangelho.');
  if (lit.tempo === 'pascoa') add('final', 'dica', 'No Tempo Pascal, a antífona mariana própria é a Rainha do Céu (Regina Caeli).');
  if (!lit.credo) add('salmo', 'dica', 'O Salmo Responsorial é sempre o do dia; procure usar o refrão da liturgia.');
  else add('salmo', 'dica', 'Cante o refrão do Salmo do dia — ele está na aba Leituras.');
  if (/Sagrada Família/.test(lit.titulo)) add('final', 'dica', 'Festa da Sagrada Família: dia do padroeiro do ministério.');
  return a;
}

// ------------------------------------------------------------------ API de leituras (com cache para uso offline)
const CACHE = 'sf:lit:v1:';

export async function buscarLiturgia(iso, { timeout = 9000 } = {}) {
  const cacheKey = CACHE + iso;
  try {
    const hit = JSON.parse(localStorage.getItem(cacheKey) || 'null');
    if (hit && (iso < todayISO() || Date.now() - hit.ts < 6 * 3600e3)) return { ...hit.dados, doCache: true };
  } catch { /* ignora */ }
  const [y, m, d] = iso.split('-').map(Number);
  const ctrl = new AbortController();
  const timer = setTimeout(() => ctrl.abort(), timeout);
  try {
    const resp = await fetch(`${CONFIG.liturgiaApi}?dia=${d}&mes=${m}&ano=${y}`, { signal: ctrl.signal });
    if (!resp.ok) throw new Error('HTTP ' + resp.status);
    const dados = adaptar(await resp.json());
    try { localStorage.setItem(cacheKey, JSON.stringify({ ts: Date.now(), dados })); } catch { /* cota */ }
    return dados;
  } catch (e) {
    try {
      const old = JSON.parse(localStorage.getItem(cacheKey) || 'null');
      if (old) return { ...old.dados, doCache: true };
    } catch { /* ignora */ }
    throw e;
  } finally {
    clearTimeout(timer);
  }
}

function todayISO() {
  const d = new Date();
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
}

const limpar = (t) => (typeof t === 'string' ? t.replace(/\s+/g, ' ').trim() : '');

export function normalizarCor(c) {
  const s = String(c ?? '').normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase().trim();
  if (s.startsWith('verd')) return 'verde';
  if (s.startsWith('branc') || s.startsWith('dourad')) return 'branco';
  if (s.startsWith('vermelh')) return 'vermelho';
  if (s.startsWith('rox') || s.startsWith('violet')) return 'roxo';
  if (s.startsWith('rosa') || s.startsWith('rose')) return 'rosa';
  return null;
}

/** Aceita a v2 (leituras em arrays) e a v1 (leituras na raiz) da Liturgia Diária API. */
function adaptar(json) {
  if (!json || !json.liturgia) throw new Error('Formato inesperado da API de liturgia');
  const origem = json.leituras ?? json;
  const lista = (v) => (Array.isArray(v) ? v : v && typeof v === 'object' ? [v] : []).filter((x) => x && limpar(x.texto));
  const leituras = [];
  const tipos = [['primeiraLeitura', 'primeira', '1ª Leitura'], ['salmo', 'salmo', 'Salmo Responsorial'], ['segundaLeitura', 'segunda', '2ª Leitura'], ['evangelho', 'evangelho', 'Evangelho']];
  for (const [campo, tipo, rotulo] of tipos) {
    lista(origem[campo]).forEach((it, i) => {
      leituras.push({
        tipo,
        rotulo: i > 0 ? `${rotulo} (opção ${i + 1})` : rotulo,
        titulo: limpar(it.titulo),
        referencia: limpar(it.referencia).replace(/[¬]/g, ''),
        refrao: tipo === 'salmo' ? limpar(it.refrao) : '',
        texto: tipo === 'salmo' ? limpar(it.texto).split(/\s*–\s+/).filter(Boolean) : [limpar(it.texto).replace(/(\D)(\d{1,3})(?=[A-ZÀ-Úa-zà-ú“"])/g, '$1 ')],
      });
    });
  }
  return { titulo: limpar(json.liturgia), cor: normalizarCor(json.cor), leituras, antifonas: json.antifonas || null };
}

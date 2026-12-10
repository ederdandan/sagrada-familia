// Cifras: reconhecimento de acordes (notação brasileira), separação acorde/letra,
// transposição preservando o alinhamento das colunas e renderização clicável.

import { esc } from './util.js';

export const SUSTENIDOS = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];
export const BEMOIS = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];
const PC = { C: 0, 'B#': 0, 'C#': 1, Db: 1, D: 2, 'D#': 3, Eb: 3, E: 4, Fb: 4, F: 5, 'E#': 5, 'F#': 6, Gb: 6, G: 7, 'G#': 8, Ab: 8, A: 9, 'A#': 10, Bb: 10, B: 11, Cb: 11 };
export const pcOf = (n) => PC[n];

// Raiz + qualidade (m, 7M, maj7, º, sus4, (9), (b5), 6/9, 7(4)…) + baixo invertido opcional
const CHORD_RE = /^([A-G](?:#|b)?)((?:maj|min|dim|aug|sus|add|m|M|º|°|\+|-|\d|\(|\)|#|b|\/(?=\d)|,)*)(?:\/([A-G](?:#|b)?))?$/;

export function parseChord(token) {
  const t = String(token).trim();
  const m = t.match(CHORD_RE);
  if (!m) return null;
  const q = m[2] || '';
  // Parênteses balanceados e qualidade sem lixo óbvio
  if ((q.match(/\(/g) || []).length !== (q.match(/\)/g) || []).length) return null;
  if (/^[#b]/.test(q)) return null;
  return { root: m[1], quality: q, bass: m[3] || null };
}

export const isChord = (tok) => !!parseChord(tok);

/** Acorde contido no token, tolerando parênteses externos: "(A7)" → "A7", "D7(9)" → "D7(9)". */
export function chordCore(tok) {
  let t = String(tok);
  if (isChord(t)) return t;
  t = t.replace(/^\(+/, '');
  if (isChord(t)) return t;
  while (t.endsWith(')')) {
    t = t.slice(0, -1);
    if (isChord(t)) return t;
  }
  return null;
}

const IGNORAR = /^(\||\|\||-|–|—|\/|:|\.+|\(?x?\d+x?\)?|%|\*|~)$/i;
const ROTULO = /^\(?\[?(intro|introdução|introducao|riff|solo|refrão|refrao|final|ponte|base|obs|interlúdio|interludio|coda|pré-refrão|pre-refrao|estrofe|verso)\]?\)?:?$/i;

/** Uma linha é de acordes quando quase todos os tokens úteis são acordes. */
export function isChordLine(line) {
  if (!line || !line.trim()) return false;
  const tokens = line.trim().replace(/^[^:]{1,20}:\s*/, (p) => (ROTULO.test(p.trim()) ? '' : p)).split(/\s+/);
  let chords = 0, other = 0;
  for (let tk of tokens) {
    if (!tk || IGNORAR.test(tk) || ROTULO.test(tk)) continue;
    if (chordCore(tk)) chords++;
    else other++;
  }
  return chords > 0 && chords / (chords + other) >= 0.75;
}

const TOM_RE = /^\s*(?:tom|tonalidade)\s*[:\-]\s*([A-G](?:#|b)?m?)/i;
const CAPO_RE = /^\s*capo(?:traste)?\s*(?:na)?\s*[:\-]?\s*(\d{1,2})/i;

export function detectKey(content, fallback) {
  if (fallback && parseChord(fallback)) return fallback;
  for (const line of String(content).split('\n')) {
    const m = line.match(TOM_RE);
    if (m) return m[1];
  }
  for (const line of String(content).split('\n')) {
    if (isChordLine(line)) {
      const tok = line.trim().split(/\s+/).map(chordCore).find(Boolean);
      if (tok) {
        const c = parseChord(tok);
        return c.root + (/^m(?!aj)/.test(c.quality) ? 'm' : '');
      }
    }
  }
  return null;
}

const FLAT_KEYS = new Set(['F', 'Bb', 'Eb', 'Ab', 'Db', 'Gb', 'Dm', 'Gm', 'Cm', 'Fm', 'Bbm', 'Ebm']);
export function prefersFlat(key) {
  if (!key) return false;
  return FLAT_KEYS.has(key) || /b/.test(key.slice(1, 2));
}

export function transposeNote(note, semis, flat) {
  const pc = PC[note];
  if (pc === undefined) return note;
  const n = (((pc + semis) % 12) + 12) % 12;
  return (flat ? BEMOIS : SUSTENIDOS)[n];
}

export function transposeKey(key, semis) {
  if (!key) return key;
  const c = parseChord(key);
  if (!c) return key;
  const minor = /^m(?!aj)/.test(c.quality);
  // Escolhe a grafia mais comum para o novo tom
  const sharpName = transposeNote(c.root, semis, false) + (minor ? 'm' : '');
  const flatName = transposeNote(c.root, semis, true) + (minor ? 'm' : '');
  if (sharpName === flatName) return sharpName;
  const prefSharp = ['C#m', 'F#', 'F#m', 'G#m', 'D#m', 'A#m', 'C#'];
  if (prefSharp.includes(sharpName)) return sharpName;
  return FLAT_KEYS.has(flatName) || ['Db', 'Ab', 'Eb', 'Bb', 'Gb'].includes(flatName.replace(/m$/, '')) ? flatName : sharpName;
}

export function semisBetween(fromKey, toKey) {
  const a = parseChord(fromKey), b = parseChord(toKey);
  if (!a || !b) return 0;
  let d = (PC[b.root] - PC[a.root] + 12) % 12;
  if (d > 6) d -= 12;
  return d;
}

export function transposeChord(token, semis, flat) {
  if (!semis) return token;
  // preserva parênteses externos: "(A7)"
  const lead = token.match(/^\(*/)[0];
  const core0 = token.slice(lead.length);
  let c = parseChord(core0);
  let core = core0, trail = '';
  if (!c) {
    const m = core0.match(/^(.*?)(\)+)$/);
    if (m && parseChord(m[1])) { core = m[1]; trail = m[2]; c = parseChord(core); }
  }
  if (!c) return token;
  return lead + transposeNote(c.root, semis, flat) + c.quality + (c.bass ? '/' + transposeNote(c.bass, semis, flat) : '') + trail;
}

/** Transpõe uma linha de acordes mantendo cada acorde na coluna original (ou logo após, se colidir). */
export function transposeChordLine(line, semis, flat) {
  if (!semis) return line;
  let out = '';
  const re = /\S+/g;
  let m;
  while ((m = re.exec(line))) {
    const col = m.index;
    const tok = m[0];
    const novo = chordCore(tok) ? transposeChord(tok, semis, flat) : tok;
    if (out.length < col) out += ' '.repeat(col - out.length);
    else if (out.length > 0) out += ' ';
    out += novo;
  }
  return out;
}

export function transposeText(content, semis, flat) {
  if (!semis) return content;
  return String(content)
    .split('\n')
    .map((l) => {
      const tom = l.match(TOM_RE);
      if (tom) return l.replace(tom[1], transposeKey(tom[1], semis));
      return isChordLine(l) ? transposeChordLine(l, semis, flat) : l;
    })
    .join('\n');
}

/** Acordes únicos na ordem em que aparecem. */
export function chordsIn(content) {
  const seen = new Set();
  for (const l of String(content).split('\n')) {
    if (!isChordLine(l)) continue;
    for (const raw of l.trim().split(/\s+/)) {
      const t = chordCore(raw);
      if (t && !seen.has(t)) seen.add(t);
    }
  }
  return [...seen];
}

// ------------------------------------------------------------------ nível de dificuldade da cifra
// Critérios (combinados com o ministério): o que pesa é o nº de acordes
// diferentes + pestanas + extensões/inversões. As notas de cada acorde
// entram no cálculo (tríade = 3 notas, com 7ª ou 6ª = 4, com 9ª/11ª/13ª = 5).
//   simples: até 5 acordes, só maiores/menores básicos, sem pestana,
//     sem 7ª, sem extensão e sem inversão.
//   intermediário: 6 a 8 acordes, ou poucos acordes com pestana e/ou 7ª.
//   difícil: 12+ acordes, ou 6+ pestanas, ou 2+ extensões (9ª, 6ª, sus,
//     dim, aug, add), ou 4+ inversões, ou mudança de tom — ou 9+ acordes
//     combinados com complexidade (4+ pestanas, extensão ou 2+ inversões).
// Ajuste registrado: os limites literais combinados no início (9+ acordes
// OU 1 extensão OU 2 inversões, sozinhos) marcavam 55% do acervo como
// difícil — uma única sus4 ou dois baixos de passagem (G/B, D/F#) não
// tornam a música difícil. Sem acordes reconhecíveis, devolve null.
const PESTANA_MAIOR = new Set(['F', 'F#', 'Gb', 'G#', 'Ab', 'Bb', 'B', 'Eb', 'Db', 'C#']);
const PESTANA_MENOR = new Set(['Bm', 'F#m', 'Cm', 'C#m', 'G#m', 'D#m', 'Fm', 'Gm', 'A#m', 'Bbm', 'Ebm']);
const EXT_DIFICIL = /(9|6|sus|dim|º|°|aug|add|11|13|\(b5\)|\(#5\)|\+)/;

export function isBarre(token) {
  const c = typeof token === 'string' ? parseChord(token) : token;
  if (!c) return false;
  const menor = /^m(?!aj)/.test(c.quality);
  return menor ? PESTANA_MENOR.has(c.root + 'm') : PESTANA_MAIOR.has(c.root);
}

/** Nível da cifra: { nivel: 'simples'|'intermediario'|'dificil', ...detalhes } ou null. */
export function nivelCifra(content) {
  const tokens = chordsIn(content);
  if (!tokens.length) return null;
  const acordes = tokens.map((t) => parseChord(t)).filter(Boolean);
  if (!acordes.length) return null;
  let pestanas = 0, setimas = 0, extensoes = 0, inversoes = 0, notasMax = 3;
  for (const c of acordes) {
    const q = c.quality || '';
    const tem7 = /7/.test(q);
    if (EXT_DIFICIL.test(q)) extensoes++;
    else if (tem7) setimas++;
    if (isBarre(c)) pestanas++;
    if (c.bass) inversoes++;
    let notas = 3;
    if (tem7 || /6/.test(q)) notas++;
    if (/9|11|13/.test(q)) notas++;
    notasMax = Math.max(notasMax, notas);
  }
  // Mudança de tom no meio da música: mais de um "Tom:" diferente na cifra.
  const tons = new Set();
  for (const l of String(content).split('\n')) {
    const m = l.match(TOM_RE);
    if (m) tons.add(m[1]);
  }
  const modulacao = tons.size > 1;
  const motivos = [];
  if (acordes.length >= 12) motivos.push(`${acordes.length} acordes diferentes`);
  if (pestanas >= 6) motivos.push(`${pestanas} pestanas`);
  if (extensoes >= 2) motivos.push(`${extensoes} extensões (9ª, 6ª, sus, dim…)`);
  if (inversoes >= 4) motivos.push(`${inversoes} inversões`);
  if (modulacao) motivos.push('mudança de tom');
  // Muitos acordes + complexidade: 9+ acordes com 4+ pestanas, extensão ou 2+ inversões.
  if (!motivos.length && acordes.length >= 9 && (pestanas >= 4 || extensoes >= 1 || inversoes >= 2)) {
    motivos.push(`${acordes.length} acordes diferentes`);
    if (pestanas >= 4) motivos.push(`${pestanas} pestanas`);
    if (extensoes >= 1) motivos.push(`${extensoes} ${extensoes === 1 ? 'extensão' : 'extensões'} (9ª, 6ª, sus, dim…)`);
    if (inversoes >= 2) motivos.push(`${inversoes} inversões`);
  }
  let nivel = 'intermediario';
  if (motivos.length) nivel = 'dificil';
  else if (acordes.length <= 5 && pestanas === 0 && setimas === 0 && extensoes === 0 && inversoes === 0) nivel = 'simples';
  return { nivel, acordes: acordes.length, pestanas, setimas, extensoes, inversoes, notasMax, modulacao, motivos };
}

export const NIVEL_NOME = { simples: 'Simples', intermediario: 'Intermediária', dificil: 'Difícil' };

const SECAO = /^\s*\[?\(?(refrão|refrao|estrofe|verso|ponte|final|intro|introdução|coro|solo|pré-refrão|\d+[ªº]?\s*(estrofe|parte))\b.*$/i;

/** HTML da cifra: acordes clicáveis em <button>, linhas de letra escapadas. */
export function renderSheet(content, { semis = 0, flat = false } = {}) {
  const lines = String(content || '').replace(/\r/g, '').split('\n');
  const html = lines.map((line) => {
    if (TOM_RE.test(line) || CAPO_RE.test(line)) return `<div class="ln meta">${esc(transposeText(line, semis, flat))}</div>`;
    if (isChordLine(line)) {
      const t = transposeChordLine(line, semis, flat);
      const parts = t.split(/(\S+)/);
      const inner = parts.map((p) => {
        if (!p) return '';
        if (/^\s+$/.test(p)) return p;
        const bare = chordCore(p);
        if (bare) {
          const pre = p.slice(0, p.indexOf(bare)), pos = p.slice(p.indexOf(bare) + bare.length);
          return `${esc(pre)}<button class="ch" data-chord="${esc(bare)}">${esc(bare)}</button>${esc(pos)}`;
        }
        return `<span class="ch-x">${esc(p)}</span>`;
      }).join('');
      return `<div class="ln chords">${inner || ' '}</div>`;
    }
    if (!line.trim()) return '<div class="ln gap"> </div>';
    if (SECAO.test(line) && line.trim().length < 40) return `<div class="ln sec">${esc(line.trim())}</div>`;
    return `<div class="ln lyr">${esc(line)}</div>`;
  }).join('');
  return html;
}

/** Linhas de acorde → true; usado pela exportação em PDF. */
export function classify(content) {
  return String(content || '').replace(/\r/g, '').split('\n').map((l) => ({ text: l, chord: isChordLine(l), sec: SECAO.test(l) && l.trim().length < 40 }));
}

export const ALL_KEYS = ['C', 'C#', 'Db', 'D', 'Eb', 'E', 'F', 'F#', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];

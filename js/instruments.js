// Diagramas de acordes gerados por algoritmo (qualquer acorde, qualquer tom) para
// Violão (E A D G B E) e Viola Caipira em Cebolão Mi (pares, do 5º ao 1º: B E G# B E),
// e síntese de som por Karplus-Strong (Web Audio API).

import { parseChord, pcOf } from './music.js';
import { esc } from './util.js';

export const INSTRUMENTOS = {
  violao: {
    id: 'violao',
    nome: 'Violão',
    cordas: [40, 45, 50, 55, 59, 64], // E2 A2 D3 G3 B3 E4 (grave → aguda)
    rotulos: ['E', 'A', 'D', 'G', 'B', 'E'],
    oitava: [false, false, false, false, false, false],
    pares: false,
    abafaveis: 2,
    minTocadas: 4,
  },
  viola: {
    id: 'viola',
    nome: 'Viola caipira',
    afinacao: 'Cebolão em Mi',
    cordas: [47, 52, 56, 59, 64], // 5º par B, 4º E, 3º G#, 2º B, 1º E
    rotulos: ['B', 'E', 'G#', 'B', 'E'],
    oitava: [true, true, true, false, false], // pares 5, 4 e 3 têm corda oitavada
    pares: true,
    abafaveis: 1,
    minTocadas: 4,
  },
};

/** Notas do acorde: { root, bass, pcs:Set, required:Set, optional:Set } */
export function chordTones(name) {
  const c = parseChord(name);
  if (!c) return null;
  const root = pcOf(c.root);
  let q = c.quality;
  const minor = /^(m(?!aj)|min)/.test(q);
  const dim = /dim|º|°/.test(q);
  const aug = /aug|^\+$|#5|5\+|\(\+5\)|^\+/.test(q);
  let third = minor || dim ? 3 : 4;
  let fifth = dim ? 6 : aug ? 8 : 7;
  if (/b5|5-|-5/.test(q)) fifth = 6;
  const ext = new Set();
  q = q.replace(/^(min|m(?!aj))/, '').replace(/dim|º|°|aug/g, '');
  let power = q === '5';
  const re = /(maj|M|b|#|-|\+)?(\d{1,2})(M|\+|-)?/g;
  let m;
  while ((m = re.exec(q))) {
    const [, pre = '', n, suf = ''] = m;
    const num = Number(n);
    const flat = pre === 'b' || pre === '-' || suf === '-';
    const sharp = pre === '#' || pre === '+' || suf === '+';
    if (num === 7) ext.add(pre === 'maj' || pre === 'M' || suf === 'M' ? 11 : dim && !/m7/.test(c.quality) ? 9 : 10);
    else if (num === 9) ext.add(flat ? 1 : sharp ? 3 : 2);
    else if (num === 11) ext.add(sharp ? 6 : 5);
    else if (num === 13) ext.add(flat ? 8 : 9);
    else if (num === 6) ext.add(9);
    else if (num === 4) third = 5; // "A4" / "D7(4)" = sus4
    else if (num === 2) ext.add(2);
    else if (num === 5 && !flat && !sharp && !power) { /* 5 isolado já tratado */ }
  }
  if (/sus2/.test(c.quality)) { third = 2; ext.delete(2); }
  if (dim && ![...ext].length && /º|°/.test(c.quality)) ext.add(9); // "Cº" = diminuto com 7ª diminuta
  if (/sus4|sus(?!2)/.test(c.quality)) third = 5;
  const pcs = new Set([root, (root + fifth) % 12]);
  if (!power) pcs.add((root + third) % 12);
  ext.forEach((e) => pcs.add((root + e) % 12));
  const required = new Set([root]);
  if (!power) required.add((root + third) % 12);
  ext.forEach((e) => required.add((root + e) % 12));
  if (fifth !== 7) required.add((root + fifth) % 12);
  const bass = c.bass ? pcOf(c.bass) : root;
  pcs.add(bass);
  required.add(bass);
  // Com muitas extensões, a fundamental pode ser omitida só se houver baixo explícito
  return { root, bass, pcs, required, optional: new Set([(root + fifth) % 12]) };
}

/** Procura digitações tocáveis (até 4 dedos, pestana permitida, abertura ≤ 4 casas). */
export function voicings(name, instId = 'violao', max = 6) {
  const inst = INSTRUMENTOS[instId];
  const t = chordTones(name);
  if (!t) return [];
  const n = inst.cordas.length;
  const found = new Map();
  for (let base = 0; base <= 10; base++) {
    const opts = inst.cordas.map((open, si) => {
      const o = [];
      const frets = base === 0 ? [0, 1, 2, 3] : [0, base, base + 1, base + 2, base + 3];
      for (const f of frets) if (!o.includes(f) && t.pcs.has((open + f) % 12)) o.push(f);
      if (si < inst.abafaveis) o.push(-1);
      return o;
    });
    const cur = new Array(n);
    const rec = (i) => {
      if (i === n) return evaluate(cur.slice());
      for (const f of opts[i]) {
        if (f === -1 && i > 0 && cur[i - 1] !== -1) continue; // só abafa a partir do grave
        cur[i] = f;
        rec(i + 1);
      }
    };
    const evaluate = (fr) => {
      const played = fr.map((f, i) => (f >= 0 ? (inst.cordas[i] + f) % 12 : null));
      const count = played.filter((p) => p !== null).length;
      if (count < inst.minTocadas) return;
      for (const r of t.required) if (!played.includes(r)) return;
      const fretted = fr.filter((f) => f > 0);
      const minF = fretted.length ? Math.min(...fretted) : 0;
      const maxF = fretted.length ? Math.max(...fretted) : 0;
      if (maxF - minF > 3) return;
      // dedos: pestana na menor casa se houver 2+ cordas nela e nenhuma corda solta entre elas
      const atMin = fr.map((f, i) => (f === minF ? i : -1)).filter((i) => i >= 0);
      let barre = null;
      let fingers = fretted.length;
      if (minF > 0 && atMin.length >= 2 && fretted.length > 4) {
        const from = atMin[0], to = n - 1;
        const ok = fr.slice(from).every((f) => f >= minF);
        if (ok) { barre = { fret: minF, from, to }; fingers = 1 + fretted.filter((f) => f > minF).length; }
      }
      if (fingers > 4) return;
      const lowest = played.find((p) => p !== null);
      const mutes = fr.filter((f) => f < 0).length;
      const opens = fr.filter((f) => f === 0).length;
      let score = minF * 1.4 + (maxF - minF) * 0.6 + mutes * (inst.pares ? 1.6 : 0.9) + fingers * 0.35 - count * 0.25;
      if (lowest !== t.bass) score += inst.pares ? 0.9 : 6;
      if (maxF >= 4) score += opens * 0.8;
      if (!played.includes([...t.optional][0])) score += 0.6;
      if (opens && minF > 4) score += 1.5; // cordas soltas longe da mão soam estranhas
      if (barre && barre.fret === 0) barre = null;
      const key = fr.join(',');
      if (!found.has(key) || found.get(key).score > score) found.set(key, { frets: fr, barre, score, fingers });
    };
    rec(0);
  }
  return [...found.values()].sort((a, b) => a.score - b.score).slice(0, max);
}

/** SVG vertical do diagrama: cordas na vertical, casas na horizontal. */
export function diagramSVG(name, v, instId = 'violao', { size = 1 } = {}) {
  const inst = INSTRUMENTOS[instId];
  const n = inst.cordas.length;
  const gap = inst.pares ? 22 : 18;
  const W = 34 + gap * (n - 1) + 22;
  const fretH = 24, rows = 5;
  const top = 46, left = 30;
  const H = top + fretH * rows + 26;
  if (!v) {
    return `<svg class="diagram" viewBox="0 0 ${W} ${H}" width="${W * size}" height="${H * size}" role="img" aria-label="${esc(name)}: sem digitação"><text x="${W / 2}" y="22" text-anchor="middle" class="dg-name">${esc(name)}</text><text x="${W / 2}" y="${H / 2 + 10}" text-anchor="middle" class="dg-small">sem digitação</text></svg>`;
  }
  const fretted = v.frets.filter((f) => f > 0);
  const minF = fretted.length ? Math.min(...fretted) : 1;
  const maxF = fretted.length ? Math.max(...fretted) : 1;
  const startFret = maxF <= 4 ? 1 : minF;
  const sx = (i) => left + i * gap;
  let s = `<svg class="diagram" viewBox="0 0 ${W} ${H}" width="${W * size}" height="${H * size}" role="img" aria-label="Acorde ${esc(name)} no ${esc(inst.nome)}">`;
  s += `<text x="${left + (gap * (n - 1)) / 2}" y="17" text-anchor="middle" class="dg-name">${esc(name)}</text>`;
  // pestana do braço (nut) ou número da casa
  if (startFret === 1) s += `<rect x="${left - 2}" y="${top - 4}" width="${gap * (n - 1) + 4}" height="4" class="dg-nut"/>`;
  else s += `<text x="${left - 9}" y="${top + fretH * 0.68}" text-anchor="end" class="dg-small">${startFret}ª</text>`;
  for (let r = 0; r <= rows; r++) s += `<line x1="${left}" x2="${left + gap * (n - 1)}" y1="${top + r * fretH}" y2="${top + r * fretH}" class="dg-fret"/>`;
  for (let i = 0; i < n; i++) {
    if (inst.pares) {
      s += `<line x1="${sx(i) - 2.2}" x2="${sx(i) - 2.2}" y1="${top}" y2="${top + rows * fretH}" class="dg-str ${inst.oitava[i] ? 'thin' : ''}"/>`;
      s += `<line x1="${sx(i) + 2.2}" x2="${sx(i) + 2.2}" y1="${top}" y2="${top + rows * fretH}" class="dg-str"/>`;
    } else {
      s += `<line x1="${sx(i)}" x2="${sx(i)}" y1="${top}" y2="${top + rows * fretH}" class="dg-str" style="stroke-width:${1.6 - i * 0.15}"/>`;
    }
    s += `<text x="${sx(i)}" y="${H - 6}" text-anchor="middle" class="dg-label">${esc(inst.rotulos[i])}</text>`;
  }
  if (v.barre && v.barre.fret >= startFret) {
    const y = top + (v.barre.fret - startFret + 0.5) * fretH;
    s += `<rect x="${sx(v.barre.from) - 7}" y="${y - 7}" width="${sx(v.barre.to) - sx(v.barre.from) + 14}" height="14" rx="7" class="dg-dot"/>`;
  }
  v.frets.forEach((f, i) => {
    const x = sx(i);
    if (f < 0) s += `<text x="${x}" y="${top - 10}" text-anchor="middle" class="dg-x">×</text>`;
    else if (f === 0) s += `<circle cx="${x}" cy="${top - 14}" r="4.2" class="dg-open"/>`;
    else if (!(v.barre && f === v.barre.fret && i >= v.barre.from)) {
      s += `<circle cx="${x}" cy="${top + (f - startFret + 0.5) * fretH}" r="${inst.pares ? 7.5 : 7}" class="dg-dot"/>`;
    }
  });
  return s + '</svg>';
}

// ------------------------------------------------------------------ som (Karplus-Strong)
let ctx = null;
let master = null;
function audio() {
  if (!ctx) {
    ctx = new (window.AudioContext || window.webkitAudioContext)();
    master = ctx.createGain();
    master.gain.value = 0.55;
    const comp = ctx.createDynamicsCompressor();
    master.connect(comp).connect(ctx.destination);
  }
  if (ctx.state === 'suspended') ctx.resume();
  return ctx;
}
const bufCache = new Map();
function pluckBuffer(freq, bright = 0.5) {
  const key = freq.toFixed(2) + bright;
  if (bufCache.has(key)) return bufCache.get(key);
  const sr = ctx.sampleRate;
  const len = Math.floor(sr * 2.6);
  const buf = ctx.createBuffer(1, len, sr);
  const d = buf.getChannelData(0);
  const N = Math.max(2, Math.round(sr / freq));
  for (let i = 0; i < N; i++) d[i] = (Math.random() * 2 - 1) * (0.6 + bright * 0.4);
  const decay = 0.4985 + 0.0012 * Math.min(1, 220 / freq);
  for (let i = N; i < len; i++) d[i] = decay * (d[i - N] + d[i - N + 1]);
  bufCache.set(key, buf);
  if (bufCache.size > 80) bufCache.delete(bufCache.keys().next().value);
  return buf;
}
const mtof = (m) => 440 * Math.pow(2, (m - 69) / 12);

function pluck(midi, when, gain = 0.3, detune = 0) {
  const src = ctx.createBufferSource();
  src.buffer = pluckBuffer(mtof(midi));
  src.detune.value = detune;
  const g = ctx.createGain();
  g.gain.setValueAtTime(gain, when);
  g.gain.exponentialRampToValueAtTime(0.0008, when + 2.5);
  const lp = ctx.createBiquadFilter();
  lp.type = 'lowpass';
  lp.frequency.value = 4200;
  src.connect(lp).connect(g).connect(master);
  src.start(when);
  src.stop(when + 2.6);
}

/** Toca a digitação: dedilhado rápido do grave ao agudo (viola: com as cordas oitavadas). */
export function playVoicing(v, instId = 'violao', { strum = 0.032 } = {}) {
  if (!v) return;
  audio();
  const inst = INSTRUMENTOS[instId];
  const now = ctx.currentTime + 0.02;
  let k = 0;
  v.frets.forEach((f, i) => {
    if (f < 0) return;
    const midi = inst.cordas[i] + f;
    const t = now + k++ * strum;
    if (inst.pares) {
      pluck(midi, t, 0.2, -4);
      pluck(inst.oitava[i] ? midi + 12 : midi, t + 0.006, inst.oitava[i] ? 0.12 : 0.18, 5);
    } else pluck(midi, t, 0.28);
  });
}

// PDF 100% no navegador:
//  • Importar: PDF.js reconstrói as linhas com as colunas originais (acordes alinhados);
//    páginas sem texto (escaneadas) passam por OCR com Tesseract.js em português.
//  • Exportar: jsPDF gera A4 com fonte monoespaçada (preserva o alinhamento das cifras)
//    e, opcionalmente, os diagramas dos acordes.

import { loadScript } from './util.js';
import { classify, chordsIn, transposeText } from './music.js';
import { voicings, INSTRUMENTOS } from './instruments.js';
import { nomeMomento, CORES } from './liturgy.js';

const PDFJS = 'https://cdn.jsdelivr.net/npm/pdfjs-dist@4.4.168/build/pdf.min.mjs';
const PDFJS_WORKER = 'https://cdn.jsdelivr.net/npm/pdfjs-dist@4.4.168/build/pdf.worker.min.mjs';
const TESSERACT = 'https://cdn.jsdelivr.net/npm/tesseract.js@5.1.1/dist/tesseract.min.js';
const JSPDF = 'https://cdn.jsdelivr.net/npm/jspdf@2.5.1/dist/jspdf.umd.min.js';

// ------------------------------------------------------------------ importação
export async function importarPDF(file, onProgress = () => {}) {
  const pdfjs = await import(PDFJS);
  pdfjs.GlobalWorkerOptions.workerSrc = PDFJS_WORKER;
  const doc = await pdfjs.getDocument({ data: await file.arrayBuffer() }).promise;
  const paginas = [];
  let usouOCR = false;
  for (let p = 1; p <= doc.numPages; p++) {
    onProgress(`Lendo página ${p} de ${doc.numPages}…`, p / doc.numPages);
    const page = await doc.getPage(p);
    const tc = await page.getTextContent();
    const itens = tc.items.filter((i) => i.str && i.str.trim());
    if (itens.length >= 6) {
      paginas.push(reconstruir(itens));
    } else {
      usouOCR = true;
      paginas.push(await ocrPagina(page, (msg, f) => onProgress(`Página ${p}: ${msg}`, (p - 1 + f) / doc.numPages)));
    }
  }
  const texto = limparImportado(paginas.join('\n\n'));
  const titulo = texto.split('\n').map((l) => l.trim()).find((l) => l && l.length < 70 && !/^tom\b/i.test(l)) || file.name.replace(/\.pdf$/i, '');
  return { texto, titulo, usouOCR };
}

/** Agrupa itens por linha (y) e converte posições x em colunas de caracteres. */
function reconstruir(itens) {
  const larguras = itens.map((i) => i.width / Math.max(1, i.str.length)).filter((w) => w > 0.5).sort((a, b) => a - b);
  const cw = larguras[Math.floor(larguras.length / 2)] || 5;
  const linhas = [];
  for (const it of itens) {
    const x = it.transform[4], y = it.transform[5], h = Math.abs(it.transform[3]) || 10;
    let l = linhas.find((L) => Math.abs(L.y - y) < h * 0.45);
    if (!l) linhas.push((l = { y, h, itens: [] }));
    l.itens.push({ x, str: it.str });
  }
  linhas.sort((a, b) => b.y - a.y);
  const minX = Math.min(...itens.map((i) => i.transform[4]));
  const out = [];
  let prevY = null, prevH = 10;
  for (const L of linhas) {
    if (prevY !== null && prevY - L.y > prevH * 2.2) out.push('');
    L.itens.sort((a, b) => a.x - b.x);
    let s = '';
    for (const it of L.itens) {
      const col = Math.max(0, Math.round((it.x - minX) / cw));
      if (s.length < col) s += ' '.repeat(col - s.length);
      else if (s.length && !s.endsWith(' ') && !it.str.startsWith(' ')) s += ' ';
      s += it.str;
    }
    out.push(s.replace(/\s+$/, ''));
    prevY = L.y;
    prevH = L.h;
  }
  return out.join('\n');
}

async function ocrPagina(page, onProgress) {
  await loadScript(TESSERACT);
  const vp = page.getViewport({ scale: 2.2 });
  const canvas = document.createElement('canvas');
  canvas.width = vp.width;
  canvas.height = vp.height;
  await page.render({ canvasContext: canvas.getContext('2d'), viewport: vp }).promise;
  const worker = await window.Tesseract.createWorker('por', 1, {
    logger: (m) => { if (m.status === 'recognizing text') onProgress('reconhecendo texto (OCR)…', m.progress); },
  });
  await worker.setParameters({ preserve_interword_spaces: '1' });
  const { data } = await worker.recognize(canvas);
  await worker.terminate();
  return data.text;
}

function limparImportado(t) {
  return t
    .replace(/\r/g, '')
    .replace(/[   ]/g, ' ')
    .replace(/\t/g, '    ')
    .replace(/(\n\s*){3,}/g, '\n\n')
    .split('\n')
    .map((l) => l.replace(/\s+$/, ''))
    .join('\n')
    .trim();
}

// ------------------------------------------------------------------ exportação
const HEX = (h) => [parseInt(h.slice(1, 3), 16), parseInt(h.slice(3, 5), 16), parseInt(h.slice(5, 7), 16)];
const CAFE = HEX('#6B4423');
const TINTA = HEX('#2B1D12');
const MARCA = HEX('#EFE7D5'); // marca d'água bem clara, não atrapalha a leitura

async function logoDataURL() {
  try {
    const r = await fetch('assets/icons/icon-192.png');
    const b = await r.blob();
    return await new Promise((res) => { const fr = new FileReader(); fr.onload = () => res(fr.result); fr.readAsDataURL(b); });
  } catch { return null; }
}

/**
 * Nova página de canto: faixa na cor litúrgica no topo, marca d'água com o nome
 * do ministério no meio da folha e rodapé com o logo. Retorna o y inicial.
 */
function paginaCanto(doc, { cor, logo, W, H }) {
  doc.addPage();
  doc.setFillColor(...cor);
  doc.rect(0, 0, W, 3, 'F');
  doc.setFont('times', 'bold');
  doc.setFontSize(30);
  doc.setTextColor(...MARCA);
  doc.text('SAGRADA FAMÍLIA', W / 2, H / 2, { align: 'center', angle: 45 });
  if (logo) doc.addImage(logo, 'PNG', W - 16 - 8, H - 12, 8, 8);
  doc.setFont('times', 'italic');
  doc.setFontSize(8);
  doc.setTextColor(...CAFE);
  doc.text('Ministério de Música Sagrada Família', W / 2, H - 8, { align: 'center' });
  return 18;
}

/**
 * @param missa  { data, titulo, cor, itens:[{momento, tom, capo, musica:{titulo,autor,tom,conteudo}, semis}] }
 * @param opts   { diagramas: boolean, instrumento: 'violao'|'viola', dataLonga: string }
 */
export async function exportarMissaPDF(missa, { diagramas = false, instrumento = 'violao', dataLonga = '', lit = null, extras = [] } = {}) {
  await loadScript(JSPDF);
  const { jsPDF } = window.jspdf;
  const doc = new jsPDF({ unit: 'mm', format: 'a4' });
  const W = 210, H = 297, M = 16;
  const cor = HEX(CORES[missa.cor || lit?.cor || 'verde'].hex);
  const logo = await logoDataURL();

  // Capa enxuta: faixa na cor litúrgica + índice do repertório
  doc.setFillColor(...cor);
  doc.rect(0, 0, 6, H, 'F');
  if (logo) doc.addImage(logo, 'PNG', W / 2 - 22, 22, 44, 44);
  doc.setTextColor(...CAFE);
  doc.setFont('times', 'normal');
  doc.setFontSize(11);
  doc.text('MINISTÉRIO DE MÚSICA SAGRADA FAMÍLIA', W / 2, 76, { align: 'center', charSpace: 0.6 });
  doc.setFont('times', 'bold');
  doc.setFontSize(22);
  doc.setTextColor(...TINTA);
  doc.text(doc.splitTextToSize(missa.titulo || lit?.titulo || 'Santa Missa', W - 2 * M - 10), W / 2, 92, { align: 'center' });
  doc.setFont('times', 'italic');
  doc.setFontSize(13);
  doc.setTextColor(...CAFE);
  doc.text(`${dataLonga}${missa.horario ? ' — ' + missa.horario : ''}`, W / 2, 108, { align: 'center' });
  doc.setDrawColor(...cor);
  doc.setLineWidth(0.6);
  doc.line(W / 2 - 30, 116, W / 2 + 30, 116);

  let y = 130;
  doc.setFont('times', 'normal');
  doc.setFontSize(11.5);
  missa.itens.forEach((it, i) => {
    if (!it.musica) return;
    doc.setTextColor(...CAFE);
    doc.text(nomeMomento(it.momento, extras), M + 14, y);
    doc.setTextColor(...TINTA);
    doc.text(it.musica.titulo, M + 72, y);
    doc.setFont('courier', 'bold');
    doc.setTextColor(...cor);
    doc.text(`${it.tomFinal || ''}${it.capo ? ` capo ${it.capo}` : ''}`, W - M, y, { align: 'right' });
    doc.setFont('times', 'normal');
    y += 8;
    if (y > H - 20) { doc.addPage(); y = 24; }
  });

  // Uma música por página (ou continua, se couber)
  for (const it of missa.itens) {
    if (!it.musica) continue;
    let yy = paginaCanto(doc, { cor, logo, W, H });
    doc.setFont('times', 'normal');
    doc.setFontSize(10);
    doc.setTextColor(...CAFE);
    doc.text(nomeMomento(it.momento, extras).toUpperCase(), M, yy, { charSpace: 0.4 });
    doc.text(`${dataLonga}`, W - M, yy, { align: 'right' });
    yy += 9;
    doc.setFont('times', 'bold');
    doc.setFontSize(18);
    doc.setTextColor(...TINTA);
    doc.text(it.musica.titulo, M, yy);
    yy += 6.5;
    doc.setFont('times', 'italic');
    doc.setFontSize(10.5);
    doc.setTextColor(...CAFE);
    const sub = [it.musica.autor, `Tom: ${it.tomFinal || '—'}`, it.capo ? `Capotraste na ${it.capo}ª casa (formas em ${it.tomFormas})` : ''].filter(Boolean).join('   ');
    doc.text(sub, M, yy);
    yy += 8;

    const texto = transposeText(it.musica.conteudo, it.semisFormas || 0, it.flat);
    const linhas = classify(texto).filter((l) => !/^\s*tom\s*[:\-]/i.test(l.text));
    const longest = Math.max(40, ...linhas.map((l) => l.text.length));
    const fs = Math.max(7.5, Math.min(11, 178 / (longest * 0.6 * 0.3528)));
    const lh = fs * 0.43;
    for (const l of linhas) {
      if (yy > H - 16) {
        yy = paginaCanto(doc, { cor, logo, W, H });
      }
      if (!l.text.trim()) { yy += lh * 0.7; continue; }
      if (l.chord) { doc.setFont('courier', 'bold'); doc.setTextColor(...cor); }
      else if (l.sec) { doc.setFont('times', 'bolditalic'); doc.setTextColor(...CAFE); }
      else { doc.setFont('courier', 'normal'); doc.setTextColor(...TINTA); }
      doc.setFontSize(fs);
      doc.text(l.text, M, yy);
      yy += lh;
    }

    if (diagramas) {
      const acordes = chordsIn(texto).slice(0, 14);
      const inst = INSTRUMENTOS[instrumento];
      const cw = 24, ch = 34;
      const porLinha = Math.floor((W - 2 * M) / cw);
      const linhasD = Math.ceil(acordes.length / porLinha);
      if (yy + linhasD * ch + 10 > H - 12) { paginaCanto(doc, { cor, logo, W, H }); yy = 20; }
      yy += 6;
      doc.setFont('times', 'italic');
      doc.setFontSize(9.5);
      doc.setTextColor(...CAFE);
      doc.text(`Acordes — ${inst.nome}${inst.afinacao ? ' (' + inst.afinacao + ')' : ''}`, M, yy);
      yy += 4;
      acordes.forEach((nome, k) => {
        const cx = M + (k % porLinha) * cw;
        const cy = yy + Math.floor(k / porLinha) * ch;
        desenharDiagrama(doc, nome, voicings(nome, instrumento, 1)[0], inst, cx, cy, cor);
      });
    }
  }

  const nome = `Repertorio ${missa.data}.pdf`;
  doc.save(nome);
  return nome;
}

function desenharDiagrama(doc, nome, v, inst, x, y, cor) {
  const n = inst.cordas.length;
  const gw = 16, gh = 20, rows = 5;
  const sg = gw / (n - 1), fh = gh / rows;
  const ox = x + 3, oy = y + 9;
  doc.setFont('helvetica', 'bold');
  doc.setFontSize(8);
  doc.setTextColor(...TINTA);
  doc.text(nome, ox + gw / 2, y + 3.5, { align: 'center' });
  if (!v) return;
  const fretted = v.frets.filter((f) => f > 0);
  const minF = fretted.length ? Math.min(...fretted) : 1;
  const start = Math.max(...fretted, 1) <= 4 ? 1 : minF;
  doc.setDrawColor(...CAFE);
  doc.setLineWidth(0.2);
  for (let r = 0; r <= rows; r++) doc.line(ox, oy + r * fh, ox + gw, oy + r * fh);
  for (let i = 0; i < n; i++) doc.line(ox + i * sg, oy, ox + i * sg, oy + gh);
  if (start === 1) { doc.setLineWidth(0.9); doc.line(ox, oy, ox + gw, oy); }
  else { doc.setFontSize(6); doc.setFont('helvetica', 'normal'); doc.text(`${start}`, ox - 1.2, oy + fh * 0.75, { align: 'right' }); }
  doc.setFillColor(...cor);
  if (v.barre) doc.roundedRect(ox + v.barre.from * sg - 1.1, oy + (v.barre.fret - start + 0.5) * fh - 1.1, (v.barre.to - v.barre.from) * sg + 2.2, 2.2, 1.1, 1.1, 'F');
  v.frets.forEach((f, i) => {
    const sx = ox + i * sg;
    doc.setFontSize(6);
    doc.setFont('helvetica', 'normal');
    if (f < 0) doc.text('x', sx, oy - 1, { align: 'center' });
    else if (f === 0) doc.circle(sx, oy - 1.6, 0.8, 'S');
    else if (!(v.barre && f === v.barre.fret && i >= v.barre.from)) doc.circle(sx, oy + (f - start + 0.5) * fh, 1.2, 'F');
  });
}

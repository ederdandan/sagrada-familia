// Exportação dos slides para PPTX (Google Slides / PowerPoint).
// Gera um .pptx 16:9 a partir das telas já geradas no deck — lê o conteúdo
// atual das telas (com as correções do modo edição), não regenera do zero.
// Biblioteca: PptxGenJS 4.0.1 por CDN (mesmo padrão de pdf.js: loadScript,
// importado dinamicamente só na exportação, para o módulo continuar puro
// e testável no Node). A fonte é a Atkinson Hyperlegible (gratuita); se o
// computador não tiver instalada, o PowerPoint/Google Slides substitui por
// outra — o texto e o negrito continuam os mesmos. Sem novas dependências
// além do PptxGenJS.

export const PPTXGENJS_URL = 'https://cdn.jsdelivr.net/npm/pptxgenjs@4.0.1/dist/pptxgen.bundle.js';
export const FONTE = 'Atkinson Hyperlegible';
// 1 cqw = 1% da largura da tela = 0.1333 pol = 9.6 pt (tela de 13.33 pol).
export const CQW_PARA_PT = 9.6;
export const LARGURA_POL = 13.33;
export const ALTURA_POL = 7.5;
export const MARGEM_X = 0.8;  // 6% de 13.33 pol (o padding do deck)
export const MARGEM_Y = 0.45; // 6% de 7.5 pol

export const FUNDOS = {
  branco: { bg: 'FFFFFF', texto: '1A1A1A', dia: '5B2D8E', detalhe: '6B5A44' },
  pergaminho: { bg: 'F3E8C8', texto: '1A1A1A', dia: '5B2D8E', detalhe: '6B5A44' },
  escuro: { bg: '1A1A1A', texto: 'FFFFFF', dia: 'D9B64A', detalhe: 'BBBBBB' },
};

// Sem arredondar: 4.0cqw = 38.4pt (não 38) — o tamanho exato do deck.
// O arredondamento deixava o PPTX até 1% menor que a visualização e
// quebrava as linhas num ponto diferente do navegador (o deck quebrava
// uma palavra antes). O PptxGenJS aceita decimal (grava em centésimos).
export function cqwParaPt(base) { return base * CQW_PARA_PT; }

const ENTIDADES = { '&amp;': '&', '&lt;': '<', '&gt;': '>', '&quot;': '"', '&#39;': "'", '&nbsp;': ' ' };
function decodificar(s) {
  return String(s || '').replace(/&(?:amp|lt|gt|quot|nbsp|#39);/g, (m) => ENTIDADES[m] || m);
}

// Converte o HTML interno de um <p class="letra"> (o que letraHTML() gera,
// ou o que o modo edição deixa no DOM) em linhas [{ text, bold, ref }].
// Entende <br>, <div>/<p> (o Enter do contentEditable), <b>/<strong> e
// <span class="ref">. Linhas vazias são descartadas, como no deck.
// `boldPadrao` marca tudo em negrito (refrão avulso, respostas, Fiéis).
export function extrairLinhasDeHTML(html, boldPadrao = false) {
  const linhas = [];
  let cur = []; // trechos da linha atual: [{ text, bold, ref }]
  let bold = boldPadrao;
  let ref = false;
  const novaLinha = () => {
    const texto = cur.map((r) => r.text).join('');
    if (texto.trim()) {
      linhas.push({
        text: texto.trim(),
        bold: cur.some((r) => r.bold),
        ref: cur.some((r) => r.ref),
      });
    }
    cur = [];
  };
  const token = /<\/?[^>]+>|[^<]+/g;
  let m;
  const src = String(html || '');
  while ((m = token.exec(src))) {
    const t = m[0];
    if (t[0] === '<') {
      const fechando = t[1] === '/';
      const tag = t.replace(/[<>/]/g, '').trim().split(/\s+/)[0].toLowerCase();
      if (tag === 'br') novaLinha();
      else if (tag === 'div' || tag === 'p') novaLinha();
      else if (tag === 'b' || tag === 'strong') bold = fechando ? (ref || boldPadrao) : true;
      else if (tag === 'span') {
        if (!fechando && /class\s*=\s*["'][^"']*ref[^"']*["']/.test(t)) { ref = true; bold = true; }
        else if (fechando && ref) { ref = false; bold = boldPadrao; }
      }
      // outras tags (ex.: <span> de colagem): ignoradas, o texto fica
    } else {
      // O texto pode conter \n (contentEditable) — cada \n é uma linha.
      const partes = decodificar(t).split('\n');
      partes.forEach((p, k) => {
        if (k > 0) novaLinha();
        if (p) cur.push({ text: p, bold, ref });
      });
    }
  }
  novaLinha();
  return linhas;
}

function lerCqwDoEstilo(el) {
  const st = el?.getAttribute?.('style') || '';
  const m = /font-size:\s*([\d.]+)\s*cqw/.exec(st);
  return m ? parseFloat(m[1]) : null;
}

// Mede o tamanho final do ajuste automático do deck para cada tela.
// O deck só ajusta a tela visível (ajustar, em app.js: encolhe a letra
// até caber); o PPTX usava a base nominal, por isso saía maior que a
// visualização nas telas em que o ajuste atua. Aqui medimos todas as
// telas, exibindo cada uma temporariamente (síncrono, sem repintura no
// meio) e restaurando a ativa no fim. Devolve a base final em cqw por
// tela (null quando a tela não tem .letra, ou quando o deck está oculto
// — grade aberta — e não dá para medir: aí vale a base nominal).
export function medirAutofit(deck) {
  if (!deck || !deck.clientWidth) return null;
  const els = [...deck.querySelectorAll('.slide')];
  const ativoOriginal = deck.querySelector('.slide.ativo');
  if (ativoOriginal) ativoOriginal.classList.remove('ativo');
  const bases = [];
  for (const el of els) {
    const letra = el.querySelector('.letra');
    if (!letra) { bases.push(null); continue; }
    el.classList.add('ativo');
    const baseCqw = parseFloat(letra.dataset.base || '4');
    const minTam = Math.max(10, deck.clientWidth * 0.012);
    let tam = baseCqw * deck.clientWidth / 100;
    letra.style.fontSize = tam + 'px';
    let n = 0;
    while (el.scrollHeight > el.clientHeight + 2 && tam > minTam && n < 80) {
      tam -= 1; n += 1;
      letra.style.fontSize = tam + 'px';
    }
    bases.push(tam / deck.clientWidth * 100);
    el.classList.remove('ativo');
  }
  if (ativoOriginal) ativoOriginal.classList.add('ativo');
  return bases;
}

// Lê o deck atual (DOM) e devolve o modelo de exportação. `slides` é o
// array de montarSlides (mesma ordem do DOM); `deck` é o elemento .deck.
// Para as telas com letra, lê o .letra atual — com as correções do modo
// edição — e usa a base do ajuste automático (o tamanho que o deck
// realmente mostra), não a nominal. A capa e o Amém não são editáveis
// nem têm ajuste automático: usam o modelo.
export function extrairModeloDeck(slides, deck) {
  const els = [...deck.querySelectorAll('.slide')];
  const fundo = deck.dataset.bg || 'branco';
  const basesAjustadas = medirAutofit(deck);
  const out = [];
  slides.forEach((s, k) => {
    const el = els[k];
    const letraEl = el?.querySelector('.letra');
    const base = (letraEl && basesAjustadas && basesAjustadas[k] != null)
      ? basesAjustadas[k]
      : (letraEl ? parseFloat(letraEl.dataset.base || '4') : (s.base ?? 4));
    if (s.tipo === 'capa') {
      const diaEl = el?.querySelector('.dia');
      const detEl = el?.querySelector('.detalhe');
      out.push({
        tipo: 'capa',
        dia: diaEl?.textContent?.trim() ?? s.dia,
        detalhe: detEl?.textContent?.trim() ?? s.detalhe,
        diaBase: lerCqwDoEstilo(diaEl) ?? 4.2 * (s.fator ?? 1),
        detalheBase: lerCqwDoEstilo(detEl) ?? 3.2 * (s.fator ?? 1),
      });
    } else if (s.tipo === 'musica') {
      const linhas = extrairLinhasDeHTML(letraEl?.innerHTML || '', s.kind === 'refrao');
      out.push({ tipo: 'musica', kind: s.kind, base, linhas });
    } else if (s.tipo === 'resp' || s.tipo === 'fieis') {
      const linhas = extrairLinhasDeHTML(letraEl?.innerHTML || '', true);
      out.push({ tipo: s.tipo, base, linhas });
    } else if (s.tipo === 'prefacio') {
      const linhas = extrairLinhasDeHTML(letraEl?.innerHTML || '', false);
      out.push({ tipo: 'prefacio', base, linhas });
    } else if (s.tipo === 'amem') {
      out.push({ tipo: 'amem', base });
    } else if (s.tipo === 'preta') {
      out.push({ tipo: 'preta' });
    } else if (s.tipo === 'img') {
      out.push({ tipo: 'img' });
    }
  });
  return { fundo, slides: out };
}

// ------------------------------------------------------------------ imagens
let cacheImagens = null;
async function carregarImagens() {
  if (cacheImagens) return cacheImagens;
  const ler = async (url) => {
    try {
      const r = await fetch(url);
      if (!r.ok) return null;
      const blob = await r.blob();
      return await new Promise((res) => {
        const fr = new FileReader();
        fr.onload = () => res(fr.result);
        fr.onerror = () => res(null);
        fr.readAsDataURL(blob);
      });
    } catch { return null; }
  };
  cacheImagens = {
    logo: await ler('assets/logo-sem-fundo.png'),
    paroquia: await ler('assets/paroquia.png'),
  };
  return cacheImagens;
}

// ------------------------------------------------------------------ montagem
// Monta a apresentação a partir do modelo (pura, sem DOM — testável no
// Node). `PptxGenJS` é a classe carregada, `imagens` é { logo, paroquia }
// em data URI (ou null quando não carregou — a tela sai sem a imagem).
export function montarApresentacao(PptxGenJS, modelo, imagens = {}) {
  const cores = FUNDOS[modelo.fundo] || FUNDOS.branco;
  const pptx = new PptxGenJS();
  pptx.defineLayout({ name: 'WIDE', width: LARGURA_POL, height: ALTURA_POL });
  pptx.layout = 'WIDE';
  pptx.author = 'Ministério de Música Sagrada Família';
  pptx.title = 'Slides da missa';

  const caixa = (slide, runs, opts) => {
    // runs: [{ text, bold, fontSize, breakLine, align? }] — o align é por
    // parágrafo (o PptxGenJS aceita align por trecho e ele vence o align
    // da forma), o que permite refrão centralizado e estrofe à esquerda
    // na mesma caixa, sem sobreposição.
    slide.addText(runs.map((r, k) => ({
      text: r.text,
      options: { bold: !!r.bold, fontSize: r.fontSize, breakLine: k < runs.length - 1, align: r.align || opts.align || 'left' },
    })), {
      x: opts.x, y: opts.y, w: opts.w, h: opts.h,
      align: opts.align || 'left', valign: opts.valign || 'middle',
      fontFace: FONTE, color: opts.cor || cores.texto,
      // O múltiplo é relativo ao espaçamento simples da fonte (1.20em no
      // Atkinson, medido no LibreOffice). 1.25 × 1.20 = 1.5, igual ao
      // line-height 1.5 do deck. Com 1.5 o PPTX ficava com 1.8em por linha
      // e a última linha das telas cheias sumia cortada (ex.: 2027-12-25
      // tela 62, "que vai chegar").
      lineSpacingMultiple: 1.25, margin: 0, isTextBox: true,
    });
  };
  const textoSimples = (slide, texto, { x, y, w, h, align, fontSize, bold, italic, cor }) => {
    slide.addText(texto, {
      x, y, w, h, align: align || 'center', valign: 'middle',
      fontFace: FONTE, fontSize, bold: !!bold, italic: !!italic,
      color: cor || cores.texto, lineSpacingMultiple: 1.25, margin: 0, isTextBox: true,
    });
  };

  for (const s of modelo.slides) {
    const slide = pptx.addSlide();
    slide.background = { color: s.tipo === 'preta' ? '000000' : cores.bg };
    if (s.tipo === 'preta') continue;
    if (s.tipo === 'capa') {
      // Logo centralizada (3.6 pol ≈ os 240px do deck) + dia + detalhe.
      if (imagens.logo) slide.addImage({ data: imagens.logo, x: (LARGURA_POL - 3.6) / 2, y: 1.1, w: 3.6, h: 3.6 });
      textoSimples(slide, s.dia, { x: MARGEM_X, y: 4.9, w: LARGURA_POL - 2 * MARGEM_X, h: 0.8, fontSize: cqwParaPt(s.diaBase), italic: true, cor: cores.dia });
      textoSimples(slide, s.detalhe, { x: MARGEM_X, y: 5.8, w: LARGURA_POL - 2 * MARGEM_X, h: 0.6, fontSize: cqwParaPt(s.detalheBase), cor: cores.detalhe });
      continue;
    }
    if (s.tipo === 'img') {
      // Imagem da paróquia contida em 80% da tela (6 x 6 pol, é quadrada).
      if (imagens.paroquia) slide.addImage({ data: imagens.paroquia, x: (LARGURA_POL - 6) / 2, y: (ALTURA_POL - 6) / 2, w: 6, h: 6 });
      continue;
    }
    if (s.tipo === 'amem') {
      textoSimples(slide, 'Amém', { x: MARGEM_X, y: MARGEM_Y, w: LARGURA_POL - 2 * MARGEM_X, h: ALTURA_POL - 2 * MARGEM_Y, fontSize: cqwParaPt(s.base), bold: true });
      continue;
    }
    if (s.tipo === 'musica' && s.linhas.some((l) => l.ref)) {
      // Refrão no topo (negrito, maior, centralizado) + o resto, numa
      // caixa só: o alinhamento é por parágrafo, o texto flui sem
      // sobreposição e o grupo é centralizado de verdade (valign middle).
      // Antes eram duas caixas e o resto começava na altura ESTIMADA do
      // refrão — com refrão em maiúsculas o estimador errava (0.55em por
      // caractere é pouco para versalete em negrito) e o resto imprimia
      // por cima do refrão (ex.: 2027-07-18 tela 62, "O SENHOR É O
      // PASTOR QUE ME CONDUZ;" sobre "ENCAMINHA."; 2027-02-21 tela 21,
      // "SENHOR!" sobre "Este SACRIFÍCIO DE LOUVOR").
      const ref = s.linhas.filter((l) => l.ref);
      const resto = s.linhas.filter((l) => !l.ref);
      const runs = [
        ...ref.map((l) => ({ text: l.text, bold: true, fontSize: cqwParaPt(s.base * 1.15), align: 'center' })),
        // Na estrofe o resto é à esquerda; no refrão repetido é
        // centralizado (CSS .slide.refrao). O negrito vem do modelo
        // (todo em negrito no refrão, só as repetidas na estrofe).
        ...resto.map((l) => ({ text: l.text, bold: l.bold, fontSize: cqwParaPt(s.base), align: s.kind === 'estrofe' ? 'left' : 'center' })),
      ];
      caixa(slide, runs, {
        x: MARGEM_X, y: MARGEM_Y, w: LARGURA_POL - 2 * MARGEM_X, h: ALTURA_POL - 2 * MARGEM_Y, align: 'left', valign: 'middle',
      });
      continue;
    }
    // musica/refrao, resp, fieis, prefacio: uma caixa só.
    const align = s.tipo === 'prefacio' || (s.tipo === 'musica' && s.kind === 'estrofe') ? 'left' : 'center';
    const linhas = s.linhas || [];
    if (linhas.length) {
      caixa(slide, linhas.map((l) => ({ text: l.text, bold: l.bold, fontSize: cqwParaPt(s.base) })), {
        x: MARGEM_X, y: MARGEM_Y, w: LARGURA_POL - 2 * MARGEM_X, h: ALTURA_POL - 2 * MARGEM_Y, align, valign: 'middle',
      });
    }
  }
  return pptx;
}

// ------------------------------------------------------------------ exportar
// Exporta o deck atual para .pptx. Lê o conteúdo das telas no DOM (com as
// correções do modo edição). Precisa de internet para o PptxGenJS (CDN),
// como o PDF precisa para o jsPDF.
export async function exportarSlidesPPTX({ missa, slides, deck, onProgress = () => {} }) {
  onProgress('Carregando o gerador de PPTX…');
  const { loadScript } = await import('./util.js');
  await loadScript(PPTXGENJS_URL);
  const PptxGenJS = window.PptxGenJS;
  if (!PptxGenJS) throw new Error('Não foi possível carregar o gerador de PPTX. Verifique a internet e tente de novo.');
  const modelo = extrairModeloDeck(slides, deck);
  onProgress('Carregando as imagens…');
  const imagens = await carregarImagens();
  const pptx = montarApresentacao(PptxGenJS, modelo, imagens);
  const nome = `slides-${String(missa.data || '').slice(0, 10) || 'missa'}-sagrada-familia.pptx`;
  onProgress('Baixando o arquivo…');
  await pptx.writeFile({ fileName: nome });
  return nome;
}

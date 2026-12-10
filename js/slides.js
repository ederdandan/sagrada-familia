// Geração de slides para o data show — porte de mockup/gerar_mockup_slides.py.
// Regras validadas (10/12/2026): 513 músicas de 2027 (513/513), 8 de 2028/2029
// (8/8), 7 variações de Oração Eucarística. Não mudar as regras aqui sem
// revalidar: o formato é o das apresentações do coral (refrão repete no topo
// em negrito, respostas da comunidade em negrito, letra sem cifra, sem título,
// sem rótulos). Módulo puro (sem DOM): pode ser testado no Node.
import { diaLiturgico, CORES, ordemItem } from './liturgy.js';

const CHORD = /^[A-G](#|b)?(m|M|maj|min|dim|aug|sus|add|[°ºø+])?(\d+[M+]?)?(sus\d|add\d|\((add|sus)?[#b]?\d[+-]?\))?(\/([A-G](#|b)?|\d+))?$/;
const FRAG = /^(#|b|m|[°ºø+])$/;
const IGNORAR = /^(\||\|\||-|–|—|\/|:|\.+|\(|\)|\(?x?\d+x?\)?|%|\*|~)$/i;
const ROTULOS = new Set(['intro', 'introdução', 'introducao', 'riff', 'solo', 'refrão', 'refrao',
  'final', 'ponte', 'base', 'obs', 'interlúdio', 'interludio', 'coda', 'santo',
  'pré-refrão', 'pre-refrao', 'estrofe', 'verso', 'evangelho',
  'versículo', 'versiculo', 'primeira parte', 'segunda parte',
  'terceira parte', 'quarta parte', 'quinta parte']);
const TOM = /^\s*(tom|tonalidade|capo)\s*[:\-]/i;
const SO_TRACOS = /^[-–—_.\s]+$/;
const REP_FIM = /\(\s*([2-9]\s*x|x\s*[2-9]|bis)\s*\)\s*[.!]?\s*$/i;
const CREDITO = /^(banda|monsenhor|pe\.|padre|frei)\b/i;
const ROTULO_SOLTO = /^[A-ZÀ-Ú0-9ºª][A-ZÀ-Ú0-9ºª .,'-]{1,18}:$/; // rótulo solto curto (≤20 caracteres no total): "3º DOMINGO:", "INTRO:", "Oração Eucarística:". Linhas de letra longas terminadas em ":" ("NO DESERTO, UMA VOZ ESCUTEMOS:", 30 caracteres) NÃO são rótulo — são verso cantado e não podem ser descartadas.
const CLITICO = /\s+-\s+(me|te|se|nos|vos|lhe|o|a|os|as|lo|la|los|las)\b/gi;

// Ajustes que a pessoa escolhe antes de exportar. O que NÃO muda: o refrão
// continua repetindo no topo em negrito e as respostas da comunidade
// continuam em negrito — é o formato do coral, validado em 513 músicas.
export const AJUSTES_PADRAO = {
  linhas: 4,        // linhas de letra por tela (3, 4 ou 5)
  tamanho: 'normal', // normal / grande / extra
  fundo: 'branco',   // branco / pergaminho / escuro
  pe: 'II',          // I, II, III, IV, V, D1/D2, D3/D4 ou '' (não incluir)
  pretas: true,      // tela preta entre as músicas
  fieis: true,       // incluir a Oração dos Fiéis num único slide
  amem: true,        // slide do Amém da Oração Eucarística
  salmo: true,       // incluir o Salmo Responsorial
};
export const FATOR_TAMANHO = { normal: 1.0, grande: 1.15, extra: 1.3 };
export const PE_OPCOES = [
  ['', 'Não incluir'],
  ['II', 'II'],
  ['I — Cânon Romano', 'I — Cânon Romano'],
  ['III', 'III'],
  ['IV', 'IV'],
  ['V — Manaus', 'V — Manaus'],
  ['D1/D2 — Diversas Circunstâncias I e II', 'D1/D2 — Diversas Circ. I e II'],
  ['D3/D4 — Diversas Circunstâncias III e IV', 'D3/D4 — Diversas Circ. III e IV'],
];

export const esc = (v) => String(v ?? '')
  .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
  .replace(/"/g, '&quot;').replace(/'/g, '&#39;');

export function eRotulo(s) {
  let t = String(s || '').trim().replace(/^[()[\]:]+|[()[\]:]+$/g, '').trim().toLowerCase();
  t = t.replace(/\s*\d+[ºª]?$/, ''); // "estrofe 1", "verso 2", "refrão 2"
  return ROTULOS.has(t);
}

export function isChordLine(line) {
  if (!line || !line.trim()) return false;
  let s = line.trim();
  const m = /^[^:]{1,20}:\s*/.exec(s);
  if (m) {
    const prefixo = m[0].replace(/^[ :]+|[ :]+$/g, '');
    if (eRotulo(prefixo) || ROTULOS.has(prefixo.split(/\s+/)[0].toLowerCase())) s = s.slice(m[0].length);
  }
  if (!s) return true;
  const toks = s.split(/\s+/);
  let chords = 0, other = 0;
  for (const tk of toks) {
    if (!tk || IGNORAR.test(tk) || FRAG.test(tk) || eRotulo(tk)) {
      if (FRAG.test(tk)) chords += 1;
      continue;
    }
    if (CHORD.test(tk)) chords += 1;
    else other += 1;
  }
  return chords > 0 && chords / (chords + other) >= 0.75;
}

export function normTitulo(s) {
  s = String(s || '').toLowerCase();
  s = s.replace(/[^\p{L}\p{N}_ ]/gu, '');
  return s.split(/\s+/).filter(Boolean).join(' ');
}

export function cleanLyric(s) {
  s = s.replace(/^\d+\s*[.\-–—]\s*/, ''); // "1. " / "4 - " é nº da estrofe
  s = s.replace(/\s*-{2,}\s*/g, '');       // junta melisma: "hosa ------ na" -> "hosana"
  s = s.replace(/_{2,}/g, '');             // "no____va" -> "nova"
  s = s.replace(/\.{2,}/g, '');            // "pieda...de" -> "piedade"
  s = s.replace(CLITICO, '-$1');
  return s.replace(/\s+/g, ' ').trim();
}

// Linhas de letra limpas da cifra, na ordem, sem montar blocos. Serve para
// contar repetições antes de decidir o que um marcador (2x) marca: uma linha
// que se repete na música é refrão/resposta; uma que aparece 1 vez só, junto
// com o marcador, faz parte do refrão do bloco.
export function linhasLyric(conteudo, autor, titulo = null) {
  const tituloNorm = titulo ? normTitulo(titulo) : null;
  const out = [];
  let started = false;
  for (const ln of String(conteudo || '').split('\n')) {
    const s = ln.trim();
    if (!s || SO_TRACOS.test(s)) continue;
    if (CREDITO.test(s)) continue;
    if (ROTULO_SOLTO.test(s)) continue;
    if (TOM.test(s)) continue;
    if (autor && s.toLowerCase() === String(autor).toLowerCase()) continue;
    if (s.startsWith('SEM CIFRA') || s.startsWith('Referência:')) continue;
    if (s.startsWith('[') && !eRotulo(s)) continue;
    if (eRotulo(s)) continue;
    if (isChordLine(s)) continue;
    let line = cleanLyric(s);
    // Descarta só a 1ª ocorrência do título: marcar `started` ao descartar,
    // senão a 1ª linha cantada some junto quando é igual ao título
    // ("Que Santidade de Vida": título e "Que santidade de vida!").
    if (tituloNorm && !started && normTitulo(line) === tituloNorm) { started = true; continue; }
    started = true;
    line = line.replace(new RegExp('\\s*' + REP_FIM.source, 'i'), '').trim();
    if (!line) continue;
    out.push(line);
  }
  return out;
}

// Devolve [[kind, [linhas]], ...] — um por estrofe/refrão. Na cifra, cada
// verso vem separado por linha em branco, então a estrofe é montada por
// rótulo ([Refrão]), marca de repetição (2x) ou grupos de até `linhas` versos.
export function parseBlocks(conteudo, autor, titulo = null, linhas = null) {
  const maxLinhas = linhas ?? AJUSTES_PADRAO.linhas;
  const repetidasPre = new Map();
  for (const ln of linhasLyric(conteudo, autor, titulo)) repetidasPre.set(ln, (repetidasPre.get(ln) || 0) + 1);
  const blocks = [];
  let curKind = 'estrofe';
  let cur = [];
  const flush = () => {
    if (cur.length) blocks.push([curKind, cur]);
    cur = [];
    curKind = 'estrofe';
  };
  let started = false;
  const tituloNorm = titulo ? normTitulo(titulo) : null;
  // A música já tem refrão explícito ([Refrão])? Se sim, um bloco marcado
  // só pelo (2x) é seção repetida, não o refrão principal — não promove a
  // refrão, senão ele é içado para o início e parte o bloco (em "Que
  // Santidade de Vida", "Somos Senhor tua igreja" ficava separada de
  // "Que aguarda e apressa..."). Mesma detecção de rótulo do laço abaixo.
  const temRefraoExplicito = String(conteudo || '').split('\n').some((ln) => {
    const s = ln.trim();
    if (!eRotulo(s)) return false;
    const lab = s.replace(/^[()[\]:]+|[()[\]:]+$/g, '').trim().toLowerCase();
    return lab.includes('refr');
  });
  for (const ln of String(conteudo || '').split('\n')) {
    const s = ln.trim();
    if (!s || SO_TRACOS.test(s)) continue;
    if (CREDITO.test(s)) continue; // linha de crédito ("Banda Capella", "Monsenhor Jonas Abib")
    if (ROTULO_SOLTO.test(s)) { flush(); continue; } // rótulo solto ("3º DOMINGO:", "INTRO:"...)
    if (TOM.test(s)) continue;
    if (autor && s.toLowerCase() === String(autor).toLowerCase()) continue;
    if (s.startsWith('SEM CIFRA') || s.startsWith('Referência:')) continue;
    if (s.startsWith('[') && !eRotulo(s)) continue;
    if (eRotulo(s)) {
      flush();
      const lab = s.replace(/^[()[\]:]+|[()[\]:]+$/g, '').trim().toLowerCase();
      curKind = lab.includes('refr') ? 'refrao' : 'estrofe';
      continue;
    }
    if (isChordLine(s)) continue;
    let line = cleanLyric(s);
    // Descarta só a 1ª ocorrência do título (ver linhasLyric).
    if (tituloNorm && !started && normTitulo(line) === tituloNorm) { started = true; continue; }
    started = true;
    const rep = REP_FIM.test(line);
    line = line.replace(new RegExp('\\s*' + REP_FIM.source, 'i'), '').trim();
    if (!line) continue;
    if (rep) {
      // O marcador (2x)/(3x)/(bis) fecha um bloco de refrão — mas nem sempre:
      // em "Tudo é Teu, Senhor" a linha do marcador é a resposta que volta a
      // cada estrofe, e as linhas antes dela são verso. Só separa a linha
      // quando ELA se repete na música e as linhas antes dela não (resposta
      // recorrente); senão o bloco todo é o refrão. Com refrão explícito na
      // música, o (2x) só promove a continuação do refrão (o bloco anterior
      // é refrão) — senão o bloco é seção repetida, não o refrão principal,
      // e não pode ser içado para o início (ver temRefraoExplicito acima).
      const podePromover = !temRefraoExplicito
        || (blocks.length > 0 && blocks[blocks.length - 1][0] === 'refrao');
      if (podePromover) {
        if (curKind === 'estrofe' && cur.length
          && (repetidasPre.get(line) || 0) >= 2
          && cur.some((x) => (repetidasPre.get(x) || 0) < 2)) {
          flush();
          curKind = 'refrao';
        } else {
          curKind = 'refrao';
        }
      }
      cur.push(line);
      flush();
    } else {
      cur.push(line);
      if (cur.length >= maxLinhas) flush();
    }
  }
  flush();
  // Blocos idênticos são o mesmo conteúdo, qualquer que seja o tipo: um
  // refrão de 8 versos se parte em 2 blocos de 4 (o 2º vira "estrofe" pelo
  // reset do flush) e o refrão repetido no fim da cifra volta como estrofe —
  // sem isso as telas duplicam. Se a versão nova é refrão, promove a
  // guardada (o refrão tem que repetir no topo das estrofes).
  const seen = new Map();
  const out = [];
  for (const [kind, lines] of blocks) {
    const key = lines.join('\x00');
    if (seen.has(key)) {
      if (kind === 'refrao' && out[seen.get(key)][0] === 'estrofe') out[seen.get(key)] = ['refrao', lines];
      continue;
    }
    seen.set(key, out.length);
    out.push([kind, lines]);
  }
  return out;
}

// Respostas da Oração Eucarística (PE II) — sequência exata das apresentações
// do coral (Quaresma v2, 18º TC, 7º Páscoa): diálogo do prefácio, Santo,
// e uma resposta por slide, separadas pela imagem da paróquia.
export const PREFACIO = ['O Senhor esteja convosco.', 'Ele está no meio de nós.',
  'Corações ao alto.', 'O nosso coração está em Deus.',
  'Demos graças ao Senhor nosso Deus.', 'É nosso dever e nossa Salvação.'];
export const PE_RESPOSTAS = [
  'Enviai o vosso Espírito Santo!',
  ['Mistério da fé!',
   'Anunciamos, Senhor, a vossa morte e proclamamos a vossa ressurreição. Vinde, Senhor Jesus!'],
  'Aceitai, ó Senhor, a nossa oferta!',
  'O Espírito nos una num só corpo!',
  'Fazei de nós uma perfeita oferenda!',
  'Lembrai-vos, ó Pai, da vossa Igreja!',
  'Concedei-lhes, ó Senhor, a luz eterna!',
];

// Respostas da assembleia por Oração Eucarística (Missal Romano, 3ª edição,
// CNBB 2023). "Amém." breve só existe na PE I. Correção de numeração: não
// existe "PE V" com variantes A–D — as variantes A–D são as Orações para
// Diversas Circunstâncias (D1–D4); a PE V (Manaus) é uma só. D1 = D2 e
// D3 = D4 nas respostas da assembleia.
export const MEMORIAL = ['Mistério da fé!',
  'Anunciamos, Senhor, a vossa morte e proclamamos a vossa ressurreição. Vinde, Senhor Jesus!'];
export const PE_SEQUENCIAS = {
  'I — Cânon Romano': [
    'Abençoai nossa oferenda, ó Senhor!',
    'Lembrai-vos, ó Pai, de vossos filhos!',
    'Amém.', // breve, após o Communicantes
    'Em comunhão com vossos Santos vos louvamos!',
    'Amém.', // breve, após o Hanc igitur
    'Enviai o vosso Espírito Santo!',
    MEMORIAL,
    'Aceitai, ó Senhor, a nossa oferta!',
    'Amém.', // breve, após o Supplices
    'O Espírito nos una num só corpo!',
    'Amém.', // breve, após o memento dos mortos
    'Concedei-lhes, ó Senhor, a luz eterna!',
  ],
  'II': PE_RESPOSTAS,
  'III': [
    'Enviai o vosso Espírito Santo!',
    MEMORIAL,
    'Aceitai, ó Senhor, a nossa oferta!',
    'O Espírito nos una num só corpo!',
    'Fazei de nós uma perfeita oferenda!',
    'Lembrai-vos, ó Pai, da vossa Igreja!',
  ],
  'IV': [
    'A todos socorrestes com bondade!',
    'Por amor nos enviastes vosso Filho!',
    'Enviai o vosso Espírito Santo!',
    MEMORIAL,
    'Aceitai, ó Senhor, a nossa oferta!',
    'O Espírito nos una num só corpo!',
    'Lembrai-vos, ó Pai, da vossa Igreja!',
    'Concedei-lhes, ó Senhor, a luz eterna!',
  ],
  'V — Manaus': [
    'Mandai vosso Espírito Santo!',
    ['Tudo isto é mistério da fé!',
     'Toda vez que comemos deste Pão, toda vez que bebemos deste Vinho, recordamos a paixão de Jesus Cristo e ficamos esperando sua vinda.'],
    'Recebei, ó Senhor, a nossa oferta!',
    'O Espírito nos una num só corpo!',
    'Caminhamos na estrada de Jesus!',
    'Lembrai-vos, ó Pai, da vossa Igreja!',
    'Esperamos entrar na vida eterna!',
    'A todos dai a luz que não se apaga!',
  ],
  'D1/D2 — Diversas Circunstâncias I e II': [
    'Bendito o vosso Filho, presente entre nós!',
    'Enviai o vosso Espírito Santo!',
    MEMORIAL,
    'Aceitai, ó Senhor, a nossa oferta!',
    'O Espírito nos una num só corpo!',
    'Confirmai na unidade a vossa Igreja!',
    'Concedei-lhes, ó Senhor, a luz eterna!',
  ],
  'D3/D4 — Diversas Circunstâncias III e IV': [
    'Bendito o vosso Filho, presente entre nós!',
    'Enviai o vosso Espírito Santo!',
    MEMORIAL,
    'Aceitai, ó Senhor, a nossa oferta!',
    'O Espírito nos una num só corpo!',
    'Confirmai na unidade a vossa Igreja!',
    'Ajudai-nos a criar um mundo novo!',
    'Concedei-lhes, ó Senhor, a luz eterna!',
  ],
};

// Telas de uma música: refrão (tela própria se grande, ou se a música só tem
// refrão) + estrofes (com o refrão curto repetido no topo). Linhas que se
// repetem na música = refrão (convenção das apresentações do coral: o que se
// repete vai em negrito). O refrão repete no topo quando tem até
// `maxLinhas - 1` versos (com 4 linhas por tela, até 3 — a regra validada);
// com 3 linhas por tela, até 2; com 5, até 4.
// Devolve [['musica', [titulo, kind, linhas, ref, repetidas]], ...].
export function montarTelasMusica(titulo, blocos, maxLinhas = null) {
  const ml = maxLinhas ?? AJUSTES_PADRAO.linhas;
  const conta = new Map();
  for (const [, linhas] of blocos) for (const ln of linhas) conta.set(ln, (conta.get(ln) || 0) + 1);
  const repetidas = new Set([...conta.entries()].filter(([, n]) => n >= 2).map(([ln]) => ln));
  let refrao = null;
  const resto = [];
  for (const [kind, linhas] of blocos) {
    if (kind === 'refrao' && refrao === null) refrao = linhas;
    else resto.push([kind, linhas]);
  }
  let repeteRefrao = (refrao && refrao.length <= ml - 1) ? refrao : null;
  const out = [];
  if (refrao && (!repeteRefrao || !resto.length)) {
    // Refrão grande vai para tela própria; e se não há estrofes, o refrão
    // precisa de tela própria mesmo sendo curto (senão a música some —
    // ex.: as aclamações, que só têm refrão + versículo). O refrão
    // avulso não carrega o conjunto de repetidas (como no gerador Python,
    // onde a tupla dele só tem 3 elementos) — o negrito dele vem do CSS.
    out.push(['musica', [titulo, 'refrao', refrao, null, new Set()]]);
    repeteRefrao = null;
  }
  for (const [kind, linhas] of resto) out.push(['musica', [titulo, kind, linhas, repeteRefrao, repetidas]]);
  return out;
}

// Linhas idênticas seguidas viram 1 ocorrência + ' (Nx)' na mesma linha, sem
// espaço extra: o refrão já se distingue pelo negrito.
// fmt(ln) devolve [textoHtml, negrito]. Devolve fragmentos HTML.
export function colapsar(linhas, fmt) {
  const runs = [];
  let i = 0;
  while (i < linhas.length) {
    let j = i;
    while (j + 1 < linhas.length && linhas[j + 1] === linhas[i]) j++;
    runs.push([linhas[i], j - i + 1]);
    i = j + 1;
  }
  return runs.map(([ln, n]) => {
    let [t, ehB] = fmt(ln);
    if (n >= 2) t = `${t} (${n}x)`;
    return ehB ? `<b>${t}</b>` : t;
  });
}

export const ALTURA_MAX = 44.25 / 0.85; // altura útil com a tolerância do teste (15%)

// Altura estimada (em cqw) das linhas na fonte base, contando as quebras.
// Largura útil 88cqw (100 - 2×6 de margem); altura útil 44.25cqw. Largura
// média do caractere medida na Atkinson: 0.46 (regular) / 0.49 (negrito);
// usa 0.50 / 0.55 com margem para versos em maiúsculas.
export function alturaEstimada(linhas, base, negrito) {
  const cw = negrito ? 0.55 : 0.50;
  let total = 0;
  for (const ln of linhas) {
    const n = Math.max(1, Math.ceil(String(ln).length * cw * base / 88));
    total += n * base * 1.5;
  }
  return total;
}

// Maior base que cabe, estimando as quebras de linha. O refrão do topo é
// negrito e 1.15× maior, por isso conta com a base dele. Desce até 2.8
// quando nem 3.6 cabe — melhor começar pequeno do que o ajuste automático
// encolher 25%. O `fator` é o ajuste de tamanho do texto (normal 1.0,
// grande 1.15, extra 1.3): as bases candidatas são multiplicadas por ele,
// e a estimativa usa a base já multiplicada.
export function basePara(kind, linhas, ref, fator = null) {
  const f = fator ?? FATOR_TAMANHO[AJUSTES_PADRAO.tamanho];
  const cands = ((kind === 'refrao' ? [4.6, 4.0, 3.6, 3.2, 2.8] : [4.0, 3.6, 3.2, 2.8]).map((b) => b * f));
  for (const base of cands) {
    let h = alturaEstimada(linhas, base, kind === 'refrao');
    if (ref) h += alturaEstimada(ref, base * 1.15, true);
    if (h <= ALTURA_MAX) return base;
  }
  return 2.8 * f;
}

const TEMPO_NOME = {
  advento: 'Tempo do Advento', natal: 'Tempo do Natal', quaresma: 'Tempo da Quaresma',
  pascoa: 'Tempo da Páscoa', comum: 'Tempo Comum', 'semana-santa': 'Semana Santa',
};

// Monta a lista de telas de uma missa. `missa` é o objeto de store.missa(id)
// (com `itens` e `musica` em cada item). `extras` é a lista de momentos
// personalizados. Um canto por momento: o oficial, senão o primeiro — a
// ordem segue ordemItem(), a mesma da página da missa, do Modo Palco e do
// PDF. A Oração dos Fiéis entra depois da Aclamação; se a missa não tem
// aclamação, depois do Salmo; se não tem nem salmo, depois do Ato
// Penitencial (missas de 2028/2029 não têm salmo nem aclamação no banco).
// Devolve { slides: [...], ordem: [{ momento, titulo }] } — ver letraHTML()
// para o conteúdo. Tipos: capa, musica, preta, fieis, prefacio, resp, img, amem.
export function montarSlides(missa, extras = [], ajustes = {}) {
  const aj = { ...AJUSTES_PADRAO, ...(ajustes || {}) };
  const fator = FATOR_TAMANHO[aj.tamanho] ?? 1;
  const lit = diaLiturgico(missa.data);
  const corNome = (CORES[missa.cor || lit.cor] || {}).nome || '';
  const tempoNome = TEMPO_NOME[lit.tempo] || 'Tempo Comum';
  const tituloDia = missa.titulo || lit.titulo;
  const dia = tituloDia + (lit.especial ? ' · ' + lit.especial : '');
  const detalhe = `${tempoNome} · Ano ${lit.cicloDominical} · Cor ${corNome}`;

  const itens = (missa.itens || []).filter((i) => i.musica)
    .sort((a, b) => ordemItem(a, extras) - ordemItem(b, extras) || (a.posicao ?? 0) - (b.posicao ?? 0));
  const porMomento = new Map();
  for (const it of itens) {
    if (!porMomento.has(it.momento)) porMomento.set(it.momento, []);
    porMomento.get(it.momento).push(it);
  }
  const musicas = [];
  for (const [momento, lista] of porMomento) {
    if (momento === 'salmo' && !aj.salmo) continue;
    const escolhido = lista.find((i) => i.oficial) || lista[0];
    const s = escolhido.musica;
    musicas.push({
      momento,
      titulo: s.titulo || '?',
      blocos: parseBlocks(s.conteudo || '', s.autor, s.titulo, aj.linhas),
    });
  }

  const slides = [{ tipo: 'capa', dia, detalhe, fator }];
  const ordem = musicas.map(({ momento, titulo }) => ({ momento, titulo }));
  const temAclamacao = musicas.some((m) => m.momento === 'aclamacao');
  const temSalmo = musicas.some((m) => m.momento === 'salmo');
  const pe = aj.pe ? PE_SEQUENCIAS[aj.pe] : null;
  for (const { momento, titulo, blocos } of musicas) {
    if (momento === 'santo' && pe) slides.push({ tipo: 'prefacio', base: 4 * fator });
    for (const [, dados] of montarTelasMusica(titulo, blocos, aj.linhas)) {
      const [t2, kind, linhas, ref, repetidas] = dados;
      slides.push({ tipo: 'musica', titulo: t2, kind, linhas, ref, repetidas, base: basePara(kind, linhas, ref, fator) });
    }
    if (aj.pretas) slides.push({ tipo: 'preta' });
    if ((momento === 'aclamacao'
      || (momento === 'salmo' && !temAclamacao)
      || (momento === 'ato-penitencial' && !temAclamacao && !temSalmo)) && aj.fieis) {
      slides.push({ tipo: 'fieis', base: 6.25 * fator });
      if (aj.pretas) slides.push({ tipo: 'preta' });
    }
    if (momento === 'santo' && pe) {
      for (const resp of pe) {
        const linhasResp = Array.isArray(resp) ? resp : [resp];
        let baseResp = 6.25 * fator;
        for (const b of [6.25 * fator, 5.0 * fator, 4.0 * fator]) {
          if (alturaEstimada(linhasResp, b, true) <= ALTURA_MAX) { baseResp = b; break; }
        }
        slides.push({ tipo: 'resp', resp, base: baseResp });
        slides.push({ tipo: 'img' });
      }
      if (aj.amem) slides.push({ tipo: 'amem', base: 6.25 * fator });
      if (aj.pretas) slides.push({ tipo: 'preta' });
    }
  }
  return { slides, ordem };
}

// HTML interno do texto de uma tela (o conteúdo de <p class="letra">, ou do
// <h2> no Amém). Espelha o slide_html() do gerador Python — a comparação
// JS × Python é feita sobre este HTML.
export function letraHTML(slide) {
  if (slide.tipo === 'fieis') return 'Rezemos ao Senhor.';
  if (slide.tipo === 'prefacio') {
    return PREFACIO.map((ln, k) => (k % 2 === 1 ? `<b>${esc(ln)}</b>` : esc(ln))).join('<br>');
  }
  if (slide.tipo === 'resp') {
    const r = slide.resp;
    return Array.isArray(r) ? esc(r[0]) + '<br>' + esc(r[1]) : esc(r);
  }
  if (slide.tipo === 'musica') {
    const { kind, linhas, ref, repetidas } = slide;
    const fmtEstrofe = (ln) => [esc(ln), kind === 'estrofe' && repetidas.has(ln)];
    const fmtSimples = (ln) => [esc(ln), false];
    let corpo = '';
    if (ref) corpo += '<span class="ref">' + colapsar(ref, fmtSimples).join('<br>') + '</span><br>';
    corpo += colapsar(linhas, fmtEstrofe).join('<br>');
    return corpo;
  }
  return '';
}

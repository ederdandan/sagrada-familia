// Ministério de Música Sagrada Família — aplicação (roteador + telas).

import { $, $$, esc, icon, fmt, isoDate, addDaysISO, fromISO, prefs, toast, sheet, confirmar, on, keepAwake, reducedMotion, slugify } from './util.js';
import { diaLiturgico, solenidadeDoDia, santoDoDia, MOMENTOS, nomeMomento, momentosCompletos, ordemItem, ordemEstacao, rubricas, buscarLiturgia, CORES } from './liturgy.js';
import { renderSheet, detectKey, transposeKey, semisBetween, prefersFlat, chordsIn, ALL_KEYS, transposeText, nivelCifra, NIVEL_NOME } from './music.js';
import { voicings, diagramSVG, playVoicing, INSTRUMENTOS } from './instruments.js';
import { store, auth, podeEditar, eAdmin, modo } from './store.js';
import { CONFIG } from './config.js';
import { montarRosacea } from './fx.js';
import { suportePush, eIOS, eInstalado, estadoPush, ativarLembretes, desativarLembretes, avisarBanda } from './push.js';
import { montarSlides, letraHTML, AJUSTES_PADRAO, FATOR_TAMANHO, PE_OPCOES } from './slides.js';

const view = $('#view');
let cleanup = [];
let rosa = null;
let litAtual = 'verde';

// ================================================================== GoatCounter
// Rastreamento de uso (https://sagrada-familia.goatcounter.com), sem dados
// pessoais: só a rota visitada e o nome do evento — nunca título de música,
// e-mail ou outro dado. O script é externo (gc.zgo.at) e não passa pelo
// cache do service worker. Sem o script (offline ou bloqueador),
// `window.goatcounter` não existe e nada aqui quebra nem conta.
let ultimaRotaContada = '';
function gcPageview() {
  if (typeof window.goatcounter?.count !== 'function') return;
  const rota = location.pathname + location.hash;
  if (rota === ultimaRotaContada) return; // mesma tela: não conta de novo
  ultimaRotaContada = rota;
  try { window.goatcounter.count({ path: rota }); } catch { /* ignora */ }
}
function gcEvento(nome) {
  if (typeof window.goatcounter?.count !== 'function') return;
  try { window.goatcounter.count({ event: true, path: 'evento/' + nome }); } catch { /* ignora */ }
}

// ================================================================== tema e cor litúrgica
const THEME_COLOR = { pergaminho: '#FAF6EE', presbiterio: '#000000', contraste: '#000000' };
function aplicarTema(tema) {
  document.documentElement.dataset.tema = tema;
  $('meta[name="theme-color"]')?.setAttribute('content', THEME_COLOR[tema]);
  rosa?.definirCor(litAtual, tema);
  $$('[data-tema-btn]').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.temaBtn === tema)));
}
function aplicarCor(cor) {
  if (!cor || !CORES[cor]) return;
  const mudou = cor !== litAtual;
  litAtual = cor;
  document.documentElement.dataset.lit = cor;
  if (mudou) rosa?.definirCor(cor, prefs.get('tema'));
  const pill = $('#lit-pill');
  if (pill) pill.querySelector('span').textContent = CORES[cor].nome;
}

// ------------------------------------------------------------------ tamanho da letra (site todo)
// A mesma preferência já usada pela cifra; aqui ela vira a escala global
// (html { font-size: 16px * --escala }), então todo o texto do app cresce
// ou diminui junto. A cifra usa px, por isso não soma duas vezes.
const FONTE_MIN = 0.85, FONTE_MAX = 1.3;
function aplicarFonte() {
  // Clamp aqui também: a cifra já gravou valores até 1.8 no passado.
  const f = Math.min(FONTE_MAX, Math.max(FONTE_MIN, prefs.get('fonte') || 1));
  document.documentElement.style.setProperty('--escala', f);
}
function mudarFonte(v) {
  const nv = Math.min(FONTE_MAX, Math.max(FONTE_MIN, +Number(v).toFixed(2)));
  prefs.set('fonte', nv);
  aplicarFonte();
  // Se uma cifra estiver aberta, a letra dela acompanha na hora.
  $$('.cifra').forEach((c) => c.style.setProperty('--fs', nv));
  const out = $('#fonte-out');
  if (out) out.textContent = Math.round(nv * 100) + '%';
  const range = $('#fonte-range');
  if (range) range.value = Math.round(nv * 100);
  return nv;
}

// ------------------------------------------------------------------ feedback de salvamento
// Salvar na rede pode demorar (internet lenta na igreja) e, sem nenhum
// sinal, parece que o botão não funcionou — o usuário toca de novo e
// cria duas missas/músicas. Por isso todo salvamento desabilita o botão
// e mostra "Salvando…" com spinner; os fluxos longos mostram também o
// overlay na tela. A função devolve o restaurador: chame SEMPRE no
// finally (ou no catch, quando o sucesso navega para outra tela), para
// o botão nunca ficar travado em "Salvando…".
function salvarComeco(btn, { texto = 'Salvando…', tela = null } = {}) {
  let restaurarBtn = null;
  if (btn && !btn.disabled) {
    const original = btn.innerHTML;
    btn.disabled = true;
    btn.innerHTML = `<span class="giro" aria-hidden="true"></span>${texto}`;
    restaurarBtn = () => { btn.disabled = false; btn.innerHTML = original; };
  }
  if (tela) mostrarCarregando(tela);
  return () => { restaurarBtn?.(); if (tela) esconderCarregando(); };
}
function mostrarCarregando(msg) {
  const ov = $('#carregando');
  if (!ov) return;
  const txt = $('#carregando-txt');
  if (txt) txt.textContent = msg;
  ov.hidden = false;
}
function esconderCarregando() { const ov = $('#carregando'); if (ov) ov.hidden = true; }
function dialogoAjustes() {
  const f = Math.min(FONTE_MAX, Math.max(FONTE_MIN, prefs.get('fonte')));
  const s = sheet(`
    <h2>Tamanho da letra</h2>
    <div class="fonte-ctl">
      <button class="icon-btn" data-df="-1" aria-label="Diminuir letra">A−</button>
      <output id="fonte-out">${Math.round(f * 100)}%</output>
      <button class="icon-btn" data-df="1" aria-label="Aumentar letra">A+</button>
      <input type="range" id="fonte-range" min="85" max="130" step="5" value="${Math.round(f * 100)}" aria-label="Tamanho da letra">
    </div>
    <p class="dica">Vale para o site todo — listas, cifras e Modo Palco — e fica guardado neste aparelho.</p>
    <h2>Modo de tela</h2>
    <div class="temas" role="radiogroup" aria-label="Modo de tela">
      ${[['pergaminho', 'Pergaminho', 'Claro, para o dia', 'sun'], ['presbiterio', 'Presbitério', 'Preto OLED, para a igreja escura', 'moon'], ['contraste', 'Alto contraste', 'Máxima legibilidade', 'contrast']].map(([k, n, d, i]) => `
        <button role="radio" class="tema-op t-${k}" data-tema-btn="${k}" aria-pressed="${prefs.get('tema') === k}">${icon(i)}<b>${n}</b><small>${d}</small></button>`).join('')}
    </div>`, { title: 'Ajustes' });
  s.el.querySelectorAll('[data-df]').forEach((b) => b.addEventListener('click', () => mudarFonte(prefs.get('fonte') + Number(b.dataset.df) * 0.05)));
  s.el.querySelector('#fonte-range').addEventListener('input', (e) => mudarFonte(Number(e.target.value) / 100));
  s.el.querySelectorAll('[data-tema-btn]').forEach((b) => b.addEventListener('click', () => { prefs.set('tema', b.dataset.temaBtn); aplicarTema(b.dataset.temaBtn); }));
}

// ================================================================== roteador
const rotas = [
  [/^#?\/?$/, telaInicio],
  [/^#\/missa\/([^/]+)$/, telaMissa],
  [/^#\/missa\/([^/]+)\/canto\/([^/]+)$/, (m, it) => telaCanto({ missaId: m, itemId: it })],
  [/^#\/musica\/nova$/, () => telaEditorMusica(null)],
  [/^#\/musica\/([^/]+)\/editar$/, (id) => telaEditorMusica(id)],
  [/^#\/musica\/([^/]+)$/, (id) => telaCanto({ musicaId: id })],
  [/^#\/acervo$/, telaAcervo],
  [/^#\/momentos$/, telaMomentos],
  [/^#\/palco$/, telaPalcoEscolha],
  [/^#\/palco\/([^/]+)$/, telaPalco],
  [/^#\/slides\/([^/]+)$/, telaSlides],
  [/^#\/conta$/, telaConta],
  [/^#\/admin$/, telaAdmin],
];

let geracaoRota = 0;
async function rotear() {
  const minha = ++geracaoRota;
  cleanup.forEach((f) => { try { f(); } catch { /* ignora */ } });
  cleanup = [];
  keepAwake(false);
  document.body.classList.remove('em-palco');
  document.body.classList.remove('em-slides');
  // Impressão das cifras: só administradores imprimem; os demais veem o aviso no lugar.
  document.body.classList.toggle('sem-download', !eAdmin());
  const h = location.hash || '#/';
  const secao = h.startsWith('#/acervo') || h.startsWith('#/musica') ? 'acervo' : h.startsWith('#/palco') ? 'palco' : h.startsWith('#/conta') || h.startsWith('#/admin') ? 'conta' : 'missas';
  $$('.dock a').forEach((a) => a.setAttribute('aria-current', a.dataset.sec === secao ? 'page' : 'false'));
  const caminho = h.split('?')[0];
  for (const [re, fn] of rotas) {
    const m = caminho.match(re);
    if (m) {
      try {
        await fn(...m.slice(1).map(decodeURIComponent));
      } catch (e) {
        if (minha !== geracaoRota) return; // outra navegação já assumiu a tela
        console.error(e);
        view.innerHTML = `<section class="vazio"><h1>Não foi possível abrir esta página</h1><p>${esc(e.message)}</p><a class="btn primary" href="#/">Voltar às missas</a></section>`;
      }
      if (minha !== geracaoRota) return;
      gcPageview(); // conta a tela (uma vez por rota; veja o topo do arquivo)
      if (!reducedMotion() && window.gsap) window.gsap.fromTo(view, { opacity: 0 }, { opacity: 1, duration: 0.22, ease: 'none' });
      view.focus({ preventScroll: true });
      return;
    }
  }
  location.hash = '#/';
}

// ================================================================== INÍCIO: rosácea + calendário
let mesVisivel = null;
async function telaInicio() {
  const hoje = isoDate();
  const d = new Date();
  mesVisivel ||= { y: d.getFullYear(), m: d.getMonth() };
  const proximas = await store.missas(hoje, addDaysISO(hoje, 60)).catch(() => []);
  const prox = proximas[0];
  const focoISO = prox?.data || hoje;
  const lit = diaLiturgico(focoISO);
  aplicarCor(prox?.cor || lit.cor);

  // Hero: mesma precedência da tela de carregamento — solenidade →
  // santo do dia → rosácea. O ?dia=AAAA-MM-DD (pré-visualização) vale
  // aqui também; sem ele, usa a data de hoje. O resto da tela inicial
  // (próxima missa, calendário) continua com a data real.
  // Layout aprovado (mockup v6): com santo/solenidade, a imagem grande
  // e redonda substitui a rosácea, sozinha, sem selo/logo por cima; o
  // nome da celebração fica logo abaixo dela, com um espaço pequeno e
  // claro (clamp no CSS, proporção do mockup v8) — sem encostar e sem
  // cortar. Entre a imagem e o nome vai o selo "SANTO DO DIA" /
  // "SOLENIDADE DO DIA" (mockup v9), pílula dourada.
  // Sem santo/solenidade, tudo como antes: rosácea + selo do logo.
  const NOMES_TEMPO = { advento: 'Advento', natal: 'Natal', quaresma: 'Quaresma', 'semana-santa': 'Semana Santa', pascoa: 'Páscoa', comum: 'Tempo Comum' };
  const diaPrev = new URLSearchParams(location.search).get('dia');
  const heroISO = diaPrev && /^\d{4}-\d{2}-\d{2}$/.test(diaPrev) ? diaPrev : hoje;
  const soleneHero = solenidadeDoDia(heroISO);
  const santoHero = soleneHero ? null : santoDoDia(heroISO);
  const litHero = diaLiturgico(heroISO);
  const heroImg = soleneHero
    ? { src: `assets/solenidades/web/${soleneHero.slug}.jpg`, nome: soleneHero.nome }
    : santoHero
      ? { src: `assets/santos/web/${santoHero.slug}.jpg`, nome: santoHero.nome }
      : null;
  const heroCeleb = heroImg ? `${heroImg.nome} · ${NOMES_TEMPO[litHero.tempo] || ''}`.replace(/ · $/, '') : '';
  // Selo "SANTO DO DIA" / "SOLENIDADE DO DIA" (mockup v9): pílula
  // dourada entre a imagem redonda e o nome da celebração. Só existe
  // quando há santo/solenidade no hero.
  const heroSelo = soleneHero ? 'SOLENIDADE DO DIA' : santoHero ? 'SANTO DO DIA' : '';
  const heroTop = heroImg ? `
    <div class="hero-santo-img"><img class="hero-santo-foto" src="${esc(heroImg.src)}" alt="${esc(heroImg.nome)}"></div>` : `
    <div class="rosa-wrap" data-cor="${lit.cor}">
      <canvas id="rosa" aria-hidden="true"></canvas>
      <div class="selo" aria-hidden="true"><span class="emblema"></span></div>
    </div>`;

  const tituloLit = `${litHero.titulo}${litHero.especial ? ` — ${litHero.especial}` : ''}`.trim();

  view.innerHTML = `
  ${modo === 'demo' ? `<p class="aviso demo">Modo demonstração: os dados ficam só neste aparelho e o login é simulado — a banda não vê o que você marca aqui. <a href="#/conta">Configure o Supabase</a> para todo mundo compartilhar o mesmo repertório.</p>` : ''}
  <nav class="nav-topo-dia" aria-label="Navegar entre os dias">
    <button class="nav-topo-seta" data-nav-dia="-1" aria-label="Dia anterior">‹</button>
    <button class="nav-topo-data" id="nav-dia-data" aria-label="Escolher outro dia"><span class="nav-topo-data-txt">${esc(fmt.curto(heroISO))}</span></button>
    <button class="nav-topo-seta" data-nav-dia="1" aria-label="Próximo dia">›</button>
    <input type="date" id="nav-dia-input" value="${heroISO}" hidden>
  </nav>
  ${tituloLit ? `<p class="nav-topo-titulo">${esc(tituloLit)}</p>` : ''}
  ${heroISO !== hoje ? `<p class="nav-topo-hoje"><button id="nav-dia-hoje">Voltar para hoje</button></p>` : ''}
  <section class="hero${heroImg ? ' hero-santo' : ''}">
    ${heroTop}
    <div class="hero-txt">
      ${heroSelo ? `<p class="hero-selo-dia">${esc(heroSelo)}</p>` : ''}
      ${heroCeleb ? `<p class="hero-celeb">${esc(heroCeleb)}</p>` : ''}
      <p class="assina">Ministério de Música</p>
      <h1 class="marca">Sagrada Família</h1>
      <p class="lema">Cifras, leituras e repertório da banda — também sem sinal, dentro da igreja.</p>
    </div>
  </section>

  <section class="prox" aria-labelledby="prox-t">
    ${prox ? cartaoProxima(prox, lit) : `
      <div class="prox-card vazio-card">
        <h2 id="prox-t">Nenhuma missa marcada</h2>
        <p>${podeEditar() ? 'Toque num dia do calendário para marcar a próxima missa da banda.' : 'Quando a banda marcar a próxima missa, ela aparece aqui.'}</p>
        <p class="lit-hoje"><i class="sw" style="--c:var(--lit)"></i>Hoje: ${esc(diaLiturgico(hoje).titulo)}</p>
      </div>`}
  </section>

  <section class="cal" aria-labelledby="cal-t">
    <header class="cal-head">
      <button class="icon-btn" data-mes="-1" aria-label="Mês anterior">${icon('left')}</button>
      <h2 id="cal-t">${fmt.monthYear(mesVisivel.y, mesVisivel.m)}</h2>
      <button class="icon-btn" data-mes="1" aria-label="Próximo mês">${icon('right')}</button>
    </header>
    <div class="cal-grid" id="cal-grid"></div>
    <ul class="cal-lista" id="cal-lista"></ul>
  </section>`;

  await desenharMes();
  view.querySelector('.cal-head').addEventListener('click', async (e) => {
    const b = e.target.closest('[data-mes]');
    if (!b) return;
    const n = new Date(mesVisivel.y, mesVisivel.m + Number(b.dataset.mes), 1);
    mesVisivel = { y: n.getFullYear(), m: n.getMonth() };
    view.querySelector('#cal-t').textContent = fmt.monthYear(mesVisivel.y, mesVisivel.m);
    await desenharMes();
  });

  // Navegação discreta de dias no topo (mockup calendário discreto):
  // as setas ‹ › andam um dia; tocar na data abre o seletor nativo do
  // celular. Só o hero segue o dia navegado — próxima missa e
  // calendário continuam com a data real. Reaproveita o ?dia= que já
  // existia: atualiza a URL e re-renderiza pela rota (rotear faz a
  // limpeza da tela anterior).
  const irParaDia = (iso) => {
    // Validação estrita: o regex sozinho aceitaria 2026-13-40, que o
    // Date "corrige" rolando para outro mês — confere o round-trip.
    if (!/^\d{4}-\d{2}-\d{2}$/.test(iso || '')) return;
    const [y, m, d] = iso.split('-').map(Number);
    const dt = fromISO(iso);
    if (dt.getFullYear() !== y || dt.getMonth() + 1 !== m || dt.getDate() !== d) return;
    const u = new URL(location.href);
    if (iso === hoje) u.searchParams.delete('dia');
    else u.searchParams.set('dia', iso);
    history.replaceState(null, '', u);
    rotear();
  };
  view.querySelector('.nav-topo-dia')?.addEventListener('click', (e) => {
    const seta = e.target.closest('[data-nav-dia]');
    if (seta) { irParaDia(addDaysISO(heroISO, Number(seta.dataset.navDia))); return; }
    if (e.target.closest('#nav-dia-data')) {
      const inp = view.querySelector('#nav-dia-input');
      if (inp) {
        if (typeof inp.showPicker === 'function') inp.showPicker();
        else inp.click();
      }
    }
  });
  view.querySelector('#nav-dia-input')?.addEventListener('change', (e) => irParaDia(e.target.value));
  view.querySelector('#nav-dia-hoje')?.addEventListener('click', () => irParaDia(hoje));

  // Rosácea 3D + abertura orquestrada (um único momento de movimento).
  // Só existe canvas quando não há santo/solenidade no hero.
  const canvas = $('#rosa');
  if (canvas) {
    montarRosacea(canvas, { cor: litAtual, tema: prefs.get('tema') }).then((r) => {
      if (!document.body.contains(canvas)) return r.destruir();
      rosa = r;
      cleanup.push(() => { r.destruir(); rosa = null; });
      r.florescer();
    });
  }
  // Se a imagem grande do santo/solenidade falhar, volta ao hero de
  // sempre: rosácea + selo do logo, sem nome de celebração.
  const santoImg = view.querySelector('.hero-santo-foto');
  if (santoImg) {
    santoImg.addEventListener('error', () => {
      const hero = view.querySelector('.hero-santo');
      if (!hero) return;
      hero.classList.remove('hero-santo');
      hero.querySelector('.hero-santo-img').outerHTML = `<div class="rosa-wrap" data-cor="${lit.cor}"><canvas id="rosa" aria-hidden="true"></canvas><div class="selo" aria-hidden="true"><span class="emblema"></span></div></div>`;
      view.querySelector('.hero-celeb')?.remove();
      view.querySelector('.hero-selo-dia')?.remove();
      const c2 = $('#rosa');
      if (c2) {
        montarRosacea(c2, { cor: litAtual, tema: prefs.get('tema') }).then((r) => {
          if (!document.body.contains(c2)) return r.destruir();
          rosa = r;
          cleanup.push(() => { r.destruir(); rosa = null; });
          r.florescer();
        });
      }
    }, { once: true });
  }
  const g = window.gsap;
  if (g && !reducedMotion()) {
    g.timeline({ defaults: { ease: 'power3.out' } })
      .from('.selo, .hero-santo-img', { scale: 0.6, opacity: 0, duration: 0.9 }, 0.9)
      .from('.hero-txt > *', { y: 18, opacity: 0, duration: 0.8, stagger: 0.12 }, 1.2)
      .from('.prox-card', { y: 24, opacity: 0, duration: 0.7 }, 1.6);
  }
  if (prox && !prox.cor) {
    buscarLiturgia(prox.data).then((api) => {
      if (api.cor && api.cor !== litAtual && location.hash.replace(/^#\/?$/, '') === '') aplicarCor(api.cor);
      const t = $('#prox-celeb');
      if (t && api.titulo && !prox.titulo) t.textContent = api.titulo;
    }).catch(() => {});
  }
}

function cartaoProxima(m, lit) {
  const dias = Math.round((fromISO(m.data) - fromISO(isoDate())) / 86400000);
  const quando = dias === 0 ? 'Hoje' : dias === 1 ? 'Amanhã' : `Em ${dias} dias`;
  return `
  <article class="prox-card">
    <p class="quando">${quando}${m.horario ? ', às ' + esc(m.horario) : ''}</p>
    <h2 id="prox-t">${esc(fmt.long(m.data))}</h2>
    <p class="celeb" id="prox-celeb">${esc(m.titulo || lit.titulo)}</p>
    <p class="lit-linha"><i class="sw"></i>${CORES[m.cor || lit.cor].nome} · Ano ${lit.cicloDominical}${lit.especial ? ` · <em>${esc(lit.especial)}</em>` : ''}</p>
    <div class="botoes">
      <a class="btn primary" href="#/missa/${m.id}">Abrir repertório</a>
      <a class="btn ghost" href="#/palco/${m.id}">${icon('stage')} Modo Palco</a>
    </div>
  </article>`;
}

async function desenharMes() {
  const { y, m } = mesVisivel;
  const first = new Date(y, m, 1);
  const last = new Date(y, m + 1, 0);
  const de = isoDate(first), ate = isoDate(last);
  const missas = await store.missas(de, ate).catch(() => []);
  const porDia = new Map();
  missas.forEach((x) => (porDia.get(x.data) || porDia.set(x.data, []).get(x.data)).push(x));
  const hoje = isoDate();
  let cells = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'].map((d, i) => `<span class="cal-dow" aria-hidden="true" title="${['domingo', 'segunda', 'terça', 'quarta', 'quinta', 'sexta', 'sábado'][i]}">${d}</span>`).join('');
  for (let i = 0; i < first.getDay(); i++) cells += '<span class="cal-pad"></span>';
  for (let d = 1; d <= last.getDate(); d++) {
    const iso = isoDate(new Date(y, m, d));
    const lit = diaLiturgico(iso);
    const ms = porDia.get(iso) || [];
    const destaque = lit.domingo || ['S', 'FS'].includes(lit.rank);
    cells += `<button class="cal-dia ${lit.domingo ? 'dom' : ''} ${ms.length ? 'tem' : ''} ${iso === hoje ? 'hoje' : ''}" data-dia="${iso}" style="--c:${CORES[ms[0]?.cor || lit.cor].hex}" aria-label="${esc(fmt.long(iso))}: ${esc(lit.titulo)}${ms.length ? ', missa marcada' : ''}">
      <span class="n">${d}</span>${destaque ? '<i class="fita"></i>' : ''}${ms.length ? '<i class="ponto"></i>' : ''}</button>`;
  }
  const grid = $('#cal-grid');
  grid.innerHTML = cells;
  grid.onclick = (e) => {
    const b = e.target.closest('[data-dia]');
    if (b) abrirDia(b.dataset.dia, porDia.get(b.dataset.dia) || []);
  };
  $('#cal-lista').innerHTML = missas.length
    ? missas.map((x) => {
      const lit = diaLiturgico(x.data);
      return `<li><a href="#/missa/${x.id}" style="--c:${CORES[x.cor || lit.cor].hex}"><time datetime="${x.data}">${fmt.short(x.data)}</time><span><b>${esc(x.titulo || lit.titulo)}</b><small>${esc(fmt.weekday(x.data))}${x.horario ? ', ' + esc(x.horario) : ''}</small></span></a></li>`;
    }).join('')
    : `<li class="nada">Nenhuma missa marcada em ${fmt.meses[m]}.${podeEditar() ? ' Toque num dia para marcar.' : ''}</li>`;
}

async function abrirDia(iso, missas) {
  const lit = diaLiturgico(iso);
  aplicarCor(lit.cor);
  const s = sheet(`
    <p class="lit-linha big"><i class="sw" style="--c:${CORES[lit.cor].hex}"></i>${esc(CORES[lit.cor].nome)} · ${lit.tempo === 'comum' ? 'Tempo Comum' : esc({ advento: 'Advento', natal: 'Tempo do Natal', quaresma: 'Quaresma', 'semana-santa': 'Semana Santa', pascoa: 'Tempo Pascal' }[lit.tempo])}</p>
    <h3 class="dia-titulo" id="dia-tit">${esc(lit.titulo)}</h3>
    ${lit.especial ? `<p class="especial">${esc(lit.especial)}</p>` : ''}
    <div class="lista-missas">${missas.map((m) => `<a class="linha-link" href="#/missa/${m.id}" data-close>${icon('book')}<span>Missa ${m.horario ? 'das ' + esc(m.horario) : 'marcada'}</span>${icon('right')}</a>`).join('')}</div>
    ${podeEditar() ? `<button class="btn primary full" data-nova>${icon('plus')} Marcar missa neste dia</button>` : ''}
    <details class="leituras-mini"><summary>Leituras do dia</summary><div id="dia-leit"><p class="carregando">Carregando…</p></div></details>
  `, { title: fmt.long(iso) });
  s.el.querySelector('[data-nova]')?.addEventListener('click', () => { s.close(); editarMissa({ data: iso }); });
  s.el.querySelector('details').addEventListener('toggle', async (e) => {
    if (!e.target.open || e.target.dataset.ok) return;
    try {
      const api = await buscarLiturgia(iso);
      e.target.dataset.ok = 1;
      if (api.titulo) s.el.querySelector('#dia-tit').textContent = api.titulo;
      s.el.querySelector('#dia-leit').innerHTML = htmlLeituras(api, true);
    } catch {
      s.el.querySelector('#dia-leit').innerHTML = '<p class="aviso">Sem conexão com o serviço de leituras. Elas aparecem quando houver internet e ficam guardadas no aparelho depois.</p>';
    }
  });
}

// ================================================================== MISSA
async function telaMissa(id) {
  const m = await store.missa(id);
  gcEvento('abrir-missa');
  const lit = diaLiturgico(m.data);
  aplicarCor(m.cor || lit.cor);
  const ed = podeEditar();
  const rub = rubricas(lit);
  // Momentos fixos + personalizados (Entrada da Bíblia, Entrada da Vela...).
  const extras = await store.momentosPersonalizados().catch(() => []);
  const momentos = momentosCompletos(extras);
  // Estações com ordem escolhida nesta missa vão para a posição escolhida
  // (a numeração acompanha a ordem exibida).
  momentos.sort((a, b) => ordemEstacao(a[0], m.itens, extras) - ordemEstacao(b[0], m.itens, extras));

  view.innerHTML = `
  <article class="missa">
    <header class="missa-head">
      <a class="voltar" href="#/">${icon('left')} Missas</a>
      <p class="data">${esc(fmt.long(m.data))}${m.horario ? ', ' + esc(m.horario) : ''}</p>
      <h1 id="missa-tit">${esc(m.titulo || lit.titulo)}</h1>
      <p class="lit-linha"><i class="sw"></i><span id="missa-cor">${CORES[m.cor || lit.cor].nome}</span> · Ano ${lit.cicloDominical}${lit.especial ? ` · <em>${esc(lit.especial)}</em>` : ''}</p>
      ${m.observacoes ? `<p class="obs">${esc(m.observacoes)}</p>` : ''}
      <div class="acoes">
        <a class="btn primary" href="#/palco/${m.id}">${icon('stage')} Modo Palco</a>
        <a class="btn ghost" href="#/slides/${m.id}">▦ Gerar slides</a>
        ${eAdmin() ? `<button class="btn ghost" data-act="pdf">${icon('pdf')} Baixar PDF</button>` : '<span class="dica pdf-so-admin">Download do PDF só para administradores</span>'}
        ${ed ? `<button class="btn ghost" data-act="clonar">${icon('copy')} Clonar</button>
        <button class="btn ghost" data-act="padroes">${icon('plus')} Músicas padrões</button>
        <button class="btn ghost" data-act="avisar">${icon('bell')} Avisar a banda</button>
        <button class="icon-btn" data-act="editar" aria-label="Editar dados da missa">${icon('edit')}</button>
        <button class="icon-btn" data-act="excluir" aria-label="Excluir missa">${icon('trash')}</button>` : ''}
      </div>
    </header>

    <div class="abas" role="tablist">
      <button role="tab" aria-selected="true" data-aba="rep">Repertório</button>
      <button role="tab" aria-selected="false" data-aba="leit">Leituras</button>
    </div>

    <ol class="roteiro" id="aba-rep">
      ${momentos.map(([mid, nome], i) => {
        const itens = m.itens.filter((x) => x.momento === mid);
        const alertas = rub[mid] || [];
        if (!ed && !itens.length && !alertas.some((a) => a.nivel === 'proibido')) return '';
        return `<li class="estacao ${itens.length ? 'com' : 'sem'} ${alertas.some((a) => a.nivel === 'proibido') ? 'omitir' : ''}">
          <span class="num" aria-hidden="true">${i + 1}</span>
          <div class="est-corpo">
            <h3>${esc(nome)}</h3>
            ${alertas.map((a) => `<p class="rubrica ${a.nivel}">${esc(a.texto)}</p>`).join('')}
            ${itens.map((it, j) => linhaItem(m, it, ed, j)).join('')}
            ${ed ? `<button class="add" data-add="${mid}">${icon('plus')} Adicionar música</button>` : ''}
          </div>
        </li>`;
      }).join('')}
      ${(() => {
        // Itens cuja categoria foi excluída: sem estação na lista, ficavam
        // invisíveis — mostra numa seção própria para poder removê-los.
        const conhecidos = new Set(momentos.map(([id]) => id));
        const orfaos = m.itens.filter((x) => x.musica && !conhecidos.has(x.momento));
        if (!orfaos.length) return '';
        return `<li class="estacao com"><span class="num" aria-hidden="true">!</span><div class="est-corpo">
          <h3>Momento removido</h3>
          <p class="rubrica atencao">Estas músicas estavam numa categoria que foi excluída. Remova-as da missa ou recadastre a categoria com o mesmo nome.</p>
          ${orfaos.map((it) => linhaItem(m, it, ed, 0, false)).join('')}
        </div></li>`;
      })()}
    </ol>
    ${ed ? `<p><button class="btn ghost" data-act="novo-momento">${icon('plus')} Novo momento (categoria)</button></p>` : ''}
    <section id="aba-leit" class="leituras" hidden><p class="carregando">Carregando leituras…</p></section>
  </article>`;

  const art = view.querySelector('.missa');
  art.addEventListener('click', async (e) => {
    const t = e.target.closest('[data-act],[data-add],[data-aba],[data-del-item],[data-principal]');
    if (!t) return;
    if (t.dataset.principal) {
      const item = m.itens.find((i) => i.id === t.dataset.principal);
      if (item && !item.oficial) {
        const fim = salvarComeco(t, { texto: '' });
        try {
          const atual = m.itens.find((i) => i.momento === item.momento && i.musica && i.oficial);
          if (atual) await store.salvarItem({ ...atual, oficial: false });
          await store.salvarItem({ ...item, oficial: true });
          toast(`“${item.musica.titulo}” agora é a oficial`);
          rotear();
        } catch (err) { fim(); toast(erroMsg(err), 'erro'); }
      }
      return;
    }
    if (t.dataset.aba) {
      $$('[data-aba]', art).forEach((b) => b.setAttribute('aria-selected', String(b === t)));
      $('#aba-rep').hidden = t.dataset.aba !== 'rep';
      $('#aba-leit').hidden = t.dataset.aba !== 'leit';
      if (t.dataset.aba === 'leit') carregarLeituras();
      return;
    }
    if (t.dataset.add) return adicionarCanto(m, t.dataset.add);
    if (t.dataset.delItem) {
      if (await confirmar('Remover este canto da missa? A música continua no acervo.', { ok: 'Remover', perigo: true })) {
        const fim = salvarComeco(t, { texto: '' });
        try {
          await store.excluirItem(t.dataset.delItem);
          toast('Canto removido');
          rotear();
        } catch (err) { fim(); toast(erroMsg(err), 'erro'); }
      }
      return;
    }
    const act = t.dataset.act;
    if (act === 'avisar') {
      if (!(await confirmar('Avisar toda a banda desta missa agora?', { ok: 'Avisar a banda' }))) return;
      const fim = salvarComeco(t, { texto: 'Avisando…', tela: 'Avisando a banda…' });
      try {
        const r = await avisarBanda(m.id);
        toast(r?.avisadoAntes ? 'A banda já tinha sido avisada desta missa' : `Banda avisada (${r?.enviados ?? 0} aparelho(s))`);
      } catch (err) { toast(erroMsg(err), 'erro'); }
      finally { fim(); }
      return;
    }
    if (act === 'novo-momento') return dialogoNovoMomento();
    if (act === 'pdf') { if (!eAdmin()) { toast('Só administradores podem baixar o PDF das cifras.', 'erro'); return; } return dialogoPDF(m, lit); }
    if (act === 'editar') return editarMissa(m);
    if (act === 'padroes') {
      const fim = salvarComeco(t, { texto: 'Adicionando…', tela: 'Adicionando músicas padrões…' });
      try {
        const { n, falhas } = await incluirPadroes(m, { soFaltantes: true });
        toast(n ? `${n} música(s) padrão(ões) adicionada(s)${falhas ? ` — ${falhas} falharam (sem internet?)` : ''}` : 'As músicas padrões já estão nesta missa ou não foram encontradas no acervo');
        return rotear();
      } catch (err) { return toast(erroMsg(err), 'erro'); }
      finally { fim(); }
    }
    if (act === 'clonar') return clonarDialogo(m);
    if (act === 'excluir' && (await confirmar('Excluir esta missa e o repertório dela? As músicas continuam no acervo.', { ok: 'Excluir', perigo: true }))) {
      const fim = salvarComeco(t, { texto: '', tela: 'Excluindo missa…' });
      try {
        await store.excluirMissa(m.id);
        toast('Missa excluída');
        location.hash = '#/';
      } catch (err) { fim(); toast(erroMsg(err), 'erro'); }
    }
  });

  let leitOk = false;
  async function carregarLeituras() {
    if (leitOk) return;
    leitOk = true;
    const box = $('#aba-leit');
    try {
      const api = await buscarLiturgia(m.data);
      if (!document.contains(box)) return;
      box.innerHTML = htmlLeituras(api);
    } catch {
      leitOk = false;
      if (!document.contains(box)) return;
      box.innerHTML = '<p class="aviso">Sem conexão com o serviço de leituras. Abra esta aba uma vez com internet antes da missa: depois elas ficam guardadas no aparelho.</p>';
    }
  }
  // Título e cor oficiais da API (quando a missa não tem valores próprios)
  buscarLiturgia(m.data).then((api) => {
    if (!m.titulo && api.titulo && $('#missa-tit')) $('#missa-tit').textContent = api.titulo;
    if (!m.cor && api.cor && $('#missa-cor')) { aplicarCor(api.cor); $('#missa-cor').textContent = CORES[api.cor].nome; }
  }).catch(() => {});

  const off = store.assinarMissa(m.id, () => { toast('Repertório atualizado pela banda'); rotear(); });
  cleanup.push(off);
}

function linhaItem(m, it, ed, indiceNoMomento = 0, mostrarSelo = true) {
  const s = it.musica;
  if (!s) return `<div class="canto orfao">Música removida do acervo ${ed ? `<button class="icon-btn" data-del-item="${it.id}" aria-label="Remover">${icon('trash')}</button>` : ''}</div>`;
  const tom = it.tom || s.tom || detectKey(s.conteudo) || '';
  // A oficial do momento é a marcada com a estrela; as demais são opcionais.
  // Uma missa pode não ter nenhuma oficial ainda (todas opcionais).
  const selo = !mostrarSelo ? '' : it.oficial
    ? '<span class="etiqueta oficial">Oficial</span>'
    : '<span class="etiqueta opcional">Opcional</span>';
  return `<div class="canto">
    <a href="#/missa/${m.id}/canto/${it.id}"><b>${esc(s.titulo)}</b>${s.autor ? `<small>${esc(s.autor)}</small>` : ''}</a>
    ${selo}
    ${s.youtube_url ? `<a class="ouvir" href="${esc(s.youtube_url)}" target="_blank" rel="noopener" title="Ouvir no YouTube">${icon('play')} Ouvir</a>` : ''}
    ${ed && !it.oficial ? `<button class="icon-btn" data-principal="${it.id}" title="Tornar principal (oficial)">${icon('star')}</button>` : ''}
    ${tom ? `<span class="tom" title="Tom da banda">${esc(tom)}${it.capo ? `<small>capo ${it.capo}</small>` : ''}</span>` : ''}
    ${ed ? `<button class="icon-btn" data-del-item="${it.id}" aria-label="Remover ${esc(s.titulo)} da missa">${icon('trash')}</button>` : ''}
  </div>`;
}

// ------------------------------------------------------------------ músicas padrões
// Cantos fixos que quase não mudam de missa para missa. Ao marcar uma missa
// nova (ou pelo botão "Músicas padrões"), eles entram com as versões mais
// usadas do acervo. O Glória só entra quando a liturgia do dia prevê.
const PADROES = [
  { momento: 'ato-penitencial', titulo: 'Senhor, Tende Piedade de Nós', autor: 'Míria' },
  { momento: 'gloria', titulo: 'Glória a Deus nas Alturas', autor: 'Lindomar' },
  { momento: 'santo', titulo: 'Santo, Senhor, Deus do Universo', autor: 'Acácio' },
  { momento: 'cordeiro', titulo: 'Cordeiro de Deus', autor: 'Marcelo Oliveira' },
];
async function incluirPadroes(missa, { soFaltantes = false } = {}) {
  const lit = diaLiturgico(missa.data);
  let pos = Math.max(-1, ...missa.itens.map((i) => i.posicao)) + 1;
  const alvos = [];
  for (const p of PADROES) {
    if (p.momento === 'gloria' && !lit.gloria) continue;
    if (soFaltantes && missa.itens.some((i) => i.momento === p.momento && i.musica)) continue;
    alvos.push(p);
  }
  if (!alvos.length) return { n: 0, falhas: 0 };
  // Correção de performance (1 busca em vez de 4): o acervo inteiro era
  // baixado uma vez por padrão. Agora baixa uma vez só e filtra na memória
  // (slugify ignora acento/maiúscula, como a busca do acervo).
  const todas = await store.musicas('').catch(() => []);
  const escolhidos = alvos.map((p) => {
    const achadas = todas.filter((x) => slugify(x.titulo || '').includes(slugify(p.titulo)));
    return { p, musica: achadas.find((x) => (x.autor || '').includes(p.autor)) || achadas[0] };
  }).filter((e) => e.musica);
  // O tom pode exigir buscar a cifra de cada música: resolve todos os
  // tons em paralelo antes de inserir.
  const itens = await Promise.all(escolhidos.map(async ({ p, musica }, i) => {
    const tom = musica.tom || detectKey((await store.musica(musica.id).catch(() => ({}))).conteudo);
    return { missa_id: missa.id, momento: p.momento, posicao: pos + i, musica_id: musica.id, tom, capo: 0, observacao: '' };
  }));
  // Inserts em paralelo: antes era 1 ida à rede por padrão, em sequência.
  // allSettled para um insert falhar não perder os outros.
  const resultados = await Promise.allSettled(itens.map((it) => store.salvarItem(it)));
  let n = 0, falhas = 0;
  for (const r of resultados) { if (r.status === 'fulfilled') n++; else falhas++; }
  return { n, falhas };
}

function htmlLeituras(api, compacto = false) {
  if (!api.leituras?.length) return '<p class="aviso">Leituras indisponíveis para esta data.</p>';
  return `${api.doCache ? '<p class="nota-cache">Cópia guardada no aparelho.</p>' : ''}` + api.leituras.map((l) => `
    <article class="leitura ${l.tipo}">
      <header><h3>${esc(l.rotulo)}</h3><span class="ref">${esc(l.referencia)}</span></header>
      ${l.titulo && !compacto ? `<p class="l-tit">${esc(l.titulo)}</p>` : ''}
      ${l.refrao ? `<p class="refrao">${esc(l.refrao)}</p>` : ''}
      ${compacto ? '' : l.texto.map((p) => `<p>${esc(p)}</p>`).join('')}
    </article>`).join('') + '<p class="fonte">Fonte: Liturgia Diária API (CNBB), a mesma da página Liturgia do Dia.</p>';
}

function editarMissa(m) {
  const lit = diaLiturgico(m.data);
  const s = sheet(`
    <form class="form" id="f-missa">
      <label>Data<input type="date" name="data" required value="${esc(m.data)}"></label>
      <label>Horário<input type="time" name="horario" value="${esc(m.horario || '19:00')}"></label>
      <label>Título <small>(em branco usa o da liturgia)</small><input name="titulo" placeholder="${esc(lit.titulo)}" value="${esc(m.titulo || '')}"></label>
      <label>Cor litúrgica <small>(em branco usa a do dia)</small>
        <select name="cor"><option value="">Automática (${CORES[lit.cor].nome})</option>${Object.entries(CORES).map(([k, c]) => `<option value="${k}" ${m.cor === k ? 'selected' : ''}>${c.nome}</option>`).join('')}</select></label>
      <label>Observações para a banda<textarea name="observacoes" rows="3" placeholder="Ensaio, quem toca, avisos…">${esc(m.observacoes || '')}</textarea></label>
      ${m.id ? '' : `<label class="check"><input type="checkbox" name="padroes" checked> Incluir músicas padrões <small>(Ato Penitencial, Santo e Cordeiro, e Glória quando a liturgia do dia prevê)</small></label>
      <label class="check"><input type="checkbox" name="avisar" checked> Avisar a banda <small>(notificação para todos os músicos com lembretes ativados)</small></label>`}
      <button class="btn primary full">${m.id ? 'Salvar alterações' : 'Marcar missa'}</button>
    </form>`, { title: m.id ? 'Editar missa' : 'Marcar missa' });
  s.el.querySelector('form').addEventListener('submit', async (e) => {
    e.preventDefault();
    const btn = e.submitter || e.target.querySelector('.btn.primary');
    // Marcar a missa pode demorar: salva a missa, inclui as músicas
    // padrões (várias idas à rede) e avisa a banda — tudo com o overlay
    // na tela, para não parecer que nada aconteceu.
    const fim = salvarComeco(btn, { texto: m.id ? 'Salvando…' : 'Marcando…', tela: m.id ? 'Salvando missa…' : 'Marcando missa…' });
    const f = Object.fromEntries(new FormData(e.target));
    try {
      const salvo = await store.salvarMissa({ ...(m.id ? { id: m.id } : {}), data: f.data, horario: f.horario || null, titulo: f.titulo.trim() || null, cor: f.cor || null, observacoes: f.observacoes.trim() || null });
      s.close();
      let msg;
      if (!m.id && f.padroes) {
        const { n } = await incluirPadroes({ ...salvo, itens: [] });
        msg = n ? `Missa marcada com ${n} música(s) padrão(ões)` : 'Missa marcada (músicas padrões não encontradas no acervo)';
      } else {
        msg = m.id ? 'Missa salva' : 'Missa marcada';
      }
      // Correção de performance: o aviso à banda esperava todos os
      // pushes serem enviados (um por vez, no servidor) antes de
      // confirmar — 2 a 5 s a mais. Agora a missa é confirmada na hora
      // e o aviso roda em segundo plano; se falhar, um aviso discreto
      // aparece depois, sem travar nada e sem fingir que avisou.
      toast(msg);
      location.hash = '#/missa/' + salvo.id;
      if (m.id) rotear();
      if (!m.id && f.avisar) {
        avisarBanda(salvo.id).then((r) => {
          toast(r?.avisadoAntes ? 'A banda já tinha sido avisada desta missa' : `Banda avisada (${r?.enviados ?? 0} aparelho(s))`);
        }).catch((err) => { toast('Não consegui avisar a banda: ' + erroMsg(err), 'erro'); });
      }
    } catch (err) { toast(erroMsg(err), 'erro'); }
    finally { fim(); }
  });
}

function clonarDialogo(m) {
  const sugestao = addDaysISO(isoDate(), (7 - new Date().getDay()) % 7 || 7);
  const s = sheet(`
    <p>Copia todos os cantos, tons e capotrastes desta missa para outra data.</p>
    <form class="form"><label>Nova data<input type="date" name="data" required value="${sugestao}"></label>
    <button class="btn primary full">${icon('copy')} Clonar repertório</button></form>`, { title: 'Clonar repertório' });
  s.el.querySelector('form').addEventListener('submit', async (e) => {
    e.preventDefault();
    const btn = e.submitter || e.target.querySelector('.btn.primary');
    const fim = salvarComeco(btn, { texto: 'Clonando…', tela: 'Clonando repertório…' });
    try {
      const data = new FormData(e.target).get('data');
      const existentes = await store.missas(data, data).catch(() => []);
      if (existentes.length && !(await confirmar(`Já existe uma missa em ${fmt.short(data)}. Clonar o repertório mesmo assim?`, { ok: 'Clonar mesmo assim' }))) return;
      const nova = await store.clonarMissa(m.id, data);
      s.close();
      toast('Repertório clonado');
      location.hash = '#/missa/' + nova.id;
    } catch (err) { toast(erroMsg(err), 'erro'); }
    finally { fim(); }
  });
}

async function adicionarCanto(m, momento) {
  const extras = await store.momentosPersonalizados().catch(() => []);
  // Momentos personalizados: a pessoa escolhe onde o canto entra NESTA missa.
  // O padrão é o da categoria; se escolher outro momento, vale só para a missa.
  const cat = extras.find((x) => (x.slug || x[0]) === momento);
  const padrao = cat?.apos_momento || 'entrada';
  const opcoesOrdem = [...MOMENTOS, ...extras.map((x) => [x.slug, x.nome])].map(([id, nome]) => `<option value="${id}" ${id === padrao ? 'selected' : ''}>${esc(nome)}</option>`).join('');
  const s = sheet(`
    <div class="busca">${icon('search')}<input type="search" placeholder="Buscar no acervo" aria-label="Buscar no acervo" id="q"></div>
    ${cat ? `<label class="ordem-missa">Nesta missa, aparece depois de <select id="apos" aria-label="Nesta missa, aparece depois de">${opcoesOrdem}</select></label>` : ''}
    <ul class="lista-acervo" id="res"></ul>
    <div class="botoes">
      <a class="btn ghost" href="#/musica/nova?missa=${m.id}&momento=${momento}" data-close>${icon('plus')} Nova música</a>
      <a class="btn ghost" href="#/musica/nova?missa=${m.id}&momento=${momento}&pdf=1" data-close>${icon('upload')} Importar PDF</a>
    </div>`, { title: nomeMomento(momento, extras) });
  const res = s.el.querySelector('#res');
  const buscar = async (q) => {
    let lista, erroBusca = false;
    try { lista = await store.musicas(q); } catch { lista = []; erroBusca = true; }
    if (erroBusca) { res.innerHTML = '<li class="nada">Não foi possível buscar — verifique a conexão.</li>'; return; }
    listarComMais(res, lista, (x) => `<li><button data-id="${x.id}"><b>${esc(x.titulo)}</b><small>${esc(x.autor || '')}</small>${x.tom ? `<span class="tom">${esc(x.tom)}</span>` : ''}</button></li>`, '<li class="nada">Nada encontrado. Cadastre uma nova música.</li>');
  };
  let tmr;
  s.el.querySelector('#q').addEventListener('input', (e) => { clearTimeout(tmr); tmr = setTimeout(() => buscar(e.target.value.trim()), 220); });
  buscar('');
  res.addEventListener('click', async (e) => {
    const b = e.target.closest('[data-id]');
    if (!b || b.disabled) return;
    const fim = salvarComeco(b, { texto: '' });
    const musica = await store.musica(b.dataset.id);
    const pos = Math.max(-1, ...m.itens.map((i) => i.posicao)) + 1;
    // Primeira música de um momento vazio já entra como oficial; as demais
    // entram como opcionais (o músico marca com a estrela as que vai tocar).
    const momentoVazio = !m.itens.some((i) => i.momento === momento && i.musica);
    const aposSel = s.el.querySelector('#apos');
    // Igual ao padrão da categoria = NULL (segue a categoria se o padrão mudar).
    const apos_momento = cat && aposSel && aposSel.value !== padrao ? aposSel.value : null;
    try {
      await store.salvarItem({ missa_id: m.id, momento, posicao: pos, musica_id: musica.id, tom: musica.tom || detectKey(musica.conteudo), capo: 0, observacao: '', oficial: momentoVazio, apos_momento });
      s.close();
      toast(`“${musica.titulo}” adicionada`);
      rotear();
    } catch (err) { fim(); toast(erroMsg(err), 'erro'); }
  });
}

// ================================================================== MOMENTOS PERSONALIZADOS
// Categorias de canto fora dos 12 momentos fixos (Entrada da Bíblia,
// Entrada da Vela, procissão, etc.). Depois de cadastrar a categoria,
// as músicas dela entram por "Adicionar música" no momento novo.
async function dialogoNovoMomento() {
  const extras = await store.momentosPersonalizados().catch(() => []);
  const s = sheet(`
    <form id="f-mom" class="form">
      <label>Nome da categoria <input name="nome" required maxlength="60" placeholder="Ex.: Entrada da Bíblia"></label>
      <label>Aparece depois de
        <select name="apos_momento">${[...MOMENTOS, ...extras.map((x) => [x.slug, x.nome])].map(([id, nome]) => `<option value="${id}" ${id === 'entrada' ? 'selected' : ''}>${esc(nome)}</option>`).join('')}</select>
      </label>
      <p class="aviso">A categoria passa a aparecer em todas as missas, logo depois do momento escolhido. As músicas dela são cadastradas como as outras, pelo botão “Adicionar música”.</p>
      <div class="row gap"><button class="btn primary" type="submit">Cadastrar categoria</button></div>
    </form>`, { title: 'Nova categoria de canto' });
  s.el.querySelector('#f-mom').addEventListener('submit', async (e) => {
    e.preventDefault();
    const btn = e.submitter || e.target.querySelector('.btn.primary');
    const fim = salvarComeco(btn, { texto: 'Cadastrando…' });
    const f = Object.fromEntries(new FormData(e.target).entries());
    const nome = String(f.nome || '').trim();
    const slug = slugify(nome);
    if (!nome) { fim(); return; }
    if (MOMENTOS.some(([id]) => id === slug) || extras.some((x) => x.slug === slug)) {
      toast('Já existe uma categoria com esse nome', 'erro');
      fim();
      return;
    }
    try {
      const ordem = extras.filter((x) => x.apos_momento === f.apos_momento).length;
      await store.salvarMomento({ slug, nome, apos_momento: f.apos_momento, ordem });
      s.close();
      toast(`Categoria “${nome}” criada`);
      rotear();
    } catch (err) { toast(erroMsg(err), 'erro'); }
    finally { fim(); }
  });
}

async function telaMomentos() {
  const extras = await store.momentosPersonalizados().catch(() => []);
  const ed = podeEditar();
  view.innerHTML = `
  <article>
    <header class="missa-head">
      <a class="voltar" href="#/acervo">${icon('left')} Acervo</a>
      <h1>Momentos personalizados</h1>
      <p class="obs">Categorias de canto fora dos 12 momentos fixos da missa — Entrada da Bíblia, Entrada da Vela e outras que aparecerem. Elas valem para todas as missas.</p>
    </header>
    ${ed ? `<p><button class="btn primary" id="novo-mom">${icon('plus')} Nova categoria</button></p>` : ''}
    <ul class="lista-acervo">
      ${extras.length ? extras.map((x) => `<li><span class="mom-nome"><b>${esc(x.nome)}</b><small>Depois de ${esc(nomeMomento(x.apos_momento))}</small></span>${ed ? `<button class="icon-btn" data-del-mom="${x.id}" data-slug="${esc(x.slug)}" aria-label="Excluir ${esc(x.nome)}">${icon('trash')}</button>` : ''}</li>`).join('') : '<li class="nada">Nenhuma categoria cadastrada ainda.</li>'}
    </ul>
  </article>`;
  $('#novo-mom')?.addEventListener('click', dialogoNovoMomento);
  view.querySelector('article').addEventListener('click', async (e) => {
    const b = e.target.closest('[data-del-mom]');
    if (!b || b.disabled) return;
    const nomeCat = b.closest('li').querySelector('b').textContent;
    const fim = salvarComeco(b, { texto: '' });
    let emUso;
    try { emUso = await store.usosDoMomento(b.dataset.slug); }
    catch { fim(); return toast('Não consegui verificar se a categoria está em uso — tente de novo com internet', 'erro'); }
    if (emUso > 0) { fim(); return toast('Esta categoria já tem músicas em missas — remova-as antes de excluir', 'erro'); }
    if (await confirmar(`Excluir a categoria “${nomeCat}”?`, { ok: 'Excluir', perigo: true })) {
      try {
        await store.excluirMomento(b.dataset.delMom);
        toast('Categoria excluída');
        rotear();
      } catch (err) { fim(); toast(erroMsg(err), 'erro'); return; }
    }
    fim();
  });
}

// ================================================================== CANTO (cifra, transposição, diagramas)
async function telaCanto({ missaId, itemId, musicaId }) {
  let missa = null, item = null, musica;
  if (missaId) {
    missa = await store.missa(missaId);
    item = missa.itens.find((i) => i.id === itemId);
    if (!item?.musica) throw new Error('Canto não encontrado nesta missa');
    musica = item.musica;
    aplicarCor(missa.cor || diaLiturgico(missa.data).cor);
  } else {
    musica = await store.musica(musicaId);
  }
  gcEvento('abrir-cifra');
  const original = musica.tom || detectKey(musica.conteudo) || 'C';
  const tomBanda = item?.tom || original;
  // Nível de dificuldade calculado da cifra (não cadastrado): a etiqueta
  // aparece ao lado da origem e muda sozinha quando a cifra é editada.
  const nv = nivelCifra(musica.conteudo);
  const extras = await store.momentosPersonalizados().catch(() => []);
  const chaveLocal = 'sf:tom-local:' + (item?.id || musica.id);
  const st = {
    offset: Number(localStorage.getItem(chaveLocal) || 0),
    capo: item?.capo || 0,
    inst: prefs.get('instrumento'),
    fonte: prefs.get('fonte'),
    rolando: false,
    vel: prefs.get('velocidade'),
  };
  const ed = podeEditar();
  keepAwake(true);

  view.innerHTML = `
  <article class="canto-tela">
    <header class="canto-head">
      ${missa ? `<a class="voltar" href="#/missa/${missa.id}">${icon('left')} ${esc(nomeMomento(item.momento, extras))}</a>` : `<a class="voltar" href="#/acervo">${icon('left')} Acervo</a>`}
      <h1>${esc(musica.titulo)}</h1>
      ${musica.autor ? `<p class="autor">${esc(musica.autor)}</p>` : ''}
      ${musica.origem ? `<p><span class="etiqueta origem">${esc({ manual: 'Manual', pdf: 'Automático · PDF', web: 'Web' }[musica.origem] || musica.origem)}</span></p>` : ''}
      ${nv ? `<p><span class="nivel nivel-${nv.nivel}" title="${esc(nv.motivos.join('; ') || `${nv.acordes} acordes diferentes`)}">Nível ${esc(NIVEL_NOME[nv.nivel])} · ${nv.acordes} acordes</span></p>` : ''}
      ${(musica.youtube_url || musica.fonte_url) ? `<p class="links-canto">
        ${musica.youtube_url ? `<a class="btn ghost" href="${esc(musica.youtube_url)}" target="_blank" rel="noopener">${icon('play')} Ouvir no YouTube</a>` : ''}
        ${musica.fonte_url ? `<a href="${esc(musica.fonte_url)}" target="_blank" rel="noopener">Fonte da cifra: ${esc(musica.fonte || 'ver fonte')}</a>` : (musica.fonte ? `<span>Fonte da cifra: ${esc(musica.fonte)}</span>` : '')}
      </p>` : ''}
    </header>
    <div class="ferramentas" role="toolbar" aria-label="Ajustes da cifra">
      <div class="grupo tom-ctl">
        <button class="icon-btn" data-t="-1" aria-label="Meio tom abaixo">${icon('minus')}<small>½</small></button>
        <output id="tom-out" aria-live="polite"></output>
        <button class="icon-btn" data-t="1" aria-label="Meio tom acima">${icon('plus')}<small>½</small></button>
      </div>
      <label class="grupo capo">Capo<select id="capo">${[...Array(10)].map((_, i) => `<option value="${i}" ${i === st.capo ? 'selected' : ''}>${i || '—'}</option>`).join('')}</select></label>
      <div class="seg" role="radiogroup" aria-label="Instrumento">
        ${Object.values(INSTRUMENTOS).map((i) => `<button role="radio" data-inst="${i.id}" aria-checked="${st.inst === i.id}">${i.id === 'viola' ? 'Viola' : 'Violão'}</button>`).join('')}
      </div>
      <div class="grupo">
        <button class="icon-btn" data-f="-1" aria-label="Diminuir letra">A−</button>
        <button class="icon-btn" data-f="1" aria-label="Aumentar letra">A+</button>
      </div>
      <div class="grupo rolar">
        <button class="icon-btn" id="rolar" aria-label="Rolagem automática">${icon('play')}</button>
        <input type="range" id="vel" min="1" max="10" value="${st.vel}" aria-label="Velocidade da rolagem">
      </div>
      ${ed && missa ? '<button class="btn primary salvar-tom" id="salvar-tom" hidden>Salvar tom para a banda</button>' : ''}
      ${ed ? `<a class="btn ghost" href="#/musica/${musica.id}/editar">${icon('edit')} Editar</a>` : ''}
    </div>
    <p class="tom-info" id="tom-info"></p>
    <div class="acordes-faixa" id="faixa" aria-label="Acordes desta música"></div>
    <div class="cifra" id="cifra"></div>
    ${!missa ? '<section class="usos" id="usos"></section>' : ''}
  </article>`;

  const calc = () => {
    const base = semisBetween(original, tomBanda);
    const total = base + st.offset;
    const soa = transposeKey(original, total);
    const formasSemis = total - st.capo;
    const formas = transposeKey(original, formasSemis);
    return { total, soa, formasSemis, formas, flat: prefersFlat(formas) };
  };
  const desenhar = () => {
    // A fonte pode ter mudado no menu Ajustes enquanto a cifra estava aberta.
    st.fonte = Math.min(FONTE_MAX, Math.max(FONTE_MIN, prefs.get('fonte') || 1));
    const c = calc();
    $('#tom-out').innerHTML = `<b>${esc(c.soa)}</b>`;
    $('#tom-info').innerHTML = [
      st.offset ? `Tom alterado só neste aparelho (banda: ${esc(tomBanda)}).` : item ? `Tom da banda: ${esc(tomBanda)}.` : `Tom original: ${esc(original)}.`,
      st.capo ? `Capotraste na ${st.capo}ª casa: formas de ${esc(c.formas)}.` : '',
      st.inst === 'viola' ? 'Viola caipira em Cebolão Mi.' : '',
    ].filter(Boolean).join(' ');
    const cifra = $('#cifra');
    cifra.style.setProperty('--fs', st.fonte);
    cifra.innerHTML = renderSheet(musica.conteudo, { semis: c.formasSemis, flat: c.flat });
    const acordes = chordsIn(transposeText(musica.conteudo, c.formasSemis, c.flat));
    $('#faixa').innerHTML = acordes.map((a) => `<button class="mini" data-chord="${esc(a)}" aria-label="Ver acorde ${esc(a)}">${diagramSVG(a, voicings(a, st.inst, 1)[0], st.inst, { size: 0.62 })}</button>`).join('');
    const btn = $('#salvar-tom');
    if (btn) btn.hidden = !(st.offset || st.capo !== (item?.capo || 0));
    $$('[data-inst]').forEach((b) => b.setAttribute('aria-checked', String(b.dataset.inst === st.inst)));
  };
  desenhar();

  const tela = view.querySelector('.canto-tela');
  tela.addEventListener('click', async (e) => {
    const ch = e.target.closest('[data-chord]');
    if (ch) return mostrarAcorde(ch.dataset.chord, st.inst);
    const t = e.target.closest('[data-t],[data-inst],[data-f],#rolar,#salvar-tom');
    if (!t) return;
    if (t.dataset.t) {
      st.offset += Number(t.dataset.t);
      if (st.offset > 11 || st.offset < -11) st.offset = 0;
      try { localStorage.setItem(chaveLocal, String(st.offset)); } catch { /* ignora */ }
    }
    if (t.dataset.inst) { st.inst = t.dataset.inst; prefs.set('instrumento', st.inst); }
    if (t.dataset.f) { st.fonte = Math.min(FONTE_MAX, Math.max(FONTE_MIN, +(st.fonte + Number(t.dataset.f) * 0.1).toFixed(2))); prefs.set('fonte', st.fonte); aplicarFonte(); }
    if (t.id === 'rolar') { st.rolando = !st.rolando; t.innerHTML = icon(st.rolando ? 'pause' : 'play'); if (st.rolando) rolar(); }
    if (t.id === 'salvar-tom') {
      const c = calc();
      const fim = salvarComeco(t, { texto: 'Salvando…' });
      try {
        await store.salvarItem({ ...item, tom: c.soa, capo: st.capo });
        localStorage.removeItem(chaveLocal);
        toast(`Tom ${c.soa} salvo para toda a banda`);
        return rotear();
      } catch (err) { return toast(erroMsg(err), 'erro'); }
      finally { fim(); }
    }
    desenhar();
  });
  $('#capo').addEventListener('change', (e) => { st.capo = Number(e.target.value); desenhar(); });
  $('#vel').addEventListener('input', (e) => { st.vel = Number(e.target.value); prefs.set('velocidade', st.vel); });

  let raf = 0, last = 0, acc = 0;
  function rolar() {
    cancelAnimationFrame(raf);
    last = performance.now();
    const step = (now) => {
      if (!st.rolando) return;
      acc += ((now - last) / 1000) * (6 + st.vel * 7);
      last = now;
      if (acc >= 1) { window.scrollBy(0, Math.floor(acc)); acc -= Math.floor(acc); }
      if (window.innerHeight + window.scrollY >= document.body.scrollHeight - 2) { st.rolando = false; const br = $('#rolar'); if (br) br.innerHTML = icon('play'); return; }
      raf = requestAnimationFrame(step);
    };
    raf = requestAnimationFrame(step);
  }
  cleanup.push(() => { st.rolando = false; cancelAnimationFrame(raf); });

  if (!missa) {
    store.usosDaMusica(musica.id).then((usos) => {
      const box = $('#usos');
      if (!box || !usos.length) return;
      usos.filter((u) => u.missa).sort((a, b) => b.missa.data.localeCompare(a.missa.data));
      box.innerHTML = `<h2>Tocada em</h2><ul>${usos.slice(0, 12).map((u) => `<li><a href="#/missa/${u.missa.id}">${fmt.short(u.missa.data)} — ${esc(nomeMomento(u.momento, extras))}${u.tom ? ` (${esc(u.tom)})` : ''}</a></li>`).join('')}</ul>`;
    }).catch(() => {});
  }
}

function mostrarAcorde(nome, instId) {
  let inst = instId;
  let k = 0;
  const s = sheet(`<div class="acorde-grande">
      <div class="seg" role="radiogroup" aria-label="Instrumento">${Object.values(INSTRUMENTOS).map((i) => `<button role="radio" data-inst="${i.id}" aria-checked="${i.id === inst}">${i.nome}</button>`).join('')}</div>
      <div id="dg"></div>
      <div class="row center gap">
        <button class="icon-btn" data-v="-1" aria-label="Digitação anterior">${icon('left')}</button>
        <button class="btn primary" data-play>${icon('sound')} Ouvir</button>
        <button class="icon-btn" data-v="1" aria-label="Próxima digitação">${icon('right')}</button>
      </div>
      <p class="dg-info" id="dg-info"></p>
    </div>`, { title: `Acorde ${nome}` });
  const draw = () => {
    const vs = voicings(nome, inst, 6);
    k = (k + vs.length) % Math.max(1, vs.length);
    s.el.querySelector('#dg').innerHTML = diagramSVG(nome, vs[k], inst, { size: 1.6 });
    s.el.querySelector('#dg-info').textContent = vs.length ? `Digitação ${k + 1} de ${vs.length} · ${INSTRUMENTOS[inst].nome}${INSTRUMENTOS[inst].afinacao ? ' (' + INSTRUMENTOS[inst].afinacao + ')' : ''}` : 'Não encontrei digitação para este acorde.';
    $$('[data-inst]', s.el).forEach((b) => b.setAttribute('aria-checked', String(b.dataset.inst === inst)));
    return vs;
  };
  let vs = draw();
  playVoicing(vs[0], inst);
  s.el.addEventListener('click', (e) => {
    const b = e.target.closest('[data-v],[data-play],[data-inst]');
    if (!b) return;
    if (b.dataset.v) k += Number(b.dataset.v);
    if (b.dataset.inst) { inst = b.dataset.inst; k = 0; }
    vs = draw();
    if (b.hasAttribute('data-play') && !vs.length) return toast('Sem digitação para ouvir neste instrumento', 'erro');
    playVoicing(vs[k], inst);
  });
}

// ================================================================== EDITOR DE MÚSICA (com importação de PDF)
async function telaEditorMusica(id) {
  if (!podeEditar()) throw new Error('Somente músicos aprovados podem editar músicas.');
  const q = new URLSearchParams(location.hash.split('?')[1] || '');
  const musica = id ? await store.musica(id) : { titulo: '', autor: '', tom: '', conteudo: '', youtube_url: '', fonte: '', fonte_url: '', origem: q.get('pdf') ? 'pdf' : 'manual' };
  view.innerHTML = `
  <article class="editor">
    <header class="canto-head">
      <a class="voltar" href="${q.get('missa') ? '#/missa/' + q.get('missa') : id ? '#/musica/' + id : '#/acervo'}">${icon('left')} Voltar</a>
      <h1>${id ? 'Editar música' : 'Nova música'}</h1>
    </header>
    <form class="form" id="f-mus">
      <div class="importar">
        <label class="btn ghost">${icon('upload')} Importar PDF<input type="file" accept="application/pdf" id="pdf" hidden></label>
        <p class="dica">O texto é extraído aqui no aparelho. PDFs escaneados passam por OCR, que pode levar um minuto. Revise o alinhamento dos acordes antes de salvar.</p>
        <div class="progresso" id="prog" hidden><div class="barra"><i></i></div><span></span></div>
      </div>
      <label>Título<input name="titulo" required value="${esc(musica.titulo)}"></label>
      <div class="row gap">
        <label class="grow">Autor / fonte<input name="autor" value="${esc(musica.autor || '')}"></label>
        <label>Tom original<input name="tom" list="tons" size="5" value="${esc(musica.tom || '')}" placeholder="auto"></label>
        <datalist id="tons">${ALL_KEYS.flatMap((k) => [k, k + 'm']).map((k) => `<option value="${k}">`).join('')}</datalist>
      </div>
      <div class="row gap wrap linha-yt">
        <label class="grow">Ouvir no YouTube (link)<input name="youtube_url" type="url" value="${esc(musica.youtube_url || '')}" placeholder="https://www.youtube.com/watch?v=…"></label>
        <label>Origem <small>(tag)</small><select name="origem">
          <option value="manual" ${musica.origem === 'manual' ? 'selected' : ''}>Manual — digitada na mão</option>
          <option value="pdf" ${musica.origem === 'pdf' ? 'selected' : ''}>Automático — importada por PDF</option>
          <option value="web" ${musica.origem === 'web' ? 'selected' : ''}>Web</option>
        </select></label>
      </div>
      <div class="row gap">
        <label class="grow">Fonte da cifra<input name="fonte" value="${esc(musica.fonte || '')}" placeholder="Ex.: Cifra Club, folheto da arquidiocese"></label>
        <label class="grow">Link da fonte<input name="fonte_url" type="url" value="${esc(musica.fonte_url || '')}" placeholder="https://…"></label>
      </div>
      <div class="editor-split">
        <label>Cifra <small>(acordes na linha de cima, letra embaixo)</small>
          <textarea name="conteudo" id="conteudo" rows="18" spellcheck="false" required>${esc(musica.conteudo)}</textarea></label>
        <div><span class="rot">Pré-visualização</span><div class="cifra prev" id="prev"></div></div>
      </div>
      <div class="botoes">
        <button class="btn primary">${icon('book')} Salvar música</button>
        ${id ? `<button type="button" class="btn danger ghost" id="excluir">${icon('trash')} Excluir</button>` : ''}
      </div>
    </form>
  </article>`;
  const ta = $('#conteudo');
  const prev = () => { const p = $('#prev'); p.style.setProperty('--fs', prefs.get('fonte')); p.innerHTML = renderSheet(ta.value); };
  ta.addEventListener('input', prev);
  prev();

  $('#pdf').addEventListener('change', async (e) => {
    const file = e.target.files[0];
    if (!file) return;
    const prog = $('#prog');
    prog.hidden = false;
    const set = (msg, f) => { prog.querySelector('span').textContent = msg; prog.querySelector('i').style.width = Math.round(f * 100) + '%'; };
    try {
      const { importarPDF } = await import('./pdf.js');
      const r = await importarPDF(file, set);
      ta.value = r.texto;
      const f = $('#f-mus');
      if (!f.titulo.value) f.titulo.value = r.titulo;
      if (!f.tom.value) f.tom.value = detectKey(r.texto) || '';
      if (f.origem) f.origem.value = 'pdf'; // importada por PDF (automático, com ou sem OCR)
      prev();
      set(r.usouOCR ? 'Pronto (com OCR). Confira os acordes.' : 'Pronto. Confira o alinhamento.', 1);
      gcEvento('importar-pdf');
    } catch (err) {
      set('Não consegui ler este PDF: ' + err.message, 0);
    } finally {
      e.target.value = ''; // permite escolher o mesmo arquivo de novo
    }
  });
  if (q.get('pdf')) {
    const timerPdf = setTimeout(() => $('#pdf')?.click(), 300);
    cleanup.push(() => clearTimeout(timerPdf));
  }

  $('#f-mus').addEventListener('submit', async (e) => {
    e.preventDefault();
    const btn = e.submitter || e.target.querySelector('.btn.primary');
    // Salvar música pode demorar: a verificação de duplicadas carrega o
    // acervo e, vindo de uma missa, ainda adiciona o canto ao momento.
    const fim = salvarComeco(btn, { texto: 'Salvando…', tela: 'Salvando música…' });
    const f = Object.fromEntries(new FormData(e.target));
    try {
      const salvo = await store.salvarMusica({ ...(id ? { id } : {}), titulo: f.titulo.trim(), autor: f.autor.trim() || null, tom: f.tom.trim() || detectKey(f.conteudo) || null, conteudo: f.conteudo, youtube_url: (f.youtube_url || '').trim() || null, fonte: (f.fonte || '').trim() || null, fonte_url: (f.fonte_url || '').trim() || null, origem: f.origem || null });
      if (!id) gcEvento('nova-musica'); // só o cadastro novo, não a edição
      const avisoDup = salvo._semVerificacaoDup ? ' (sem internet: não foi possível verificar duplicadas)' : '';
      if (q.get('missa')) {
        try {
          const m = await store.missa(q.get('missa'));
          const pos = Math.max(-1, ...m.itens.map((i) => i.posicao)) + 1;
          const momentoVazio = !m.itens.some((i) => i.momento === q.get('momento') && i.musica);
          await store.salvarItem({ missa_id: m.id, momento: q.get('momento'), posicao: pos, musica_id: salvo.id, tom: salvo.tom, capo: 0, observacao: '', oficial: momentoVazio });
          toast('Música salva e adicionada à missa' + avisoDup);
          location.hash = '#/missa/' + m.id;
        } catch (err) {
          toast('Música salva no acervo, mas não entrou na missa: ' + erroMsg(err), 'erro');
          location.hash = '#/musica/' + salvo.id;
        }
      } else { toast('Música salva' + avisoDup); location.hash = '#/musica/' + salvo.id; }
    } catch (err) {
      // Título + tom já cadastrados: não salva e mostra quem já existe,
      // com link para abrir cada uma.
      if (err.duplicadas?.length) {
        sheet(`<p class="aviso">Já existe música com esse nome e tom no acervo. Toque numa delas para conferir antes de cadastrar outra:</p>
        <ul class="lista-acervo">${err.duplicadas.map((x) => `<li><a href="#/musica/${x.id}" data-close><b>${esc(x.titulo)}</b><small>${esc(x.autor || 'Sem autor')} · Tom ${esc(x.tom || 'sem tom')}</small></a></li>`).join('')}</ul>`, { title: 'Música já existe' });
      } else toast(erroMsg(err), 'erro');
    }
    finally { fim(); }
  });
  $('#excluir')?.addEventListener('click', async () => {
    if (await confirmar('Excluir esta música do acervo? Ela some também das missas em que foi usada.', { ok: 'Excluir', perigo: true })) {
      const btn = $('#excluir');
      const fim = salvarComeco(btn, { texto: 'Excluindo…', tela: 'Excluindo música…' });
      try {
        await store.excluirMusica(id);
        toast('Música excluída');
        location.hash = '#/acervo';
      } catch (err) { fim(); toast(erroMsg(err), 'erro'); }
    }
  });
}

// ================================================================== ACERVO + HISTÓRICO
// Renderiza uma lista longa em páginas de 60, com "Carregar mais".
// Sem isso, o Acervo com milhares de músicas montava milhares de <li>
// de uma vez e travava a rolagem no celular.
function listarComMais(ul, items, renderItem, vazioHtml, aposPagina) {
  const PAGE = 60;
  let n = 0;
  const mais = () => {
    const btn = ul.querySelector('#mais-itens');
    if (btn) btn.closest('li').remove();
    const fatia = items.slice(n, n + PAGE);
    n += fatia.length;
    ul.insertAdjacentHTML('beforeend', fatia.map(renderItem).join(''));
    aposPagina?.();
    if (n < items.length) {
      ul.insertAdjacentHTML('beforeend', `<li><button class="btn ghost" id="mais-itens" type="button">Carregar mais (${items.length - n} restantes)</button></li>`);
      ul.querySelector('#mais-itens').addEventListener('click', mais);
    }
  };
  if (!items.length) { ul.innerHTML = vazioHtml; return; }
  ul.innerHTML = '';
  mais();
}

// Filtros do Acervo (opção C): uma caixinha com 3 seletores lado a lado —
// Momento, Tempo litúrgico e Vídeo — que nunca quebram de linha.
// Momento e Tempo litúrgico derivam dos usos: a música vale para um momento
// se já foi usada naquele momento em alguma missa, e para um tempo litúrgico
// se já foi usada numa missa daquele tempo (diaLiturgico(missa.data).tempo).
// Música nunca usada em missa só aparece com os filtros em "Todos".
const TEMPOS_LITURGICOS = [
  ['advento', 'Advento'], ['natal', 'Tempo do Natal'], ['quaresma', 'Quaresma'],
  ['semana-santa', 'Semana Santa'], ['pascoa', 'Tempo Pascal'], ['comum', 'Tempo Comum'],
];

async function telaAcervo() {
  const ed = podeEditar();
  const hoje = isoDate();
  const d = new Date();
  d.setMonth(d.getMonth() - CONFIG.mesesHistorico);
  aplicarCor(diaLiturgico(hoje).cor);
  const extras = await store.momentosPersonalizados().catch(() => []);
  const momentos = momentosCompletos(extras);
  view.innerHTML = `
  <article class="acervo">
    <header class="pag-head"><h1>Acervo</h1>
      ${ed ? `<div class="botoes"><a class="btn primary pequeno" href="#/musica/nova">Nova música</a><a class="btn ghost pequeno" href="#/musica/nova?pdf=1">Importar PDF</a><a class="btn ghost pequeno" href="#/momentos">Momentos</a></div>` : ''}
    </header>
    <div class="busca">${icon('search')}<input type="search" id="q" placeholder="Buscar por título ou autor" aria-label="Buscar música"></div>
    <div class="filtros-caixa" id="filtros">
      <button type="button" class="filtro-col" data-filtro="momento">
        <span class="rot">Momento</span>
        <span class="val"><span class="val-txt">Todos</span>${icon('down')}</span>
      </button>
      <button type="button" class="filtro-col" data-filtro="tempo">
        <span class="rot">Tempo</span>
        <span class="val"><span class="val-txt">Todos</span>${icon('down')}</span>
      </button>
      <button type="button" class="filtro-col" data-filtro="video">
        <span class="rot">Vídeo</span>
        <span class="val"><span class="val-txt">Todos</span>${icon('down')}</span>
      </button>
    </div>
    <p class="f-resumo" id="f-resumo" hidden><span id="f-contagem"></span> · <button type="button" class="f-limpar" id="f-limpar">Limpar</button></p>
    <div class="filtro-painel" id="painel" hidden></div>
    <p class="dica" id="f-aviso" hidden></p>
    <ul class="lista-acervo" id="lista"></ul>
    <section class="historico">
      <h2>Missas dos últimos ${CONFIG.mesesHistorico} meses</h2>
      <p class="dica">Abra uma missa passada para reaproveitar cantos${ed ? ' ou clonar o repertório inteiro para uma nova data' : ''}.</p>
      <ul class="cal-lista" id="hist"></ul>
    </section>
  </article>`;
  const lista = $('#lista');
  const painel = $('#painel');
  const f = { momento: '', tempo: '', video: false };
  const momentosPorMusica = new Map();
  const temposPorMusica = new Map();
  // Níveis de dificuldade: carregam em segundo plano (uma consulta de
  // id+conteudo) e preenchem as etiquetas da lista quando chegam. Se
  // falhar (sem internet e sem cópia), a lista segue sem etiquetas.
  let niveisMapa = null;
  let ultimaBuscaContada = ''; // busca no Acervo: conta 1x por termo digitado
  const aplicarNiveis = () => {
    if (!niveisMapa) return;
    lista.querySelectorAll('.nivel[data-nivel-id]:empty').forEach((el) => {
      const n = niveisMapa[el.dataset.nivelId];
      if (!n) return;
      el.textContent = NIVEL_NOME[n.nivel];
      el.classList.add('nivel-' + n.nivel);
      el.title = n.motivos.length ? n.motivos.join('; ') : `${n.acordes} acordes diferentes`;
    });
  };
  store.niveis().then((m) => { niveisMapa = m; aplicarNiveis(); }).catch(() => {});
  let aberto = '';
  let qAtual = '';
  const algumFiltro = () => f.momento || f.tempo || f.video;
  const passaFiltros = (x) => {
    if (f.video && !x.youtube_url) return false;
    if (f.momento && !(momentosPorMusica.get(x.id) || new Set()).has(f.momento)) return false;
    if (f.tempo && !(temposPorMusica.get(x.id) || new Set()).has(f.tempo)) return false;
    return true;
  };
  const buscar = async (q) => {
    if (q && q !== ultimaBuscaContada) { ultimaBuscaContada = q; gcEvento('buscar-acervo'); }
    let ms, erroBusca = false;
    try { ms = await store.musicas(q); } catch { ms = []; erroBusca = true; }
    if (erroBusca) { lista.innerHTML = '<li class="nada">Não foi possível buscar — verifique a conexão e tente de novo.</li>'; return; }
    const filtradas = ms.filter(passaFiltros);
    const nada = (q || algumFiltro()) ? 'Nenhuma música encontrada com essa busca e esses filtros.' : 'O acervo está vazio.';
    listarComMais(lista, filtradas, (x) => `<li><a href="#/musica/${x.id}"><b>${esc(x.titulo)}</b><small>${esc(x.autor || '')}${x.origem ? ` · ${esc({ manual: 'Manual', pdf: 'Automático · PDF', web: 'Web' }[x.origem] || x.origem)}` : ''}</small><span class="tom-col">${x.tom ? `<span class="tom">${esc(x.tom)}</span>` : ''}<span class="nivel" data-nivel-id="${x.id}"></span></span></a>${x.youtube_url ? `<a class="ouvir" href="${esc(x.youtube_url)}" target="_blank" rel="noopener" title="Ouvir no YouTube">${icon('play')} Ouvir</a>` : ''}</li>`, `<li class="nada">${nada}</li>`, aplicarNiveis);
  };
  const valorColuna = (tipo) => {
    if (tipo === 'momento') return f.momento ? nomeMomento(f.momento, extras) : 'Todos';
    if (tipo === 'tempo') return f.tempo ? (TEMPOS_LITURGICOS.find(([id]) => id === f.tempo) || ['', f.tempo])[1] : 'Todos';
    return f.video ? 'Com vídeo' : 'Todos';
  };
  const atualizarFiltros = () => {
    for (const tipo of ['momento', 'tempo', 'video']) {
      const col = $(`[data-filtro="${tipo}"]`);
      if (!col) continue;
      const ativo = tipo === 'video' ? f.video : !!f[tipo];
      col.querySelector('.val-txt').textContent = valorColuna(tipo);
      col.classList.toggle('ativo', ativo);
      col.setAttribute('aria-pressed', String(ativo));
    }
    const n = (f.momento ? 1 : 0) + (f.tempo ? 1 : 0) + (f.video ? 1 : 0);
    $('#f-resumo').hidden = n === 0;
    $('#f-contagem').textContent = `${n} ${n === 1 ? 'filtro ativo' : 'filtros ativos'}`;
  };
  const opcoesDe = (tipo) => {
    if (tipo === 'momento') return [['', 'Todos os momentos'], ...momentos];
    if (tipo === 'tempo') return [['', 'Todos os tempos'], ...TEMPOS_LITURGICOS];
    if (tipo === 'video') return [['', 'Todos'], ['1', 'Com vídeo']];
    return [];
  };
  const abrirPainel = (tipo) => {
    if (aberto === tipo) { painel.hidden = true; aberto = ''; return; }
    aberto = tipo;
    painel.innerHTML = opcoesDe(tipo).map(([v, nome]) => {
      const marcado = tipo === 'video' ? f.video === (v === '1') : f[tipo] === v;
      return `<button type="button" class="opcao" data-v="${esc(v)}" aria-pressed="${String(marcado)}">${esc(nome)}</button>`;
    }).join('');
    painel.hidden = false;
  };
  painel.addEventListener('click', (e) => {
    const b = e.target.closest('[data-v]');
    if (!b || !aberto) return;
    const antes = aberto === 'video' ? String(f.video) : f[aberto];
    if (aberto === 'video') f.video = b.dataset.v === '1';
    else f[aberto] = b.dataset.v;
    const depois = aberto === 'video' ? String(f.video) : f[aberto];
    if (antes !== depois) gcEvento('filtro-acervo'); // só quando muda o filtro
    painel.hidden = true;
    aberto = '';
    atualizarFiltros();
    buscar(qAtual);
  });
  $('#filtros').addEventListener('click', (e) => {
    const col = e.target.closest('[data-filtro]');
    if (col && !col.disabled) abrirPainel(col.dataset.filtro);
  });
  $('#f-limpar').addEventListener('click', () => {
    Object.assign(f, { momento: '', tempo: '', video: false });
    painel.hidden = true;
    aberto = '';
    atualizarFiltros();
    buscar(qAtual);
  });
  let tmr;
  $('#q').addEventListener('input', (e) => { qAtual = e.target.value.trim(); clearTimeout(tmr); tmr = setTimeout(() => buscar(qAtual), 220); });
  buscar('');
  // Usos em lote, uma só consulta: alimenta Momento e Tempo litúrgico.
  store.usosEmLote().then((usos) => {
    for (const u of usos) {
      if (!u.musica_id) continue;
      if (!momentosPorMusica.has(u.musica_id)) momentosPorMusica.set(u.musica_id, new Set());
      momentosPorMusica.get(u.musica_id).add(u.momento);
      const data = u.missa && u.missa.data;
      if (data) {
        if (!temposPorMusica.has(u.musica_id)) temposPorMusica.set(u.musica_id, new Set());
        temposPorMusica.get(u.musica_id).add(diaLiturgico(data).tempo);
      }
    }
    if (algumFiltro()) buscar(qAtual);
  }).catch(() => {
    // Sem os usos (offline na primeira vez): Momento e Tempo ficam
    // indisponíveis; o filtro de Vídeo continua funcionando.
    for (const tipo of ['momento', 'tempo']) {
      const col = $(`[data-filtro="${tipo}"]`);
      if (col) { col.disabled = true; col.title = 'Precisa de internet na primeira vez'; }
    }
    const aviso = $('#f-aviso');
    aviso.hidden = false;
    aviso.textContent = 'Os filtros de Momento e Tempo precisam de internet na primeira vez — o filtro de vídeo continua funcionando.';
  });
  const hist = await store.missas(isoDate(d), addDaysISO(hoje, -1)).catch(() => []);
  $('#hist').innerHTML = hist.length ? hist.reverse().map((x) => {
    const lit = diaLiturgico(x.data);
    return `<li><a href="#/missa/${x.id}" style="--c:${CORES[x.cor || lit.cor].hex}"><time datetime="${x.data}">${fmt.short(x.data)}</time><span><b>${esc(x.titulo || lit.titulo)}</b><small>${fromISO(x.data).getFullYear()}</small></span></a></li>`;
  }).join('') : '<li class="nada">Ainda não há missas passadas registradas.</li>';
}

// ================================================================== MODO PALCO
async function telaPalcoEscolha() {
  const hoje = isoDate();
  const ms = await store.missas(addDaysISO(hoje, -1), addDaysISO(hoje, 45)).catch(() => []);
  if (ms.length === 1) { location.replace('#/palco/' + ms[0].id); return; }
  view.innerHTML = `<article class="pag"><header class="pag-head"><h1>Modo Palco</h1></header>
    <p class="lede">Todos os aparelhos da banda acompanham a mesma música, no mesmo tom, enquanto quem rege avança os cantos.</p>
    <ul class="cal-lista">${ms.length ? ms.map((x) => { const lit = diaLiturgico(x.data); return `<li><a href="#/palco/${x.id}" style="--c:${CORES[x.cor || lit.cor].hex}"><time>${fmt.short(x.data)}</time><span><b>${esc(x.titulo || lit.titulo)}</b><small>${esc(fmt.weekday(x.data))}${x.horario ? ', ' + esc(x.horario) : ''}</small></span></a></li>`; }).join('') : '<li class="nada">Nenhuma missa marcada para os próximos dias.</li>'}</ul></article>`;
}

async function telaPalco(id) {
  const m = await store.missa(id);
  gcEvento('modo-palco');
  const lit = diaLiturgico(m.data);
  aplicarCor(m.cor || lit.cor);
  const extras = await store.momentosPersonalizados().catch(() => []);
  const lista = m.itens.filter((i) => i.musica).sort((a, b) => ordemItem(a, extras) - ordemItem(b, extras) || a.posicao - b.posicao);
  if (!lista.length) {
    view.innerHTML = `<section class="vazio"><h1>Esta missa ainda não tem cantos</h1><p>Adicione músicas ao repertório antes de abrir o Modo Palco.</p><a class="btn primary" href="#/missa/${m.id}">Voltar à missa</a></section>`;
    return;
  }
  keepAwake(true);
  document.body.classList.add('em-palco');
  const temaAntes = prefs.get('tema');
  if (temaAntes === 'pergaminho') aplicarTema('presbiterio');
  cleanup.push(() => aplicarTema(prefs.get('tema')));

  const st = { indice: 0, ajustes: {}, rolando: false, vel: prefs.get('velocidade'), regente: null, seguindo: true, inst: prefs.get('instrumento') };
  const souRegente = () => st.regente && st.regente.id === (auth.user?.id || 'eu');

  view.innerHTML = `
  <article class="palco">
    <header class="palco-top">
      <a class="voltar" href="#/missa/${m.id}">${icon('left')}</a>
      <div class="palco-tit"><b>${esc(m.titulo || lit.titulo)}</b><small id="regencia">Modo livre</small></div>
      <span class="presenca" id="presenca" title="Aparelhos conectados">${icon('user')}<b>1</b></span>
      ${podeEditar() ? '<button class="btn primary pequeno" id="reger">Reger</button>' : ''}
    </header>
    <nav class="setlist" id="setlist" aria-label="Cantos da missa">
      ${lista.map((it, i) => `<button data-i="${i}"><small>${esc(nomeMomento(it.momento, extras))}</small>${esc(it.musica.titulo)}</button>`).join('')}
    </nav>
    <section class="palco-canto" id="palco-canto"></section>
    <footer class="palco-ctl">
      <button class="icon-btn grande" data-nav="-1" aria-label="Canto anterior">${icon('left')}</button>
      <div class="grupo tom-ctl"><button class="icon-btn" data-t="-1" aria-label="Meio tom abaixo">${icon('minus')}</button><output id="p-tom"></output><button class="icon-btn" data-t="1" aria-label="Meio tom acima">${icon('plus')}</button></div>
      <button class="icon-btn grande" id="p-rolar" aria-label="Rolagem automática">${icon('play')}</button>
      <input type="range" id="p-vel" min="1" max="10" value="${st.vel}" aria-label="Velocidade da rolagem">
      <button class="icon-btn grande" data-nav="1" aria-label="Próximo canto">${icon('right')}</button>
    </footer>
  </article>`;

  const area = $('#palco-canto');
  // Sem rolagem horizontal no palco: a letra da cifra encolhe até caber na
  // largura da tela (o músico não pode ficar arrastando para o lado tocando).
  const ajustarPalco = () => {
    const c = area.querySelector('.palco-cifra');
    if (!c) return;
    let fs = prefs.get('fonte') * 1.12;
    c.style.setProperty('--fs', fs);
    let tent = 0;
    while (c.scrollWidth > c.clientWidth + 1 && fs > 0.5 && tent++ < 24) {
      fs = +(fs - 0.05).toFixed(2);
      c.style.setProperty('--fs', fs);
    }
  };
  window.addEventListener('resize', ajustarPalco);
  cleanup.push(() => window.removeEventListener('resize', ajustarPalco));
  const render = (anima = 0) => {
    const it = lista[st.indice];
    const s = it.musica;
    const original = s.tom || detectKey(s.conteudo) || 'C';
    const banda = it.tom || original;
    const off = st.ajustes[st.indice] || 0;
    const total = semisBetween(original, banda) + off;
    const formasSemis = total - (it.capo || 0);
    const formas = transposeKey(original, formasSemis);
    $('#p-tom').innerHTML = `<b>${esc(transposeKey(original, total))}</b>${it.capo ? `<small>capo ${it.capo}</small>` : ''}`;
    const html = `<p class="p-momento">${esc(nomeMomento(it.momento, extras))}</p><h1>${esc(s.titulo)}</h1>
      <div class="cifra palco-cifra" style="--fs:${prefs.get('fonte') * 1.12}">${renderSheet(s.conteudo, { semis: formasSemis, flat: prefersFlat(formas) })}</div>`;
    $$('#setlist button').forEach((b, i) => b.setAttribute('aria-current', String(i === st.indice)));
    $('#setlist button[aria-current="true"]')?.scrollIntoView({ inline: 'center', block: 'nearest', behavior: reducedMotion() ? 'auto' : 'smooth' });
    const g = window.gsap;
    if (anima && g && !reducedMotion()) {
      g.to(area, { x: -40 * anima, opacity: 0, duration: 0.16, ease: 'power2.in', onComplete: () => { area.innerHTML = html; ajustarPalco(); window.scrollTo(0, 0); g.fromTo(area, { x: 40 * anima, opacity: 0 }, { x: 0, opacity: 1, duration: 0.28, ease: 'power3.out' }); } });
    } else { area.innerHTML = html; ajustarPalco(); if (anima) window.scrollTo(0, 0); }
  };
  render();

  const canal = store.palco(m.id, {
    onEstado: (p) => {
      if (p.regente) st.regente = p.regente;
      if (!st.seguindo || souRegente()) return;
      if (typeof p.indice !== 'number' || p.indice < 0 || p.indice >= lista.length) return;
      const mudou = p.indice !== st.indice;
      const dir = Math.sign(p.indice - st.indice);
      st.indice = p.indice;
      st.ajustes = p.ajustes || {};
      st.vel = p.vel ?? st.vel;
      $('#p-vel').value = st.vel;
      if (p.rolando !== st.rolando) { st.rolando = p.rolando; $('#p-rolar').innerHTML = icon(st.rolando ? 'pause' : 'play'); if (st.rolando) rolar(); }
      render(mudou ? dir || 1 : 0);
      if (!mudou && typeof p.pos === 'number' && Math.abs(window.scrollY - p.pos * maxScroll()) > 80) window.scrollTo({ top: p.pos * maxScroll(), behavior: 'smooth' });
      atualizarRegencia();
    },
    onPresenca: (lista2) => {
      $('#presenca b').textContent = String(Math.max(1, lista2.length));
      const reg = lista2.find((x) => x.regente);
      if (reg && !souRegente()) st.regente = { id: reg.id, nome: reg.nome };
      if (!reg && st.regente && !souRegente()) st.regente = null;
      atualizarRegencia();
    },
    // Quem entra atrasado (ou volta a seguir) pede o estado atual ao regente.
    onPedidoEstado: () => { if (souRegente()) publicar(); },
  });
  cleanup.push(() => canal.sair());
  canal.pedirEstado().catch(() => {});

  const maxScroll = () => Math.max(1, document.body.scrollHeight - innerHeight);
  const publicar = () => {
    if (!souRegente()) return;
    canal.enviar({ indice: st.indice, ajustes: st.ajustes, rolando: st.rolando, vel: st.vel, pos: window.scrollY / maxScroll(), regente: st.regente, ts: Date.now() });
  };
  function atualizarRegencia() {
    const el = $('#regencia');
    if (souRegente()) el.textContent = 'Você está regendo';
    else if (st.regente) el.textContent = st.seguindo ? `Seguindo ${st.regente.nome}` : `Livre (rege: ${st.regente.nome})`;
    else el.textContent = 'Modo livre';
    const b = $('#reger');
    if (b) b.textContent = souRegente() ? 'Parar de reger' : 'Reger';
  }
  let posTimer = setInterval(() => { if (souRegente() && st.rolando) publicar(); }, 1200);
  cleanup.push(() => clearInterval(posTimer));

  view.querySelector('.palco').addEventListener('click', async (e) => {
    const t = e.target.closest('[data-i],[data-nav],[data-t],#p-rolar,#reger,[data-chord]');
    if (!t) return;
    if (t.dataset.chord) return mostrarAcorde(t.dataset.chord, st.inst);
    const seguidor = st.regente && !souRegente() && st.seguindo;
    if (seguidor && !t.id?.startsWith('reger')) {
      st.seguindo = false;
      toast('Você saiu da regência. Toque em “Seguir” para voltar.');
      atualizarRegencia();
      mostrarSeguir();
    }
    if (t.dataset.i !== undefined) { const ni = Number(t.dataset.i); const dir = Math.sign(ni - st.indice); st.indice = ni; render(dir || 1); }
    if (t.dataset.nav) { const ni = Math.min(lista.length - 1, Math.max(0, st.indice + Number(t.dataset.nav))); if (ni !== st.indice) { st.indice = ni; render(Number(t.dataset.nav)); } }
    if (t.dataset.t) { const v = (st.ajustes[st.indice] || 0) + Number(t.dataset.t); st.ajustes[st.indice] = (v > 11 || v < -11) ? 0 : v; render(); }
    if (t.id === 'p-rolar') { st.rolando = !st.rolando; t.innerHTML = icon(st.rolando ? 'pause' : 'play'); if (st.rolando) rolar(); }
    if (t.id === 'reger') {
      if (souRegente()) {
        st.regente = null;
        canal.anunciar({ id: auth.user?.id || 'eu', nome: auth.perfil?.nome || 'Músico', regente: false }).catch(() => {});
      } else {
        if (st.regente && !(await confirmar(`${st.regente.nome} já está regendo. Assumir a regência?`, { ok: 'Assumir' }))) return;
        try {
          await canal.anunciar({ id: auth.user?.id || 'eu', nome: auth.perfil?.nome || 'Músico', regente: true });
          st.regente = { id: auth.user?.id || 'eu', nome: auth.perfil?.nome || 'Músico' };
          st.seguindo = true;
          toast('Agora os aparelhos da banda seguem você');
        } catch (err) { toast(erroMsg(err), 'erro'); }
      }
      atualizarRegencia();
    }
    publicar();
  });
  $('#p-vel').addEventListener('input', (e) => { st.vel = Number(e.target.value); prefs.set('velocidade', st.vel); publicar(); });

  function mostrarSeguir() {
    if ($('#seguir')) return;
    const b = document.createElement('button');
    b.id = 'seguir';
    b.className = 'btn primary seguir';
    b.textContent = 'Seguir regência';
    b.onclick = () => { st.seguindo = true; b.remove(); atualizarRegencia(); canal.pedirEstado().catch(() => {}); toast('Seguindo a regência'); };
    view.querySelector('.palco').appendChild(b);
  }

  let raf = 0, last = 0, acc = 0;
  function rolar() {
    cancelAnimationFrame(raf);
    last = performance.now();
    const step = (now) => {
      if (!st.rolando) return;
      acc += ((now - last) / 1000) * (6 + st.vel * 7);
      last = now;
      if (acc >= 1) { window.scrollBy(0, Math.floor(acc)); acc -= Math.floor(acc); }
      raf = requestAnimationFrame(step);
    };
    raf = requestAnimationFrame(step);
  }
  cleanup.push(() => { st.rolando = false; cancelAnimationFrame(raf); });

  const keys = (e) => {
    if (e.target.matches('input,textarea,select')) return;
    if (e.key === 'ArrowRight' || e.key === 'PageDown') view.querySelector('[data-nav="1"]').click();
    if (e.key === 'ArrowLeft' || e.key === 'PageUp') view.querySelector('[data-nav="-1"]').click();
  };
  addEventListener('keydown', keys);
  cleanup.push(() => removeEventListener('keydown', keys));
}

// ================================================================== SLIDES (data show)
// HTML de uma tela do deck (espelha o esboço validado). `fator` é o ajuste de
// tamanho do texto (normal 1.0, grande 1.15, extra 1.3).
function slideHTML(slide, fator) {
  if (slide.tipo === 'capa') {
    return `<section class="slide capa">
      <img class="logo-grande" src="assets/logo-sem-fundo.png" alt="Sagrada Família">
      <p class="dia" style="font-size: ${4.2 * fator}cqw">${esc(slide.dia)}</p>
      <p class="detalhe" style="font-size: ${3.2 * fator}cqw">${esc(slide.detalhe)}</p>
    </section>`;
  }
  if (slide.tipo === 'preta') return '<section class="slide preta"><span>Tela preta</span></section>';
  if (slide.tipo === 'img') return '<section class="slide img"><img src="assets/paroquia.png" alt="Paróquia Cristo Rei"></section>';
  if (slide.tipo === 'amem') return `<section class="slide amem"><h2 style="font-size: ${slide.base}cqw">Amém</h2></section>`;
  if (slide.tipo === 'musica') {
    return `<section class="slide texto ${slide.kind}"><p class="letra" data-base="${slide.base}">${letraHTML(slide)}</p></section>`;
  }
  if (slide.tipo === 'resp' || slide.tipo === 'fieis') {
    return `<section class="slide texto resp"><p class="letra" data-base="${slide.base}">${letraHTML(slide)}</p></section>`;
  }
  if (slide.tipo === 'prefacio') {
    return `<section class="slide texto"><p class="letra" data-base="${slide.base}">${letraHTML(slide)}</p></section>`;
  }
  return '';
}

async function telaSlides(id) {
  const m = await store.missa(id);
  gcEvento('gerar-slides');
  const lit = diaLiturgico(m.data);
  aplicarCor(m.cor || lit.cor);
  const extras = await store.momentosPersonalizados().catch(() => []);
  const comMusica = (m.itens || []).filter((i) => i.musica);
  document.body.classList.add('em-slides');
  cleanup.push(() => document.body.classList.remove('em-slides'));
  if (!comMusica.length) {
    view.innerHTML = `<article class="slides"><div class="slides-top"><a class="voltar" href="#/missa/${m.id}">${icon('left')} Voltar à missa</a></div>
      <section class="vazio"><h1>Esta missa ainda não tem cantos</h1><p>Adicione músicas ao repertório antes de gerar os slides.</p><a class="btn primary" href="#/missa/${m.id}">Voltar à missa</a></section></article>`;
    return;
  }
  // Ajustes escolhidos antes de gerar (os padrões são os do formato validado).
  const aj = { ...AJUSTES_PADRAO };
  let preces = 'Pela Santa Igreja...\nPelos que sofrem...\nPor nossa comunidade...';
  let limparDeck = null;
  renderAjustes();

  function renderAjustes() {
    limparDeck?.();
    limparDeck = null;
    view.innerHTML = `<article class="slides">
      <div class="slides-top">
        <a class="voltar" href="#/missa/${m.id}">${icon('left')} Voltar à missa</a>
        <h1>Gerar slides</h1>
      </div>
      <p class="slides-sub">${esc(m.titulo || lit.titulo)} · ${esc(fmt.long(m.data))}${m.horario ? ', ' + esc(m.horario) : ''}</p>
      <form class="form ajustes-form" id="slides-form">
        <label>Linhas por tela
          <select name="linhas">
            <option value="3"${aj.linhas === 3 ? ' selected' : ''}>3 (texto maior, mais telas)</option>
            <option value="4"${aj.linhas === 4 ? ' selected' : ''}>4 (padrão)</option>
            <option value="5"${aj.linhas === 5 ? ' selected' : ''}>5 (texto menor, menos telas)</option>
          </select>
        </label>
        <label>Tamanho do texto
          <select name="tamanho">
            <option value="normal"${aj.tamanho === 'normal' ? ' selected' : ''}>Normal</option>
            <option value="grande"${aj.tamanho === 'grande' ? ' selected' : ''}>Grande</option>
            <option value="extra"${aj.tamanho === 'extra' ? ' selected' : ''}>Extra grande</option>
          </select>
        </label>
        <label>Cor de fundo
          <select name="fundo">
            <option value="branco"${aj.fundo === 'branco' ? ' selected' : ''}>Branco</option>
            <option value="pergaminho"${aj.fundo === 'pergaminho' ? ' selected' : ''}>Pergaminho</option>
            <option value="escuro"${aj.fundo === 'escuro' ? ' selected' : ''}>Escuro (letra branca)</option>
          </select>
        </label>
        <label>Oração Eucarística (Missal Romano atualizado)
          <select name="pe">
            ${PE_OPCOES.map(([v, l]) => `<option value="${esc(v)}"${aj.pe === v ? ' selected' : ''}>${esc(l)}</option>`).join('')}
          </select>
        </label>
        <label class="check"><input type="checkbox" name="fieis"${aj.fieis ? ' checked' : ''}> <span>Incluir a Oração dos Fiéis em um único slide<small>A projeção mostra só a resposta “Rezemos ao Senhor.” — as preces quem lê é o comentarista.</small></span></label>
        <label>Preces (para o comentarista ler)
          <textarea name="preces" rows="3">${esc(preces)}</textarea>
          <small>Só aparecem aqui, para o comentarista — não vão para a projeção.</small>
        </label>
        <label class="check"><input type="checkbox" name="amem"${aj.amem ? ' checked' : ''}> <span>Slide do Amém da Oração Eucarística</span></label>
        <label class="check"><input type="checkbox" name="pretas"${aj.pretas ? ' checked' : ''}> <span>Tela preta entre cada música</span></label>
        <label class="check"><input type="checkbox" name="salmo"${aj.salmo ? ' checked' : ''}> <span>Incluir o Salmo Responsorial</span></label>
        <button class="btn primary full" type="submit">▦ Gerar slides</button>
        <p class="dica">O refrão repete no topo em negrito e as respostas da comunidade vão em negrito — é o formato do coral, não muda. A correção de uma tela (botão “Editar” no deck) vale só para esta exportação.</p>
      </form>
    </article>`;
    const form = $('#slides-form');
    form.addEventListener('submit', (e) => {
      e.preventDefault();
      const fd = new FormData(form);
      aj.linhas = Number(fd.get('linhas'));
      aj.tamanho = fd.get('tamanho');
      aj.fundo = fd.get('fundo');
      aj.pe = fd.get('pe');
      aj.fieis = fd.get('fieis') === 'on';
      aj.amem = fd.get('amem') === 'on';
      aj.pretas = fd.get('pretas') === 'on';
      aj.salmo = fd.get('salmo') === 'on';
      preces = fd.get('preces') || '';
      renderDeck();
    });
  }

  function renderDeck() {
    const { slides, ordem } = montarSlides(m, extras, aj);
    const fator = FATOR_TAMANHO[aj.tamanho] ?? 1;
    keepAwake(true); // apresentação: a tela não pode apagar no meio da missa
    view.innerHTML = `<article class="slides">
      <div class="slides-top">
        <a class="voltar" href="#/missa/${m.id}">${icon('left')} Voltar à missa</a>
        <h1>Slides — ${esc(m.titulo || lit.titulo)}</h1>
        <button class="btn ghost pequeno" id="slides-ajustes" type="button">Ajustes</button>
      </div>
      <div class="deck-bar">
        <button class="btn" id="sl-ant" type="button">‹ Anterior</button>
        <span class="contador" id="sl-cont"></span>
        <button class="btn" id="sl-prox" type="button">Próximo ›</button>
        <button class="btn" id="sl-grade" type="button">▦ Ver todas</button>
        <button class="btn" id="sl-editar" type="button">✎ Editar</button>
        <button class="btn" id="sl-pptx" type="button" title="Baixa os slides em .pptx — abre no PowerPoint e no Google Slides (Arquivo → Importar)">⤓ Exportar PPTX</button>
        <label>Cor de fundo
          <select id="sl-bg">
            <option value="branco"${aj.fundo === 'branco' ? ' selected' : ''}>Branco</option>
            <option value="pergaminho"${aj.fundo === 'pergaminho' ? ' selected' : ''}>Pergaminho</option>
            <option value="escuro"${aj.fundo === 'escuro' ? ' selected' : ''}>Escuro</option>
          </select>
        </label>
      </div>
      <p class="dica-edicao" id="sl-dica"><b>Modo edição:</b> toque no texto da tela para corrigir. A correção vale <b>só para esta exportação</b> — a música no Acervo não muda. Para corrigir a música de vez, edite no Acervo.</p>
      <div class="deck" id="sl-deck" data-bg="${esc(aj.fundo)}">
        ${slides.map((s) => slideHTML(s, fator)).join('\n')}
      </div>
      <div class="grade" id="sl-grade-el" data-bg="${esc(aj.fundo)}" style="display:none"></div>
      <p class="legenda">${slides.length} telas, contando a capa e as telas pretas. Cada estrofe num slide, refrão no topo de cada tela (ou em tela própria quando é grande), só com a letra, sem título, sem cifras e sem cortes.</p>
      <p class="dica">O PPTX usa a fonte Atkinson Hyperlegible (gratuita). Se o computador não tiver instalada, o PowerPoint ou o Google Slides substitui por outra fonte — o texto e o negrito continuam os mesmos. A exportação precisa de internet (o gerador de PPTX vem da internet, como o do PDF).</p>
      <p class="lista-ordem">${ordem.map(({ momento, titulo }) => `<b>${esc(nomeMomento(momento, extras))}</b> — ${esc(titulo)}`).join('<br>')}</p>
      <p class="lista-ordem">A Oração dos Fiéis entra depois da Aclamação, antes das Oferendas. A Oração Eucarística e o Amém entram depois do Santo, antes do Cordeiro.</p>
    </article>`;

    const deck = $('#sl-deck');
    const grade = $('#sl-grade-el');
    const gradeBtn = $('#sl-grade');
    const editarBtn = $('#sl-editar');
    const dica = $('#sl-dica');
    const cont = $('#sl-cont');
    const slidesEls = [...deck.querySelectorAll('.slide')];
    let i = 0;
    let editando = false;
    // Ajuste automático: a letra encolhe até caber (só uma rede de segurança —
    // a base já vem calculada para caber). Igual ao esboço validado.
    function ajustar(el) {
      const letra = el.querySelector('.letra');
      if (!letra) return;
      const baseCqw = parseFloat(letra.dataset.base || '4');
      const minTam = Math.max(10, deck.clientWidth * 0.012);
      let tam = baseCqw * deck.clientWidth / 100;
      letra.style.fontSize = tam + 'px';
      let n = 0;
      while (el.scrollHeight > el.clientHeight + 2 && tam > minTam && n < 80) {
        tam -= 1; n += 1;
        letra.style.fontSize = tam + 'px';
      }
    }
    function aplicarEdicao() {
      slidesEls.forEach((s, k) => {
        const letra = s.querySelector('.letra');
        if (letra) letra.contentEditable = (editando && k === i) ? 'true' : 'false';
      });
      deck.classList.toggle('editando', editando);
      dica.style.display = editando ? 'block' : 'none';
      editarBtn.textContent = editando ? '✓ Concluir' : '✎ Editar';
    }
    function mostrar(n) {
      i = (n + slidesEls.length) % slidesEls.length;
      slidesEls.forEach((s, k) => s.classList.toggle('ativo', k === i));
      cont.textContent = (i + 1) + ' / ' + slidesEls.length;
      ajustar(slidesEls[i]);
      aplicarEdicao();
      grade.querySelectorAll('.mini').forEach((mm, k) => mm.classList.toggle('atual', k === i));
    }
    function montarGrade() {
      // Reconstrói sempre, para a miniatura mostrar a correção feita no modo edição.
      grade.innerHTML = '';
      slidesEls.forEach((s, k) => {
        const mini = document.createElement('div');
        mini.className = 'mini';
        const clone = s.cloneNode(true);
        clone.classList.add('ativo');
        clone.querySelectorAll('.letra').forEach((l) => { l.style.fontSize = ''; l.contentEditable = 'false'; });
        const num = document.createElement('span');
        num.className = 'num';
        num.textContent = String(k + 1);
        mini.appendChild(clone);
        mini.appendChild(num);
        mini.onclick = () => { mostrar(k); mostrarGrade(false); };
        grade.appendChild(mini);
      });
    }
    function mostrarGrade(sim) {
      if (sim) montarGrade();
      grade.style.display = sim ? 'grid' : 'none';
      deck.style.display = sim ? 'none' : 'block';
      gradeBtn.textContent = sim ? '‹ Voltar ao slide' : '▦ Ver todas';
      if (!sim) ajustar(slidesEls[i]);
    }
    $('#sl-ant').onclick = () => mostrar(i - 1);
    $('#sl-prox').onclick = () => mostrar(i + 1);
    deck.onclick = () => { if (!editando) mostrar(i + 1); };
    gradeBtn.onclick = () => mostrarGrade(grade.style.display === 'none');
    $('#sl-pptx').onclick = async () => {
      // Exporta o deck atual (com as correções do modo edição) para .pptx.
      // Só letra, sem cifra — sem a restrição de admin do PDF de cifras.
      const btn = $('#sl-pptx');
      const fim = salvarComeco(btn, { texto: 'Gerando…' });
      try {
        const { exportarSlidesPPTX } = await import('./slides-pptx.js');
        const nome = await exportarSlidesPPTX({ missa: m, slides, deck });
        gcEvento('exportar-pptx');
        fim();
        toast(`PPTX baixado: ${nome}`);
      } catch (e) {
        fim();
        toast(erroMsg(e), 'erro');
      }
    };
    editarBtn.onclick = () => {
      editando = !editando;
      aplicarEdicao();
      if (editando) { const l = slidesEls[i].querySelector('.letra'); if (l) l.focus(); }
    };
    deck.addEventListener('input', () => ajustar(slidesEls[i]));
    $('#sl-bg').onchange = (e) => { deck.dataset.bg = e.target.value; grade.dataset.bg = e.target.value; ajustar(slidesEls[i]); };
    $('#slides-ajustes').onclick = () => renderAjustes();
    const onResize = () => ajustar(slidesEls[i]);
    addEventListener('resize', onResize);
    const onKeys = (e) => {
      if (e.target.matches('input,textarea,select') || e.target.isContentEditable) return;
      if (e.key === 'ArrowRight' || e.key === ' ') { e.preventDefault(); mostrar(i + 1); }
      if (e.key === 'ArrowLeft') mostrar(i - 1);
    };
    addEventListener('keydown', onKeys);
    limparDeck = () => { removeEventListener('resize', onResize); removeEventListener('keydown', onKeys); keepAwake(false); };
    cleanup.push(limparDeck);
    if (document.fonts?.ready) document.fonts.ready.then(() => ajustar(slidesEls[i]));
    mostrar(0);
  }
}

// ================================================================== CONTA, PREFERÊNCIAS, ADMIN
let instalarEvt = null;
addEventListener('beforeinstallprompt', (e) => { e.preventDefault(); instalarEvt = e; });

async function telaConta() {
  aplicarCor(diaLiturgico(isoDate()).cor);
  const p = auth.perfil;
  const papel = { pendente: 'Aguardando aprovação', editor: 'Músico aprovado', admin: 'Administrador' };
  view.innerHTML = `
  <article class="pag conta">
    <header class="pag-head"><h1>Conta e aparelho</h1></header>
    ${modo === 'demo' ? `<p class="aviso demo">Modo demonstração: os dados ficam só neste aparelho e o login é simulado. Configure o Supabase em <code>js/config.js</code> para a banda inteira compartilhar o repertório.</p>` : ''}
    <section class="bloco">
      ${p ? `
        <div class="perfil">
          ${p.avatar_url ? `<img src="${esc(p.avatar_url)}" alt="" width="48" height="48" referrerpolicy="no-referrer">` : `<span class="avatar">${esc((p.nome || p.email || '?').charAt(0))}</span>`}
          <div><b>${esc(p.nome || p.email)}</b><small>${esc(p.email || '')}</small><span class="papel ${p.papel}">${papel[p.papel] || p.papel}</span></div>
        </div>
        ${p.papel === 'pendente' ? '<p class="dica">Um administrador precisa liberar seu acesso de edição. Enquanto isso, você vê tudo como visitante.</p>' : ''}
        <div class="botoes">${eAdmin() ? `<a class="btn primary" href="#/admin">${icon('shield')} Aprovar músicos</a>` : ''}<button class="btn ghost" id="sair">Sair</button></div>`
      : `
        <h2>Músico da banda?</h2>
        <p>Entre com sua conta Google. Depois que um administrador aprovar, você poderá marcar missas, cadastrar cifras, salvar tons para a banda e reger o Modo Palco.</p>
        <button class="btn google" id="entrar">${icon('google')} Entrar com Google</button>
        <p class="dica">Visitantes não precisam entrar: tudo pode ser visto, transposto e baixado sem conta.</p>`}
    </section>
    <section class="bloco">
      <h2>Tela</h2>
      <div class="temas" role="radiogroup" aria-label="Modo de tela">
        ${[['pergaminho', 'Pergaminho', 'Claro, para o dia', 'sun'], ['presbiterio', 'Presbitério', 'Preto OLED, para a igreja escura', 'moon'], ['contraste', 'Alto contraste', 'Máxima legibilidade', 'contrast']].map(([k, n, d, i]) => `
          <button role="radio" class="tema-op t-${k}" data-tema-btn="${k}" aria-pressed="${prefs.get('tema') === k}">${icon(i)}<b>${n}</b><small>${d}</small></button>`).join('')}
      </div>
      <label class="linha-pref">Instrumento padrão
        <select id="inst">${Object.values(INSTRUMENTOS).map((i) => `<option value="${i.id}" ${prefs.get('instrumento') === i.id ? 'selected' : ''}>${i.nome}${i.afinacao ? ' — ' + i.afinacao : ''}</option>`).join('')}</select></label>
    </section>
    <section class="bloco">
      <h2>Lembretes das missas</h2>
      <p id="push-estado" class="dica">Verificando…</p>
      <div class="botoes">
        <button class="btn ghost" id="push-btn" disabled>Avisar das próximas missas</button>
      </div>
      <p class="dica">Você recebe um aviso na véspera às 18h e 2h antes de cada missa, com o repertório. O aviso chega neste aparelho, mesmo com o app fechado.</p>
    </section>
    <section class="bloco">
      <h2>Aplicativo</h2>
      <div class="botoes">
        <button class="btn ghost" id="instalar">${icon('install')} Instalar no celular</button>
        <button class="btn ghost" id="limpar">Apagar cópias guardadas</button>
      </div>
      <p class="dica">Instalado, o app abre em tela cheia e funciona sem internet com as missas e leituras que você já abriu.</p>
    </section>
  </article>`;
  $('#entrar')?.addEventListener('click', async () => {
    gcEvento('entrar-google');
    const btn = $('#entrar');
    const fim = salvarComeco(btn, { texto: 'Entrando…' });
    try { await store.entrar(); if (modo === 'demo') { toast('Entrou em modo demonstração como administrador'); rotear(); } } catch (e) { fim(); toast(erroMsg(e), 'erro'); }
  });
  $('#sair')?.addEventListener('click', async () => {
    if (!(await confirmar('Sair da conta neste aparelho?', { ok: 'Sair' }))) return;
    const btn = $('#sair');
    const fim = salvarComeco(btn, { texto: 'Saindo…' });
    try { await store.sair(); toast('Você saiu'); rotear(); }
    catch (err) { fim(); toast(erroMsg(err), 'erro'); }
  });
  $$('[data-tema-btn]').forEach((b) => b.addEventListener('click', () => { prefs.set('tema', b.dataset.temaBtn); aplicarTema(b.dataset.temaBtn); }));
  // Lembretes push das missas.
  const pushEstado = $('#push-estado'), pushBtn = $('#push-btn');
  const pintarPush = async () => {
    if (!pushEstado || !pushBtn) return;
    try {
      if (modo === 'demo') { pushEstado.textContent = 'Disponível quando o Supabase estiver configurado.'; pushBtn.disabled = true; return; }
      if (!suportePush()) { pushEstado.textContent = 'Este aparelho ou navegador não aceita notificações push.'; pushBtn.disabled = true; return; }
      if (eIOS() && !eInstalado()) { pushEstado.textContent = 'No iPhone, instale o app na tela de início para receber os lembretes.'; }
      const est = await estadoPush();
      if (est.permissao === 'denied') { pushEstado.textContent = 'Você bloqueou as notificações deste site. Libere nas configurações do navegador para ativar.'; pushBtn.disabled = true; return; }
      if (est.inscrito) { pushEstado.textContent = 'Lembretes ativados neste aparelho.'; pushBtn.textContent = 'Desativar lembretes'; pushBtn.disabled = false; }
      else { if (!pushEstado.textContent.includes('iPhone')) pushEstado.textContent = auth.user ? 'Lembretes desativados neste aparelho.' : 'Entre com sua conta Google para ativar os lembretes.'; pushBtn.textContent = 'Avisar das próximas missas'; pushBtn.disabled = false; }
    } catch (e) { pushEstado.textContent = 'Não consegui verificar os lembretes: ' + erroMsg(e); }
  };
  pushBtn?.addEventListener('click', async () => {
    pushBtn.disabled = true;
    pushBtn.innerHTML = '<span class="giro" aria-hidden="true"></span>Aguarde…';
    try {
      const est = await estadoPush();
      if (est.inscrito) { await desativarLembretes(); toast('Lembretes desativados neste aparelho'); }
      else { await ativarLembretes(); toast('Lembretes ativados — você será avisado das próximas missas'); }
    } catch (e) { toast(erroMsg(e), 'erro'); }
    await pintarPush(); // restaura o botão (texto e habilitado)
  });
  pintarPush();
  $('#inst').addEventListener('change', (e) => prefs.set('instrumento', e.target.value));
  $('#instalar').addEventListener('click', async () => {
    if (instalarEvt) {
      const ev = instalarEvt;
      ev.prompt();
      try { const { outcome } = await ev.userChoice; if (outcome === 'accepted') instalarEvt = null; }
      catch { /* ignora */ }
    }
    else toast('No iPhone: toque em Compartilhar › Adicionar à Tela de Início. No Android: menu ⋮ › Instalar app.');
  });
  $('#limpar').addEventListener('click', async () => {
    if (!(await confirmar('Apagar as cópias offline de missas, cifras e leituras deste aparelho? Nada é apagado da banda.', { ok: 'Apagar cópias' }))) return;
    const fim = salvarComeco($('#limpar'), { texto: 'Apagando…' });
    Object.keys(localStorage).filter((k) => k.startsWith('sf:off:') || k.startsWith('sf:lit:') || k.startsWith('sf:tom-local:')).forEach((k) => localStorage.removeItem(k));
    if ('caches' in window) await Promise.all((await caches.keys()).filter((k) => k.startsWith('sf-dados')).map((k) => caches.delete(k)));
    fim();
    toast('Cópias apagadas');
  });
}

async function telaAdmin() {
  if (!eAdmin()) throw new Error('Esta página é só para administradores.');
  const perfis = await store.perfis();
  view.innerHTML = `
  <article class="pag">
    <header class="pag-head"><a class="voltar" href="#/conta">${icon('left')} Conta</a><h1>Músicos</h1></header>
    <p class="lede">Libere a edição para quem toca na banda. Visitantes continuam vendo tudo sem conta.</p>
    <ul class="membros">${perfis.map((p) => `
      <li class="${p.papel}">
        <span class="avatar">${esc((p.nome || p.email || '?').charAt(0))}</span>
        <div><b>${esc(p.nome || '—')}</b><small>${esc(p.email || '')}</small></div>
        <select data-id="${p.id}" aria-label="Papel de ${esc(p.nome || p.email)}" ${p.id === auth.user?.id ? 'disabled title="Você não pode mudar o próprio papel"' : ''}>
          ${[['pendente', 'Pendente'], ['editor', 'Músico (edita)'], ['admin', 'Administrador']].map(([v, n]) => `<option value="${v}" ${p.papel === v ? 'selected' : ''}>${n}</option>`).join('')}
        </select>
      </li>`).join('')}</ul>
  </article>`;
  view.querySelector('.membros').addEventListener('change', async (e) => {
    const sel = e.target.closest('select[data-id]');
    if (!sel) return;
    const anterior = sel.closest('li').className;
    const nome = sel.closest('li').querySelector('b')?.textContent || 'esta pessoa';
    if (anterior === sel.value) return;
    if ((sel.value === 'admin' || sel.value === 'pendente') && !(await confirmar(sel.value === 'admin' ? `Promover ${nome} a administrador?` : `Revogar o acesso de edição de ${nome}?`, { ok: 'Confirmar', perigo: sel.value === 'pendente' }))) {
      sel.value = anterior;
      return;
    }
    try {
      sel.disabled = true;
      await store.definirPapel(sel.dataset.id, sel.value);
      sel.closest('li').className = sel.value;
      toast(sel.value === 'pendente' ? 'Acesso de edição revogado' : 'Acesso atualizado');
    } catch (err) { sel.value = anterior; toast(erroMsg(err), 'erro'); }
    finally { sel.disabled = false; }
  });
}

// ================================================================== PDF do repertório
function dialogoPDF(m, lit) {
  if (!eAdmin()) { toast('Só administradores podem baixar o PDF das cifras.', 'erro'); return; }
  const s = sheet(`
    <form class="form">
      <p>Gera um PDF A4 com capa e uma página por canto, já nos tons da banda.</p>
      <label class="check"><input type="checkbox" name="diag" checked> Incluir diagramas de acordes</label>
      <label>Instrumento dos diagramas<select name="inst">${Object.values(INSTRUMENTOS).map((i) => `<option value="${i.id}" ${prefs.get('instrumento') === i.id ? 'selected' : ''}>${i.nome}</option>`).join('')}</select></label>
      <button class="btn primary full">${icon('pdf')} Gerar PDF</button>
    </form>`, { title: 'Baixar repertório' });
  s.el.querySelector('form').addEventListener('submit', async (e) => {
    e.preventDefault();
    const f = new FormData(e.target);
    const btn = e.target.querySelector('button');
    const fim = salvarComeco(btn, { texto: 'Gerando…' });
    try {
      const { exportarMissaPDF } = await import('./pdf.js');
      const extras = await store.momentosPersonalizados().catch(() => []);
      const itens = m.itens.filter((i) => i.musica).sort((a, b) => ordemItem(a, extras) - ordemItem(b, extras) || a.posicao - b.posicao).map((it) => {
        const original = it.musica.tom || detectKey(it.musica.conteudo) || 'C';
        const banda = it.tom || original;
        const total = semisBetween(original, banda);
        const formasSemis = total - (it.capo || 0);
        const formas = transposeKey(original, formasSemis);
        return { ...it, tomFinal: transposeKey(original, total), semisFormas: formasSemis, tomFormas: formas, flat: prefersFlat(formas) };
      });
      let titulo = m.titulo;
      if (!titulo) { try { titulo = (await buscarLiturgia(m.data)).titulo; } catch { titulo = lit.titulo; } }
      await exportarMissaPDF({ ...m, titulo, itens }, { diagramas: f.get('diag') === 'on', instrumento: f.get('inst'), dataLonga: fmt.longYear(m.data), lit, extras });
      s.close();
      toast('PDF baixado');
    } catch (err) {
      fim();
      toast('Não foi possível gerar o PDF: ' + err.message, 'erro');
    }
  });
}

// ================================================================== mensagens de erro
function erroMsg(e) {
  const m = String(e?.message || e);
  if (/row-level security|permission|42501/i.test(m)) return 'Sem permissão: só músicos aprovados podem salvar.';
  if (/Failed to fetch|NetworkError|network/i.test(m)) return 'Sem internet: alterações precisam de conexão. A leitura continua funcionando.';
  return m;
}

// ================================================================== inicialização
async function iniciar() {
  aplicarTema(prefs.get('tema'));
  aplicarFonte();
  aplicarCor(diaLiturgico(isoDate()).cor);
  $('#menu-btn')?.addEventListener('click', dialogoAjustes);
  const atualizarConta = () => {
    document.body.classList.toggle('sem-download', !eAdmin());
    const b = $('#conta-dock');
    b?.querySelector('span') && (b.querySelector('span').textContent = auth.perfil ? (auth.perfil.nome || 'Conta').split(' ')[0] : 'Entrar');
  };
  on('auth', atualizarConta);
  on('offline', (v) => { const el = $('#offline'); if (el) el.hidden = !v; });
  addEventListener('online', () => { const el = $('#offline'); if (el) el.hidden = true; });
  addEventListener('offline', () => { const el = $('#offline'); if (el) el.hidden = false; });
  const elOff = $('#offline');
  if (elOff) elOff.hidden = navigator.onLine;

  try { await store.init(); } catch (e) { console.warn('Login indisponível', e); }
  atualizarConta();
  on('auth', () => { if (/^#\/(conta|admin)/.test(location.hash)) rotear(); });
  addEventListener('hashchange', rotear);
  await rotear();

  if ('serviceWorker' in navigator && location.protocol !== 'file:') {
    navigator.serviceWorker.register('sw.js').then((reg) => {
      reg.addEventListener('updatefound', () => {
        const nw = reg.installing;
        nw?.addEventListener('statechange', () => {
          if (nw.state === 'installed' && navigator.serviceWorker.controller) toast('Nova versão disponível: feche e abra o app para atualizar.');
        });
      });
    }).catch(() => {});
  }
}

iniciar();

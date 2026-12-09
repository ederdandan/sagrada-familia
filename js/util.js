// Utilitários compartilhados: DOM, datas, preferências, avisos, folhas modais e Wake Lock.

export const $ = (sel, root = document) => root.querySelector(sel);
export const $$ = (sel, root = document) => [...root.querySelectorAll(sel)];

export function slugify(s) {
  return String(s || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase()
    .replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '').slice(0, 60) || 'momento';
}

export function esc(v) {
  return String(v ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
}

export const uid = () => (crypto.randomUUID ? crypto.randomUUID() : 'id-' + Math.random().toString(36).slice(2) + Date.now().toString(36));

// ---------------------------------------------------------------- eventos
export const bus = new EventTarget();
export const emit = (name, detail) => bus.dispatchEvent(new CustomEvent(name, { detail }));
export const on = (name, fn) => {
  const h = (e) => fn(e.detail);
  bus.addEventListener(name, h);
  return () => bus.removeEventListener(name, h);
};

// ---------------------------------------------------------------- datas (sempre 'AAAA-MM-DD' no horário local)
export function isoDate(d = new Date()) {
  const p = (n) => String(n).padStart(2, '0');
  return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())}`;
}
export function fromISO(iso) {
  const [y, m, d] = iso.split('-').map(Number);
  return new Date(y, m - 1, d, 12);
}
export function addDaysISO(iso, n) {
  const d = fromISO(iso);
  d.setDate(d.getDate() + n);
  return isoDate(d);
}
const MESES = ['janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', 'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro'];
const DIAS = ['domingo', 'segunda-feira', 'terça-feira', 'quarta-feira', 'quinta-feira', 'sexta-feira', 'sábado'];
export const fmt = {
  meses: MESES,
  long(iso) {
    const d = fromISO(iso);
    return `${cap(DIAS[d.getDay()])}, ${d.getDate()} de ${MESES[d.getMonth()]}`;
  },
  longYear(iso) {
    const d = fromISO(iso);
    return `${d.getDate()} de ${MESES[d.getMonth()]} de ${d.getFullYear()}`;
  },
  short(iso) {
    const d = fromISO(iso);
    return `${String(d.getDate()).padStart(2, '0')}/${String(d.getMonth() + 1).padStart(2, '0')}`;
  },
  // Data curta para a navegação discreta do topo (mockup calendário
  // discreto): "Dom., 14 de dez."
  curto(iso) {
    const SEM_ABREV = ['Dom.', 'Seg.', 'Ter.', 'Qua.', 'Qui.', 'Sex.', 'Sáb.'];
    const MES_ABREV = ['jan.', 'fev.', 'mar.', 'abr.', 'mai.', 'jun.', 'jul.', 'ago.', 'set.', 'out.', 'nov.', 'dez.'];
    const d = fromISO(iso);
    return `${SEM_ABREV[d.getDay()]}, ${d.getDate()} de ${MES_ABREV[d.getMonth()]}`;
  },
  weekday(iso) {
    return DIAS[fromISO(iso).getDay()];
  },
  monthYear(y, m) {
    return `${cap(MESES[m])} de ${y}`;
  },
};
export const cap = (s) => s.charAt(0).toUpperCase() + s.slice(1);

// ---------------------------------------------------------------- preferências do aparelho
const PREF_KEY = 'sf:prefs';
const PREF_DEFAULT = { tema: 'pergaminho', instrumento: 'violao', fonte: 1, velocidade: 3 };
export const prefs = {
  all() {
    try {
      return { ...PREF_DEFAULT, ...JSON.parse(localStorage.getItem(PREF_KEY) || '{}') };
    } catch {
      return { ...PREF_DEFAULT };
    }
  },
  get(k) {
    return this.all()[k];
  },
  set(k, v) {
    const all = this.all();
    all[k] = v;
    try { localStorage.setItem(PREF_KEY, JSON.stringify(all)); } catch { /* modo privado */ }
    emit('prefs', all);
  },
};

// ---------------------------------------------------------------- aviso curto
let toastTimer;
export function toast(msg, kind = 'info') {
  const el = $('#toast');
  if (!el) return;
  el.textContent = msg;
  el.dataset.kind = kind;
  el.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => el.classList.remove('show'), kind === 'erro' ? 5200 : 2800);
}

// ---------------------------------------------------------------- folha modal (bottom sheet no celular, diálogo no desktop)
export function sheet(innerHTML, { title = '', wide = false, onClose } = {}) {
  const root = $('#sheet-root');
  const wrap = document.createElement('div');
  wrap.className = 'sheet-wrap';
  wrap.innerHTML = `
    <div class="sheet-backdrop" data-close></div>
    <section class="sheet ${wide ? 'wide' : ''}" role="dialog" aria-modal="true" aria-label="${esc(title)}">
      <header class="sheet-head">
        <h2>${esc(title)}</h2>
        <button class="icon-btn" data-close aria-label="Fechar">${icon('x')}</button>
      </header>
      <div class="sheet-body">${innerHTML}</div>
    </section>`;
  root.appendChild(wrap);
  const prevFocus = document.activeElement;
  const close = () => {
    const g = window.gsap;
    const done = () => { wrap.remove(); prevFocus?.focus?.(); onClose?.(); };
    if (g && !reducedMotion()) {
      g.to(wrap.querySelector('.sheet'), { y: 40, opacity: 0, duration: 0.18, ease: 'power2.in' });
      g.to(wrap.querySelector('.sheet-backdrop'), { opacity: 0, duration: 0.2, onComplete: done });
    } else done();
  };
  wrap.addEventListener('click', (e) => { if (e.target.closest('[data-close]')) close(); });
  wrap.addEventListener('keydown', (e) => { if (e.key === 'Escape') close(); });
  const g = window.gsap;
  if (g && !reducedMotion()) {
    g.from(wrap.querySelector('.sheet'), { y: 60, opacity: 0, duration: 0.32, ease: 'power3.out' });
    g.from(wrap.querySelector('.sheet-backdrop'), { opacity: 0, duration: 0.25 });
  }
  setTimeout(() => wrap.querySelector('input,select,textarea,button:not([data-close])')?.focus(), 60);
  return { el: wrap.querySelector('.sheet-body'), close };
}

export function confirmar(msg, { ok = 'Confirmar', perigo = false } = {}) {
  return new Promise((resolve) => {
    let decided = false;
    const s = sheet(`<p class="lede">${esc(msg)}</p>
      <div class="row end gap"><button class="btn ghost" data-act="no">Cancelar</button>
      <button class="btn ${perigo ? 'danger' : 'primary'}" data-act="yes">${esc(ok)}</button></div>`,
    { title: 'Confirmar', onClose: () => { if (!decided) resolve(false); } });
    s.el.addEventListener('click', (e) => {
      const a = e.target.closest('[data-act]')?.dataset.act;
      if (!a) return;
      decided = true;
      resolve(a === 'yes');
      s.close();
    });
  });
}

export const reducedMotion = () => matchMedia('(prefers-reduced-motion: reduce)').matches;

// ---------------------------------------------------------------- Wake Lock (tela acesa na igreja)
let wakeLock = null;
let wantAwake = false;
export async function keepAwake(onOff) {
  wantAwake = onOff;
  try {
    if (onOff && 'wakeLock' in navigator && !wakeLock) {
      wakeLock = await navigator.wakeLock.request('screen');
      wakeLock.addEventListener('release', () => { wakeLock = null; });
    } else if (!onOff && wakeLock) {
      await wakeLock.release();
      wakeLock = null;
    }
  } catch { /* sem suporte ou negado */ }
}
document.addEventListener('visibilitychange', () => {
  if (document.visibilityState === 'visible' && wantAwake) keepAwake(true);
});

// ---------------------------------------------------------------- carregamento preguiçoso de scripts clássicos (CDN)
const loaded = new Map();
export function loadScript(src) {
  if (!loaded.has(src)) {
    loaded.set(src, new Promise((res, rej) => {
      const s = document.createElement('script');
      s.src = src;
      s.async = true;
      s.crossOrigin = 'anonymous';
      s.onload = res;
      s.onerror = () => { loaded.delete(src); rej(new Error('Não foi possível carregar ' + src)); };
      document.head.appendChild(s);
    }));
  }
  return loaded.get(src);
}

// ---------------------------------------------------------------- ícones (traço fino, combinando com o logotipo)
const ICONS = {
  x: '<path d="M6 6l12 12M18 6L6 18"/>',
  cal: '<rect x="3.5" y="5" width="17" height="15" rx="2"/><path d="M3.5 10h17M8 3v4M16 3v4"/>',
  book: '<path d="M4 5.5C4 4.7 4.7 4 5.5 4H11v16H5.5A1.5 1.5 0 0 1 4 18.5z"/><path d="M20 5.5c0-.8-.7-1.5-1.5-1.5H13v16h5.5c.8 0 1.5-.7 1.5-1.5z"/>',
  stage: '<path d="M12 3v18"/><path d="M5 8c2-1.5 4.5-1.5 7 0s5 1.5 7 0"/><path d="M5 14c2-1.5 4.5-1.5 7 0s5 1.5 7 0"/>',
  user: '<circle cx="12" cy="8" r="3.5"/><path d="M5 20c1-4 4-6 7-6s6 2 7 6"/>',
  plus: '<path d="M12 5v14M5 12h14"/>',
  minus: '<path d="M5 12h14"/>',
  left: '<path d="M15 5l-7 7 7 7"/>',
  right: '<path d="M9 5l7 7-7 7"/>',
  up: '<path d="M6 14l6-6 6 6"/>',
  down: '<path d="M6 10l6 6 6-6"/>',
  play: '<path d="M8 5.5v13l10-6.5z"/>',
  pause: '<path d="M8 5v14M16 5v14"/>',
  pdf: '<path d="M6 3h8l4 4v14H6z"/><path d="M14 3v4h4"/><path d="M9 13h6M9 17h4"/>',
  upload: '<path d="M12 16V4M7 9l5-5 5 5"/><path d="M4 16v4h16v-4"/>',
  edit: '<path d="M4 20h4L19 9l-4-4L4 16z"/><path d="M13 7l4 4"/>',
  trash: '<path d="M5 7h14M10 7V4h4v3M7 7l1 13h8l1-13"/>',
  bell: '<path d="M6 9a6 6 0 1 1 12 0c0 5 2 6 2 6H4s2-1 2-6"/><path d="M10 19a2 2 0 0 0 4 0"/>',
  copy: '<rect x="8" y="8" width="12" height="12" rx="1.5"/><path d="M16 8V5.5c0-.8-.7-1.5-1.5-1.5h-9C4.7 4 4 4.7 4 5.5v9c0 .8.7 1.5 1.5 1.5H8"/>',
  sun: '<circle cx="12" cy="12" r="4"/><path d="M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2M5.3 5.3l1.4 1.4M17.3 17.3l1.4 1.4M5.3 18.7l1.4-1.4M17.3 6.7l1.4-1.4"/>',
  moon: '<path d="M19.5 14.5A8 8 0 0 1 9.5 4.5a8 8 0 1 0 10 10z"/>',
  contrast: '<circle cx="12" cy="12" r="8.5"/><path d="M12 3.5v17a8.5 8.5 0 0 0 0-17z" fill="currentColor"/>',
  sound: '<path d="M4 9.5h3.5L12 5.5v13l-4.5-4H4z"/><path d="M15.5 9a4 4 0 0 1 0 6M18 6.5a7.5 7.5 0 0 1 0 11"/>',
  search: '<circle cx="11" cy="11" r="6.5"/><path d="M16 16l4.5 4.5"/>',
  menu: '<path d="M4 7h16M4 12h16M4 17h16"/>',
  star: '<path d="M12 3.5l2.6 5.4 5.9.8-4.3 4.1 1 5.9-5.2-2.8-5.2 2.8 1-5.9L3.5 9.7l5.9-.8z"/>',
  shield: '<path d="M12 3l7.5 3v5.5c0 4.5-3.2 8-7.5 9.5-4.3-1.5-7.5-5-7.5-9.5V6z"/>',
  cross: '<path d="M12 3v18M7 8h10"/>',
  wave: '<path d="M3 12c2 0 2-5 4.5-5S10 17 12.5 17 15 7 17.5 7 19 12 21 12"/>',
  scroll: '<path d="M12 4v16M8 16l4 4 4-4"/>',
  google: '<path d="M20.5 12.2c0-.6-.1-1.2-.2-1.7H12v3.3h4.8a4.1 4.1 0 0 1-1.8 2.7v2.2h2.9c1.7-1.6 2.6-3.9 2.6-6.5z" fill="#4285F4" stroke="none"/><path d="M12 21c2.4 0 4.4-.8 5.9-2.2L15 16.6c-.8.5-1.8.9-3 .9-2.3 0-4.3-1.6-5-3.7H4v2.3A9 9 0 0 0 12 21z" fill="#34A853" stroke="none"/><path d="M7 13.8a5.4 5.4 0 0 1 0-3.5V8H4a9 9 0 0 0 0 8.1z" fill="#FBBC05" stroke="none"/><path d="M12 6.6c1.3 0 2.5.5 3.4 1.3l2.6-2.6A9 9 0 0 0 4 8l3 2.3c.7-2.1 2.7-3.7 5-3.7z" fill="#EA4335" stroke="none"/>',
  install: '<path d="M12 4v11M7.5 10.5L12 15l4.5-4.5"/><rect x="4" y="17" width="16" height="3" rx="1"/>',
  link: '<path d="M10 14a4 4 0 0 0 5.7 0l3-3a4 4 0 0 0-5.7-5.7l-1 1"/><path d="M14 10a4 4 0 0 0-5.7 0l-3 3a4 4 0 0 0 5.7 5.7l1-1"/>',
};
export function icon(name, cls = '') {
  return `<svg class="ico ${cls}" viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round">${ICONS[name] || ''}</svg>`;
}

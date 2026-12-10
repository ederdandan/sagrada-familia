// Service Worker — offline-first para usar dentro da igreja sem sinal.
// • Casca do app: pré-cache na instalação. Navegação e sub-recursos
//   (js/*.js, css, ícones, mosaicos das solenidades) são REDE PRIMEIRO
//   com fallback para a cópia guardada: com internet, uma atualização
//   publicada vale já na primeira abertura; sem internet, o app abre
//   com a cópia guardada, como antes.
// • Bibliotecas de CDN (versões fixas) e fontes: cache-first.
// • Imagens dos santos: cache-first em cache próprio, só a do dia.
// • Leituras (API de liturgia): rede primeiro, cópia em cache se falhar.
// • Supabase: não passa pelo cache (o app guarda as cópias dos dados no aparelho).
// Transição: quem já está com um service worker antigo só recebe o
// service worker novo numa abertura e o código novo na seguinte —
// isso vale para ESTA atualização; a correção vale para as próximas.
const VERSAO = 'sf-v1.10.4';
const CASCA = `sf-casca-${VERSAO}`;
const LIBS = 'sf-libs-v1';
// Santos do dia: NUNCA pré-carregados; só a imagem do dia entra em cache,
// na primeira vez que é vista (cache-first, ver o fetch abaixo).
const SANTOS_CACHE = 'sf-santos-v1';
// Leituras guardadas no aparelho, versionadas para não crescer sem fim.
const DADOS = `sf-dados-${VERSAO}`;

const ARQUIVOS = [
  './',
  'index.html',
  'manifest.webmanifest',
  'css/app.css',
  'js/app.js', 'js/util.js', 'js/config.js', 'js/liturgy.js', 'js/santos.js', 'js/music.js',
  'js/instruments.js', 'js/store.js', 'js/fx.js', 'js/pdf.js', 'js/push.js', 'js/slides.js', 'js/slides-pptx.js',
  'assets/emblem-mask.png', 'assets/logo-mask.png', 'assets/logo.jpg',
  'assets/logo-sem-fundo.png', 'assets/paroquia.png',
  'assets/icons/icon-192.png', 'assets/icons/icon-512.png', 'assets/icons/maskable-512.png',
  'assets/icons/apple-touch-icon.png', 'assets/icons/favicon-64.png',
  // Mosaicos das solenidades (versão leve, para a tela de carregamento).
  'assets/solenidades/web/anunciacao.jpg', 'assets/solenidades/web/ascensao.jpg',
  'assets/solenidades/web/assuncao.jpg', 'assets/solenidades/web/batismo.jpg',
  'assets/solenidades/web/corpus-christi.jpg', 'assets/solenidades/web/cristo-rei.jpg',
  'assets/solenidades/web/epifania.jpg', 'assets/solenidades/web/imaculada.jpg',
  'assets/solenidades/web/joao-batista.jpg', 'assets/solenidades/web/maria-mae-de-deus.jpg',
  'assets/solenidades/web/natal.jpg', 'assets/solenidades/web/pascoa.jpg',
  'assets/solenidades/web/pedro-e-paulo.jpg', 'assets/solenidades/web/pentecostes.jpg',
  'assets/solenidades/web/sagrada-familia.jpg', 'assets/solenidades/web/sagrado-coracao.jpg',
  'assets/solenidades/web/sao-jose.jpg', 'assets/solenidades/web/todos-os-santos.jpg',
  'assets/solenidades/web/trindade.jpg',
];

// Bibliotecas usadas em toda missa: baixadas já na instalação (best effort)
const LIBS_ESSENCIAIS = [
  'https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js',
  'https://cdn.jsdelivr.net/npm/three@0.160.0/build/three.module.js',
  'https://cdn.jsdelivr.net/npm/jspdf@2.5.1/dist/jspdf.umd.min.js',
];

const HOSTS_LIBS = ['cdn.jsdelivr.net', 'fonts.googleapis.com', 'fonts.gstatic.com', 'cdnjs.cloudflare.com'];
const HOSTS_DADOS = ['liturgia.up.railway.app'];

self.addEventListener('install', (e) => {
  e.waitUntil((async () => {
    const c = await caches.open(CASCA);
    // Um arquivo só não pode travar a instalação da casca inteira.
    await Promise.all(ARQUIVOS.map((u) => c.add(u).catch((err) => console.warn('Casca: não guardou', u, err))));
    const l = await caches.open(LIBS);
    await Promise.all(LIBS_ESSENCIAIS.map((u) => l.add(new Request(u, { mode: 'cors' })).catch(() => {})));
    self.skipWaiting();
  })());
});

self.addEventListener('activate', (e) => {
  e.waitUntil((async () => {
    const nomes = await caches.keys();
    await Promise.all(nomes.filter((n) => (n.startsWith('sf-casca-') && n !== CASCA) || (n.startsWith('sf-dados-') && n !== DADOS)).map((n) => caches.delete(n)));
    await self.clients.claim();
  })());
});

// Lembretes push das missas (enviados pela Edge Function `lembrete-missa`).
self.addEventListener('push', (e) => {
  let dados = {};
  try { dados = e.data ? e.data.json() : {}; } catch { /* ignora */ }
  const titulo = dados.title || 'Sagrada Família';
  const corpo = dados.body || 'Você tem uma missa chegando.';
  const url = dados.url || '/';
  e.waitUntil(self.registration.showNotification(titulo, {
    body: corpo,
    icon: 'assets/icons/icon-192.png',
    badge: 'assets/icons/icon-192.png',
    data: { url },
  }));
});

self.addEventListener('notificationclick', (e) => {
  e.notification.close();
  const url = (e.notification.data && e.notification.data.url) || '/';
  e.waitUntil((async () => {
    const todas = await clients.matchAll({ type: 'window', includeUncontrolled: true });
    const aberta = todas.find((c) => 'focus' in c);
    if (aberta) { await aberta.focus(); if (url !== '/') aberta.navigate(url); return; }
    await clients.openWindow(url);
  })());
});

self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);

  if (url.hostname.endsWith('supabase.co') || url.hostname.endsWith('supabase.in')) return;

  if (url.origin === self.location.origin) {
    // Imagem do santo do dia: cache-first em cache próprio, só quando vista.
    if (url.pathname.includes('/assets/santos/web/')) {
      e.respondWith(cachePrimeiro(req, SANTOS_CACHE));
      return;
    }
    if (req.mode === 'navigate') {
      e.respondWith(redePrimeiro(req, CASCA, 'index.html'));
    } else {
      // Sub-recursos da casca (js, css, ícones, mosaicos): rede primeiro
      // com fallback para a cópia guardada. Antes era stale-while-
      // revalidate e a atualização só aparecia na 2ª abertura.
      e.respondWith(redePrimeiroRecurso(req, CASCA));
    }
    return;
  }
  if (HOSTS_LIBS.includes(url.hostname)) {
    e.respondWith(cachePrimeiro(req, LIBS));
    return;
  }
  if (HOSTS_DADOS.includes(url.hostname)) {
    e.respondWith(redePrimeiro(req, DADOS));
  }
});

async function cachePrimeiro(req, nome) {
  const c = await caches.open(nome);
  const hit = await c.match(req);
  if (hit) return hit;
  const resp = await fetch(req);
  if (resp.ok || resp.type === 'opaque') c.put(req, resp.clone());
  return resp;
}

// Rede primeiro, com fallback para a cópia guardada do MESMO recurso.
// Usado pelos sub-recursos da casca (js/css/ícones/mosaicos): com
// internet, a versão publicada vale já na primeira abertura; sem
// internet (ou se a rede devolver erro), abre a cópia guardada.
// O `cache: 'no-cache'` força a revalidação e evita que o cache HTTP
// do navegador sirva um arquivo de antes da publicação.
async function redePrimeiroRecurso(req, nome) {
  const c = await caches.open(nome);
  try {
    const resp = await fetch(req, { cache: 'no-cache' });
    if (resp.ok) {
      c.put(req, resp.clone());
      return resp;
    }
  } catch { /* sem rede: cai para a cópia guardada abaixo */ }
  return (await c.match(req, { ignoreSearch: true })) || new Response('', { status: 504 });
}

async function redePrimeiro(req, nome, reserva) {
  const c = await caches.open(nome);
  try {
    const resp = await fetch(req);
    if (resp.ok) c.put(reserva || req, resp.clone());
    return resp;
  } catch {
    return (await c.match(reserva || req, { ignoreSearch: true })) || (await caches.match('index.html')) || new Response('Sem conexão', { status: 503 });
  }
}

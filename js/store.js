// Camada de dados com duas implementações e a mesma interface:
//  • Supabase (produção): leitura pública, escrita só para músicos aprovados (RLS),
//    login Google, Realtime para o Modo Palco e para mudanças de tom.
//  • Local (demonstração): localStorage + BroadcastChannel, login simulado.
// Leituras do Supabase são copiadas para o aparelho, para funcionar dentro da igreja sem sinal.

import { CONFIG, SUPABASE_PRONTO } from './config.js';
import { uid, isoDate, addDaysISO, emit } from './util.js';
import { nivelCifra } from './music.js';

const SUPABASE_ESM = 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/+esm';
const OFF = 'sf:off:v1:';

export const modo = SUPABASE_PRONTO ? 'supabase' : 'demo';
export const auth = { user: null, perfil: null };
export const podeEditar = () => ['editor', 'admin'].includes(auth.perfil?.papel);
export const eAdmin = () => auth.perfil?.papel === 'admin';

function setAuth(user, perfil) {
  auth.user = user;
  auth.perfil = perfil;
  emit('auth', auth);
}

// ------------------------------------------------------------------ cópia offline
// A cópia offline vive no localStorage (cota ~5 MB) e nunca expirava:
// cada música aberta guardava a cifra inteira e, quando a cota estourava,
// guardar() falhava em silêncio e a cópia parava de atualizar — o app
// deixava de funcionar sem sinal sem avisar. Limite com poda das mais
// antigas: no máximo 300 entradas; 'perfil' e 'momentos' nunca saem.
const OFF_MAX = 300;
const OFF_ORDEM = OFF + 'ordem';
function lerOrdem() {
  try { return JSON.parse(localStorage.getItem(OFF_ORDEM) || '[]'); } catch { return []; }
}
function salvarOrdem(lista) {
  try { localStorage.setItem(OFF_ORDEM, JSON.stringify(lista)); } catch { /* ignora */ }
}
function podarOrdem(lista, max = OFF_MAX) {
  while (lista.length > max) {
    const i = lista.findIndex((k) => k !== 'perfil' && k !== 'momentos');
    if (i < 0) break;
    const velha = lista.splice(i, 1)[0];
    try { localStorage.removeItem(OFF + velha); } catch { /* ignora */ }
  }
  return lista;
}
function guardar(key, val) {
  try { localStorage.setItem(OFF + key, JSON.stringify(val)); } catch {
    // Cota cheia: apaga as mais antigas e tenta de novo uma vez.
    salvarOrdem(podarOrdem(lerOrdem(), 150));
    try { localStorage.setItem(OFF + key, JSON.stringify(val)); } catch { /* cota */ }
  }
  salvarOrdem(podarOrdem(lerOrdem().filter((k) => k !== key).concat(key)));
  return val;
}
function recuperar(key) {
  try { return JSON.parse(localStorage.getItem(OFF + key) || 'null'); } catch { return null; }
}
async function comCopia(key, fn) {
  try {
    const v = await fn();
    emit('offline', false);
    return guardar(key, v);
  } catch (e) {
    const m = String(e?.message || '');
    // Registro excluído no servidor, sem permissão ou dado inválido: a cópia
    // guardada está errada — apaga e mostra o erro, em vez de ressuscitar
    // um dado que não existe mais. A cópia só vale para falha de rede.
    if (/no\) rows|PGRST116|row-level security|42501|violates check constraint/i.test(m)) {
      try { localStorage.removeItem(OFF + key); } catch { /* ignora */ }
      throw e;
    }
    const c = recuperar(key);
    if (c !== null) { emit('offline', true); return c; }
    throw e;
  }
}

// ================================================================== SUPABASE
let sb = null;
async function client() {
  if (sb) return sb;
  const { createClient } = await import(SUPABASE_ESM);
  sb = createClient(CONFIG.supabaseUrl, CONFIG.supabaseAnonKey, {
    auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true, flowType: 'pkce' },
    realtime: { params: { eventsPerSecond: 8 } },
  });
  return sb;
}
const ok = ({ data, error }) => { if (error) throw new Error(error.message); return data; };

// Busca sem acento e sem maiúscula/minúscula: "cancao", "canção" e "CANÇÃO" acham o mesmo.
// O ilike do banco ignora maiúscula, mas não acento — por isso a busca é filtrada
// aqui no aparelho, com o texto normalizado (NFD sem diacríticos).
const norm = (s) => String(s || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase();
// Comparação para duplicadas: título sem acento, sem maiúscula/minúscula
// e sem espaços extras; tom em maiúscula sem espaços ("Em" = "em").
// Tom vazio vale como "sem tom": dois "sem tom" com o mesmo título
// também contam como duplicadas.
const normTituloDup = (s) => norm(s).replace(/\s+/g, ' ').trim();
const normTomDup = (s) => String(s || '').trim().toUpperCase().replace(/\s+/g, '');
const casaBusca = (lista, busca) => {
  const b = norm(busca).trim();
  if (!b) return lista;
  return lista.filter((x) => norm(x.titulo).includes(b) || norm(x.autor).includes(b));
};

const supa = {
  async init() {
    const c = await client();
    const carregarPerfil = async (user) => {
      if (!user) return setAuth(null, null);
      let perfil = null;
      try {
        perfil = ok(await c.from('perfis').select('*').eq('id', user.id).maybeSingle());
        guardar('perfil', perfil);
      } catch { perfil = recuperar('perfil'); }
      setAuth(user, perfil || { id: user.id, email: user.email, papel: 'pendente' });
    };
    const { data } = await c.auth.getSession();
    await carregarPerfil(data.session?.user ?? null);
    c.auth.onAuthStateChange((_ev, session) => { setTimeout(() => carregarPerfil(session?.user ?? null), 0); });
  },
  async entrar() {
    const c = await client();
    const redirectTo = location.origin + location.pathname;
    const { error } = await c.auth.signInWithOAuth({ provider: 'google', options: { redirectTo } });
    if (error) throw new Error(error.message);
  },
  async sair() { const c = await client(); await c.auth.signOut(); setAuth(null, null); },

  async missas(de, ate) {
    return comCopia(`missas:${de}:${ate}`, async () => ok(await (await client()).from('missas').select('*').gte('data', de).lte('data', ate).order('data').order('horario')));
  },
  async missa(id) {
    return comCopia('missa:' + id, async () => {
      const c = await client();
      const m = ok(await c.from('missas').select('*').eq('id', id).single());
      m.itens = ok(await c.from('missa_itens').select('*, musica:musicas(*)').eq('missa_id', id).order('posicao'));
      return m;
    });
  },
  async salvarMissa(m) {
    const c = await client();
    const { itens, ...row } = m;
    return ok(await c.from('missas').upsert({ ...row, id: row.id || undefined }).select().single());
  },
  async excluirMissa(id) { ok(await (await client()).from('missas').delete().eq('id', id)); },

  async musicas(busca = '') {
    return comCopia('musicas:' + busca, async () => {
      // Carrega sob demanda, em colunas leves: a cifra (conteudo) só vem
      // ao abrir a música (store.musica). O limite antigo de 500 linhas
      // escondia metade do acervo quando ele passou de 500 músicas.
      // Pagina de 1000 em 1000 para não bater no teto de linhas por resposta.
      const c = await client();
      const todas = [];
      const PAGE = 1000;
      for (;;) {
        const page = ok(await c.from('musicas').select('id,titulo,autor,tom,youtube_url,origem').order('titulo').range(todas.length, todas.length + PAGE - 1));
        todas.push(...page);
        if (page.length < PAGE) break;
      }
      return casaBusca(todas, busca);
    });
  },
  async musica(id) { return comCopia('musica:' + id, async () => ok(await (await client()).from('musicas').select('*').eq('id', id).single())); },
  // Músicas já no acervo com o mesmo título normalizado E o mesmo tom
  // normalizado. Ignora o id passado (editar a própria música não é
  // duplicada). Devolve null quando não foi possível verificar (sem
  // internet e sem cópia offline) — nesse caso quem chama deixa salvar
  // e avisa, em vez de travar o cadastro.
  // Performance: antes baixava o acervo todo (450 linhas) a cada save
  // só para conferir. Agora pergunta ao banco pelo título — 1 chamada
  // pequena — e confere título+tom normalizados no aparelho. O ilike
  // ignora maiúscula, mas não acento; por isso o padrão troca cada
  // vogal e cada "c" por "_" (curinga de 1 letra no LIKE): "cancao"
  // vira "__n___" e casa tanto "Cancao" quanto "Canção". A conferência
  // exata continua no aparelho, então o comportamento não muda.
  async duplicadasDe(titulo, tom, ignorarId) {
    const t = normTituloDup(titulo), k = normTomDup(tom);
    if (!t) return [];
    const confere = (lista) => (lista || []).filter((x) => x.id !== ignorarId && normTituloDup(x.titulo) === t && normTomDup(x.tom) === k);
    try {
      const c = await client();
      const padrao = norm(String(titulo).trim())
        .replace(/\\/g, '\\\\').replace(/%/g, '\\%').replace(/_/g, '\\_')
        .replace(/[aeiouc]/g, '_');
      const candidatas = ok(await c.from('musicas').select('id,titulo,autor,tom').ilike('titulo', padrao));
      return confere(candidatas);
    } catch {
      // Sem internet: usa a cópia guardada no aparelho, que confere
      // com acento ignorado, como antes.
      const copia = recuperar('musicas:');
      if (copia !== null) return confere(copia);
      return null;
    }
  },
  async salvarMusica(m) {
    const dups = await this.duplicadasDe(m.titulo, m.tom, m.id);
    if (dups?.length) { const err = new Error('Já existe música com esse nome e tom no acervo'); err.duplicadas = dups; throw err; }
    const c = await client();
    const salvo = ok(await c.from('musicas').upsert({ ...m, id: m.id || undefined, atualizado_em: new Date().toISOString() }).select().single());
    if (dups === null) salvo._semVerificacaoDup = true; // não é coluna do banco, só avisa na tela
    try { localStorage.removeItem(OFF + 'niveis'); } catch { /* a cópia de níveis é refeita na próxima abertura do Acervo */ }
    return salvo;
  },
  async excluirMusica(id) {
    ok(await (await client()).from('musicas').delete().eq('id', id));
    try { localStorage.removeItem(OFF + 'niveis'); } catch { /* idem */ }
  },
  async usosDaMusica(id) {
    return comCopia('usos:' + id, async () => ok(await (await client()).from('missa_itens').select('momento, tom, missa:missas(id,data,titulo)').eq('musica_id', id).limit(50)));
  },

  // Usos de todas as músicas em uma única consulta paginada (para os
  // filtros de Momento e Tempo litúrgico do Acervo): de cada item, o
  // momento e a data da missa. Sem isso seriam 449 consultas, uma por música.
  async usosEmLote() {
    return comCopia('usos-lote', async () => {
      const c = await client();
      const todos = [];
      const PAGE = 1000;
      for (;;) {
        const page = ok(await c.from('missa_itens').select('musica_id,momento,missa:missas(data)').not('musica_id', 'is', null).range(todos.length, todos.length + PAGE - 1));
        todos.push(...page);
        if (page.length < PAGE) break;
      }
      return todos;
    });
  },

  // Nível de dificuldade de cada música, calculado da cifra (sem coluna no
  // banco): uma única consulta de id+conteudo, com cópia offline. A lista
  // do Acervo carrega os níveis em segundo plano e preenche as etiquetas.
  // Devolve { id: { nivel, acordes, pestanas, setimas, extensoes,
  // inversoes, notasMax, modulacao, motivos } }.
  async niveis() {
    return comCopia('niveis', async () => {
      const c = await client();
      const todas = [];
      const PAGE = 1000;
      for (;;) {
        const page = ok(await c.from('musicas').select('id,conteudo').range(todas.length, todas.length + PAGE - 1));
        todas.push(...page);
        if (page.length < PAGE) break;
      }
      const mapa = {};
      for (const m of todas) { const n = nivelCifra(m.conteudo); if (n) mapa[m.id] = n; }
      return mapa;
    });
  },

  async salvarItem(it) {
    const { musica, ...row } = it;
    return ok(await (await client()).from('missa_itens').upsert({ ...row, id: row.id || undefined }).select('*, musica:musicas(*)').single());
  },
  async excluirItem(id) { ok(await (await client()).from('missa_itens').delete().eq('id', id)); },

  /** Momentos personalizados (categorias criadas pelo ministério). */
  async momentosPersonalizados() {
    return comCopia('momentos', async () => ok(await (await client()).from('momentos_personalizados').select('*').order('apos_momento').order('ordem').order('nome')));
  },
  async salvarMomento(mp) {
    const r = ok(await (await client()).from('momentos_personalizados').upsert({ ...mp, id: mp.id || undefined }).select().single());
    try { localStorage.removeItem(OFF + 'momentos'); } catch { /* ignora */ }
    return r;
  },
  async excluirMomento(id) {
    ok(await (await client()).from('momentos_personalizados').delete().eq('id', id));
    try { localStorage.removeItem(OFF + 'momentos'); } catch { /* ignora */ }
  },
  async usosDoMomento(slug) {
    const rows = ok(await (await client()).from('missa_itens').select('id').eq('momento', slug).limit(1));
    return rows.length;
  },
  async clonarMissa(origemId, data) {
    const c = await client();
    const o = await this.missa(origemId);
    const nova = ok(await c.from('missas').insert({ data, horario: o.horario, titulo: null, cor: null, observacoes: o.observacoes }).select().single());
    try {
      if (o.itens.length) ok(await c.from('missa_itens').insert(o.itens.map((i) => ({ missa_id: nova.id, momento: i.momento, posicao: i.posicao, musica_id: i.musica_id, tom: i.tom, capo: i.capo, observacao: i.observacao, oficial: i.oficial, apos_momento: i.apos_momento }))));
    } catch (e) {
      // Falha no meio não pode deixar uma missa clonada vazia no calendário.
      await c.from('missas').delete().eq('id', nova.id).catch(() => {});
      throw e;
    }
    return nova;
  },

  async perfis() { return ok(await (await client()).from('perfis').select('*').order('criado_em')); },
  async definirPapel(id, papel) { ok(await (await client()).from('perfis').update({ papel }).eq('id', id)); },

  /** Mudanças no repertório de uma missa (ex.: novo tom salvo por outro músico). */
  assinarMissa(id, cb) {
    let ch;
    let cancelado = false;
    client().then((c) => {
      if (cancelado) return;
      ch = c.channel('missa-' + id).on('postgres_changes', { event: '*', schema: 'public', table: 'missa_itens', filter: `missa_id=eq.${id}` }, () => cb()).subscribe();
    }).catch((e) => console.warn('Assinatura da missa falhou', e));
    return () => { cancelado = true; if (ch) sb.removeChannel(ch); };
  },

  /** Canal do Modo Palco: broadcast leve + presença de quem está conectado. */
  palco(missaId, { onEstado, onPresenca, onPedidoEstado }) {
    let ch;
    const me = auth.user?.id || 'visitante-' + uid().slice(0, 8);
    const ready = client().then((c) => {
      ch = c.channel('palco-' + missaId, { config: { broadcast: { self: false }, presence: { key: me } } });
      ch.on('broadcast', { event: 'estado' }, ({ payload }) => onEstado(payload));
      ch.on('broadcast', { event: 'pedido-estado' }, () => onPedidoEstado?.());
      ch.on('presence', { event: 'sync' }, () => onPresenca(Object.values(ch.presenceState()).map((a) => a[0])));
      return Promise.race([
        new Promise((res, rej) => ch.subscribe((st) => {
          if (st === 'SUBSCRIBED') { ch.track({ nome: auth.perfil?.nome || 'Visitante', regente: false }); res(); }
          else if (st === 'CHANNEL_ERROR' || st === 'TIMED_OUT' || st === 'CLOSED') rej(new Error('Não foi possível conectar ao Modo Palco'));
        })),
        new Promise((_, rej) => setTimeout(() => rej(new Error('Tempo esgotado ao conectar ao Modo Palco')), 8000)),
      ]);
    });
    return {
      async enviar(estado) { await ready; ch.send({ type: 'broadcast', event: 'estado', payload: estado }); },
      async anunciar(meta) { await ready; ch.track(meta); },
      async pedirEstado() { await ready; ch.send({ type: 'broadcast', event: 'pedido-estado' }); },
      sair() { ready.then(() => { if (ch) sb.removeChannel(ch); }).catch(() => {}); },
    };
  },
};

// ================================================================== LOCAL (demonstração)
const DB_KEY = 'sf:demo-db:v1';
function db() {
  try {
    const d = JSON.parse(localStorage.getItem(DB_KEY) || 'null');
    if (d) return d;
  } catch { /* recria */ }
  const seeded = seed();
  save(seeded);
  return seeded;
}
function save(d) { try { localStorage.setItem(DB_KEY, JSON.stringify(d)); } catch { /* cota */ } }
const now = () => new Date().toISOString();

const local = {
  async init() {
    try {
      const u = JSON.parse(localStorage.getItem('sf:demo-user') || 'null');
      setAuth(u, u ? { id: u.id, email: u.email, nome: u.nome, papel: 'admin' } : null);
    } catch { setAuth(null, null); }
  },
  async entrar() {
    const u = { id: 'demo-admin', email: 'voce@exemplo.com', nome: 'Você (demonstração)' };
    localStorage.setItem('sf:demo-user', JSON.stringify(u));
    setAuth(u, { ...u, papel: 'admin' });
  },
  async sair() { localStorage.removeItem('sf:demo-user'); setAuth(null, null); },
  async missas(de, ate) { return db().missas.filter((m) => m.data >= de && m.data <= ate).sort((a, b) => (a.data + (a.horario || '')).localeCompare(b.data + (b.horario || ''))); },
  async missa(id) {
    const d = db();
    const m = d.missas.find((x) => x.id === id);
    if (!m) throw new Error('Missa não encontrada');
    return { ...m, itens: d.itens.filter((i) => i.missa_id === id).sort((a, b) => a.posicao - b.posicao).map((i) => ({ ...i, musica: d.musicas.find((s) => s.id === i.musica_id) || null })) };
  },
  async salvarMissa(m) {
    const d = db();
    const { itens, ...row } = m;
    const r = { ...row, id: row.id || uid(), atualizado_em: now() };
    d.missas = d.missas.filter((x) => x.id !== r.id).concat(r);
    save(d);
    return r;
  },
  async excluirMissa(id) { const d = db(); d.missas = d.missas.filter((x) => x.id !== id); d.itens = d.itens.filter((i) => i.missa_id !== id); save(d); },
  async musicas(busca = '') {
    return casaBusca(db().musicas, busca).sort((a, b2) => a.titulo.localeCompare(b2.titulo));
  },
  async musica(id) { const s = db().musicas.find((x) => x.id === id); if (!s) throw new Error('Música não encontrada'); return s; },
  async duplicadasDe(titulo, tom, ignorarId) {
    const t = normTituloDup(titulo), k = normTomDup(tom);
    if (!t) return [];
    return db().musicas.filter((x) => x.id !== ignorarId && normTituloDup(x.titulo) === t && normTomDup(x.tom) === k);
  },
  async salvarMusica(m) {
    const dups = await this.duplicadasDe(m.titulo, m.tom, m.id);
    if (dups?.length) { const err = new Error('Já existe música com esse nome e tom no acervo'); err.duplicadas = dups; throw err; }
    const d = db();
    const r = { ...m, id: m.id || uid(), atualizado_em: now() };
    d.musicas = d.musicas.filter((x) => x.id !== r.id).concat(r);
    save(d);
    return r;
  },
  async excluirMusica(id) { const d = db(); d.musicas = d.musicas.filter((x) => x.id !== id); d.itens.forEach((i) => { if (i.musica_id === id) i.musica_id = null; }); save(d); },
  async usosDaMusica(id) {
    const d = db();
    return d.itens.filter((i) => i.musica_id === id).map((i) => ({ momento: i.momento, tom: i.tom, missa: d.missas.find((m) => m.id === i.missa_id) })).filter((u) => u.missa);
  },
  async usosEmLote() {
    const d = db();
    return d.itens.filter((i) => i.musica_id).map((i) => ({ musica_id: i.musica_id, momento: i.momento, missa: d.missas.find((m) => m.id === i.missa_id) })).filter((u) => u.missa);
  },
  // Nível de dificuldade de cada música, calculado da cifra (sem coluna no
  // banco). No modo demonstração o acervo é pequeno e o cálculo é direto.
  async niveis() {
    const mapa = {};
    for (const m of db().musicas) { const n = nivelCifra(m.conteudo); if (n) mapa[m.id] = n; }
    return mapa;
  },
  async salvarItem(it) {
    const d = db();
    const { musica, ...row } = it;
    const r = { ...row, id: row.id || uid(), atualizado_em: now() };
    d.itens = d.itens.filter((x) => x.id !== r.id).concat(r);
    save(d);
    bc().postMessage({ t: 'missa', id: r.missa_id });
    return { ...r, musica: d.musicas.find((s) => s.id === r.musica_id) || null };
  },
  async excluirItem(id) { const d = db(); const it = d.itens.find((x) => x.id === id); d.itens = d.itens.filter((x) => x.id !== id); save(d); if (it) bc().postMessage({ t: 'missa', id: it.missa_id }); },
  async momentosPersonalizados() { return [...(db().momentos || MOMENTOS_SEED)]; },
  async salvarMomento(mp) {
    const d = db();
    if (!d.momentos) d.momentos = [...MOMENTOS_SEED];
    const r = { ...mp, id: mp.id || uid() };
    d.momentos = d.momentos.filter((x) => x.id !== r.id).concat(r);
    save(d);
    return r;
  },
  async excluirMomento(id) { const d = db(); d.momentos = (d.momentos || []).filter((x) => x.id !== id); save(d); },
  async usosDoMomento(slug) { return db().itens.filter((i) => i.momento === slug).length; },
  async clonarMissa(origemId, data) {
    const o = await this.missa(origemId);
    const nova = await this.salvarMissa({ data, horario: o.horario, titulo: null, cor: null, observacoes: o.observacoes });
    const d = db();
    o.itens.forEach((i) => d.itens.push({ ...i, musica: undefined, id: uid(), missa_id: nova.id }));
    save(d);
    return nova;
  },
  async perfis() {
    return [
      { id: 'demo-admin', nome: 'Você (demonstração)', email: 'voce@exemplo.com', papel: 'admin' },
      ...(db().perfis || []),
    ];
  },
  async definirPapel(id, papel) { const d = db(); const p = (d.perfis || []).find((x) => x.id === id); if (!p) throw new Error('Músico não encontrado'); p.papel = papel; save(d); },
  assinarMissa(id, cb) {
    const h = (e) => { if (e.data?.t === 'missa' && e.data.id === id) cb(); };
    bc().addEventListener('message', h);
    return () => bc().removeEventListener('message', h);
  },
  palco(missaId, { onEstado, onPresenca, onPedidoEstado }) {
    const ch = new BroadcastChannel('sf-palco-' + missaId);
    const me = uid().slice(0, 8);
    const peers = new Map([[me, { nome: auth.perfil?.nome || 'Visitante', regente: false }]]);
    const sync = () => onPresenca([...peers.values()]);
    ch.onmessage = (e) => {
      const m = e.data;
      if (m.t === 'estado') onEstado(m.p);
      if (m.t === 'pedido-estado') onPedidoEstado?.();
      if (m.t === 'ola') { peers.set(m.id, m.meta); ch.postMessage({ t: 'aqui', id: me, meta: peers.get(me) }); sync(); }
      if (m.t === 'aqui') { peers.set(m.id, m.meta); sync(); }
      if (m.t === 'tchau') { peers.delete(m.id); sync(); }
    };
    ch.postMessage({ t: 'ola', id: me, meta: peers.get(me) });
    setTimeout(sync, 50);
    return {
      async enviar(p) { ch.postMessage({ t: 'estado', p }); },
      async anunciar(meta) { peers.set(me, meta); ch.postMessage({ t: 'aqui', id: me, meta }); sync(); },
      async pedirEstado() { ch.postMessage({ t: 'pedido-estado' }); },
      sair() { ch.postMessage({ t: 'tchau', id: me }); ch.close(); },
    };
  },
};
let _bc;
const bc = () => (_bc ||= new BroadcastChannel('sf-demo'));

// Músicas de exemplo com letras originais (substitua pelo repertório da banda).
// Momentos personalizados de exemplo (modo demonstração e semente do banco).
const MOMENTOS_SEED = [
  { id: 'demo-mom-biblia', slug: 'entrada-da-biblia', nome: 'Entrada da Bíblia', apos_momento: 'entrada', ordem: 0 },
  { id: 'demo-mom-vela', slug: 'entrada-da-vela', nome: 'Entrada da Vela', apos_momento: 'entrada', ordem: 1 },
];

function seed() {
  const hoje = isoDate();
  const d = new Date();
  const prox = addDaysISO(hoje, (7 - d.getDay()) % 7 || 7);
  const S = (titulo, autor, tom, conteudo) => ({ id: uid(), titulo, autor, tom, conteudo, atualizado_em: now() });
  const musicas = [
    S('Vem, Senhor, à tua casa', 'Exemplo do ministério', 'D', `Tom: D
Intro: D  A/C#  Bm7  G  A4  A

D            A/C#         Bm7
Vem, Senhor, à tua casa,
   G            D/F#      Em7   A4  A
reúne o povo que tu chamaste
D           A/C#        Bm7
abre as portas, acende a brasa,
  G          A7           D
somos família que tu amaste

Refrão:
G            A           F#m7   Bm7
Sagrada mesa, sagrado pão,
   Em7          A7         D   D7
um só caminho, um só coração
G            A           F#m7   Bm7
Sagrada casa de Nazaré,
  Em7        A7          D
ensina a gente a viver a fé`),
    S('Senhor, tende piedade', 'Texto litúrgico', 'G', `Tom: G
G           D/F#       Em7
Senhor, tende piedade de nós
C7M          Am7(9)     D7(4) D7
Senhor, tende piedade de nós
Em          Bm7         C7M
Cristo, tende piedade de nós
Am7         D7(4)       G
Cristo, tende piedade de nós`),
    S('Santo', 'Texto litúrgico', 'A', `Tom: A
A          E/G#       F#m7
Santo, Santo, Santo,
D7M         A/C#       Bm7    E4  E
Senhor Deus do universo
A             E/G#          F#m7
o céu e a terra proclamam a vossa glória
D       E          A
Hosana nas alturas`),
    S('Cordeiro de Deus', 'Texto litúrgico', 'Em', `Tom: Em
Em            C7M          Am7       B7
Cordeiro de Deus, que tirais o pecado do mundo,
Em      Am7    B7(4) B7  Em
tende piedade de nós
Em            C7M          Am7       B7
Cordeiro de Deus, que tirais o pecado do mundo,
Em      Am7    B7    Em
dai-nos a paz`),
    S('Pão partilhado', 'Exemplo do ministério', 'C', `Tom: C
Intro: C  G/B  Am7  F7M  G4  G

C          G/B        Am7
Na mesa simples do carpinteiro
F7M          C/E      Dm7    G4  G
o pão repartido sustenta o lar
C          G/B        Am7
também tua mesa, Senhor primeiro,
F           G7          C
nos chama de novo a partilhar`),
    S('Mãe do caminho', 'Exemplo do ministério', 'E', `Tom: E
E          B/D#       C#m7
Mãe do caminho, Mãe da estrada,
A           E/G#      F#m7    B4  B
leva a família pela tua mão
E          B/D#       C#m7
na viola simples, na madrugada,
A          B7          E
nossa canção é oração`),
  ];
  const missaProx = { id: uid(), data: prox, horario: '19:00', titulo: null, cor: null, observacoes: 'Ensaio no sábado às 16h.', atualizado_em: now() };
  const passada = { id: uid(), data: addDaysISO(prox, -21), horario: '19:00', titulo: null, cor: null, observacoes: '', atualizado_em: now() };
  const [vem, kyrie, santo, cordeiro, pao, mae] = musicas;
  const itens = [];
  const add = (m, momento, s, tom = null, capo = 0) => itens.push({ id: uid(), missa_id: m.id, momento, posicao: itens.length, musica_id: s.id, tom, capo, observacao: '' });
  add(missaProx, 'entrada', vem);
  add(missaProx, 'ato-penitencial', kyrie);
  add(missaProx, 'santo', santo);
  add(missaProx, 'cordeiro', cordeiro);
  add(missaProx, 'comunhao', pao, 'D');
  add(missaProx, 'final', mae, null, 2);
  add(passada, 'entrada', vem, 'C');
  add(passada, 'comunhao', pao);
  add(passada, 'final', mae);
  return {
    musicas,
    missas: [missaProx, passada],
    itens,
    momentos: [...MOMENTOS_SEED],
    perfis: [
      { id: 'demo-2', nome: 'Ana (violão)', email: 'ana@exemplo.com', papel: 'editor' },
      { id: 'demo-3', nome: 'Zé (viola)', email: 'ze@exemplo.com', papel: 'pendente' },
    ],
  };
}

export const store = modo === 'supabase' ? supa : local;

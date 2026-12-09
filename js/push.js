// Lembretes push das missas (Web Push via Supabase).
// O envio é feito pela Edge Function `lembrete-missa`, agendada no Supabase
// (véspera às 18h e 2h antes de cada missa). Aqui só cuidamos da inscrição
// deste aparelho: permissão, assinatura VAPID e gravação no banco.
// A chave pública VAPID vem da própria função (ela gera o par na primeira
// chamada e guarda a privada em `app_config`, sem acesso pelo cliente).

import { CONFIG } from './config.js';

const SUPABASE_ESM = 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/+esm';
const FUNCAO_URL = `${CONFIG.supabaseUrl}/functions/v1/lembrete-missa`;

let sb = null;
async function client() {
  if (sb) return sb;
  const { createClient } = await import(SUPABASE_ESM);
  sb = createClient(CONFIG.supabaseUrl, CONFIG.supabaseAnonKey, {
    auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true, flowType: 'pkce' },
  });
  return sb;
}

export const suportePush = () =>
  'serviceWorker' in navigator && 'PushManager' in window && 'Notification' in window;

export const eIOS = () => /iphone|ipad|ipod/i.test(navigator.userAgent);
export const eInstalado = () =>
  window.matchMedia('(display-mode: standalone)').matches || navigator.standalone === true;

function base64ParaUint8(base64) {
  const s = base64.replace(/-/g, '+').replace(/_/g, '/');
  const bin = atob(s + '='.repeat((4 - (s.length % 4)) % 4));
  return Uint8Array.from(bin, (c) => c.charCodeAt(0));
}

async function chavePublica() {
  const r = await fetch(`${FUNCAO_URL}?acao=chave-publica`);
  if (!r.ok) throw new Error('Não consegui buscar a chave de notificações.');
  const { publicKey } = await r.json();
  if (!publicKey) throw new Error('Chave de notificações ausente.');
  return publicKey;
}

/** Estado atual neste aparelho: { suportado, permissao, inscrito }. */
export async function estadoPush() {
  if (!suportePush()) return { suportado: false, permissao: 'default', inscrito: false };
  const reg = await navigator.serviceWorker.ready;
  const sub = await reg.pushManager.getSubscription();
  return { suportado: true, permissao: Notification.permission, inscrito: !!sub };
}

/** Pede permissão, assina o push e grava a inscrição no banco. Exige login. */
export async function ativarLembretes() {
  if (!suportePush()) throw new Error('Este aparelho ou navegador não aceita notificações push.');
  const c = await client();
  const { data: { user } } = await c.auth.getUser();
  if (!user) throw new Error('Entre com sua conta Google para ativar os lembretes.');
  const permissao = await Notification.requestPermission();
  if (permissao !== 'granted') throw new Error('Permissão de notificação negada.');
  const reg = await navigator.serviceWorker.ready;
  const publicKey = await chavePublica();
  const sub = await reg.pushManager.subscribe({
    userVisibleOnly: true,
    applicationServerKey: base64ParaUint8(publicKey),
  });
  const j = sub.toJSON();
  const { error } = await c.from('push_subscriptions').upsert({
    user_id: user.id,
    endpoint: sub.endpoint,
    p256dh: j.keys.p256dh,
    auth: j.keys.auth,
    atualizado_em: new Date().toISOString(),
  }, { onConflict: 'endpoint' });
  if (error) throw new Error(error.message);
  return true;
}

/** Cancela a inscrição neste aparelho e apaga a linha do banco. */
export async function desativarLembretes() {
  const reg = await navigator.serviceWorker.ready;
  const sub = await reg.pushManager.getSubscription();
  if (sub) {
    const c = await client();
    await c.from('push_subscriptions').delete().eq('endpoint', sub.endpoint);
    await sub.unsubscribe();
  }
  return true;
}

/** Avisa toda a banda de uma missa marcada (só editor/admin). */
export async function avisarBanda(missaId) {
  const c = await client();
  const { data: { session } } = await c.auth.getSession();
  if (!session) throw new Error('Entre com sua conta Google para avisar a banda.');
  const { data, error } = await c.functions.invoke('lembrete-missa', { body: { tipo: 'nova-missa', missa_id: missaId } });
  if (error) throw new Error(error.message);
  if (data?.erro) throw new Error(data.erro);
  return data;
}

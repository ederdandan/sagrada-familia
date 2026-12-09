// Edge Function: lembretes push das missas do Ministério de Música Sagrada Família.
//
// COMO PUBLICAR (painel do Supabase):
//   1. Edge Functions → Create a new function → nome `lembrete-missa` → colar este arquivo → Deploy.
//   2. Edge Functions → Secrets → criar `CRON_SECRET` com um valor aleatório forte
//      (o mesmo valor vai no SQL do cron; nunca mostre esse valor no chat).
//   3. Rodar supabase/migracao-push-cron.sql no SQL Editor (agendamentos:
//      véspera às 18h e checagem de hora em hora para o aviso de 2h antes).
//
// ROTAS:
//   GET  ?acao=chave-publica        → { publicKey } (pública; gera o par VAPID
//                                      na primeira chamada e guarda em app_config)
//   POST ?tipo=vespera|antes|teste → envia os lembretes (exige o header
//                                      x-cron-secret). `teste` só simula e
//                                      devolve o que seria enviado.
//
// A função usa SUPABASE_URL e SUPABASE_SERVICE_ROLE_KEY (injetadas pelo
// Supabase) e lê as missas e as inscrições push do banco.

import { createClient } from 'jsr:@supabase/supabase-js@2';
import webpush from 'npm:web-push@3.6.7';

const cors = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type, x-cron-secret',
};
const json = (obj: unknown, status = 200) =>
  new Response(JSON.stringify(obj), { status, headers: { ...cors, 'Content-Type': 'application/json' } });

const SP = -3 * 3600 * 1000; // America/Sao_Paulo, sem horário de verão
const hojeSP = (d = new Date()) => new Date(d.getTime() + SP).toISOString().slice(0, 10);
const somarDias = (iso: string, n: number) => {
  const [y, m, d] = iso.split('-').map(Number);
  return new Date(Date.UTC(y, m - 1, d + n)).toISOString().slice(0, 10);
};
const minutos = (hhmm: string) => {
  const [h, m] = (hhmm || '19:00').split(':').map(Number);
  return h * 60 + m;
};

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  const url = new URL(req.url);
  const sb = createClient(
    Deno.env.get('SUPABASE_URL')!,
    Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,
  );

  // --- Chave pública VAPID (gera o par na primeira chamada) ---
  if (url.searchParams.get('acao') === 'chave-publica') {
    const { data } = await sb.from('app_config').select('valor').eq('chave', 'vapid').maybeSingle();
    if (data?.valor) return json({ publicKey: JSON.parse(data.valor).publicKey });
    const par = webpush.generateVAPIDKeys();
    await sb.from('app_config').upsert({ chave: 'vapid', valor: JSON.stringify(par) });
    return json({ publicKey: par.publicKey });
  }

  // --- Envio (só com o segredo do agendador) ---
  const tipo = url.searchParams.get('tipo');
  if (!tipo || !['vespera', 'antes', 'teste'].includes(tipo)) {
    return json({ erro: 'Use ?tipo=vespera, ?tipo=antes ou ?tipo=teste.' }, 400);
  }
  if (req.headers.get('x-cron-secret') !== Deno.env.get('CRON_SECRET')) {
    return json({ erro: 'Não autorizado.' }, 401);
  }
  const { data: vapid } = await sb.from('app_config').select('valor').eq('chave', 'vapid').maybeSingle();
  if (!vapid?.valor) return json({ erro: 'Chaves VAPID ainda não geradas. Chame ?acao=chave-publica primeiro.' }, 500);
  const chaves = JSON.parse(vapid.valor);
  webpush.setVapidDetails('mailto:catequeseemcancao@gmail.com', chaves.publicKey, chaves.privateKey);

  const hoje = hojeSP();
  const agoraMin = (new Date(Date.now() + SP).getUTCHours() * 60) + new Date(Date.now() + SP).getUTCMinutes();

  // Missas-alvo do disparo.
  let alvos: { id: string; data: string; horario: string | null; titulo: string | null }[] = [];
  if (tipo === 'vespera' || tipo === 'teste') {
    const amanha = somarDias(hoje, 1);
    const { data } = await sb.from('missas').select('id,data,horario,titulo').eq('data', amanha).order('horario');
    if (tipo === 'vespera') alvos = data ?? [];
    else alvos = data ?? [];
  }
  if (tipo === 'antes') {
    const { data } = await sb.from('missas').select('id,data,horario,titulo').eq('data', hoje);
    alvos = (data ?? []).filter((m) => {
      const falta = minutos(m.horario) - agoraMin;
      return falta > 0 && falta <= 120;
    });
  }

  const { data: inscricoes } = await sb.from('push_subscriptions').select('endpoint,p256dh,auth');
  const resumo = { tipo, missas: alvos.map((m) => ({ data: m.data, horario: m.horario, titulo: m.titulo })), inscricoes: inscricoes?.length ?? 0 };
  if (tipo === 'teste') return json({ ...resumo, enviados: 0, simulacao: true });

  let enviados = 0;
  for (const missa of alvos) {
    // Deduplicação: uma linha por (missa, tipo); se já existe, pula.
    const { error: dup } = await sb.from('push_envios').insert({ missa_id: missa.id, tipo });
    if (dup) continue;
    const titulo = tipo === 'vespera' ? 'Amanhã tem missa' : 'Missa daqui a pouco';
    const corpo = `${missa.titulo || 'Missa'} — ${missa.horario ? `às ${missa.horario.slice(0, 5)}` : 'ver horário'} · Toque para ver o repertório.`;
    const carga = JSON.stringify({ title: titulo, body: corpo, url: `/#/missa/${missa.id}` });
    for (const ins of inscricoes ?? []) {
      try {
        await webpush.sendNotification({ endpoint: ins.endpoint, keys: { p256dh: ins.p256dh, auth: ins.auth } }, carga);
        enviados++;
      } catch (e) {
        // Inscrição expirada ou inválida (410/404): apaga para não tentar de novo.
        if (e?.statusCode === 410 || e?.statusCode === 404) {
          await sb.from('push_subscriptions').delete().eq('endpoint', ins.endpoint);
        }
      }
    }
  }
  return json({ ...resumo, enviados });
});

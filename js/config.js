// Configuração pública do app.
// A chave "anon" do Supabase é pública por natureza: quem protege os dados são as
// políticas RLS do arquivo supabase/schema.sql. NUNCA coloque aqui a chave "service_role".
//
// Enquanto os valores abaixo forem os de exemplo, o app roda em MODO DEMONSTRAÇÃO:
// tudo fica salvo só neste aparelho e o login é simulado.

export const CONFIG = {
  supabaseUrl: 'https://SEU-PROJETO.supabase.co',
  supabaseAnonKey: 'SUA-CHAVE-ANON-PUBLICA',

  // Mesma fonte de leituras usada em ederdandan.github.io/liturgia-do-dia
  liturgiaApi: 'https://liturgia.up.railway.app/v2/',

  // Histórico consultável no acervo (meses)
  mesesHistorico: 12,
};

export const SUPABASE_PRONTO =
  /^https:\/\/[a-z0-9-]+\.supabase\.co$/.test(CONFIG.supabaseUrl) &&
  !CONFIG.supabaseUrl.includes('SEU-PROJETO') &&
  CONFIG.supabaseAnonKey.length > 30;

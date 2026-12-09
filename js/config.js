// Configuração pública do app.
// A chave "anon" do Supabase é pública por natureza: quem protege os dados são as
// políticas RLS do arquivo supabase/schema.sql. NUNCA coloque aqui a chave "service_role".
//
// Enquanto os valores abaixo forem os de exemplo, o app roda em MODO DEMONSTRAÇÃO:
// tudo fica salvo só neste aparelho e o login é simulado.

export const CONFIG = {
  supabaseUrl: 'https://dserlvoczufaiiapixst.supabase.co',
  supabaseAnonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRzZXJsdm9jenVmYWlpYXBpeHN0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTY4MjU0MTUsImV4cCI6MjExMjQwMTQxNX0.ZSDA-yE-LpEraQjwNgvWY5FWXSpQHlKxYz54lqdVFdE',

  // Mesma fonte de leituras usada em ederdandan.github.io/liturgia-do-dia
  liturgiaApi: 'https://liturgia.up.railway.app/v2/',

  // Histórico consultável no acervo (meses)
  mesesHistorico: 12,
};

export const SUPABASE_PRONTO =
  /^https:\/\/[a-z0-9-]+\.supabase\.co$/.test(CONFIG.supabaseUrl) &&
  !CONFIG.supabaseUrl.includes('SEU-PROJETO') &&
  CONFIG.supabaseAnonKey.length > 30;

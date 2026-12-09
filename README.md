# Ministério de Música Sagrada Família — PWA

Aplicativo web estático (sem servidor, custo zero) para a banda: missas do mês com a liturgia do dia, cifras com transposição, diagramas de violão e viola caipira (Cebolão Mi), importação de PDF com OCR, exportação em PDF A4 e Modo Palco sincronizado.

Funciona logo de cara em **modo demonstração** (dados só no aparelho). Para a banda inteira compartilhar o repertório, siga os passos abaixo. Leva uns 20 minutos.

## Estrutura

```
index.html              casca do app
manifest.webmanifest    PWA (ícones, nome, atalhos)
sw.js                   service worker (offline-first)
css/app.css             identidade visual, 3 modos de tela, cores litúrgicas
js/config.js            ← ÚNICO arquivo a editar (URL e chave anon do Supabase)
js/app.js               roteador e telas
js/liturgy.js           calendário litúrgico local + API de leituras + rubricas
js/music.js             reconhecimento de acordes, transposição, renderização da cifra
js/instruments.js       digitações (violão/viola), diagramas SVG, som (Web Audio)
js/store.js             dados: Supabase ou modo demonstração
js/pdf.js               importação (PDF.js + Tesseract) e exportação (jsPDF)
js/fx.js                rosácea de vitral em WebGL (three.js) + GSAP
supabase/schema.sql     tabelas, gatilhos e políticas RLS
assets/                 logotipo (máscaras) e ícones
```

Bibliotecas, todas no navegador e via CDN (versões fixas, guardadas em cache pelo service worker): GSAP, three.js, supabase-js, PDF.js, Tesseract.js e jsPDF.

## 1. Publicar no GitHub Pages

1. Crie um repositório, por exemplo `ederdandan/ministerio-musica`, e envie todos os arquivos desta pasta (inclusive o `.nojekyll`).
2. Em **Settings → Pages**, escolha *Deploy from a branch*, branch `main`, pasta `/ (root)`.
3. O site fica em `https://ederdandan.github.io/ministerio-musica/`. Todos os caminhos são relativos, então funciona em qualquer subpasta ou domínio.

Para testar no computador: `python3 -m http.server 8080` dentro da pasta e abra `http://localhost:8080`.

## 2. Supabase (dados, login e tempo real — plano gratuito)

1. Crie uma conta em supabase.com → **New project** (região São Paulo).
2. **SQL Editor → New query**: cole o conteúdo de `supabase/schema.sql` e clique em **Run**.
3. **Project Settings → API**: copie a *Project URL* e a chave *anon public* para `js/config.js`.
   - A chave anon é pública por natureza; quem protege os dados são as políticas RLS.
   - Nunca use a chave `service_role` no site.
4. **Authentication → URL Configuration**:
   - *Site URL*: `https://ederdandan.github.io/ministerio-musica/`
   - *Redirect URLs*: adicione a mesma URL (e `http://localhost:8080/` se for testar localmente).

## 3. Login com Google

1. No Google Cloud Console (console.cloud.google.com), crie um projeto → **APIs e serviços → Tela de consentimento OAuth** (tipo *Externo*, nome do app, seu e-mail).
2. **Credenciais → Criar credenciais → ID do cliente OAuth → Aplicativo da Web**.
   - *Origens JavaScript autorizadas*: `https://ederdandan.github.io`
   - *URIs de redirecionamento autorizados*: `https://SEU-PROJETO.supabase.co/auth/v1/callback`
3. Copie *Client ID* e *Client secret* para o Supabase em **Authentication → Providers → Google** e ative.
4. **Entre você primeiro**: a primeira conta vira administradora automaticamente. As seguintes ficam *pendentes* até você aprovar em **Conta → Aprovar músicos**.

## 4. Cloudflare (opcional)

O GitHub Pages já entrega HTTPS e CDN de graça. A Cloudflare só faz sentido se vocês quiserem um domínio próprio (ex.: `musica.suaparoquia.org`):

- Aponte o DNS do domínio para o GitHub Pages pela Cloudflare (registro CNAME para `ederdandan.github.io`, proxy ligado) e configure o domínio em **Settings → Pages → Custom domain**.
- Atualize *Site URL* e *Redirect URLs* no Supabase e as origens no Google.
- **Não** coloque o site inteiro atrás do Cloudflare Access: isso bloquearia os visitantes, que devem ler sem login. A proteção de edição já é feita pelo login Google + RLS.
- Para migrar no futuro para Cloudflare Pages, basta conectar o mesmo repositório (sem etapa de build, diretório de saída `/`).

## Como usar

- **Visitante**: vê missas, leituras e cifras, muda o tom só no próprio aparelho, ouve e vê os acordes, baixa o PDF.
- **Músico aprovado**: toca num dia do calendário para marcar missa, adiciona cantos em cada momento, importa PDFs, salva o tom **para a banda** (aparece na hora nos outros aparelhos) e rege o Modo Palco.
- **Modo Palco**: quem toca em *Reger* passa a comandar música, tom e rolagem de todos os aparelhos conectados. Qualquer um pode sair e voltar com *Seguir regência*.
- **Offline**: abra a missa e a aba *Leituras* uma vez com internet antes de ir para a igreja; depois tudo fica guardado no aparelho.

## Limites do plano gratuito (folgados para uma banda)

Cifras em texto ocupam poucos KB cada, então o banco gratuito comporta milhares de músicas, e o Realtime gratuito atende com folga os aparelhos de uma banda. Confira os números atuais em supabase.com/pricing. Atenção: projetos gratuitos parados por cerca de uma semana entram em pausa; basta abrir o painel do Supabase para reativar.

## Atualizações

Ao alterar arquivos, aumente `VERSAO` em `sw.js` para os celulares baixarem a nova versão.

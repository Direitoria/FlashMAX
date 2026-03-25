# FlashMAX — Guia de Deploy
## Tempo estimado: 20 minutos

---

## PASSO 1 — Criar projeto no Supabase (gratuito)

1. Acesse https://supabase.com e clique em **Start your project**
2. Faça login com GitHub ou Google
3. Clique em **New project**
4. Escolha um nome (ex: flashmax), senha e região (South America - São Paulo)
5. Aguarde ~2 minutos para o projeto inicializar

---

## PASSO 2 — Criar as tabelas

1. No painel do projeto, clique em **SQL Editor** (menu esquerdo)
2. Clique em **New query**
3. Cole TODO o conteúdo do arquivo `schema.sql`
4. Clique em **Run** (ou Ctrl+Enter)
5. Você verá "Success" — as tabelas foram criadas!

---

## PASSO 3 — Ativar login com Google

1. No painel Supabase, vá em **Authentication → Providers**
2. Clique em **Google** e ative o toggle
3. Você vai precisar de um Client ID e Secret do Google:
   - Acesse https://console.cloud.google.com
   - Crie um projeto → APIs & Services → Credentials
   - Crie "OAuth 2.0 Client ID" (tipo: Web application)
   - Em "Authorized redirect URIs" adicione:
     `https://SEU_PROJETO.supabase.co/auth/v1/callback`
   - Cole o Client ID e Secret no Supabase
4. Salve

---

## PASSO 4 — Pegar as credenciais do Supabase

1. No painel, vá em **Settings → API**
2. Copie:
   - **Project URL** (ex: https://xyzxyz.supabase.co)
   - **anon public** key (começa com eyJ...)

---

## PASSO 5 — Configurar o index.html

Abra o arquivo `index.html` e encontre estas duas linhas (linha ~270):

```javascript
const SUPABASE_URL  = 'COLE_SUA_URL_AQUI';
const SUPABASE_ANON = 'COLE_SUA_ANON_KEY_AQUI';
```

Substitua pelos valores copiados no Passo 4:

```javascript
const SUPABASE_URL  = 'https://xyzxyz.supabase.co';
const SUPABASE_ANON = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
```

---

## PASSO 6 — Publicar no Netlify (gratuito, link público)

### Opção A — Arrasta e solta (mais fácil):
1. Acesse https://netlify.com e faça login
2. Vá em **Sites** e arraste a PASTA `flashmax-supabase` para a área de deploy
3. Em segundos você terá um link tipo: `https://flashmax-abc123.netlify.app`

### Opção B — Via GitHub (recomendado para atualizações fáceis):
1. Suba a pasta para um repositório GitHub
2. No Netlify: **New site → Import from Git**
3. Conecte o repositório
4. Qualquer push no GitHub atualiza o site automaticamente

---

## PASSO 7 — Configurar domínio do Supabase Auth

1. Copie o link do Netlify (ex: `https://flashmax-abc123.netlify.app`)
2. No Supabase: **Authentication → URL Configuration**
3. Em **Site URL**, cole o link do Netlify
4. Em **Redirect URLs**, adicione o mesmo link
5. Salve

---

## Pronto! ✅

Seu app está no ar. Compartilhe o link com seus alunos.
Cada um cria sua conta e os dados ficam salvos na nuvem.

---

## Dúvidas frequentes

**Os dados somem se o aluno limpar o cache?**
Não! Com Supabase, tudo fica na nuvem.

**Tem limite de usuários no plano gratuito?**
O plano gratuito do Supabase suporta 50.000 usuários ativos/mês e 500MB de banco — mais que suficiente para começar.

**Como integrar com Brevo?**
Quando um usuário se cadastra, o Supabase pode disparar um webhook. Conecte via Make.com: Trigger (Supabase webhook) → Action (Brevo: adicionar contato à lista).

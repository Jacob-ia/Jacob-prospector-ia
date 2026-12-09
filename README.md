# JACOB AI PROSPECTOR – UP MASTER

MVP inicial da plataforma de prospecção comercial com IA.

## Stack
- Next.js App Router + TypeScript
- Tailwind CSS 4
- Supabase Auth + PostgreSQL
- Vercel para hospedagem

## Começar localmente
1. Instale Node.js 20.9+.
2. Execute `npm install`.
3. Copie `.env.example` para `.env.local` e preencha as credenciais do Supabase.
4. Execute `npm run dev` e abra `http://localhost:3000`.

## Banco de dados
A migração inicial está em `supabase/migrations/0001_initial_schema.sql`. Revise e aplique no projeto Supabase escolhido antes de conectar o app.

## Segurança e operação
- Nunca versione `.env.local`, tokens ou chaves secretas.
- O painel contém dados demonstrativos até integrar as fontes reais.
- Não trate ausência de link em rede social como prova de ausência de site.
- Use fontes públicas/autorizadas, respeite LGPD, termos dos canais, limites e opt-out.
- Mensagens devem permanecer em rascunho até aprovação humana.
- O agente deve encaminhar pedidos de preço, orçamento ou fechamento para atendimento humano.

## Próximas etapas
1. Conectar autenticação e banco Supabase.
2. Trocar os dados de demonstração por consultas reais ao CRM.
3. Implementar pesquisa/validação de empresas via fontes autorizadas.
4. Criar fluxo de qualificação e geração de rascunhos com IA.
5. Adicionar integrações de mensagens somente após aprovação e configuração das APIs oficiais.

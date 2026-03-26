#!/bin/bash

###############################################################################
#                    GENERATE-CLAUDE-MD — Criar CLAUDE.md
#
# Uso: ./GENERATE-CLAUDE-MD.sh [caminho-do-PRD]
# Gera CLAUDE.md automático baseado no PRD
#
###############################################################################

set -e

# Cores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}🚀 Gerando CLAUDE.md automaticamente...${NC}"
echo ""

# Validar que estamos em um projeto
PRD_PATH="docs/PRD.md"
if [ ! -f "$PRD_PATH" ]; then
    echo -e "${RED}❌ Erro: PRD.md não encontrado em docs/PRD.md${NC}"
    echo "Use: ./GENERATE-CLAUDE-MD.sh no root do seu projeto"
    exit 1
fi

# Extrair nome do projeto (primeira linha H1 do PRD)
PROJECT_NAME=$(grep "^# " "$PRD_PATH" | head -1 | sed 's/^# //')

if [ -z "$PROJECT_NAME" ]; then
    PROJECT_NAME="Novo Projeto"
fi

# Gerar CLAUDE.md
cat > CLAUDE.md << 'EOFMD'
# CLAUDE.md — Instruções do Projeto

**Leia este arquivo ANTES de cada sessão de trabalho.**

---

## 📖 Documentação Principal

- **PRD Completo:** `docs/PRD.md` — Especificação técnica e funcional
- **Plano de Execução:** `docs/PLANO-EXECUCAO.md` — Sprints e tasks
- **Progresso:** Seção "PROGRESSO" abaixo neste arquivo

---

## 🔧 PROTOCOLO DE EXECUÇÃO OBRIGATÓRIO

**ANTES de implementar QUALQUER coisa:**

1. ✅ Leia este CLAUDE.md por completo
2. ✅ Leia o PRD.md
3. ✅ Leia o prompt atual (da task que vai trabalhar)
4. ✅ Faça breakdown: **Epic → Story → Task**
   - Epic = Funcionalidade macro (ex: "Sistema de Login")
   - Story = Valor para usuário (ex: "Como admin, quero fazer login com email/senha")
   - Task = Unidade técnica máximo 4 horas (ex: "Criar tela de login")
5. ✅ Para cada Task defina:
   - Qual skill usar
   - Critério de conclusão (está pronto quando...)
   - Dependências (o que precisa estar pronto antes)
6. ✅ **Apresente o breakdown para aprovação ANTES de codar**
7. ✅ Carregue o SKILL.md ANTES de começar (ex: `~/.claude/skills/test-driven-development.md`)
8. ✅ Informe progresso ao concluir cada Epic

---

## 🎯 Skills por Domínio

| Domínio | Skill | Quando Usar |
|---------|-------|-------------|
| **Autenticação/Segurança** | `~/.claude/skills/owasp-security.md` | ANTES de qualquer código de login/senha |
| **Secrets/Variáveis** | `~/.claude/skills/varlock.md` | ANTES de usar variáveis sensíveis |
| **Testes** | `~/.claude/skills/test-driven-development.md` | ANTES de qualquer feature nova |
| **Debugging** | `~/.claude/skills/systematic-debugging.md` | Ao encontrar qualquer bug |
| **Arquitetura** | `~/.claude/skills/software-architecture.md` | Ao iniciar cada sprint |
| **Testes UI** | `~/.claude/skills/webapp-testing.md` | Para testes E2E com Playwright |
| **Finalizar** | `~/.claude/skills/finishing-a-development-branch.md` | ANTES de marcar feature como pronta |

---

## 📋 Regras Técnicas Absolutas

### TypeScript
- ❌ Nunca use `any`
- ✅ Sempre tipar explicitamente
- ✅ Erros TS devem ser resolvidos (não ignorados)

### Banco de Dados
- ❌ Nunca escrever SQL direto
- ✅ Sempre usar Prisma
- ✅ Sempre com variáveis parametrizadas
- ✅ Migrations para mudanças no schema

### Segurança
- ❌ Nunca comitar .env.local
- ❌ Nunca password em logs
- ✅ Sempre bcrypt para senhas (salt >= 12)
- ✅ Rate limiting em endpoints auth
- ✅ Validação Zod no backend E frontend

### Multi-tenant (se aplicável)
- ❌ Nunca confiar no client para workspaceId
- ✅ SEMPRE da sessão: `session.user.workspaceId`
- ✅ SEMPRE filtrar queries: `WHERE workspaceId = $1`

### Formulários
- ✅ React Hook Form + Zod
- ✅ Validação em tempo real (frontend)
- ✅ Validação no server (backend)
- ✅ Mensagens de erro amigáveis

### APIs
- ✅ Status HTTP corretos (200, 201, 400, 401, 403, 500)
- ✅ Erro sempre com mensagem: `{ error: "descrição clara" }`
- ✅ Sucesso sempre com dados: `{ data: {...}, success: true }`
- ✅ Paginação em listagens: `{ data: [...], total, page, limit }`

---

## 📂 Estrutura de Pastas

```
projeto/
├── docs/
│   ├── PRD.md                  ← Especificação completa
│   ├── PLANO-EXECUCAO.md       ← Sprints e tasks
│   └── CLAUDE.md               ← Este arquivo
│
├── src/
│   ├── app/                    ← Next.js app router
│   │   ├── (auth)/             ← Rotas públicas de auth
│   │   ├── (dashboard)/        ← Rotas privadas
│   │   └── api/                ← Rotas API
│   │
│   ├── components/             ← Componentes React reutilizáveis
│   │   ├── ui/                 ← shadcn/ui (não editar)
│   │   ├── form/               ← Formulários
│   │   └── layout/             ← Layouts
│   │
│   ├── lib/                    ← Utilitários
│   │   ├── db.ts               ← Prisma client
│   │   ├── auth.ts             ← NextAuth
│   │   └── utils.ts            ← Helpers
│   │
│   └── prisma/
│       ├── schema.prisma       ← Schema do banco
│       └── seed.ts             ← Dados iniciais
│
├── public/                     ← Assets estáticos
├── tests/                      ← Testes (Playwright)
├── .env.local                  ← Variáveis de ambiente (NÃO commitar)
├── package.json
├── tsconfig.json
├── next.config.js
└── README.md
```

---

## 🚫 O Que NUNCA Fazer

- ❌ Implementar sem fazer breakdown Epic→Story→Task ANTES
- ❌ Commitar .env.local
- ❌ Usar `any` em TypeScript
- ❌ SQL direto (sempre Prisma)
- ❌ Password ou secrets em logs
- ❌ Avançar para próximo sprint sem validar anterior
- ❌ Deletar sem backup (usar soft delete)

---

## ✅ PROGRESSO DO PROJETO

### 🔵 PENDENTE

- [ ] Epic 1: [Nome]
- [ ] Epic 2: [Nome]
- [ ] Epic 3: [Nome]
- [ ] ...

### 🟡 EM ANDAMENTO

(Vazio inicialmente — atualizar conforme inicia cada epic)

### 🟢 CONCLUÍDO

(Vazio inicialmente — atualizar conforme conclui cada epic)

---

## 📞 REFERÊNCIAS RÁPIDAS

**Como fazer X?**
- Autenticação? → Leia `~/.claude/skills/owasp-security.md`
- Testes? → Leia `~/.claude/skills/test-driven-development.md`
- Debugar? → Leia `~/.claude/skills/systematic-debugging.md`
- Finalizar feature? → Leia `~/.claude/skills/finishing-a-development-branch.md`

**Como verificar Y?**
- Build funciona? → `npm run build`
- Linter passa? → `npm run lint`
- Testes passam? → `npm run test`
- Banco sincronizado? → `npx prisma db push`

---

**Criado:** $(date '+%Y-%m-%d')
**Próxima atualização:** Após cada epic concluído

🚀 Está tudo claro? Comece no PASSO 1 do PLANO-EXECUCAO.md

EOFMD

echo -e "${GREEN}✅ CLAUDE.md gerado com sucesso!${NC}"
echo ""
echo -e "${BLUE}📝 Arquivo criado: CLAUDE.md${NC}"
echo ""
echo -e "${YELLOW}⚠️  IMPORTANTE:${NC}"
echo "1. Abra CLAUDE.md e atualize a seção 'PROGRESSO'"
echo "2. Adicione as epics do seu PLANO-EXECUCAO.md"
echo "3. Releia após cada atualização do plano"
echo ""
echo -e "${GREEN}✨ Pronto! Você tem memória do projeto configurada.${NC}"

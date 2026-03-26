# 🚀 PLAYBOOK CHALK INTEGRADO
## Fluxo Completo: Do Brainstorm ao Deploy

> **O que é este documento?**
>
> Integração do Sistema de Templates de Projetos com o Playbook Chalk.
> Cobre do PASSO 1 (copiar template) até o deploy em produção.
>
> **Para quem?** Agência Chalk — qualquer projeto web.

---

## 🎯 VISÃO GERAL DO FLUXO COMPLETO

```
TEMPLATE               PLAYBOOK CHALK
(Organização)         (Implementação)

    ↓                      ↓
PASSO 1:              FASE 0:
Copiar Template       Preparar Ambiente
                      (2-3 horas, feito UMA VEZ)
    ↓
PASSO 2-5:            FASE 1-2:
Brainstorm →          Brainstorm + Setup
PRD → Plano           (2-8 horas)
    ↓
PASSO 6:              FASES 3-N:
Executar Projeto      Desenvolvimento por Sprints
                      (variável, depende do projeto)
    ↓
                      FASE QA:
                      Testes Completos
                      (1-3 dias)
    ↓
                      FASE DEPLOY:
                      Publicação na Internet
                      (2-4 horas)
```

---

## 📋 FICHA DO PROJETO
**Preencha ANTES de qualquer coisa**

```
NOME DO PROJETO:     [ ex: Chalk Booking, Chalk Analytics ]
CLIENTE:             [ nome ou "Chalk Interno" ]
OBJETIVO EM 1 FRASE: [ ex: "Sistema de agendamento para salões" ]
TIPO DE SISTEMA:     [ SaaS / Ferramenta Interna / E-commerce / Dashboard / API / Outro ]
PRAZO ESTIMADO:      [ ex: 3 semanas ]
RESPONSÁVEL:         [ quem vai acompanhar ]
DATA DE INÍCIO:      [ dd/mm/aaaa ]
```

---

# ✅ ANTES DE COMEÇAR QUALQUER COISA

**Se é seu PRIMEIRO projeto Chalk, execute:**

```bash
# FASE 0 do Playbook — Preparar Ambiente
# Isto é feito UMA VEZ no seu Mac

# Abra o arquivo: PLAYBOOK CHALK/Fase 0 — PREPARAÇÃO DO AMBIENTE
# Siga até PASSO 0.8 (Agent Teams)

# Após completar:
brew --version        # ✅ Deve funcionar
node --version        # ✅ v20.x.x
psql --version        # ✅ PostgreSQL 16
redis-cli ping        # ✅ PONG
claude --version      # ✅ número de versão
ls ~/.claude/skills/  # ✅ 7 arquivos
```

**Se já completou FASE 0 antes, pule para PASSO 1 abaixo.**

---

# 🚀 PASSO 1 — COPIAR O TEMPLATE
**Tempo: 2-5 minutos**

```bash
# Opção A — AUTOMATIZADO (Recomendado)
bash /Users/robsonjosesoares/Projects/public/skills/INIT-NEW-PROJECT.sh

# O script vai:
# ✅ Pedir nome, descrição, complexidade, stack
# ✅ Copiar tudo
# ✅ Criar PROJECT-INIT.md com próximos passos
```

**OU Opção B — MANUAL:**

```bash
cd /Users/robsonjosesoares/Projects/public
cp -r skills [NOME-DO-PROJETO]
cd [NOME-DO-PROJETO]
```

---

# 🧠 PASSOS 2-5 — BRAINSTORM + PRD + PLANEJAMENTO
**Tempo: 2-4 horas**

Agora execute os PASSOS 2-5 do arquivo **BOOTSTRAP.md** no seu novo projeto:

1. **PASSO 2:** Brainstorm
   - Arquivo: BOOTSTRAP.md na raiz do seu projeto
   - Use a skill `project-brainstorm`
   - Resultado: brainstorm-resultado.md

2. **PASSO 3:** Decidir Claude ou Antigravity
   - Se simples → CLAUDE-SKILLS
   - Se complexo → ANTIGRAVITY-SKILLS

3. **PASSO 4:** Gerar PRD
   - Use a skill `prd-writer`
   - Resultado: PRD.md

4. **PASSO 5:** Planejar Execução
   - Use a skill `project-kickstarter`
   - Resultado: PLANO-EXECUCAO.md + CLAUDE.md

**Após completar, você tem:**
- ✅ PRD estruturado
- ✅ CLAUDE.md (memória do projeto)
- ✅ Plano de execução com Sprints
- ✅ Skills mapeadas

---

# 💻 PASSO 6 — SETUP INICIAL DO PROJETO
**Tempo: 1-2 horas**

Agora siga o **PLAYBOOK CHALK / FASE 2 — SETUP DO PROJETO:**

1. **Crie o projeto Next.js:**
   ```bash
   npx create-next-app@latest . \
     --typescript \
     --tailwind \
     --eslint \
     --app \
     --src-dir \
     --import-alias "@/*"
   ```

2. **Instale dependências universais:**
   - shadcn/ui components
   - Prisma + PostgreSQL
   - NextAuth
   - React Hook Form
   - TanStack React Query
   - Resend (email)
   - Playwright (testes)

3. **Configure .env.local com as variáveis:**
   - DATABASE_URL
   - AUTH_SECRET
   - REDIS_URL
   - RESEND_API_KEY
   - Variáveis específicas do seu projeto

4. **Teste o setup:**
   ```bash
   npm run dev
   # Acesse http://localhost:3000
   ```

**Resultado esperado:**
- ✅ App rodando em localhost:3000
- ✅ Banco conectado
- ✅ Redis funcionando

---

# 🎯 PASSO 7 — CRIAR O CLAUDE.MD
**Tempo: 30-45 minutos**

Siga o **PLAYBOOK CHALK / FASE 3 — CRIANDO O CLAUDE.MD:**

Este arquivo é **crítico**. É a memória do Claude em cada sessão de trabalho.

Ele deve incluir:
- ✅ Sobre o projeto (nome, objetivo, stack)
- ✅ Protocolo de execução obrigatório
- ✅ Skills por domínio
- ✅ Regras técnicas absolutas
- ✅ Estrutura de pastas
- ✅ Progresso (checklists dos sprints)

**Após criar:** Você tem um projeto 100% documentado e pronto para desenvolvimento.

---

# 🔄 PASSOS 8+ — DESENVOLVIMENTO POR SPRINTS
**Tempo: Variável (depende do projeto)**

Para cada sprint, siga **PLAYBOOK CHALK / FASES 4 A N:**

### Estrutura de Cada Sprint:

1. **Ler contexto:**
   - Ler CLAUDE.md
   - Ler PRD
   - Ler PLANO-EXECUCAO.md

2. **Definir trabalho:**
   - Breakdown Epic → Story → Task
   - Mapear skills
   - Apresentar para aprovação

3. **Implementar:**
   - Usar skills do ~/.claude/skills/
   - Escrever testes junto (nunca depois)
   - Manter CLAUDE.md atualizado

4. **Validar:**
   - Testes passando?
   - Código seguro (owasp-security)?
   - Funcionando no navegador?

5. **Próximo sprint:**
   - Repetir

---

## 📚 TEMPLATES PARA CADA TIPO DE EPIC

O PLAYBOOK Chalk tem templates prontos para:

- ✅ Sistema de Autenticação
- ✅ CRUD Genérico
- ✅ Dashboard com Métricas
- ✅ Sistema de Notificações
- ✅ Integrações Externas

**Localize na seção:** "TEMPLATES DE ÉPICAS COMUNS" no Playbook

---

# ✅ FASE QA — GARANTIA DE QUALIDADE
**Tempo: 1-3 dias**

Quando todos os sprints estiverem prontos, execute **PLAYBOOK CHALK / FASE DE QA:**

1. **Testes de Segurança** (PRIORIDADE MÁXIMA)
   - Autenticação funciona?
   - Autorização protege dados?
   - Inputs tratados corretamente?

2. **Testes de Interface (Playwright)**
   - Fluxos principais funcionam?
   - Estados especiais tratados?
   - Responsivo em mobile?

3. **Checklist Manual de UX**
   - Performance aceitável?
   - Mensagens de erro amigáveis?
   - Confirmação para ações irreversíveis?

4. **Auditoria Final de Segurança**
   - Senhas com bcrypt?
   - Rate limiting ativo?
   - Nenhum secret hardcoded?

5. **Build de Produção**
   ```bash
   npm run build
   ```
   ✅ Esperado: build completo sem erros

**Resultado:** App pronto para deploy.

---

# 🚀 FASE DEPLOY — PUBLICANDO NA INTERNET
**Tempo: 2-4 horas**

Siga **PLAYBOOK CHALK / FASE DE DEPLOY:**

1. **Contas nos serviços:**
   - Railway (PostgreSQL + Redis em produção)
   - Vercel (hospedagem do app)
   - Resend (emails em produção)

2. **Preparação:**
   - Headers de segurança configurados
   - Variáveis de ambiente mapeadas
   - Migrations prontas

3. **Deploy:**
   - Push para GitHub
   - Conectar na Vercel
   - Configurar environment variables
   - Primeiro deploy

4. **Smoke Tests:**
   - App abre?
   - Login funciona?
   - Funcionalidades principais funcionam?

**Resultado:** App publicado em produção com HTTPS.

---

## 🎬 SUMÁRIO — Tempos por Tipo de Projeto

| Tipo de Projeto | PASSO 1-5 | PASSO 6-7 | Sprints | QA | Deploy | TOTAL |
|-----------------|-----------|-----------|---------|----|---------|----|
| Landing + admin simples | 2h | 1h | 5-7d | 1d | 4h | ~1 semana |
| App CRUD + auth | 2h | 1h | 10-14d | 1-2d | 4h | ~2 semanas |
| SaaS multi-tenant | 3h | 2h | 15-25d | 2-3d | 4h | ~3-4 semanas |
| Plataforma complexa | 3h | 2h | 25-40d | 3-5d | 4h | ~5-6 semanas |

> ⚠️ Tempos assumem **Claude Code como executor principal**.

---

## 📖 COMO USAR ESTE DOCUMENTO

### Primeiro projeto?
1. Leia este documento inteiro (5 minutos)
2. Execute PLAYBOOK/FASE 0
3. Siga PASSO 1-7 acima
4. Para cada sprint, consulte templates do PLAYBOOK

### Novo projeto na Chalk?
1. Execute o script INIT-NEW-PROJECT.sh
2. Siga PASSOS 2-7 acima
3. Consulte PLAYBOOK para cada fase

### Retomando desenvolvimento?
1. Abra CLAUDE.md no projeto
2. Leia a seção "Progresso"
3. Continue no passo indicado

---

## 🔗 REFERÊNCIA RÁPIDA — Arquivos Importantes

| Arquivo | O que é | Quando usar |
|---------|---------|-------------|
| **PLAYBOOK-CHALK-INTEGRADO.md** | Este documento | Sempre, para navegar o fluxo completo |
| **BOOTSTRAP.md** | Passos 2-5 | Para copiar, brainstorm, PRD, plano |
| **PLAYBOOK CHALK** (completo) | Todas as fases detalhadas | Para profundidade em cada etapa |
| **CLAUDE.md** (no seu projeto) | Memória do projeto | Leia antes de TODA sessão de trabalho |
| **PRD.md** (no seu projeto) | Especificação completa | Referência sempre que tiver dúvida |
| **PLANO-EXECUCAO.md** (no seu projeto) | Sprints + breakdown | Para saber qual sprint executar |

---

## ✅ CHECKLIST FINAL — Projeto Completo

- [ ] FASE 0: Ambiente preparado (Mac com todas as ferramentas)
- [ ] PASSO 1: Template copiado
- [ ] PASSOS 2-5: Brainstorm, PRD, Plano completos
- [ ] PASSO 6: Setup do Next.js funcionando
- [ ] PASSO 7: CLAUDE.md criado e atualizado
- [ ] Sprints: Cada sprint validado conforme concluído
- [ ] QA: Todos os testes passando
- [ ] Deploy: App publicado em produção
- [ ] Smoke Tests: Funcionalidades principais validadas em produção

**Quando todos os checkboxes tiverem ✅:**
Projeto está pronto para o cliente!

---

## 💡 DICAS PRO

1. **NUNCA pule o brainstorm**
   - Custa 30-60 minutos agora
   - Economiza horas depois

2. **CLAUDE.md é sua bíblia**
   - Leia antes de toda sessão
   - Atualize após cada grande decisão

3. **Um sprint de cada vez**
   - Validar e passar antes de começar o próximo
   - Evita acumular problemas

4. **Segurança SEMPRE**
   - Leia owasp-security.md antes de qualquer API
   - varlock.md antes de qualquer secret

5. **Testes primeiro**
   - Test-driven-development: escreva o teste antes do código
   - Economiza debug depois

6. **Deploy early**
   - Não espere até o final para fazer deploy
   - Faça deploy após cada 2-3 sprints para validar em produção

---

## 🆘 Precisa de Ajuda?

### Erro no PASSO X?
1. Procure no Playbook a FASE correspondente
2. Leia a seção "Solução de Problemas Comuns"
3. Se persistir, descreva o erro para o Claude

### Dúvida sobre arquitetura?
1. Leia PLAYBOOK/FASE 3 (Regras Técnicas)
2. Leia CLAUDE.md do projeto
3. Consulte PRD

### Qual skill usar?
1. Leia CLAUDE.md seção "Skills por Domínio"
2. Leia o arquivo da skill em `~/.claude/skills/`
3. Siga as instruções da skill

---

## 📞 Contato & Feedback

Se encontrou algo que não funciona, que poderia ser melhorado, ou tem dúvida:
- Atualize o CLAUDE.md do projeto
- Documenta o aprendizado
- Próximos projetos usam a versão melhorada

**Cada projeto melhora o sistema para o próximo.**

---

**Playbook Chalk Integrado v1.0**
Agência Chalk — Fevereiro 2026
Atualizar a cada novo aprendizado

Este documento une:
- 🎯 Sistema de Templates (Organização)
- 📚 Playbook Chalk (Implementação)
- ✅ Best Practices (Qualidade)

**Resultado: Desenvolvimento profissional, repetível, escalável.**

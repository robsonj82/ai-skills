# 🚀 Super Arsenal de Skills Integrado

Bem-vindo ao Super Arsenal! Este repositório combina o melhor de dois kits de skills especializados: **Claude Skills** (projeto CHALK) e **Antigravity Kit**.

---

## 📦 Estrutura

```
skills/
├── claude-skills/          ← Skills otimizadas para Claude Code CLI
│   ├── project-brainstorm/
│   ├── prd-writer/
│   ├── project-kickstarter/
│   ├── frontend-design/
│   ├── api-patterns/
│   ├── testing-patterns/
│   └── ... (mais skills)
│
└── antigravity-skills/     ← Skills + Agentes + Workflows (Kit completo)
    ├── .agent/
    │   ├── skills/         (37 skills especializadas)
    │   ├── agents/         (20 agentes especialistas)
    │   ├── workflows/      (11 workflows)
    │   └── scripts/
    │
    └── README.md
```

---

## 🎯 Qual Usar?

### **claude-skills/** — Para Claude Code CLI

Use quando:
- Está usando Claude Code (CLI)
- Quer um workflow simplificado
- Precisa de brainstorm → PRD → execução
- Está começando um novo projeto

**Skills disponíveis:**
- `project-brainstorm` — Brainstorm interativo
- `prd-writer` — Criar PRD conciso
- `project-kickstarter` — Planejar execução
- `frontend-design` — Design de UI/UX
- `api-patterns` — Design de APIs
- `testing-patterns` — Padrões de teste
- E mais...

**Fluxo padrão:**
```
project-brainstorm → prd-writer → project-kickstarter → Execução
```

---

### **antigravity-skills/** — Para Antigravity Kit (Claude Desktop)

Use quando:
- Está usando Antigravity Kit no Claude Desktop
- Precisa de máxima especialização e profundidade
- Quer acesso a 20 agentes + 37 skills + 11 workflows
- Está em um projeto complexo multi-domínio

**Skills disponíveis:** 37 skills especializadas
- `nextjs-react-expert` (57 optimization rules)
- `python-patterns`
- `nodejs-best-practices`
- `api-patterns`
- `database-design`
- `testing-patterns`
- `deployment-procedures`
- `vulnerability-scanner`
- E 29 mais...

**Agentes disponíveis:** 20 especialistas
- `frontend-specialist`, `backend-specialist`, `database-architect`
- `security-auditor`, `test-engineer`, `devops-engineer`
- E 14 mais...

---

## 🔄 Fluxo Integrado (CHALK)

As 3 skills principais formam um fluxo coeso:

### 1. **Project Brainstorm**
- Facilita brainstorms interativos
- Válida viabilidade técnica e de negócio
- Explora possibilidades e trade-offs
- Entrega contexto validado para o prd-writer

### 2. **PRD Writer**
- Cria PRDs concisos (< 1.200 palavras)
- Foca no essencial para MVP
- Estrutura com 8 seções: Resumo, Features, Backlog, Stack, Arquitetura, Requisitos, Validação, Checklist
- Entrega PRD pronto para o project-kickstarter

### 3. **Project Kickstarter**
- Transforma PRD em plano de execução
- Mapeia skills e responsabilidades
- Quebra em Epic → Story → Task
- Gera CLAUDE.md e prompts de execução

---

## 📊 Comparação

| Aspecto | claude-skills | antigravity-skills |
|---------|---------------|-------------------|
| **Complexidade** | Média (simplificado) | Alta (profundo) |
| **Skills** | ~15 curadas | 37 especializadas |
| **Agentes** | Não | 20 especialistas |
| **Workflows** | Não | 11 workflows |
| **Melhor para** | Claude Code CLI | Antigravity Kit |
| **Tamanho** | Pequeno | Grande |
| **Onboarding** | Rápido | Moderado |
| **Profundidade técnica** | Média | Muito alta |

---

## 🚀 Quick Start

### Para Claude Code CLI

1. Leia `/claude-skills/project-brainstorm/SKILL.md`
2. Inicie seu brainstorm
3. Passe para `prd-writer`
4. Depois para `project-kickstarter`

### Para Antigravity Kit

1. Copie a pasta `.agent/` para seu projeto
2. Leia `/antigravity-skills/README.md`
3. Consulte `.agent/ARCHITECTURE.md`
4. Use skills conforme necessário via workflow

---

## 📚 Recursos

### Claude Skills
- `project-brainstorm/SKILL.md` — 6 padrões de reconhecimento, 3 técnicas de exploração
- `prd-writer/SKILL.md` — 8 seções de output estruturado
- `project-kickstarter/SKILL.md` — Epic/Story/Task breakdown

### Antigravity Kit
- `.agent/ARCHITECTURE.md` — Visão completa do kit
- `.agent/skills/` — 37 skills com references detalhadas
- `.agent/agents/` — 20 agentes especialistas
- `.agent/workflows/` — 11 workflows prontos

---

## 🎓 Aprender Mais

- `ANALISE_COMPARATIVA.md` — Comparação CHALK vs Skills
- `ANALISE_ANTIGRAVITY_VS_SKILLS.md` — Antigravity vs Skills em profundidade

---

## 📞 Suporte

Precisa de ajuda?

1. Leia o README.md da pasta específica (`claude-skills/` ou `antigravity-skills/`)
2. Procure por `SKILL.md` da skill que está usando
3. Consulte a seção "Quando NÃO Usar" se estiver em dúvida

---

## ✨ Destaques

### Claude Skills (CHALK)
- ✅ Fluxo integrado e coeso (brainstorm → PRD → execução)
- ✅ Pragmático e direto ao ponto
- ✅ Perfeito para iniciar projetos rápido
- ✅ Requer menos contexto

### Antigravity Skills
- ✅ 37 skills especializadas (vs 16 na Skills)
- ✅ 57 optimization rules em nextjs-react-expert
- ✅ 20 agentes especialistas
- ✅ 11 workflows prontos
- ✅ Decision trees em 10+ skills
- ✅ Content maps para selective reading
- ✅ Muito mais profundo (300-500 linhas por skill)

---

## 🎯 Recomendação Final

**Começando um novo projeto?**
→ Use `claude-skills/` com o fluxo: brainstorm → prd-writer → project-kickstarter

**Projeto complexo multi-domínio?**
→ Use `antigravity-skills/` com o Antigravity Kit completo

**Quer o melhor dos dois mundos?**
→ Use `claude-skills/` inicialmente, depois migre para `antigravity-skills/` quando precisar de profundidade

---

**Criado com ❤️ a partir da combinação de CHALK Skills + Antigravity Kit + Skills Folder**

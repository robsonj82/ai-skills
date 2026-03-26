# 🎯 Master Guide — Super Arsenal de Skills

Seu guia completo para navegar pelo Super Arsenal integrado e escolher as skills certas para suas necessidades.

---

## 📍 Onde Estou?

### Você está COMEÇANDO um novo projeto?

```
┌─────────────────────────────────────────────────────────┐
│ Ideia Vaga                                              │
│ "Quero criar um sistema de X"                           │
└────────────────────┬────────────────────────────────────┘
                     │
                     ↓
            ❓ Você tem um PRD?
            │
            ├─ NÃO → Use claude-skills/project-brainstorm
            │        Valide ideia, stack, features
            │        ↓
            │        Receba contexto validado
            │        ↓
            │        Próximo passo: PRD
            │
            └─ SIM → Pule para "Tenho PRD"
```

### Você quer CRIAR um PRD?

```
┌─────────────────────────────────────────────────────────┐
│ Ideia Validada (ou contexto claro)                      │
│ Pronto para documentar                                  │
└────────────────────┬────────────────────────────────────┘
                     │
                     ↓
            Use: claude-skills/prd-writer
            Criará PRD estruturado em 1.200 palavras
            ↓
            Receba: PRD.md pronto para download
            ↓
            Próximo passo: Planejar execução
```

### Você TEM um PRD?

```
┌─────────────────────────────────────────────────────────┐
│ PRD Validado                                            │
│ Pronto para planejar implementação                      │
└────────────────────┬────────────────────────────────────┘
                     │
                     ↓
            Use: claude-skills/project-kickstarter
            Transformará PRD em plano de execução
            ↓
            Receba: CLAUDE.md + prompts + breakdown
            ↓
            Próximo passo: Implementação
```

### Você está IMPLEMENTANDO?

```
┌─────────────────────────────────────────────────────────┐
│ Plano Pronto (CLAUDE.md + Prompts)                      │
│ Iniciando implementação no Claude Code                  │
└────────────────────┬────────────────────────────────────┘
                     │
                     ↓
            Opção 1: Claude Code com claude-skills
                    (Skills simplificadas)
                    ↓
                    Use api-patterns, testing-patterns,
                    frontend-design, etc conforme necessário

            Opção 2: Claude Desktop com Antigravity
                    (37 skills + 20 agentes + 11 workflows)
                    ↓
                    Use .agent/skills/ para máxima profundidade
```

---

## 🎯 Matriz de Decisão

| Cenário | Tool | Skill(s) | Tempo | Output |
|---------|------|----------|-------|--------|
| Ideia vaga | Claude Code | `project-brainstorm` | 10-15 min | Contexto validado |
| Precisa PRD | Claude Code | `prd-writer` | 5-10 min | PRD.md |
| Tem PRD, quer plano | Claude Code | `project-kickstarter` | 10-20 min | CLAUDE.md + prompts |
| Implementar frontend | Claude Code/Desktop | `frontend-design` ou `nextjs-react-expert` | Variável | Código + UI |
| Implementar API | Claude Code/Desktop | `api-patterns` | Variável | API design |
| Testar | Claude Code/Desktop | `testing-patterns` ou `webapp-testing` | Variável | Testes |
| Projeto complexo | Claude Desktop | Antigravity Kit | Variável | Máxima profundidade |
| Otimizar React | Claude Desktop | `nextjs-react-expert` | Variável | 57 optimization rules |

---

## 🚦 Fluxos Rápidos

### Fluxo 1: Beginner (Ideia → MVP em 1h)

```
1. Carregue project-brainstorm (2 min)
   └─ Brainstorm sua ideia (10-15 min)

2. Carregue prd-writer (2 min)
   └─ Gere PRD (5-10 min)

3. Carregue project-kickstarter (2 min)
   └─ Estruture execução (10-20 min)

4. Você tem:
   ✅ PRD estruturado
   ✅ CLAUDE.md
   ✅ Epic/Story/Task breakdown
   ✅ Prompts de implementação

Total: ~50-60 minutos
```

### Fluxo 2: Intermediate (PRD existente → Execução rápida)

```
1. Coloque seu PRD existente

2. Carregue project-kickstarter (1 min)
   └─ Estruture execução (10-20 min)

3. Você tem:
   ✅ CLAUDE.md
   ✅ Epic/Story/Task breakdown
   ✅ Prompts de implementação

Total: ~15-25 minutos
```

### Fluxo 3: Advanced (Antigravity Kit)

```
1. Copie .agent/ para seu projeto

2. Leia .agent/ARCHITECTURE.md (5-10 min)

3. Use skills conforme implementa:
   - Frontend: nextjs-react-expert
   - Backend: api-patterns + nodejs-best-practices
   - Testes: testing-patterns
   - Segurança: vulnerability-scanner
   - Deploy: deployment-procedures

4. Use agentes especialistas conforme necessário

Total: Variável (melhor para projetos complexos)
```

---

## 📚 Anatomia de Uma Skill

Cada skill segue a mesma estrutura:

```
skill-name/
├── SKILL.md
│   ├── Frontmatter (name, description)
│   ├── Propósito e quando usar
│   ├── Núcleo da abordagem
│   ├── Padrões de reconhecimento (se houver)
│   ├── Técnicas/Métodos
│   ├── Handoff (próxima skill)
│   ├── Regras e anti-patterns
│   └── Quando NÃO usar
│
└── references/ (em Antigravity)
    ├── detailed-content.md
    ├── examples.md
    └── ...
```

---

## 🎓 Como Ler uma Skill

### Passo 1: Entender o Propósito
Leia a description no frontmatter:
```yaml
description: O que esta skill faz e quando usar
```

### Passo 2: Verificar Quando Usar
Procure a seção "Quando Ativar" ou "Quando Usar":
- ✅ Quando usar
- ❌ Quando NÃO usar

### Passo 3: Entender a Abordagem
Leia a seção "Núcleo da Abordagem":
- Princípios
- Filosofia
- Tom de voz

### Passo 4: Aprender os Padrões
Se houver "Padrões de Reconhecimento":
- Como a skill adapta seu comportamento
- Diferentes tipos de usuário

### Passo 5: Usar a Skill
Aplique as técnicas/métodos descritos:
- Processo passo a passo
- Exemplos
- Checklists

---

## 🔗 Handoffs Entre Skills

O fluxo CHALK tem handoffs bem definidos:

```
project-brainstorm HANDOFF → prd-writer
├─ Contexto: Problema, solução, stack, features, riscos
├─ Checklist pré-handoff com 7 critérios
├─ Frase de handoff: "Ótimo! Temos tudo validado..."
└─ Próxima skill: Confirma e procede

prd-writer HANDOFF → project-kickstarter
├─ Contexto: PRD completo e estruturado
├─ Frase de handoff: "PRD pronto! Quer que eu já prepare..."
└─ Próxima skill: Mapeia skills e estrutura tarefas

project-kickstarter → Implementação
├─ Contexto: CLAUDE.md + prompts + breakdown
├─ Frase de handoff: "Plano pronto! Use o CLAUDE.md..."
└─ Próxima step: Codificar no Claude Code/Desktop
```

---

## 💡 Pro Tips

### Tip 1: Use o Fluxo Pré-aprovado
O fluxo CHALK (brainstorm → PRD → execution) foi testado e refinado.
Respeite os handoffs para melhor qualidade.

### Tip 2: Customize Conforme Necessário
- Projeto simples? Pule detalhes
- Projeto complexo? Invista mais tempo no brainstorm
- Já claro? Vá direto para PRD

### Tip 3: Guarde Seus PRDs e CLAUDE.mds
Reutilize templates para projetos futuros:
- Copie estrutura do PRD
- Adapte o CLAUDE.md
- Economize tempo

### Tip 4: Aproveite as Skills de Implementação
Durante a codificação:
- `api-patterns` — Design de APIs
- `testing-patterns` — Estrutura de testes
- `frontend-design` — UI/UX
- `database-design` — Schema de BD

### Tip 5: Escalando para Antigravity
Se seu projeto cresceu:
1. Mantenha seu CLAUDE.md existente
2. Copie `.agent/` do Antigravity
3. Atualize referências no CLAUDE.md
4. Comece a usar 37 skills + 20 agentes

---

## 🎯 Casos de Uso

### Case 1: Startup MVP (10-20 horas)

```
1. Brainstorm com project-brainstorm (15 min)
2. PRD com prd-writer (10 min)
3. Planejamento com project-kickstarter (20 min)
4. Implementação com api-patterns, frontend-design (8h)
5. Testes com testing-patterns (1h)

Total: 10-20 horas até MVP pronto
Skills usadas: 5
Custo: Baixíssimo
Resultado: MVP validado
```

### Case 2: Feature em Projeto Existente

```
1. Brainstorm para nova feature (10 min)
2. PRD para feature (5 min)
3. Planejamento para feature (10 min)
4. Implementação (variável)

Total: 30+ min para planejar
Skills usadas: 3
Custo: Baixo
Resultado: Feature bem definida e estruturada
```

### Case 3: Refactor Complexo

```
1. Copie .agent/ (Antigravity Kit)
2. Use systematic-debugging (Root cause)
3. Use clean-code (Refactor)
4. Use testing-patterns (Testes)
5. Use performance-profiling (Otimizar)

Total: Variável
Skills usadas: 4+ especializadas
Custo: Médio
Resultado: Código melhorado e testado
```

### Case 4: Projeto Enterprise Multi-Domínio

```
1. Antigravity Kit completo
2. Orquestre com orchestrator agent
3. Use 20 agentes especializados
4. Use todos os 37 skills conforme necessário

Total: Variável
Skills usadas: 37
Custo: Alto
Resultado: Máxima qualidade e profundidade
```

---

## ❓ FAQ

### P: Qual é a diferença entre claude-skills e antigravity-skills?

**R:**
| Aspecto | claude-skills | antigravity-skills |
|---------|---------------|-------------------|
| Skills | 3 core (CHALK) + mais algumas | 37 especializadas |
| Agentes | Nenhum | 20 especialistas |
| Tamanho por skill | ~150 linhas | ~300-500 linhas |
| Profundidade | Média | Muito alta |
| Melhor para | Começar rápido | Máxima qualidade |

### P: Por onde começo?

**R:**
1. Leia este README
2. Leia `/claude-skills/README.md`
3. Inicie com `project-brainstorm` se tiver ideia vaga
4. Ou vá direto para `prd-writer` se tiver ideia clara

### P: Quando devo usar Antigravity?

**R:** Quando:
- Seu projeto é complexo (backend + frontend + mobile)
- Precisa de máxima especialização
- Quer 37 skills + 20 agentes
- Tem disponibilidade para maior profundidade
- Está usando Claude Desktop (não CLI)

### P: Posso misturar claude-skills e antigravity-skills?

**R:** Sim! Abordagem recomendada:
1. Use `claude-skills` para planejar (brainstorm → PRD → kickstart)
2. Use `antigravity-skills` para implementar (máxima qualidade)

### P: E se eu errar no planejamento?

**R:** Sem problema!
- Volte para `project-brainstorm` se PRD estiver errado
- Regere o PRD com `prd-writer`
- Atualize o plano com `project-kickstarter`

---

## 🚀 Próximos Passos

1. **Entenda a estrutura:**
   - Leia `/README.md` (visão geral)
   - Leia `/claude-skills/README.md` (detalha CHALK)

2. **Escolha seu caminho:**
   - Ideia vaga? → `project-brainstorm`
   - Ideia clara? → `prd-writer`
   - PRD pronto? → `project-kickstarter`

3. **Inicie:**
   - Copie a SKILL.md da skill escolhida
   - Cole no Claude Code
   - Comece a trabalhar!

4. **Quando pronto para implementar:**
   - Receba CLAUDE.md
   - Receba prompts estruturados
   - Use skills de implementação conforme necesário

5. **Para máxima profundidade:**
   - Migre para Antigravity Kit
   - Use 37 skills especializadas
   - Maximize qualidade do código

---

## 📞 Recursos

- `/README.md` — Visão geral completa
- `/claude-skills/README.md` — Guia de CHALK skills
- `/claude-skills/project-brainstorm/SKILL.md` — Aprenda brainstorm
- `/claude-skills/prd-writer/SKILL.md` — Aprenda criar PRD
- `/claude-skills/project-kickstarter/SKILL.md` — Aprenda planejar
- `/antigravity-skills/README.md` — Guia do Antigravity Kit
- `ANALISE_COMPARATIVA.md` — Comparação CHALK vs Skills
- `ANALISE_ANTIGRAVITY_VS_SKILLS.md` — Antigravity em profundidade

---

**Pronto para começar? Vamos criar algo incrível! 🚀**

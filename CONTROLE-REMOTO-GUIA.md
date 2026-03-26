# 🎮 CONTROLE REMOTO — Guia Completo

**Data:** Fevereiro 26, 2026
**Status:** ✅ ATIVO E FUNCIONAL

---

## 📋 O Que é Controle Remoto?

A função de **controle remoto** permite que você:

1. **Lance tarefas/agentes** que rodam independentemente (background)
2. **Monitore progresso** em tempo real
3. **Controle execução** (pause, stop, continuar)
4. **Coordene múltiplas operações** em paralelo
5. **Gerencie recursos** (shells, processos, agentes)

É como ter um **maestro orquestrando múltiplos músicos simultaneamente**.

---

## 🎯 Ferramentas de Controle Remoto Disponíveis

### 1️⃣ **Task Tool** — Lançar Agentes

**O Que Faz:**
- Lança agentes especializados em background
- Agentes rodam autonomamente
- Você pode lançar MÚLTIPLOS em paralelo
- Recupera resultados com AgentOutputTool

**Tipos de Agentes:**
- `general-purpose` — Pesquisa complexa, busca em codebase
- `Explore` — Exploração rápida de arquivos
- `statusline-setup` — Configuração de status line
- `output-style-setup` — Customização de output
- `subagent-driven-development` — Desenvolvimento coordenado

**Exemplo de Uso:**

```bash
# Lançar 2 agentes em paralelo
Task("Pesquisar API de segurança", subagent_type="general-purpose")
Task("Explorar estrutura de pastas", subagent_type="Explore")

# Ambos rodam simultaneamente
# Você continua trabalhando enquanto eles correm
```

**Recuperar Resultados:**
```bash
# Depois que os agentes terminam
AgentOutputTool(bash_id="agent_123")  # Bloqueia até terminar
```

---

### 2️⃣ **Bash Tool** — Executar Comandos com Controle

**O Que Faz:**
- Executa comandos no terminal
- Modo síncrono: você espera resultado
- Modo background: comando roda enquanto você trabalha
- Timeout configurável (até 10 minutos)

**Modo Síncrono (Espera Resposta):**
```bash
bash --command "npm run build"
# Claude espera até terminar
# Mostra resultado completo
```

**Modo Background (Continua Trabalhando):**
```bash
bash --command "npm run dev" --run_in_background true
# Comando roda no background
# Claude continua trabalhando
# Você monitora com BashOutput
```

**Exemplo Real:**
```bash
# Lançar servidor em background
bash(
  command="npm run dev",
  run_in_background=true
)
# → shell_id retornado: "abc123"

# Você continua trabalhando...

# Depois, ver output do servidor
BashOutput(bash_id="abc123")
```

---

### 3️⃣ **BashOutput Tool** — Monitorar Execução

**O Que Faz:**
- Recupera output de shells rodando em background
- Sempre mostra NOVO output desde última check
- Pode filtrar com regex
- Não bloqueia (você pode seguir trabalhando)

**Uso:**
```bash
# Ver output do shell
BashOutput(bash_id="abc123")

# Ver com filtro (apenas erros)
BashOutput(
  bash_id="abc123",
  filter="error|ERROR|❌"
)

# Ver linha por linha
BashOutput(bash_id="abc123")
BashOutput(bash_id="abc123")  # Mostra novo output
BashOutput(bash_id="abc123")  # Mostra novo output
```

**Diferença:**
```
Bash (síncrono):
  ├─ Você dispara comando
  ├─ ESPERA resultado
  └─ Continua quando termina

Bash (background) + BashOutput:
  ├─ Você dispara comando
  ├─ Continua trabalhando IMEDIATAMENTE
  ├─ Monitora output quando quer
  └─ Sem bloqueio
```

---

### 4️⃣ **KillShell Tool** — Parar Execução

**O Que Faz:**
- Para um shell rodando em background
- Limpeza imediata
- Libera recursos

**Uso:**
```bash
# Parar shell que está rodando
KillShell(shell_id="abc123")

# Shell é encerrado
# Recurso é liberado
```

---

### 5️⃣ **Skill Tool** — Invocar Skills Especializadas

**O Que Faz:**
- Carrega uma skill (ferramenta especializados)
- Executa no contexto da sessão
- Você tem controle total

**Skills Disponíveis (50+):**
- `brainstorming` — Brainstorm interativo
- `frontend-design` — Design de UI
- `doc-coauthoring` — Co-autoria de docs
- `test-driven-development` — TDD
- `systematic-debugging` — Debug
- `pdf`, `docx`, `pptx`, `xlsx` — Manipulação de docs
- ... e muitas mais

**Exemplo:**
```bash
Skill(command="brainstorming")
# Carrega skill de brainstorm
# Executa protocolo completo
```

---

### 6️⃣ **SlashCommand Tool** — Comandos Customizados

**O Que Faz:**
- Executa comandos definidos em `.claude/commands/`
- Expande para prompts completos
- Atalhos para fluxos complexos

**Exemplo:**
```bash
SlashCommand(command="/review-pr 123")
# Executa protocolo de code review para PR 123
```

---

## 🔄 Padrões Comuns de Controle Remoto

### Padrão 1: Executar em Paralelo

```bash
# Lançar 3 tarefas simultaneamente
Task("Pesquisar", subagent_type="general-purpose")
Task("Explorar", subagent_type="Explore")
Task("Validar", subagent_type="general-purpose")

# Todas rodam em paralelo
# Você continua trabalhando

# Recuperar resultados
AgentOutputTool(bash_id="agent_1")
AgentOutputTool(bash_id="agent_2")
AgentOutputTool(bash_id="agent_3")
```

### Padrão 2: Monitoramento em Tempo Real

```bash
# Iniciar build em background
bash(
  command="npm run build",
  run_in_background=true
)
# → shell_id: "build_123"

# Fazer outra coisa enquanto compila
# ... editar arquivo, ler doc, etc ...

# Verificar progresso
BashOutput(bash_id="build_123")

# Se tiver erro, parar
KillShell(shell_id="build_123")

# Se tudo bem, esperar terminar
BashOutput(bash_id="build_123")  # Até estar completo
```

### Padrão 3: Pipelining de Tarefas

```bash
# Tarefa 1: Gerar PRD
PRD = gerar_prd()
# → docs/PRD.md criado

# Tarefa 2: Validar PRD (paralelo)
Task("Validar PRD", subagent_type="general-purpose")

# Tarefa 3: Gerar CLAUDE.md (após PRD)
bash(command="bash GENERATE-CLAUDE-MD.sh")

# Resultado: Pipeline coordenado
```

### Padrão 4: Monitoramento com Retry

```bash
# Rodar teste
bash_id = bash(
  command="npm run test",
  run_in_background=true
)

# Monitorar
output = BashOutput(bash_id=bash_id)

if "FAIL" in output:
    # Parar e refazer
    KillShell(shell_id=bash_id)
    bash(command="npm run test")  # Retry
else:
    # Sucesso
    continue_with_next_task()
```

---

## 🎬 Cenário Prático: Orquestrar PHASE 2

Aqui está como usar controle remoto para coordenar a refatoração de documentação:

```
┌─────────────────────────────────────────────────────┐
│ TASK 1: Consolidar docs                             │
│ $ bash consolidate-docs.sh                          │
│ run_in_background: true                             │
│ → shell_id: "docs_123"                              │
└─────────────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────────────┐
│ TASK 2: Criar GUIDE.md (paralelo)                   │
│ Task("Gerar GUIDE.md", subagent_type="...")         │
│ → agent_id: "guide_456"                             │
└─────────────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────────────┐
│ TASK 3: Validar mudanças (paralelo)                 │
│ $ bash VALIDATE-PROJECT.sh (background)             │
│ → shell_id: "validate_789"                          │
└─────────────────────────────────────────────────────┘
                    ↓
    ┌──────────────┬──────────────┬──────────────┐
    │              │              │              │
    ▼              ▼              ▼              ▼
 Monitorar    Monitorar    Monitorar       Quando todos
 docs_123     guide_456    validate_789    terminarem:
 (BashOutput) (AgentOutput)(BashOutput)    → Próxima fase
```

---

## 💡 Dicas de Uso

### ✅ Faça

1. **Lance tarefas em paralelo** quando são independentes
   ```bash
   Task A (pesquisa)
   Task B (exploração)
   # Ambas rodam juntas
   ```

2. **Use background mode** para operações longas
   ```bash
   bash(command="long_operation", run_in_background=true)
   ```

3. **Monitore periodicamente** com BashOutput
   ```bash
   BashOutput(bash_id="xyz")  # A cada minuto
   ```

4. **Organize por etapas** (sequencial quando necessário)
   ```bash
   # Etapa 1
   bash(command="step1.sh")  # Espera

   # Etapa 2 (depende de 1)
   bash(command="step2.sh")  # Espera
   ```

### ❌ Evite

1. **Não lance 20 tarefas em paralelo sem monitoramento**
   - Fica caótico
   - Difícil rastrear qual falhou

2. **Não deixe shells rodando indefinidamente**
   - Limpe com KillShell quando terminar
   - Libere recursos

3. **Não execute tarefas bloqueantes em paralelo desnecessariamente**
   - Se Task A precisa do resultado de Task B, execute sequencial

4. **Não ignore output** de shells em background
   - Monitore regularmente
   - Detecte problemas cedo

---

## 🔍 Status Atual de Controle Remoto

```
✅ Task Tool                 → ATIVO
✅ Bash Tool (síncrono)      → ATIVO
✅ Bash Tool (background)    → ATIVO
✅ BashOutput Tool           → ATIVO
✅ KillShell Tool            → ATIVO
✅ Skill Tool                → ATIVO
✅ SlashCommand Tool         → ATIVO
✅ AgentOutputTool           → ATIVO

📊 Limite de Recursos:
   - Shells simultâneos: ilimitado
   - Agentes simultâneos: ilimitado
   - Timeout máximo: 10 minutos
   - Output buffer: sem limite
```

---

## 🎯 Próximos Passos: Usar Controle Remoto

Quer que eu:

1. **Orquestre PHASE 2** (consolidação de docs) em paralelo?
   - Tarefa A: Consolidar 23 → 5 arquivos
   - Tarefa B: Criar GUIDE.md
   - Tarefa C: Criar REFERENCE.md
   - Tudo em background, monitorado

2. **Teste workflow completo** em paralelo?
   - Crie 3 projetos de teste simultaneamente
   - Validate cada um
   - Gere QA checklists
   - Reporte resultados

3. **Automatize validação** de todo o sistema?
   - Rodar todos os scripts
   - Verificar outputs
   - Gerar relatório

**Qual você quer fazer primeiro? 🎭**

---

## 📚 Referência Rápida

```
┌─────────────────────────────────────────────────────┐
│ COMANDO                 │ BLOQUEANTE │ PARALELO    │
├─────────────────────────────────────────────────────┤
│ Bash (síncrono)         │ SIM        │ NÃO         │
│ Bash (background)       │ NÃO        │ SIM         │
│ BashOutput              │ NÃO        │ -           │
│ Task Tool               │ NÃO        │ SIM         │
│ Skill Tool              │ SIM        │ NÃO         │
│ SlashCommand            │ SIM        │ NÃO         │
└─────────────────────────────────────────────────────┘

Para Paralelismo:
  → Bash (background) + BashOutput
  → Task Tool para agentes
  → Skill Tool (um de cada vez)

Para Sequencial:
  → Bash (síncrono)
  → Skill Tool
  → SlashCommand
```

---

**A função de controle remoto está 100% ATIVA e pronta para coordenar qualquer operação complexa! 🎮**

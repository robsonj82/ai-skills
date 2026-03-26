# 🚀 Como Usar Esta Pasta Como Template de Projetos

**Você vai copiar esta pasta para CADA novo projeto que criar.**

---

## ⚡ Resumo em 30 Segundos

```
COPIE: /skills/
PARA: /seu-novo-projeto/
EXECUTE: PASSO 2 (Brainstorm)
RESULTADO: Projeto pronto em 2 horas
```

---

## 📋 O Fluxo Completo

### PASSO 1: Copiar Pasta (2-5 min)

**AUTOMATIZADO (Recomendado):**
```bash
bash /Users/robsonjosesoares/Projects/public/skills/INIT-NEW-PROJECT.sh
```

O script irá:
1. Pedir nome do projeto
2. Pedir descrição
3. Pedir complexidade estimada
4. Pedir stack estimada
5. Copiar tudo para novo projeto
6. Criar arquivo PROJECT-INIT.md com instruções

**OU MANUAL:**
```bash
cp -r /Users/robsonjosesoares/Projects/public/skills \
      /Users/robsonjosesoares/Projects/public/seu-novo-projeto
```

---

### PASSO 2: Brainstorm (30-60 min) ← INICIA AQUI!

**Abra o novo projeto com Claude Code e diga:**

```
Vou usar a skill project-brainstorm para validar minha ideia.

Problema: [DESCREVA]
Tempo: [QUANTO TEM]
Complexidade: [ESTIMADA]

Ative a skill de brainstorm.
```

**Durante o brainstorm, vai:**
- ✅ Validar o problema é real
- ✅ Explorar possibilidades
- ✅ Decidir a stack
- ✅ Priorizar features

**Salve resultado:** brainstorm-resultado.md

---

### PASSO 3: Decidir (5 min)

Após brainstorm, você já sabe:

**CLAUDE-SKILLS** (Simples/Rápido)
```
Se projeto é:
- Simples ou médio
- Stack familiar
- Tempo curto (dias/semanas)
```

**ANTIGRAVITY-SKILLS** (Complexo/Profundo)
```
Se projeto é:
- Complexo ou multi-domínio
- Stack múltipla
- Tempo longo (meses)
```

---

### PASSO 4: Gerar PRD (20-30 min)

**Diga ao Claude Code:**

```
Crie um PRD usando a skill prd-writer baseado no brainstorm:

[COLA RESULTADO DO BRAINSTORM]
```

**O PRD terá:**
- Resumo Executivo
- Features MVP (máx 3)
- Backlog
- Stack
- Arquitetura
- Requisitos
- Plano de validação

**Salve:** PRD.md

---

### PASSO 5: Planejar Execução (30-45 min)

**Diga ao Claude Code:**

```
Crie um plano usando a skill project-kickstarter:

[COLA O PRD]

Crie:
- Epic → Story → Task
- Mapeie skills/agentes
- Gere CLAUDE.md com prompts
```

**O plano terá:**
- Epics (grandes objetivos)
- Stories (funcionalidades)
- Tasks (trabalho específico)
- Skills mapeadas
- Estimativas
- Instruções de execução

**Salve:** PLANO-EXECUCAO.md + CLAUDE.md

---

### PASSO 6: Executar (Ongoing)

**Siga o PLANO-EXECUCAO.md:**

Se escolheu **CLAUDE-SKILLS:**
```
Cada skill está em claude-skills/[skill-name]/
Cada skill tem SKILL.md com documentação
Implemente conforme o plano
```

Se escolheu **ANTIGRAVITY-SKILLS:**
```
Use .agent/skills/, agentes e workflows
Siga a ARCHITECTURE.md
Use multi-agent para tarefas complexas
```

---

## 📚 Estrutura do Novo Projeto

Depois de seguir os 6 passos:

```
seu-novo-projeto/
│
├── 📋 DOCUMENTAÇÃO
│   ├── PROJECT-INIT.md          ← Criado automaticamente
│   ├── brainstorm-resultado.md  ← Passo 2
│   ├── PRD.md                   ← Passo 4
│   ├── PLANO-EXECUCAO.md        ← Passo 5
│   ├── CLAUDE.md                ← Prompts gerados
│   └── BOOTSTRAP.md             ← Guia (copiado)
│
├── 🎯 SKILLS (template copiado)
│   ├── claude-skills/           ← 19 skills
│   └── antigravity-skills/      ← 40 skills + 20 agentes
│
├── 💻 SEU CÓDIGO
│   ├── src/
│   ├── public/
│   ├── package.json
│   └── ...
│
└── 📚 GUIAS
    ├── README.md
    ├── MASTER-GUIDE.md
    └── ... (referência)
```

---

## 🎯 Tempos Estimados

| Passo | Atividade | Tempo |
|-------|-----------|-------|
| 1 | Copiar com script | 2-5 min |
| 2 | Brainstorm | 30-60 min |
| 3 | Decisão | 5 min |
| 4 | Gerar PRD | 20-30 min |
| 5 | Planejar | 30-45 min |
| 6 | Desenvolver | Days/weeks |

**TOTAL ATÉ COMEÇAR DESENVOLVIMENTO: ~2 HORAS**

---

## ✨ Vantagens Deste Sistema

✅ **Estruturado**
   Cada projeto começa igual, com os mesmos 6 passos provados

✅ **Documentado**
   PRD, plano e instruções gerados automaticamente

✅ **Flexível**
   Escolhe entre Claude (simples) ou Antigravity (complexo)

✅ **Rápido**
   2 horas de ideação até código

✅ **Escalável**
   59 skills, 20 agentes, 11 workflows disponíveis

✅ **Profissional**
   Segue metodologia comprovada (CHALK workflow)

---

## 💡 Dicas Pro

1. **Não pule o brainstorm**
   Ele valida ANTES de gastar horas

2. **Máximo 3 features no MVP**
   Menos é mais

3. **Salve cada resultado**
   brainstorm → PRD → plano → sempre tenha cópia

4. **Releia PRD antes de desenvolver**
   Certifique-se que está tudo claro

5. **Use o CLAUDE.md**
   Tem todos os prompts prontos

6. **Mantenha template atualizado**
   Se encontrar pattern melhor, atualize a pasta /skills/

---

## 🚀 Próximas Ações

### HOJE:
```
bash /Users/robsonjosesoares/Projects/public/skills/INIT-NEW-PROJECT.sh
```

### DEPOIS:
1. Siga o PROJECT-INIT.md criado
2. Execute BOOTSTRAP.md PASSO 2
3. Complete os 6 passos
4. Desenvolva com confiança!

---

## ❓ FAQ

**P: Preciso copiar tudo?**
A: Sim, a pasta é um template. Cada projeto fica com sua cópia.

**P: Posso pular passos?**
A: Não recomendo. Cada passo prepara o próximo.

**P: Claude ou Antigravity?**
A: Brainstorm dirá! Simples → Claude, Complexo → Antigravity

**P: Quanto tempo leva?**
A: ~2 horas para ter projeto 100% pronto para desenvolver

**P: E se errar?**
A: Refaça! Cada skill permite reiterar.

**P: Como atualizo o template?**
A: Atualize a pasta /skills/ diretamente

---

## 📍 Localização

Template: `/Users/robsonjosesoares/Projects/public/skills/`

Scripts:
- `INIT-NEW-PROJECT.sh` - Automatiza cópia
- `BOOTSTRAP.md` - Guia detalhado dos 6 passos

Comande:
```bash
bash /Users/robsonjosesoares/Projects/public/skills/INIT-NEW-PROJECT.sh
```

---

**🎉 Pronto para criar seu próximo projeto profissionalmente!**


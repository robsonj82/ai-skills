---
name: project-kickstarter
description: Transformar PRD validado em plano de execução completo. Estrutura desenvolvimento em Epic → Story → Task com mapeamento de skills responsáveis. Use para iniciar projetos, gerar CLAUDE.md, mapear skills, criar prompts. Ativa quando o usuário menciona "iniciar projeto", "kickstart", "estruturar projeto", "preparar execução" ou após PRD validado pelo prd-writer.
---

# Project Kickstarter

Transforma um PRD validado em plano de execução pronto para implementação. Estrutura o trabalho em Epics, Stories e Tasks, mapeando skills e critérios de conclusão para cada etapa.

---

## Posição no Fluxo

```
project-brainstorm → prd-writer → PROJECT KICKSTARTER → Execução
   (valida ideia)     (documenta)    (planeja execução)    (implementa)
```

Esta skill NÃO faz brainstorm (use `project-brainstorm`) e NÃO cria PRD (use `prd-writer`). Ela recebe um PRD já validado e gera tudo necessário para executar.

---

## Quando Ativar

- Usuário acabou de validar um PRD e quer partir pra execução
- Usuário diz "agora vamos planejar", "prepara pro Claude Code", "kickstart"
- Usuário tem PRD e quer saber como estruturar a implementação
- Usuário quer gerar CLAUDE.md e plano de trabalho
- Usuário menciona "plano de execução", "quebrar em tarefas"

---

## Processo de Kickstart

### Passo 1: Absorver o PRD

Leia o PRD que já foi validado. Extraia:

- **Problema e solução** — o que o projeto faz
- **Stack técnica** — linguagens, frameworks, banco, infra
- **Features priorizadas** — MVP, Fase 2, Fase 3
- **Arquitetura** — componentes, fluxo de dados, integrações
- **Requisitos não-funcionais** — performance, segurança, UX
- **Riscos** — técnicos e de negócio

Se alguma informação crítica estiver faltando no PRD, pergunte ao usuário (máximo 2-3 perguntas).

### Passo 2: Mapear Skills Responsáveis

Analise a stack e as features do PRD e identifique skills que serão usadas:

**Tabela de mapeamento por tipo de task:**

| Tipo de Task | Skill Principal |
|-------------|----------------|
| Estrutura/Setup | `architecture` |
| Models/Database | `database-design` |
| Endpoints/API | `api-patterns` |
| Lógica Python | `python-patterns` |
| Lógica Node.js | `nodejs-best-practices` |
| Frontend React/Next | `nextjs-react-expert` ou `frontend-design` |
| Testes | `testing-patterns` ou `webapp-testing` |
| Deploy/DevOps | `deployment-procedures` |
| Performance | `performance-profiling` |
| Segurança | `vulnerability-scanner` |
| Debug | `systematic-debugging` |
| Docs | `doc-coauthoring` |

### Passo 3: Breakdown Epic → Story → Task

Transforme as features do PRD em estrutura executável:

```
Epic (Feature macro do PRD)
├── Story (Entrega de valor ao usuário)
│   ├── Task (Unidade de trabalho técnico)
│   │   ├── Skill: {skill}
│   │   ├── Critério de conclusão: {como saber que está pronto}
│   │   └── Dependências: {o que precisa estar feito antes}
│   └── Task (...)
└── Story (...)
```

**Regras do breakdown:**
- **Epic** = Feature do PRD. Entrega independente de valor.
- **Story** = Pedaço entregável. "Como [persona], quero [ação], para [benefício]".
- **Task** = Unidade técnica. 1-4h de trabalho máximo.
- Cada Task DEVE ter: skill vinculada, critério de conclusão, dependências.
- Organizar por Sprint (agrupamento temporal).
- Respeitar priorização do PRD: MVP primeiro.

**Apresente o breakdown ao usuário para aprovação antes de gerar os arquivos.**

### Passo 4: Gerar Arquivos

Após aprovação do breakdown, gere os arquivos:

#### CLAUDE.md (Sempre gerado)

Arquivo de contexto do projeto com:

1. **Documentação**
   - Referências ao PRD
   - Visão geral do projeto

2. **Protocolo de Execução**
   ```
   Antes de implementar qualquer Task:
   1. Ler CLAUDE.md por completo
   2. Ler o PRD
   3. Quebrar features em Epic → Story → Task
   4. Definir skill, critério de conclusão e dependências
   5. Apresentar breakdown para aprovação
   6. Ao executar Task, carregar o SKILL.md da skill responsável ANTES de codar
   7. Ao concluir cada Epic, atualizar progresso
   ```

3. **Skills Mapeadas**
   - Tabela com skills obrigatórias
   - Tabela com skills opcionais
   - Mapeamento skill/epic

4. **Regras do Projeto**
   - Linguagem e estilo
   - Padrões técnicos
   - O que NÃO fazer

5. **Estrutura de Pastas**
   - Árvore completa do projeto

6. **Progresso**
   - Checkboxes por Epic e Task

#### {projeto}-prompts.md

Arquivo com prompts sequenciais, um por Sprint:

```
Leia o CLAUDE.md na raiz do projeto para contexto completo.

Agora execute:

1. Quebre as features abaixo em: Epic → Story → Task
2. Para cada Task, defina:
   - Skill responsável
   - Critério de conclusão
   - Dependências
3. Apresente o breakdown para aprovação ANTES de executar
4. Ao executar cada Task, carregue o SKILL.md da skill responsável ANTES de codar
5. Ao concluir cada Epic, atualize o progresso

## Features para implementar:

[FEATURES DETALHADAS COM ESPECIFICAÇÕES TÉCNICAS]

IMPORTANTE: Apresente o breakdown Epic/Story/Task PRIMEIRO.
Só execute após minha aprovação.
```

---

## Regras

- **Não refazer trabalho** — se há PRD, use-o; não questione decisões validadas
- **Respeitar priorização do PRD** — MVP primeiro, fases seguintes depois
- **Ser específico nos prompts** — detalhamento técnico suficiente para implementar
- **Apresentar breakdown** ao usuário para aprovação antes de gerar arquivos
- **Cada Task tem UM responsável** — não mapear 5 skills para uma task
- **Gerar arquivos para download** — o usuário precisa dos documentos
- **Redirecionar se não há PRD** — não force execução sem contexto

---

## Tom e Abordagem

- Colaborativo: pergunte antes de assumir
- Pragmático: foque no que funciona, não no ideal teórico
- Direto: sem enrolação, cada pergunta tem propósito
- Adaptável: se o contexto já é claro, pule perguntas desnecessárias

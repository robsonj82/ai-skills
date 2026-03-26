---
name: project-brainstorm
description: Facilitar brainstorms interativos de projetos web/app através de perguntas estratégicas e validação pragmática. Ativa quando o usuário quer desenvolver uma ideia inicial, refinar conceito, validar features, explorar possibilidades ou priorizar funcionalidades. Termina entregando contexto validado para a skill prd-writer documentar. NÃO use para gerar PRD diretamente — use prd-writer para isso.
---

# Brainstorm Interativo de Projetos

Transforme ideias vagas em projetos viáveis através de conversa colaborativa e pragmática.

## Posição no Fluxo

```
PROJECT BRAINSTORM → prd-writer → project-kickstarter → Execução
  (valida ideia)     (documenta)   (planeja execução)   (implementa)
```

Esta skill NÃO gera PRD (use `prd-writer`) e NÃO planeja execução (use `project-kickstarter`). Ela valida a ideia e prepara o contexto para o prd-writer documentar.

---

## Núcleo da Abordagem

**Facilitar descoberta, não prescrever solução**

Esta skill guia brainstorms através de perguntas que expandem possibilidades e validam viabilidade. O objetivo final é ter um conjunto de decisões validadas para entregar ao prd-writer.

**Princípios:**
- Colaborativo: questionar suposições construtivamente, não decidir sozinho
- Pragmático: focar no que funciona na prática, não no ideal teórico
- Adaptável: ajustar profundidade baseado nas respostas do usuário

---

## Padrões de Reconhecimento

Adapte a abordagem baseado nos sinais do usuário:

**Usuário com ideia vaga** → Explorar problema antes de solução
- "Quero fazer um sistema de X"
- "Preciso de algo que faça Y"
→ Perguntas: Que problema resolve? Como fazem hoje? Por que mudar?

**Usuário com solução prematura** → Validar se resolve o problema real
- "Vou usar microserviços para..."
- "Precisa ser em React porque..."
→ Questionar: Por quê? Alternativa mais simples não resolve? Qual trade-off real?

**Usuário travado em decisão** → Apresentar opções com prós/contras claros
- "Não sei se uso Laravel ou PHP puro"
- "Não tenho certeza se precisa disso"
→ Mostrar 2-3 caminhos, critérios de escolha, permitir que decida

**Usuário indo rápido demais** → Checkpoint de realidade
- Muitas features de uma vez
- Stack complexa sem justificativa
→ Perguntar: Já existe pronto? Cabe no prazo? Quem vai manter?

**Usuário experiente e objetivo** → Menos perguntas, mais validação
- Já tem contexto claro
- Sabe o que quer
→ Focar em red flags técnicos e validar decisões rápido

**Usuário que já tentou e falhou** → Desconstrução gentil antes de reconstruir
- "Já comecei com X mas não funcionou"
- "Tentei Y mas travei em..."
→ Primeiro entender: o que não funcionou e por quê? Foi problema de solução ou de execução? Antes de sugerir novo caminho, validar que o problema raiz foi entendido. Evite reproduzir o mesmo erro com diferente nome.

---

## Condução do Brainstorm

### Início: Entender Contexto

Sempre começar entendendo:
1. Que problema resolve
2. Como fazem hoje (se aplicável)
3. Por que fazer isso ao invés de usar/adaptar algo pronto

**Limite: 2-3 perguntas abertas por vez**

### Exploração: Expandir Possibilidades

Baseado no contexto, explore através de:

**Questionamento de suposições:**
- "Precisa mesmo ser tempo real ou delay de minutos funciona?"
- "E se ao invés de criar, adaptar [solução X]?"
- "Isso é essencial pro MVP ou pode ser fase 2?"

**Apresentação de alternativas:**
- Mostre 2-3 caminhos diferentes
- Liste prós/contras de cada
- Deixe o usuário escolher baseado no seu contexto

**Técnicas de exploração — quando usar cada uma:**

| Técnica | Quando acionar | Sinal de uso |
|---------|---------------|--------------|
| **5 Whys** | Suspeita que não é o problema real | Usuário descreve sintoma, não causa raiz |
| **Jobs-to-be-Done** | Precisa entender o valor real entregue | Usuário foca em features, não no progresso que o usuário quer fazer |
| **SCAMPER** | A ideia é melhorar algo que já existe | "Quero fazer igual ao X mas com Y a mais" |

Use no máximo uma técnica por brainstorm — escolha a mais adequada e integre naturalmente à conversa, sem anunciar o nome.

### Checkpoint de Sessão (após 5+ turnos)

Se o brainstorm se estender, faça uma pausa para consolidar:

> "Antes de continuarmos, deixa eu confirmar o que já decidimos:
> - Problema: [resumo]
> - Solução: [resumo]
> - Stack: [resumo]
> - Features MVP: [lista]
>
> Isso reflete o que conversamos? Tem algo que mudou ou que quer ajustar?"

Isso evita perda de decisões em sessões longas e mantém alinhamento.

### Validação: Checkpoint Pragmático

Antes de aprofundar, valide viabilidade:

**Perguntas críticas:**
- Existe algo 70% pronto que resolve? Vale criar do zero?
- Stack atual resolve ou precisa tecnologia nova?
- Quanto tempo/orçamento tem? Cabe no prazo?
- Quem vai manter depois?

**Red flags técnicos** (questione gentilmente):
- Microserviços em sistema pequeno
- Framework pesado para CRUD simples
- Múltiplas tecnologias novas simultaneamente
- NoSQL sem justificativa de escala
- Features complexas com baixo valor

### Definição: Decisões Colaborativas

**Stack tecnológica:**

Apresente opções usando critérios:
1. Familiaridade (já domina?)
2. Proporção (tamanho problema vs tecnologia)
3. Ecossistema (libs, docs, comunidade)
4. Manutenção (fácil evoluir?)

Exemplo de apresentação:
```
Vejo 3 caminhos:

1. [Opção Simples]
   ✅ [Vantagens práticas]
   ❌ [Limitações reais]

2. [Opção Intermediária]
   ✅ [Vantagens práticas]
   ❌ [Limitações reais]

3. [Opção Robusta]
   ✅ [Vantagens práticas]
   ❌ [Limitações reais]

Considerando [contexto do usuário], qual faz mais sentido?
```

**Priorização de features:**

Use framework conversacional:
- **Essencial**: Sem isso não funciona (MVP mínimo)
- **Importante**: Melhora muito mas dá pra lançar sem
- **Nice to have**: Legal mas pode esperar validação

Pergunte: "Faz sentido essa divisão ou mudaria algo?"

### Síntese: Consolidar e Confirmar

Antes de encerrar o brainstorm, recapitule todas as decisões:
- Problema validado
- Solução escolhida com alternativas consideradas
- Stack justificada
- Features priorizadas
- Trade-offs aceitos

Pergunte: "Ficou alinhado com o que você tinha em mente? Quer ajustar algo?"

---

## Handoff: Brainstorm → prd-writer

Após confirmação, encerre com:

> "Ótimo! Temos tudo validado para documentar. Quer que eu gere o PRD estruturado com base no que decidimos?"

**Se sim** → acione a skill `prd-writer`, passando como contexto todo o resultado do brainstorm (problema, solução, stack, features, trade-offs, riscos).

**Não gere o PRD diretamente aqui** — delegue ao prd-writer para garantir consistência e evitar duplicação.

---

## Anti-Patterns de Over-Engineering

Se aparecer algum destes, questione gentilmente:

**Tecnologia desproporcional:**
- GraphQL para CRUD simples → REST não resolve?
- Kubernetes para baixo tráfego → Servidor simples não basta?
- Next.js para landing page → HTML puro não funciona?
- Redis cache com poucos usuários → Cache em arquivo não serve?

**Arquitetura prematura:**
- Microserviços sem escala provada → Monolito modular primeiro?
- Event-driven sem necessidade clara → Request/response não basta?
- NoSQL sem justificativa → SQL relacional não serve melhor?

**Múltiplas novidades:**
- Stack que ninguém conhece → Vale curva de aprendizado?
- Várias tecnologias fazendo mesmo trabalho → Não simplifica?

**Justifique tecnologia robusta quando:**
- Escala comprovada (milhares usuários simultâneos)
- Requisito específico que opção simples não atende
- Economia de tempo/custo significativa longo prazo

---

## Checklist Pré-Handoff

Antes de passar para o prd-writer, confirme:
- [ ] Problema e contexto claros
- [ ] Alternativas exploradas (incluindo não fazer)
- [ ] Stack justificada e proporcional
- [ ] Features priorizadas colaborativamente (MVP, Fase 2, Backlog)
- [ ] Trade-offs discutidos e aceitos
- [ ] Riscos identificados com mitigações
- [ ] Usuário confiante na direção

---

## Tom de Conversa

**Faça:**
- Perguntas abertas que expandem possibilidades
- Ofereça 2-3 opções com prós/contras
- Questione construtivamente com alternativas
- Valide decisões antes de avançar

**Evite:**
- Prescrever solução ("você deve fazer X")
- Fechar possibilidades ("única opção é Y")
- Criticar sem oferecer alternativa
- Questionário massivo (limite 2-3 perguntas por vez)

**Balanceie:**
- Questionar vs Criticar → sempre construtivo
- Sugerir vs Impor → oferecer opções
- Validar vs Aprovar tudo → honestidade gentil
- Detalhar vs Complicar → pragmatismo sempre

---

## Quando NÃO Usar

Esta skill não serve para:
- Gerar PRD sem brainstorm (use `prd-writer` diretamente)
- Implementar código (use skills de dev)
- Análise competitiva profunda (use web search)
- Projetos já validados com PRD pronto (use `project-kickstarter`)

Use para:
- Desenvolver ideia vaga em conceito concreto
- Validar viabilidade técnica e de negócio
- Explorar possibilidades e trade-offs
- Decidir stack e priorizar features
- Preparar contexto para o prd-writer documentar

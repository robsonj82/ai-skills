#!/bin/bash

###############################################################################
#                 🚀 INIT-NEW-PROJECT - Bootstrap Automático
#
# Este script automatiza a cópia da pasta skills para um novo projeto.
# Siga o passo a passo e seu projeto estará pronto para começar!
#
###############################################################################

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║          🚀 INICIALIZAR NOVO PROJETO COM SKILLS               ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Verificar que estamos na pasta correta
SKILLS_DIR="/Users/robsonjosesoares/Projects/public/skills"
PROJECTS_DIR="/Users/robsonjosesoares/Projects/public"

if [ ! -d "$SKILLS_DIR" ]; then
    echo -e "${RED}❌ Erro: Pasta skills não encontrada em $SKILLS_DIR${NC}"
    echo "Certifique-se de executar este script a partir da pasta skills."
    exit 1
fi

echo -e "${BLUE}📍 Caminho da pasta skills:${NC} $SKILLS_DIR"
echo ""

# Passo 1: Coletar nome do projeto
echo "════════════════════════════════════════════════════════════════"
echo "PASSO 1: NOME DO PROJETO"
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "Digite o nome do seu novo projeto."
echo "Exemplos: habit-tracker, ecommerce-app, blog-platform"
echo ""
read -p "Nome do projeto (sem espaços, use hífens): " PROJECT_NAME

# Validar nome
if [ -z "$PROJECT_NAME" ]; then
    echo -e "${RED}❌ Erro: Nome do projeto é obrigatório${NC}"
    exit 1
fi

# Validar caracteres
if [[ ! $PROJECT_NAME =~ ^[a-z0-9-]+$ ]]; then
    echo -e "${RED}❌ Erro: Use apenas letras minúsculas, números e hífens${NC}"
    exit 1
fi

PROJECT_PATH="$PROJECTS_DIR/$PROJECT_NAME"

# Verificar se projeto já existe
if [ -d "$PROJECT_PATH" ]; then
    echo -e "${YELLOW}⚠️  Pasta $PROJECT_NAME já existe!${NC}"
    read -p "Deseja continuar? (s/n): " CONTINUE
    if [ "$CONTINUE" != "s" ]; then
        echo "Operação cancelada."
        exit 0
    fi
fi

echo -e "${GREEN}✅ Projeto: $PROJECT_NAME${NC}"
echo ""

# Passo 2: Descrição breve
echo "════════════════════════════════════════════════════════════════"
echo "PASSO 2: DESCRIÇÃO DO PROJETO"
echo "════════════════════════════════════════════════════════════════"
echo ""
read -p "Descrição breve (ex: App de rastreamento de hábitos): " PROJECT_DESC

if [ -z "$PROJECT_DESC" ]; then
    PROJECT_DESC="[Descrição será adicionada depois]"
fi

echo -e "${GREEN}✅ Descrição: $PROJECT_DESC${NC}"
echo ""

# Passo 3: Complexidade estimada
echo "════════════════════════════════════════════════════════════════"
echo "PASSO 3: COMPLEXIDADE ESTIMADA"
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "1) Simples    (CRUD básico, 1-2 semanas)"
echo "2) Média      (Features múltiplas, 2-4 semanas)"
echo "3) Complexa   (Multi-domínio, 1+ mês)"
echo ""
read -p "Escolha (1/2/3): " COMPLEXITY

case $COMPLEXITY in
    1) COMPLEXITY_NAME="Simples" ;;
    2) COMPLEXITY_NAME="Média" ;;
    3) COMPLEXITY_NAME="Complexa" ;;
    *) COMPLEXITY_NAME="Não definida (decidir depois)" ;;
esac

echo -e "${GREEN}✅ Complexidade: $COMPLEXITY_NAME${NC}"
echo ""

# Passo 4: Stack estimada
echo "════════════════════════════════════════════════════════════════"
echo "PASSO 4: STACK TECNOLÓGICA"
echo "════════════════════════════════════════════════════════════════"
echo ""
read -p "Stack estimada (ex: Next.js + Node.js + PostgreSQL): " STACK

if [ -z "$STACK" ]; then
    STACK="[Stack será decidida no brainstorm]"
fi

echo -e "${GREEN}✅ Stack: $STACK${NC}"
echo ""

# Passo 5: Confirmar dados
echo "════════════════════════════════════════════════════════════════"
echo "RESUMO"
echo "════════════════════════════════════════════════════════════════"
echo ""
echo -e "${BLUE}Nome:${NC}        $PROJECT_NAME"
echo -e "${BLUE}Descrição:${NC}   $PROJECT_DESC"
echo -e "${BLUE}Complexidade:${NC} $COMPLEXITY_NAME"
echo -e "${BLUE}Stack:${NC}       $STACK"
echo -e "${BLUE}Caminho:${NC}     $PROJECT_PATH"
echo ""
read -p "Confirma? (s/n): " CONFIRM

if [ "$CONFIRM" != "s" ]; then
    echo "Operação cancelada."
    exit 0
fi

echo ""

# Passo 6: Criar diretório
echo "════════════════════════════════════════════════════════════════"
echo "CRIANDO ESTRUTURA DO PROJETO"
echo "════════════════════════════════════════════════════════════════"
echo ""

# Se pasta não existe, criar
if [ ! -d "$PROJECT_PATH" ]; then
    mkdir -p "$PROJECT_PATH"
    echo -e "${GREEN}✅ Pasta criada: $PROJECT_PATH${NC}"
fi

# Copiar arquivos
echo "Copiando skills e documentação..."
cp -r "$SKILLS_DIR/claude-skills" "$PROJECT_PATH/"
cp -r "$SKILLS_DIR/antigravity-skills" "$PROJECT_PATH/"

# Copiar documentação principal
cp "$SKILLS_DIR"/*.md "$PROJECT_PATH/" 2>/dev/null
cp "$SKILLS_DIR"/*.txt "$PROJECT_PATH/" 2>/dev/null
cp "$SKILLS_DIR"/*.sh "$PROJECT_PATH/" 2>/dev/null

echo -e "${GREEN}✅ Arquivos copiados${NC}"
echo ""

# Passo 7: Criar arquivo de inicialização do projeto
echo "Criando arquivo de inicialização..."

cat > "$PROJECT_PATH/PROJECT-INIT.md" << EOF
# 🚀 Inicialização do Projeto: $PROJECT_NAME

**Data de Criação:** $(date '+%Y-%m-%d')

---

## 📋 Informações do Projeto

- **Nome:** $PROJECT_NAME
- **Descrição:** $PROJECT_DESC
- **Complexidade Estimada:** $COMPLEXITY_NAME
- **Stack Estimada:** $STACK
- **Status:** 🔵 Em Inicialização

---

## 📝 Próximos Passos

### Passo 1: Brainstorm (30-60 min)
Leia: BOOTSTRAP.md → PASSO 2

Diga ao Claude Code:
\`\`\`
Vou usar a skill project-brainstorm para validar minha ideia.

Problema: $PROJECT_DESC

Ative a skill de brainstorm para me ajudar a validar a ideia,
explorar possibilidades, decidir a stack e priorizar features.
\`\`\`

**Resultado esperado:** brainstorm-resultado.md

---

### Passo 2: Decisão (5 min)
Após o brainstorm, decida:
- [ ] CLAUDE-SKILLS (simples/rápido)
- [ ] ANTIGRAVITY-SKILLS (complexo/profundo)

---

### Passo 3: Gerar PRD (20-30 min)
Diga ao Claude Code:
\`\`\`
Crie um PRD usando a skill prd-writer
baseado no brainstorm que fizemos.
\`\`\`

**Resultado esperado:** PRD.md

---

### Passo 4: Planejar Execução (30-45 min)
Diga ao Claude Code:
\`\`\`
Crie um plano de execução usando a skill project-kickstarter.
[COLA O PRD]
\`\`\`

**Resultado esperado:** PLANO-EXECUCAO.md + CLAUDE.md

---

### Passo 5: Começar Desenvolvimento
Siga o PLANO-EXECUCAO.md e use as skills conforme necessário.

---

## 📊 Status do Projeto

| Fase | Status | Responsável | Data |
|------|--------|-------------|------|
| Brainstorm | ⬜ Não iniciado | - | - |
| PRD | ⬜ Não iniciado | - | - |
| Plano | ⬜ Não iniciado | - | - |
| Desenvolvimento | ⬜ Não iniciado | - | - |
| Testes | ⬜ Não iniciado | - | - |
| Deploy | ⬜ Não iniciado | - | - |

---

## 📂 Estrutura do Projeto

\`\`\`
$PROJECT_NAME/
├── 📋 DOCUMENTAÇÃO
│   ├── PROJECT-INIT.md (este arquivo)
│   ├── brainstorm-resultado.md (Passo 2)
│   ├── PRD.md (Passo 3)
│   ├── PLANO-EXECUCAO.md (Passo 4)
│   ├── CLAUDE.md (Instruções geradas)
│   └── BOOTSTRAP.md (guia dos 6 passos)
│
├── 🎯 SKILLS TEMPLATES
│   ├── claude-skills/ (use se simples)
│   └── antigravity-skills/ (use se complexo)
│
├── 💻 CÓDIGO (criar conforme desenvolvimento)
│   ├── src/
│   ├── public/
│   ├── package.json
│   └── ...
│
└── 📚 GUIAS (referência)
    ├── README.md
    ├── START-HERE.md
    └── ...
\`\`\`

---

## 🎬 Comece Agora!

1. Abra este projeto com Claude Code
2. Leia BOOTSTRAP.md
3. Execute PASSO 2 (Brainstorm)
4. Siga os próximos passos
5. Desenvolva com confiança!

---

**Pronto para começar! 🚀**
EOF

echo -e "${GREEN}✅ Arquivo PROJECT-INIT.md criado${NC}"
echo ""

# Passo 8: Sucesso!
echo "════════════════════════════════════════════════════════════════"
echo -e "${GREEN}✅ PROJETO INICIALIZADO COM SUCESSO!${NC}"
echo "════════════════════════════════════════════════════════════════"
echo ""
echo -e "${BLUE}Próximos passos:${NC}"
echo ""
echo "1. Entre na pasta do projeto:"
echo -e "   ${YELLOW}cd $PROJECT_PATH${NC}"
echo ""
echo "2. Abra com Claude Code:"
echo -e "   ${YELLOW}(Abra a pasta $PROJECT_PATH com Claude Code)${NC}"
echo ""
echo "3. Leia o arquivo de inicialização:"
echo -e "   ${YELLOW}PROJECT-INIT.md${NC}"
echo ""
echo "4. Siga o passo a passo:"
echo -e "   ${YELLOW}BOOTSTRAP.md → PASSO 2 (Brainstorm)${NC}"
echo ""
echo "════════════════════════════════════════════════════════════════"
echo ""
echo -e "${GREEN}🎉 Seu projeto está 100% pronto para começar!${NC}"
echo ""

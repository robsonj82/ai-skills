#!/bin/bash

###############################################################################
#              VALIDATE-PROJECT — Validar Estrutura do Projeto
#
# Uso: ./VALIDATE-PROJECT.sh
# Verifica se projeto tem todos os arquivos essenciais
#
###############################################################################

set -e

# Cores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🔍 Validando estrutura do projeto...${NC}"
echo ""

ERRORS=0
WARNINGS=0

# ============================================================================
# CHECK 1: Arquivos Obrigatórios
# ============================================================================

echo -e "${YELLOW}📋 Verificando arquivos obrigatórios...${NC}"

if [ ! -f "docs/PRD.md" ]; then
    echo -e "${RED}❌ PRD.md não encontrado em docs/PRD.md${NC}"
    ERRORS=$((ERRORS+1))
else
    echo -e "${GREEN}✅ docs/PRD.md${NC}"
fi

if [ ! -f "CLAUDE.md" ]; then
    echo -e "${RED}❌ CLAUDE.md não encontrado na raiz${NC}"
    ERRORS=$((ERRORS+1))
else
    echo -e "${GREEN}✅ CLAUDE.md${NC}"
fi

if [ ! -f "docs/PLANO-EXECUCAO.md" ]; then
    echo -e "${YELLOW}⚠️  docs/PLANO-EXECUCAO.md não encontrado (OK se ainda não criou)${NC}"
    WARNINGS=$((WARNINGS+1))
else
    echo -e "${GREEN}✅ docs/PLANO-EXECUCAO.md${NC}"
fi

if [ ! -f "package.json" ]; then
    echo -e "${RED}❌ package.json não encontrado (execute: npm init)${NC}"
    ERRORS=$((ERRORS+1))
else
    echo -e "${GREEN}✅ package.json${NC}"
fi

echo ""

# ============================================================================
# CHECK 2: CLAUDE.md tem seções obrigatórias?
# ============================================================================

echo -e "${YELLOW}📋 Verificando conteúdo do CLAUDE.md...${NC}"

REQUIRED_SECTIONS=(
    "PROTOCOLO DE EXECUÇÃO"
    "Skills por Domínio"
    "Regras Técnicas"
    "PROGRESSO"
)

for section in "${REQUIRED_SECTIONS[@]}"; do
    if grep -q "$section" CLAUDE.md; then
        echo -e "${GREEN}✅ Seção: $section${NC}"
    else
        echo -e "${RED}❌ Seção ausente: $section${NC}"
        ERRORS=$((ERRORS+1))
    fi
done

echo ""

# ============================================================================
# CHECK 3: Configuração de código
# ============================================================================

echo -e "${YELLOW}📋 Verificando configuração do código...${NC}"

if [ -f "tsconfig.json" ]; then
    # Verificar se tem "strict": true
    if grep -q '"strict": true' tsconfig.json; then
        echo -e "${GREEN}✅ TypeScript strict mode ativado${NC}"
    else
        echo -e "${YELLOW}⚠️  TypeScript strict mode desativado (recomenda-se ativar)${NC}"
        WARNINGS=$((WARNINGS+1))
    fi
else
    echo -e "${YELLOW}⚠️  tsconfig.json não encontrado (será criado pelo Next.js)${NC}"
    WARNINGS=$((WARNINGS+1))
fi

if [ -f ".eslintrc.json" ] || [ -f ".eslintrc.js" ]; then
    echo -e "${GREEN}✅ ESLint configurado${NC}"
else
    echo -e "${YELLOW}⚠️  ESLint não configurado (recomenda-se adicionar)${NC}"
    WARNINGS=$((WARNINGS+1))
fi

echo ""

# ============================================================================
# CHECK 4: Segurança
# ============================================================================

echo -e "${YELLOW}📋 Verificando segurança...${NC}"

if [ -f ".env.local" ]; then
    echo -e "${YELLOW}⚠️  .env.local existe${NC}"

    # Verificar se está no .gitignore
    if grep -q ".env.local" .gitignore 2>/dev/null; then
        echo -e "${GREEN}✅ .env.local no .gitignore${NC}"
    else
        echo -e "${RED}❌ .env.local NÃO está no .gitignore (RISCO DE SEGURANÇA!)${NC}"
        ERRORS=$((ERRORS+1))
    fi
else
    echo -e "${GREEN}✅ .env.local não existe (será criado depois)${NC}"
fi

if grep -q "password\|secret\|api_key" CLAUDE.md 2>/dev/null | grep -v "Hash"; then
    echo -e "${YELLOW}⚠️  CLAUDE.md menciona passwords (verifique se está expondo secrets)${NC}"
    WARNINGS=$((WARNINGS+1))
fi

echo ""

# ============================================================================
# CHECK 5: Dependências
# ============================================================================

echo -e "${YELLOW}📋 Verificando dependências críticas...${NC}"

if [ -f "package.json" ]; then
    REQUIRED_DEPS=("next" "react" "typescript" "prisma")

    for dep in "${REQUIRED_DEPS[@]}"; do
        if grep -q "\"$dep\"" package.json; then
            echo -e "${GREEN}✅ $dep${NC}"
        else
            echo -e "${YELLOW}⚠️  $dep não encontrado (pode ser instalado depois)${NC}"
            WARNINGS=$((WARNINGS+1))
        fi
    done
fi

echo ""

# ============================================================================
# CHECK 6: Estrutura de pastas
# ============================================================================

echo -e "${YELLOW}📋 Verificando estrutura de pastas...${NC}"

REQUIRED_DIRS=("docs" "src" "public")

for dir in "${REQUIRED_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo -e "${GREEN}✅ $dir/${NC}"
    else
        echo -e "${YELLOW}⚠️  $dir/ não encontrado (pode ser criado depois)${NC}"
        WARNINGS=$((WARNINGS+1))
    fi
done

echo ""

# ============================================================================
# RESULTADO FINAL
# ============================================================================

echo "════════════════════════════════════════════════════════════════"

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✅ Validação bem-sucedida!${NC}"
    echo ""
    if [ $WARNINGS -eq 0 ]; then
        echo -e "${GREEN}Tudo perfeito! Nenhum aviso.${NC}"
    else
        echo -e "${YELLOW}⚠️  $WARNINGS aviso(s) encontrado(s) (não são críticos)${NC}"
    fi
    EXIT_CODE=0
else
    echo -e "${RED}❌ Validação FALHOU${NC}"
    echo ""
    echo -e "${RED}$ERRORS erro(s) encontrado(s):${NC}"
    echo "- Corrija os erros acima antes de continuar"
    echo "- Se precisar de ajuda, leia: docs/PRD.md ou CLAUDE.md"
    EXIT_CODE=1
fi

echo "════════════════════════════════════════════════════════════════"
echo ""

exit $EXIT_CODE

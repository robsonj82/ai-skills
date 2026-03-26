#!/bin/bash

###############################################################################
#           GENERATE-QA-CHECKLIST — Gerar Checklist de QA
#
# Uso: ./GENERATE-QA-CHECKLIST.sh
# Gera checklist de QA automático
#
###############################################################################

set -e

# Cores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}📋 Gerando checklist de QA...${NC}"
echo ""

# Extrair nome do projeto do PRD ou usar default
PROJECT_NAME="Projeto"
if [ -f "docs/PRD.md" ]; then
    PROJECT_NAME=$(grep "^# " docs/PRD.md | head -1 | sed 's/^# //')
fi

cat > docs/QA-CHECKLIST.md << 'EOFQA'
# QA Checklist — Validação Completa do Projeto

**Execute ANTES de considerar o projeto "PRONTO".**

Use este checklist para validação completa. Marque cada item conforme testa.

---

## 🔴 SEGURANÇA (PRIORIDADE MÁXIMA)

**LEIA ANTES: `~/.claude/skills/owasp-security.md`**

### Autenticação
- [ ] Login com email/senha corretos funciona
- [ ] Login com credenciais erradas mostra erro (sem revelar qual campo está errado)
- [ ] Rate limiting bloqueia após 5 tentativas
- [ ] Sessão persiste ao recarregar a página
- [ ] Logout limpa a sessão completamente
- [ ] Rota protegida sem sessão → redireciona para /login

### Autorização
- [ ] Usuário com perfil A tentando acessar recurso de perfil B → 403
- [ ] Se multi-tenant: dados de workspace A inacessíveis pelo workspace B
- [ ] Tokens expiram (verificar headers)

### Dados
- [ ] Inputs com caracteres especiais são tratados corretamente
- [ ] Campos obrigatórios retornam erro quando vazios
- [ ] Numbers validam intervalo (ex: quantidade >= 0)
- [ ] Emails são validados no servidor
- [ ] Senhas têm requisitos claros (ex: 8+ chars, 1 maiúscula)

### Segurança de API
- [ ] TODAS as rotas /api têm autenticação
- [ ] Rate limiting em endpoints de auth
- [ ] Headers de segurança configurados (leia: next.config.js)
- [ ] CORS está correto (se necessário)
- [ ] HTTPS em produção

---

## 🧪 TESTES DE INTERFACE (Playwright)

**LEIA ANTES: `~/.claude/skills/webapp-testing.md`**

**Rodar testes:**
```bash
npx playwright test
# Ou interativo:
npx playwright test --ui
```

### Fluxos Críticos
- [ ] [Fluxo 1]: Testar do início ao fim sem erros
- [ ] [Fluxo 2]: Testar do início ao fim sem erros
- [ ] [Fluxo Principal]: Validar resultado final

### Estados Especiais
- [ ] Lista vazia: Mensagem apropriada é exibida?
- [ ] Carregando: Skeleton/spinner aparece?
- [ ] Erro de API: Mensagem amigável é mostrada (não erro técnico)?
- [ ] Sem permissão: Página 403 com mensagem clara?

### Responsividade
- [ ] Funciona em iPhone 12 (DevTools)
- [ ] Funciona em iPad (DevTools)
- [ ] Funciona em Android (DevTools)
- [ ] Elementos não cortam/overflow em telas pequenas

### Performance
- [ ] Página principal carrega em < 3 segundos
- [ ] Listagens são fluidas (não travam)
- [ ] Ações respondem imediatamente

---

## 👥 TESTES DE UX (Manual)

**Abra `http://localhost:3000` e teste:**

### Funcionalidades Principais
- [ ] [Feature 1]: Funciona como documentado?
- [ ] [Feature 2]: Funciona como documentado?
- [ ] [Feature N]: Funciona como documentado?

### Formulários
- [ ] Campos com label e placeholder claro
- [ ] Validação em tempo real (feedback visual)
- [ ] Submit desabilitado se inválido
- [ ] Mensagens de erro são úteis
- [ ] Sucesso mostra feedback positivo

### Navegação
- [ ] Menu funciona
- [ ] Breadcrumb (se existe) está correto
- [ ] Links internos funcionam
- [ ] Voltar/Avançar no navegador funciona

### Design
- [ ] Cores têm contraste suficiente
- [ ] Botões são clicáveis (não muito pequenos)
- [ ] Espaçamento é consistente
- [ ] Tipografia é legível
- [ ] Dark mode (se existe) funciona

### Acessibilidade
- [ ] Tab navega todos elementos interativos
- [ ] Teclado (Enter/Space) ativa botões
- [ ] Screen reader consegue ler conteúdo (teste no browser)

---

## 🏗️ QUALIDADE DE CÓDIGO

**Rodar automaticamente:**

```bash
# Linting
npm run lint
# ✅ Esperado: nenhum erro

# Build
npm run build
# ✅ Esperado: build completo sem erros TypeScript

# Testes (se existem)
npm run test
# ✅ Esperado: todos os testes passando
```

### Verificações Manuais
- [ ] Sem `console.log` em produção
- [ ] Sem `TODO` ou `FIXME` não resolvidos
- [ ] Sem commented-out code
- [ ] Variáveis têm nomes claros (não abreviadas)
- [ ] Funções têm máximo 20 linhas (refatorar se maior)

---

## 🗄️ BANCO DE DADOS

```bash
# Verificar sincronização
npx prisma db push
# ✅ Esperado: "Your database is now in sync"

# Visualizar dados
npx prisma studio
```

- [ ] Schema está sincronizado
- [ ] Dados de teste existem
- [ ] Relacionamentos funcionam
- [ ] Constraints funcionam (ex: unique email)

---

## 📝 DOCUMENTAÇÃO

- [ ] README.md existe e tem instruções de setup
- [ ] CLAUDE.md tem protocolo de execução claro
- [ ] PRD.md está atualizado
- [ ] Comentários no código explicam o "por quê" (não o "o quê")

---

## 🚀 PRONTO PARA DEPLOY?

Marque quando pronto:

- [ ] ✅ SEGURANÇA — Todos os itens passando
- [ ] ✅ TESTES — Playwright rodando com sucesso
- [ ] ✅ UX — Manual testing completo
- [ ] ✅ CÓDIGO — Lint e build sem erros
- [ ] ✅ BANCO — Sincronizado e com dados
- [ ] ✅ DOCUMENTAÇÃO — Completa e atualizada

---

## 🔄 Se Algum Item Falhar

**NÃO AVANCE PARA DEPLOY.**

1. Identifique o problema
2. Leia o erro completamente
3. Se é de segurança (🔴): corrija ANTES de qualquer coisa
4. Se é de UI/UX: corrija ou documente por que deixou assim
5. Rode o checklist novamente
6. Quando TUDO passar → deploy

---

## 📊 Resultado Final

**Quando completar o checklist:**

```
Segurança:       ✅ PASS
Testes:          ✅ PASS
UX Manual:       ✅ PASS
Código:          ✅ PASS
Banco:           ✅ PASS
Documentação:    ✅ PASS

RESULTADO: ✅ PRONTO PARA DEPLOY
```

---

**Criado:** $(date '+%Y-%m-%d')

Não pule este checklist. Ele é sua garantia de qualidade antes de publicar.

EOFQA

echo -e "${GREEN}✅ QA Checklist gerado com sucesso!${NC}"
echo ""
echo -e "${BLUE}📝 Arquivo criado: docs/QA-CHECKLIST.md${NC}"
echo ""
echo -e "${YELLOW}Próximos passos:${NC}"
echo "1. Leia: docs/QA-CHECKLIST.md"
echo "2. Execute cada item"
echo "3. Marque conforme testa"
echo "4. Quando TUDO for ✅ → deploy"
echo ""
echo -e "${GREEN}✨ Qualidade garantida!${NC}"

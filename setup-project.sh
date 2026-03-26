#!/bin/bash

# setup-project.sh
# Automatiza a criação de symlinks para as skills unificadas.

# Caminho absoluto para a pasta de skills unificadas
SKILLS_DIR="$(cd "$(dirname "$0")/unified-skills" && pwd)"

echo "🚀 Iniciando setup de skills no projeto atual..."

# Criar diretórios se não existirem
mkdir -p .claude
mkdir -p .agent

# Remover links ou pastas antigas para evitar erros
rm -rf .claude/skills
rm -rf .agent/skills

# Criar Symlinks
ln -s "$SKILLS_DIR" .claude/skills
ln -s "$SKILLS_DIR" .agent/skills

echo "✅ Symlinks criados com sucesso!"
echo "📍 Destino: $SKILLS_DIR"
echo ""
echo "Agora você pode usar '/' no Claude CLI ou Antigravity e ver todas as 51 skills disponíveis."

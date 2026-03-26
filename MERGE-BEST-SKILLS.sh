#!/bin/bash

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║      SCRIPT: Mesclar Melhores Skills (Claude + Antigravity)    ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo

SKILLS_DIR="/Users/robsonjosesoares/Projects/public/skills"
CLAUDE_SKILLS="$SKILLS_DIR/claude-skills"
ANTIGRAVITY_SKILLS="$SKILLS_DIR/antigravity-skills/.agent/skills"

echo "📍 Diretórios:"
echo "   Claude Skills:    $CLAUDE_SKILLS"
echo "   Antigravity:      $ANTIGRAVITY_SKILLS"
echo

read -p "Qual operação? (1=Copiar Antigravity→Claude, 2=Copiar Claude→Antigravity, 3=Ambas): " choice

if [[ $choice == "1" || $choice == "3" ]]; then
    echo
    echo "🚀 Copiando skills técnicas do Antigravity para Claude..."
    echo
    
    TECHNICAL_SKILLS=(
        "nextjs-react-expert"
        "api-patterns"
        "testing-patterns"
        "python-patterns"
        "nodejs-best-practices"
        "database-design"
        "deployment-procedures"
        "performance-profiling"
    )
    
    for skill in "${TECHNICAL_SKILLS[@]}"; do
        if [ -d "$ANTIGRAVITY_SKILLS/$skill" ]; then
            echo "   ✓ Copiando $skill..."
            cp -r "$ANTIGRAVITY_SKILLS/$skill" "$CLAUDE_SKILLS/" 2>/dev/null
        else
            echo "   ✗ $skill não encontrado"
        fi
    done
    
    echo
    echo "✅ Cópia do Antigravity para Claude concluída!"
fi

if [[ $choice == "2" || $choice == "3" ]]; then
    echo
    echo "🎨 Copiando skills de design/content de Claude para Antigravity..."
    echo
    
    DESIGN_SKILLS=(
        "skill-creator"
        "algorithmic-art"
        "theme-factory"
        "slack-gif-creator"
        "brand-guidelines"
    )
    
    for skill in "${DESIGN_SKILLS[@]}"; do
        if [ -d "$CLAUDE_SKILLS/$skill" ]; then
            echo "   ✓ Copiando $skill..."
            cp -r "$CLAUDE_SKILLS/$skill" "$ANTIGRAVITY_SKILLS/" 2>/dev/null
        else
            echo "   ✗ $skill não encontrado"
        fi
    done
    
    echo
    echo "✅ Cópia de Claude para Antigravity concluída!"
fi

echo
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║ 🎉 Operação Concluída!                                        ║"
echo "║                                                                ║"
echo "║ Agora você tem as melhores skills em ambas as estruturas!    ║"
echo "╚════════════════════════════════════════════════════════════════╝"

# Project Template with Unified Skills

Este é um template para iniciar novos projetos com suporte a Claude CLI e Antigravity, usando o repositório central de skills.

## Como usar

1. Copie o conteúdo desta pasta para a raiz do seu novo projeto.
2. No terminal, na raiz do projeto, rode o script de setup:
   ```bash
   /path/to/skills/setup-project.sh
   ```
3. O script criará os symlinks necessários para que ambas as ferramentas acessem as skills unificadas.

## Estrutura
- `.claude/skills`: Link para o repositório central de skills.
- `.agent/skills`: Link para o repositório central de skills.

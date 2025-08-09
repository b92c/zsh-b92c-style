#!/bin/bash

set -e

# Cores para saída
GREEN="\e[32m"
YELLOW="\e[33m"
RESET="\e[0m"

echo -e "${GREEN}[1/3] Instalando dependências...${RESET}"
sudo apt update -y
sudo apt install -y figlet lolcat boxes

echo -e "${GREEN}[2/3] Adicionando personalização no .zshrc...${RESET}"

ZSHRC="$HOME/.zshrc"
CUSTOM_MARK="# >>> CUSTOM ASCII <<<"

# Verifica se já está configurado
if grep -q "$CUSTOM_MARK" "$ZSHRC"; then
  echo -e "${YELLOW}Já existe configuração no seu .zshrc. Pulando esta etapa.${RESET}"
else
  cat <<'EOF' >>"$ZSHRC"

# >>> CUSTOM ASCII <<<
clear
figlet -c b92c | lolcat
echo "   (⌐■_■)" | lolcat
echo
echo "Talk is cheap. Show me the code. - Linus Torvalds" | boxes -d parchment -p h8 | lolcat
echo
# >>> END CUSTOM ASCII <<<

EOF
  echo -e "${GREEN}Personalização adicionada com sucesso ao .zshrc!${RESET}"
fi

echo -e "${GREEN}[3/3] Aplicando alterações...${RESET}"
source "$ZSHRC"

echo -e "${GREEN}✅ Instalação concluída! Abra um novo terminal para ver o efeito.${RESET}"

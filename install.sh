#!/data/data/com.termux/files/usr/bin/bash

# ANSI Color Codes
CYAN='\033[1;36m'
GREEN='\033[1;32m'
RESET='\033[0m'

echo -e "${CYAN}Iniciando a instalação do Impure NFO Viewer...${RESET}"

# Atualizar pacotes
echo -e "${GREEN}[1/3] Atualizando pacotes do sistema...${RESET}"
pkg update -y && pkg upgrade -y

# Instalar dependências
echo -e "${GREEN}[2/3] Instalando Python e Git...${RESET}"
pkg install python git -y

# Verificar se a pasta já existe
if [ -d "impure-viewer" ]; then
    echo -e "${CYAN}Pasta do projeto já existe. Atualizando...${RESET}"
    cd impure-viewer && git pull
else
    echo -e "${GREEN}[3/3] Clonando o repositório...${RESET}"
    git clone https://github.com/etromsilvasantos-pixel/impure-viewer.git
    cd impure-viewer
fi

# Criar um alias para facilitar a execução futura
echo "alias impure='python $HOME/impure-viewer/viewer.py'" >> ~/.bashrc
source ~/.bashrc

echo -e "${CYAN}===========================================${RESET}"
echo -e "${GREEN}Instalação concluída com sucesso!${RESET}"
echo -e "Para rodar o sistema agora, use: ${CYAN}python viewer.py${RESET}"
echo -e "Para rodar futuramente de qualquer lugar, digite: ${CYAN}impure${RESET}"
echo -e "${CYAN}===========================================${RESET}"

# Executar pela primeira vez
python viewer.py

#!/data/data/com.termux/files/usr/bin/bash

# ANSI Color Codes
CYAN='\033[1;36m'
GREEN='\033[1;32m'
RED='\033[1;31m'
RESET='\033[0m'

echo -e "${CYAN}Iniciando a correção e instalação do Impure NFO Viewer...${RESET}"

# Atualizar pacotes
echo -e "${GREEN}[1/3] Verificando dependências...${RESET}"
pkg update -y && pkg upgrade -y
pkg install python git -y

# Entrar na pasta do projeto
cd $HOME
if [ -d "impure-viewer" ]; then
    echo -e "${CYAN}Atualizando repositório existente...${RESET}"
    cd impure-viewer && git reset --hard && git pull
else
    echo -e "${GREEN}[2/3] Clonando o repositório...${RESET}"
    git clone https://github.com/etromsilvasantos-pixel/impure-viewer.git
    cd impure-viewer
fi

# Criar um comando executável no sistema (mais garantido que alias)
echo -e "${GREEN}[3/3] Configurando comando 'impure'...${RESET}"
BIN_PATH="$PREFIX/bin/impure"
echo "#!/data/data/com.termux/files/usr/bin/bash" > $BIN_PATH
echo "python $HOME/impure-viewer/viewer.py" >> $BIN_PATH
chmod +x $BIN_PATH

echo -e "${CYAN}===========================================${RESET}"
echo -e "${GREEN}Instalação concluída com sucesso!${RESET}"
echo -e "Agora você pode digitar apenas ${CYAN}impure${RESET} de qualquer lugar!"
echo -e "${CYAN}===========================================${RESET}"

# Executar agora
impure

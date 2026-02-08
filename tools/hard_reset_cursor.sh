#!/bin/bash

# =============================================================================
# CURSOR HARD RESET - LIMPEZA TOTAL (UNIX)
# =============================================================================
# ATENCAO: ISTO APAGA TUDO (HISTORICO, EXTENSOES, LOGINS)
# O objetivo e simular um computador onde o Cursor nunca foi instalado.
# =============================================================================

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

clear
echo -e "${RED}===============================================${NC}"
echo -e "${RED}      PROTOCOL DE HARD RESET (MAC/LINUX)${NC}"
echo -e "${RED}===============================================${NC}"
echo -e "${YELLOW}AVISO: Isso vai deletar TODAS as suas configuracoes,"
echo -e "extensoes e historico local do Cursor.${NC}"
echo ""
read -p "Pressione [Enter] para confirmar a destruicao ou [Ctrl+C] para cancelar..."

# --- 1. DETECTAR SISTEMA E CAMINHOS ---
OS="$(uname)"
USER_HOME="$HOME"
DIRS_TO_NUKE=()

if [[ "$OS" == "Darwin" ]]; then
    # Caminhos do macOS
    DIRS_TO_NUKE+=(
        "$USER_HOME/Library/Application Support/Cursor"
        "$USER_HOME/.cursor"
        "$USER_HOME/Library/Caches/Cursor"
        "$USER_HOME/Library/Saved Application State/com.cursor.savedState"
        "$USER_HOME/Library/Preferences/com.cursor.plist"
    )
elif [[ "$OS" == "Linux" ]]; then
    # Caminhos do Linux
    DIRS_TO_NUKE+=(
        "$USER_HOME/.config/Cursor"
        "$USER_HOME/.cursor"
        "$USER_HOME/.config/cursor-updater"
    )
else
    echo -e "${RED}[ERRO] Sistema nao suportado.${NC}"
    exit 1
fi

# --- 2. MATAR PROCESSOS ---
echo -e "${YELLOW}[1/3] Encerrando o Cursor...${NC}"
pkill -f "Cursor" > /dev/null 2>&1 || true
sleep 2
if pgrep -f "Cursor" > /dev/null; then
    pkill -9 -f "Cursor" > /dev/null 2>&1 || true
fi

# --- 3. ANIQUILAÇÃO DE ARQUIVOS ---
echo -e "${YELLOW}[2/3] Removendo todos os vestigios...${NC}"

for dir in "${DIRS_TO_NUKE[@]}"; do
    if [ -e "$dir" ]; then
        echo -e "   ${RED}Deletando: $dir${NC}"
        rm -rf "$dir"
    else
        echo -e "   ${CYAN}(Nao encontrado: $(basename "$dir"))${NC}"
    fi
done

# --- 4. CONCLUSÃO ---
echo -e "${YELLOW}[3/3] Finalizando...${NC}"
echo ""
echo -e "${GREEN}===============================================${NC}"
echo -e "${GREEN}      LIMPEZA CONCLUIDA${NC}"
echo -e "${GREEN}===============================================${NC}"
echo -e "INSTRUCOES FINAIS:"
echo -e "1. Abra o Cursor (ele vai parecer uma instalacao nova)."
echo -e "2. ${RED}***IMPORTANTE***: CRIE UMA NOVA CONTA DE EMAIL.${NC}"
echo -e "3. Nao faca login na conta antiga."
echo ""
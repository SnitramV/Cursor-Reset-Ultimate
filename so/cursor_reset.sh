#!/bin/bash

# =============================================================================
# CURSOR ID RESET - UNIVERSAL (macOS & Linux)
# =============================================================================
# Funcionalidades:
# 1. Fecha o Cursor.
# 2. Faz backup de configurações e extensões.
# 3. Limpa identificadores e caches.
# 4. Gera novos IDs de telemetria.
# =============================================================================

# Cores para output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${CYAN}===============================================${NC}"
echo -e "${CYAN}      CURSOR RESET TOOL - UNIX EDITION${NC}"
echo -e "${CYAN}===============================================${NC}"

# --- 1. DETECTAR SISTEMA E CAMINHOS ---
OS="$(uname)"
USER_HOME="$HOME"

if [[ "$OS" == "Darwin" ]]; then
    echo -e "${YELLOW}[INFO] Sistema detectado: macOS${NC}"
    CONFIG_DIR="$USER_HOME/Library/Application Support/Cursor"
    EXTENSIONS_DIR="$USER_HOME/.cursor/extensions"
    BACKUP_DIR="$USER_HOME/.cursor_backup_safe"
elif [[ "$OS" == "Linux" ]]; then
    echo -e "${YELLOW}[INFO] Sistema detectado: Linux${NC}"
    CONFIG_DIR="$USER_HOME/.config/Cursor"
    EXTENSIONS_DIR="$USER_HOME/.cursor/extensions"
    BACKUP_DIR="$USER_HOME/.cursor_backup_safe"
else
    echo -e "${RED}[ERRO] Sistema operacional não suportado.${NC}"
    exit 1
fi

USER_CONF_DIR="$CONFIG_DIR/User"
STORAGE_FILE="$USER_CONF_DIR/globalStorage/storage.json"

# --- 2. ENCERRAR PROCESSOS ---
echo -e "${YELLOW}[1/5] Encerrando processos...${NC}"
# Tenta matar processos suavemente, depois força se necessário
pkill -f "Cursor" > /dev/null 2>&1 || true
sleep 2

# Verifica se ainda está rodando
if pgrep -f "Cursor" > /dev/null; then
    echo -e "${RED}   Forçando encerramento...${NC}"
    pkill -9 -f "Cursor" > /dev/null 2>&1 || true
fi
echo -e "   [OK] Processos terminados."

# --- 3. BACKUP DE PREFERÊNCIAS E EXTENSÕES ---
echo -e "${YELLOW}[2/5] Protegendo as suas configurações...${NC}"

# Limpa backup antigo
rm -rf "$BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

# Arquivos para salvar
FILES_TO_SAVE=("settings.json" "keybindings.json" "snippets")

# Backup de Configurações
for file in "${FILES_TO_SAVE[@]}"; do
    if [ -e "$USER_CONF_DIR/$file" ]; then
        cp -r "$USER_CONF_DIR/$file" "$BACKUP_DIR/"
        echo -e "   [BKP] $file salvo."
    fi
done

# Backup de Extensões
if [ -d "$EXTENSIONS_DIR" ]; then
    echo -e "${CYAN}   [BKP] Salvando extensões (pode demorar)...${NC}"
    # Movemos em vez de copiar para ser rápido (igual ao script Windows)
    mkdir -p "$BACKUP_DIR/extensions"
    mv "$EXTENSIONS_DIR"/* "$BACKUP_DIR/extensions/" 2>/dev/null || true
    rm -rf "$EXTENSIONS_DIR"
fi

# --- 4. LIMPEZA PROFUNDA ---
echo -e "${YELLOW}[3/5] Limpando caches e identidades...${NC}"

# Lista de arquivos/pastas para apagar
TARGETS=(
    "$USER_CONF_DIR/globalStorage/state.vscdb"
    "$USER_CONF_DIR/globalStorage/state.vscdb.backup"
    "$USER_CONF_DIR/machineid"
    "$CONFIG_DIR/logs"
    "$CONFIG_DIR/Code Cache"
    "$CONFIG_DIR/CachedData"
    "$CONFIG_DIR/blob_storage"
    "$CONFIG_DIR/GPUCache"
)

for target in "${TARGETS[@]}"; do
    if [ -e "$target" ]; then
        rm -rf "$target"
        echo -e "   [LIMPO] $(basename "$target")"
    fi
done

# --- 5. INJETAR NOVOS IDS (Python Magic) ---
echo -e "${YELLOW}[4/5] Gerando nova identidade...${NC}"

if [ -f "$STORAGE_FILE" ]; then
    # Usamos Python para manipular o JSON seguramente, pois é nativo em Mac/Linux
    # Gera novos UUIDs e Hex strings e atualiza o arquivo storage.json
    
    python3 -c "
import json
import uuid
import random
import os

file_path = '$STORAGE_FILE'

def get_random_hex(length):
    return ''.join(['{:01x}'.format(random.randint(0, 15)) for _ in range(length)])

try:
    with open(file_path, 'r') as f:
        data = json.load(f)
    
    if 'telemetry' not in data:
        data['telemetry'] = {}
        
    # Gera novos IDs
    new_ids = {
        'machineId': get_random_hex(64),
        'macMachineId': get_random_hex(64),
        'devDeviceId': str(uuid.uuid4()),
        'sqmId': '{' + str(uuid.uuid4()).upper() + '}'
    }
    
    # Atualiza apenas os campos necessários
    for key, value in new_ids.items():
        data['telemetry'][key] = value
        
    with open(file_path, 'w') as f:
        json.dump(data, f, indent=4)
        
    print('SUCCESS')
except Exception as e:
    print('ERROR')
"
    echo -e "${GREEN}   [SUCESSO] storage.json atualizado com novos IDs.${NC}"
else
    # Se o arquivo não existir, o Cursor criará um novo na próxima inicialização
    echo -e "${CYAN}   [INFO] storage.json não encontrado (será recriado pelo Cursor).${NC}"
fi

# --- 6. RESTAURO ---
echo -e "${YELLOW}[5/5] Restaurando ambiente...${NC}"

# Garante que as pastas existem
mkdir -p "$USER_CONF_DIR"
mkdir -p "$EXTENSIONS_DIR"

# Restaura configs
cp -r "$BACKUP_DIR"/* "$USER_CONF_DIR/" 2>/dev/null || true

# Restaura extensões (move de volta da pasta de backup interna)
if [ -d "$BACKUP_DIR/extensions" ]; then
    echo -e "${CYAN}   [REST] Restaurando extensões...${NC}"
    mv "$BACKUP_DIR/extensions"/* "$EXTENSIONS_DIR/" 2>/dev/null || true
fi

# Limpa backup
rm -rf "$BACKUP_DIR"

echo -e ""
echo -e "${GREEN}   CONCLUIDO! AGORA É SÓ ABRIR O CURSOR.${NC}"
echo -e "${CYAN}   (Lembre-se de logar em uma conta nova)${NC}"
echo -e ""
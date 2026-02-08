#!/bin/bash

# =============================================================================
# CURSOR RESET TOOL - CYBERPUNK EDITION (UNIX v3.0)
# =============================================================================

# --- 0. CONFIGURAÇÕES DE CORES E ESTILO ---
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
GRAY='\033[0;90m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# --- FUNÇÕES VISUAIS ---

center_text() {
    local text="$1"
    local color="$2"
    local width=$(tput cols)
    local padding=$(( (width - ${#text}) / 2 ))
    printf "%${padding}s" ""
    echo -e "${color}${text}${NC}"
}

show_header() {
    clear
    echo -e "\n\n"
    center_text " ██████╗██╗   ██╗██████╗ ███████╗ ██████╗ ██████╗ " "$CYAN"
    center_text "██╔════╝██║   ██║██╔══██╗██╔════╝██╔═══██╗██╔══██╗" "$CYAN"
    center_text "██║     ██║   ██║██████╔╝███████╗██║   ██║██████╔╝" "$CYAN"
    center_text "██║     ██║   ██║██╔══██╗╚════██║██║   ██║██╔══██╗" "$CYAN"
    center_text "╚██████╗╚██████╔╝██║  ██║███████║╚██████╔╝██║  ██║" "$CYAN"
    center_text " ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝" "$CYAN"
    echo ""
    center_text ">>> UNIX EDITION v3.0 | BY SNITRAM" "$GRAY"
    center_text "=================================================" "$GRAY"
    echo -e "\n"
}

draw_progress() {
    local percent=$1
    local task=$2
    local bar_size=40
    local filled=$(( percent * bar_size / 100 ))
    local empty=$(( bar_size - filled ))
    
    # Cria as barras
    local bar_fill=$(printf "%${filled}s" | tr ' ' '|')
    local bar_empty=$(printf "%${empty}s" | tr ' ' '.')
    
    printf "\r     ${GRAY}[${CYAN}%s${GRAY}%s${GRAY}] ${GREEN}%d%% ${GRAY}:: %-30s${NC}" "$bar_fill" "$bar_empty" "$percent" "$task"
}

log_info() { echo -e "\n     ${YELLOW}[+] $1${NC}"; }
log_good() { echo -e "\n     ${GREEN}[OK] $1${NC}"; }

# --- 1. DETECÇÃO DE AMBIENTE ---
show_header
OS="$(uname)"
USER_HOME="$HOME"

if [[ "$OS" == "Darwin" ]]; then
    CONFIG_DIR="$USER_HOME/Library/Application Support/Cursor"
    EXTENSIONS_DIR="$USER_HOME/.cursor/extensions"
elif [[ "$OS" == "Linux" ]]; then
    CONFIG_DIR="$USER_HOME/.config/Cursor"
    EXTENSIONS_DIR="$USER_HOME/.cursor/extensions"
else
    echo -e "${RED}Erro: OS não suportado.${NC}"
    exit 1
fi

USER_CONF_DIR="$CONFIG_DIR/User"
STORAGE_FILE="$USER_CONF_DIR/globalStorage/storage.json"
BACKUP_DIR="$USER_HOME/.cursor_backup_safe"

# --- 2. FASE: PROCESSOS ---
log_info "INICIANDO SEQUÊNCIA DE KILL..."
PROCS=("Cursor" "cursor" "Cursor Helper")
count=0
for p in "${PROCS[@]}"; do
    count=$((count + 1))
    pct=$(( count * 100 / ${#PROCS[@]} ))
    draw_progress $pct "Parando: $p"
    pkill -f "$p" > /dev/null 2>&1 || true
    sleep 0.5
done
echo ""

# --- 3. FASE: BACKUP ---
log_info "CRIANDO COFRE SEGURO..."
rm -rf "$BACKUP_DIR" && mkdir -p "$BACKUP_DIR"
FILES=("settings.json" "keybindings.json" "snippets")

i=0
for f in "${FILES[@]}"; do
    i=$((i + 1))
    pct=$(( i * 100 / (${#FILES[@]} + 1) ))
    draw_progress $pct "Arquivando: $f"
    if [ -e "$USER_CONF_DIR/$f" ]; then
        cp -r "$USER_CONF_DIR/$f" "$BACKUP_DIR/"
    fi
    sleep 0.2
done

draw_progress 90 "Migrando Extensões..."
if [ -d "$EXTENSIONS_DIR" ]; then
    mkdir -p "$BACKUP_DIR/extensions"
    mv "$EXTENSIONS_DIR"/* "$BACKUP_DIR/extensions/" 2>/dev/null || true
fi
draw_progress 100 "Backup Concluído."
echo ""

# --- 4. FASE: LIMPEZA ---
log_info "LIMPANDO RASTROS DIGITAIS..."
TARGETS=(
    "$USER_CONF_DIR/globalStorage/state.vscdb"
    "$USER_CONF_DIR/machineid"
    "$CONFIG_DIR/logs"
    "$CONFIG_DIR/Code Cache"
    "$CONFIG_DIR/blob_storage"
)

t_count=0
for t in "${TARGETS[@]}"; do
    t_count=$((t_count + 1))
    pct=$(( t_count * 100 / ${#TARGETS[@]} ))
    draw_progress $pct "Deletando: $(basename "$t")"
    rm -rf "$t" > /dev/null 2>&1
    sleep 0.1
done
echo ""

# --- 5. FASE: IDENTIDADE ---
log_info "INJETANDO TELEMETRIA FALSA (Python Magic)..."
if [ -f "$STORAGE_FILE" ]; then
    python3 -c "
import json, uuid, random
path = '$STORAGE_FILE'
def get_hex(l): return ''.join(['{:01x}'.format(random.randint(0, 15)) for _ in range(l)])
try:
    with open(path, 'r') as f: data = json.load(f)
    if 'telemetry' not in data: data['telemetry'] = {}
    data['telemetry'].update({
        'machineId': get_hex(64),
        'macMachineId': get_hex(64),
        'devDeviceId': str(uuid.uuid4()),
        'sqmId': '{' + str(uuid.uuid4()).upper() + '}',
        'telemetryLevel': 'off'
    })
    with open(path, 'w') as f: json.dump(data, f, indent=4)
    print('SUCCESS')
except: print('ERROR')
" > /dev/null
    log_good "IDs Blindados Injetados."
fi

# --- 6. FASE: RESTAURO ---
log_info "RESTAURANDO AMBIENTE..."
mkdir -p "$USER_CONF_DIR"
mkdir -p "$EXTENSIONS_DIR"
cp -r "$BACKUP_DIR"/* "$USER_CONF_DIR/" 2>/dev/null || true

if [ -d "$BACKUP_DIR/extensions" ]; then
    mv "$BACKUP_DIR/extensions"/* "$EXTENSIONS_DIR/" 2>/dev/null || true
fi
rm -rf "$BACKUP_DIR"
log_good "Configurações restauradas."

# --- FIM ---
echo -e "\n"
center_text "=============================================" "$GRAY"
center_text "         RESET CONCLUÍDO COM SUCESSO         " "$GREEN"
center_text "=============================================" "$GRAY"
echo -e "\n"
echo -e "     ${GRAY}1. Abra o Cursor."
echo -e "     2. Crie uma NOVA CONTA (Não use a antiga).${NC}"
echo -e "\n"
#!/bin/bash

# =============================================================================
# CURSOR RESET TOOL - UNIX EDITION v3.1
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
    center_text ">>> UNIX EDITION v3.1 | BY SNITRAM" "$GRAY"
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

# --- 4. FASE: LIMPEZA PROFUNDA (CORRIGIDO) ---
log_info "LIMPANDO CACHES E WORKSPACES..."

# 1. Limpeza Prioritária (O Culpado do Chat)
# Apaga silenciosamente antes da animação para garantir
CHAT_BUG_DIR="$USER_CONF_DIR/workspaceStorage"
if [ -d "$CHAT_BUG_DIR" ]; then
    rm -rf "$CHAT_BUG_DIR"
fi

# 2. Lista de Alvos para Extermínio
TARGETS=(
    "$USER_CONF_DIR/globalStorage"
    "$USER_CONF_DIR/History"
    "$CONFIG_DIR/Code Cache"
    "$CONFIG_DIR/GPUCache"
    "$CONFIG_DIR/logs"
    "$CONFIG_DIR/blob_storage"
    "$USER_CONF_DIR/machineid"
)

t_count=0
for t in "${TARGETS[@]}"; do
    t_count=$((t_count + 1))
    pct=$(( t_count * 100 / ${#TARGETS[@]} ))
    name=$(basename "$t")
    draw_progress $pct "Limpando: $name"
    
    rm -rf "$t" > /dev/null 2>&1
    sleep 0.1
done
echo ""

# --- 5. FASE: IDENTIDADE ---
log_info "INJETANDO TELEMETRIA FALSA (Python Magic)..."
# Recria a pasta globalStorage pois acabamos de apagá-la
mkdir -p "$USER_CONF_DIR/globalStorage"

# Se o arquivo não existir (porque apagamos), criamos um novo template
if [ ! -f "$STORAGE_FILE" ]; then
    echo '{}' > "$STORAGE_FILE"
fi

python3 -c "
import json, uuid, random, os

path = '$STORAGE_FILE'
def get_hex(l): return ''.join(['{:01x}'.format(random.randint(0, 15)) for _ in range(l)])

try:
    if os.path.exists(path):
        with open(path, 'r') as f: 
            try: data = json.load(f)
            except: data = {}
    else:
        data = {}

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
except Exception as e: 
    print('ERROR')
" > /dev/null
log_good "IDs Blindados Injetados."


# --- 6. FASE: RESTAURO INTELIGENTE (COM MONITOR) ---
log_info "RESTAURANDO AMBIENTE..."

# Função encapsulada para rodar em background
restore_task() {
    mkdir -p "$USER_CONF_DIR"
    mkdir -p "$EXTENSIONS_DIR"
    
    # Restaura configurações básicas
    cp -r "$BACKUP_DIR"/* "$USER_CONF_DIR/" 2>/dev/null || true

    # Restaura extensões (Onde geralmente demora)
    if [ -d "$BACKUP_DIR/extensions" ]; then
        # Tenta usar rsync se disponível (mais rápido/seguro), senão usa mv
        if command -v rsync &> /dev/null; then
            rsync -a --remove-source-files "$BACKUP_DIR/extensions/" "$EXTENSIONS_DIR/"
        else
            cp -r "$BACKUP_DIR/extensions"/* "$EXTENSIONS_DIR/" 2>/dev/null || true
        fi
    fi
}

# 1. Inicia a restauração em background (&)
restore_task &
PID=$! # Captura o ID do processo

# 2. Configurações do Timer
start_time=$(date +%s)
alert_triggered=0

# 3. Loop de espera visual
printf "     "
while kill -0 $PID 2> /dev/null; do
    # Animação do Spinner
    for s in / - \\ \|; do
        printf "\b$s"
        sleep 0.1
        
        # Verifica se o processo ainda existe antes de continuar
        if ! kill -0 $PID 2> /dev/null; then break; fi
        
        # Lógica do 1 Minuto
        current_time=$(date +%s)
        elapsed=$(( current_time - start_time ))
        
        if [ $elapsed -gt 60 ] && [ $alert_triggered -eq 0 ]; then
            echo -e "\n"
            echo -e "     ${YELLOW}[!] DETECTADA GRANDE QUANTIDADE DE ARQUIVOS${NC}"
            echo -e "         O processo já dura mais de 1 minuto."
            echo -e "         Não feche o terminal! O sistema continua trabalhando..."
            printf "         Aguardando término...  "
            alert_triggered=1
        fi
    done
done

# 4. Finalização
wait $PID # Garante que terminou
echo -e "\b${GREEN}OK${NC}"

# Limpeza final
rm -rf "$BACKUP_DIR"
log_good "Ambiente restaurado com sucesso."

# --- FIM ---
echo -e "\n"
center_text "=============================================" "$GRAY"
center_text "         RESET CONCLUÍDO COM SUCESSO         " "$GREEN"
center_text "=============================================" "$GRAY"
echo -e "\n"
echo -e "     ${GRAY}1. Abra o Cursor."
echo -e "     2. Crie uma NOVA CONTA (Não use a antiga).${NC}"
echo -e "\n"
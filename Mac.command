#!/bin/bash

# ==========================================
# INICIADOR DO CURSOR RESET (UNIX)
# ==========================================

# 1. Garante que estamos na pasta onde o script está salvo
# (Isso evita erros de "arquivo não encontrado" se rodar de outro lugar)
cd "$(dirname "$0")"

SCRIPT_NAME="so/cursor_reset.sh"

# Limpa o terminal para ficar bonito
clear

echo "==============================================="
echo "      INICIADOR - CURSOR RESET TOOL"
echo "==============================================="

# 2. Verifica se o script principal existe
if [ ! -f "$SCRIPT_NAME" ]; then
    echo -e "\033[0;31m[ERRO CRITICO] O arquivo '$SCRIPT_NAME' nao foi encontrado!\033[0m"
    echo "Certifique-se de que este arquivo e o '$SCRIPT_NAME' estao na mesma pasta."
    echo ""
    read -p "Pressione Enter para sair..."
    exit 1
fi

# 3. Dá permissão de execução automaticamente (O equivalente a desbloquear o script)
chmod +x "$SCRIPT_NAME"

# 4. Executa o script principal
# Nota: Não usamos 'sudo' para manter as permissões dos arquivos do usuário corretas
./"$SCRIPT_NAME"

# Pausa final para ler o resultado antes de fechar (útil se for duplo clique)
echo ""
read -p "Pressione Enter para fechar..."
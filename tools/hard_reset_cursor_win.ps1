# ==========================================
# CURSOR HARD RESET - LIMPEZA TOTAL
# ==========================================
# ATENCAO: ISTO APAGA O HISTORICO LOCAL DO CURSOR E DESLOGA A CONTA
# O objetivo e simular um computador novo.

$ErrorActionPreference = "SilentlyContinue"
Set-Location $PSScriptRoot

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "      INICIANDO O PROTOCOLO DE LIMPEZA" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan

# 1. Fechar processos
Write-Host "[1/5] Matando processos do Cursor..." -ForegroundColor Yellow
Get-Process -Name "Cursor", "cursor", "Cursor Helper" | Stop-Process -Force
Start-Sleep -Seconds 2

# 2. Caminhos para aniquilar
$DirsToRemove = @(
    "$env:APPDATA\Cursor",                  # Configuracoes e Login (Aqui mora o problema)
    "$env:LOCALAPPDATA\Cursor",             # Cache e Updates
    "$env:USERPROFILE\.cursor_ids.json"     # Ficheiro antigo do script anterior
)

# 3. Limpeza Profunda
Write-Host "[2/5] Removendo ficheiros de identidade e cache..." -ForegroundColor Yellow
foreach ($dir in $DirsToRemove) {
    if (Test-Path $dir) {
        Write-Host "   A remover: $dir" -ForegroundColor Red
        Remove-Item -Path $dir -Recurse -Force
    }
}

# 4. Alterar Identidade do Windows (MachineGuid)
# Isto garante que quando o Cursor recriar as pastas, ele gere IDs novos
Write-Host "[3/5] Alterando Registo do Windows (MachineGuid)..." -ForegroundColor Yellow
$RegPath = "HKLM:\SOFTWARE\Microsoft\Cryptography"
$NewGuid = [System.Guid]::NewGuid().ToString()

try {
    Set-ItemProperty -Path $RegPath -Name "MachineGuid" -Value $NewGuid
    Write-Host "   [SUCESSO] Nova Assinatura do Windows: $NewGuid" -ForegroundColor Green
} catch {
    Write-Host "   [ERRO] Execute como ADMINISTRADOR para trocar o ID do Windows!" -ForegroundColor Red
}

# 5. O Passo Final - Proteção contra bloqueio futuro
Write-Host "[4/5] A preparar ambiente..." -ForegroundColor Yellow
# Nota: Não criamos ficheiros falsos agora. Deixamos o Cursor criar 
# novos baseados no novo MachineGuid do Windows.

Write-Host ""
Write-Host "===============================================" -ForegroundColor Green
Write-Host "      LIMPEZA CONCLUIDA" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Green
Write-Host "INSTRUCOES FINAIS:"
Write-Host "1. Abra o Cursor."
Write-Host "2. ELE DEVE PEDIR LOGIN (Se entrar direto, algo correu mal)."
Write-Host "3. ***IMPORTANTE***: CRIE UMA NOVA CONTA DE EMAIL."
Write-Host "   Nao faca login na conta 'guilherme...' antiga."
Write-Host ""
Read-Host "Pressione Enter para sair"
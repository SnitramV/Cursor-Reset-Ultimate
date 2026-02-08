# =============================================================================
# CURSOR ID RESET - VERSÃO ULTIMATE 
# =============================================================================
# Funcionalidades:
# 1. Fecha o Cursor de forma segura.
# 2. Preserva configurações, atalhos, snippets E EXTENSÕES.
# 3. Limpa rastreadores e altera a identidade da máquina.
# 4. Gera novos IDs de telemetria num formato indetectável.
# =============================================================================

# --- BLOCO DE SEGURANÇA (Garante Admin) ---
$CurrentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $CurrentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "ERRO: O script precisa de permissão de Administrador." -ForegroundColor Red
    Write-Host "Por favor, use o Start.bat ou execute como Admin." -ForegroundColor Yellow
    Read-Host "Pressione Enter para sair"
    exit
}

# --- CONFIGURAÇÃO INICIAL ---
$ErrorActionPreference = "SilentlyContinue"
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Set-Location $PSScriptRoot

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "      CURSOR RESET TOOL - ULTIMATE" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan

# --- 1. ENCERRAR PROCESSOS (COM ESPERA INTELIGENTE) ---
Write-Host "[1/6] Encerrando processos..." -ForegroundColor Yellow
$Procs = @("Cursor", "cursor", "Cursor Helper", "rg", "node")

foreach ($p in $Procs) {
    $list = Get-Process -Name $p -ErrorAction SilentlyContinue
    if ($list) {
        $list | Stop-Process -Force
        # Espera ativa até o processo morrer (max 5 segundos)
        $timeout = 0
        while ((Get-Process -Name $p -ErrorAction SilentlyContinue) -and $timeout -lt 10) {
            Start-Sleep -Milliseconds 500
            $timeout++
        }
    }
}
Write-Host "   [OK] Processos terminados." -ForegroundColor DarkGray

# --- 2. BACKUP DE PREFERÊNCIAS E EXTENSÕES ---
Write-Host "[2/6] Protegendo as suas configurações..." -ForegroundColor Yellow
$UserDir = "$env:APPDATA\Cursor\User"
$ExtensionsDir = "$env:USERPROFILE\.cursor\extensions"
$BackupDir = "$env:USERPROFILE\.cursor_backup_safe"
$FilesToSave = @("settings.json", "keybindings.json", "snippets")

# Limpa backup antigo se existir
if (Test-Path $BackupDir) { Remove-Item $BackupDir -Recurse -Force }
New-Item -Path $BackupDir -ItemType Directory | Out-Null

# Backup de Arquivos de Configuração
foreach ($file in $FilesToSave) {
    if (Test-Path "$UserDir\$file") {
        Copy-Item "$UserDir\$file" "$BackupDir\$file" -Recurse
        Write-Host "   [BKP] $file salvo." -ForegroundColor DarkGray
    }
}

# Backup de Extensões (Move para ser rápido)
if (Test-Path $ExtensionsDir) {
    Write-Host "   [BKP] Salvando extensões (isso pode demorar um pouco)..." -ForegroundColor Cyan
    Move-Item $ExtensionsDir "$BackupDir\extensions" -Force
}

# --- 3. LIMPEZA PROFUNDA (PRESERVANDO WORKSPACES) ---
Write-Host "[3/6] Limpando caches e identidades..." -ForegroundColor Yellow

$Targets = @(
    "$env:APPDATA\Cursor\User\globalStorage\state.vscdb",
    "$env:APPDATA\Cursor\User\globalStorage\state.vscdb.backup",
    "$env:APPDATA\Cursor\machineid",
    "$env:APPDATA\Cursor\logs",
    "$env:APPDATA\Cursor\Code Cache",
    "$env:APPDATA\Cursor\CachedData",
    "$env:APPDATA\Cursor\blob_storage",
    "$env:APPDATA\Cursor\GPUCache"
)

foreach ($target in $Targets) {
    if (Test-Path $target) {
        Remove-Item $target -Recurse -Force
        Write-Host "   [LIMPO] $(Split-Path $target -Leaf)" -ForegroundColor DarkGray
    }
}

# --- 4. ALTERAR REGISTRO WINDOWS ---
Write-Host "[4/6] Gerando nova identidade Windows..." -ForegroundColor Magenta
$RegPath = "HKLM:\SOFTWARE\Microsoft\Cryptography"
$NewGuid = [System.Guid]::NewGuid().ToString()
try {
    Set-ItemProperty -Path $RegPath -Name "MachineGuid" -Value $NewGuid
    Write-Host "   [OK] GUID: $NewGuid" -ForegroundColor Green
} catch {
    Write-Host "   [ERRO] Falha no Registo (Ignoravel se o resto funcionar)" -ForegroundColor Red
}

# --- 5. CIRURGIA NO STORAGE.JSON ---
Write-Host "[5/6] Injetando novos IDs no Cursor..." -ForegroundColor Yellow

# Função melhorada para gerar Hex (mais rápida e aleatória)
function Get-RandomHex { param($length) return -join ((1..$length) | ForEach-Object { "{0:x}" -f (Get-Random -Max 16) }) }

$NewIDs = @{
    # IDs devem ser lowercase
    machineId = (Get-RandomHex 64).ToLower();
    macMachineId = (Get-RandomHex 64).ToLower();
    devDeviceId = [System.Guid]::NewGuid().ToString().ToLower();
    # sqmId DEVE ter chaves {} e ser UPPERCASE para parecer nativo da Microsoft
    sqmId = "{" + [System.Guid]::NewGuid().ToString().ToUpper() + "}";
    telemetryLevel = "off"
}

$StorageFile = "$env:APPDATA\Cursor\User\globalStorage\storage.json"
$Success = $false

if (Test-Path $StorageFile) {
    try {
        $content = Get-Content $StorageFile -Raw -Encoding UTF8
        if (-not [string]::IsNullOrWhiteSpace($content)) {
            $json = $content | ConvertFrom-Json
            if (-not $json.telemetry) { $json | Add-Member -Name "telemetry" -Value @{} -MemberType NoteProperty }
            
            # Atualiza IDs mantendo o resto das configurações
            foreach ($key in $NewIDs.Keys) {
                $json.telemetry | Add-Member -Name $key -Value $NewIDs[$key] -MemberType NoteProperty -Force
            }

            $json | ConvertTo-Json -Depth 10 | Set-Content $StorageFile -Encoding UTF8
            Write-Host "   [SUCESSO] storage.json atualizado cirurgicamente." -ForegroundColor Green
            $Success = $true
        }
    } catch { Write-Host "   [AVISO] JSON invalido, recriando..." -ForegroundColor DarkGray }
}

if (-not $Success) {
    $GlobalStorageDir = "$env:APPDATA\Cursor\User\globalStorage"
    if (!(Test-Path $GlobalStorageDir)) { New-Item -Path $GlobalStorageDir -ItemType Directory | Out-Null }
    @{ telemetry = $NewIDs } | ConvertTo-Json | Set-Content $StorageFile -Encoding UTF8
    Write-Host "   [NOVO] storage.json criado do zero." -ForegroundColor Green
}

# --- 6. RESTAURO E FINALIZAÇÃO ---
Write-Host "[6/6] Restaurando ambiente..." -ForegroundColor Yellow

# Restaura Configurações
if (Test-Path $BackupDir) {
    Copy-Item "$BackupDir\*" "$UserDir" -Recurse -Force -ErrorAction SilentlyContinue
}

# Restaura Extensões
if (Test-Path "$BackupDir\extensions") {
    Write-Host "   [REST] Restaurando extensões..." -ForegroundColor Cyan
    # Garante que a pasta destino existe ou está limpa
    if (Test-Path "$env:USERPROFILE\.cursor\extensions") { 
        Remove-Item "$env:USERPROFILE\.cursor\extensions" -Recurse -Force 
    }
    Move-Item "$BackupDir\extensions" "$env:USERPROFILE\.cursor\extensions" -Force
}

# Limpeza final do backup
if (Test-Path $BackupDir) { Remove-Item $BackupDir -Recurse -Force }

Write-Host ""
Write-Host "   CONCLUIDO! AGORA É SÓ ABRIR O CURSOR." -ForegroundColor Green -BackgroundColor Black
Write-Host "   (Lembre-se de logar em uma conta nova)" -ForegroundColor Gray
Write-Host ""
Read-Host "Pressione Enter para fechar..."
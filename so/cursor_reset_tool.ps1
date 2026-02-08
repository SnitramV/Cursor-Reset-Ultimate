# =============================================================================
# CURSOR RESET TOOL - CYBERPUNK EDITION (v3.0)
# =============================================================================

# --- 0. VERIFICAÇÃO DE ADMIN ---
$CurrentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $CurrentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "`n [!] ERRO: O script precisa de permissão de Administrador." -ForegroundColor Red
    Write-Host "     Por favor, execute o 'Win.bat' como Administrador." -ForegroundColor Yellow
    Read-Host "     Pressione Enter para sair..."
    exit
}

# --- CONFIGURAÇÕES VISUAIS ---
$ErrorActionPreference = "SilentlyContinue"
# Força UTF8 para garantir que os caracteres especiais funcionem
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "Cursor Reset Tool :: Ultimate v3.0"

# --- FUNÇÕES VISUAIS (A MÁGICA) ---

function Center-Text {
    param([string]$Text, [ConsoleColor]$Color = "White")
    $width = $Host.UI.RawUI.WindowSize.Width
    $padding = [math]::Max(0, [math]::Floor(($width - $Text.Length) / 2))
    Write-Host (" " * $padding) -NoNewline
    Write-Host $Text -ForegroundColor $Color
}

function Show-Header {
    Clear-Host
    Write-Host "`n`n"
    Center-Text " ██████╗██╗   ██╗██████╗ ███████╗ ██████╗ ██████╗ " "Cyan"
    Center-Text "██╔════╝██║   ██║██╔══██╗██╔════╝██╔═══██╗██╔══██╗" "Cyan"
    Center-Text "██║     ██║   ██║██████╔╝███████╗██║   ██║██████╔╝" "Cyan"
    Center-Text "██║     ██║   ██║██╔══██╗╚════██║██║   ██║██╔══██╗" "Cyan"
    Center-Text "╚██████╗╚██████╔╝██║  ██║███████║╚██████╔╝██║  ██║" "Cyan"
    Center-Text " ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝" "Cyan"
    Write-Host ""
    Center-Text ">>> ULTIMATE EDITION v2.0 | BY SNITRAM" "DarkGray"
    Center-Text "=================================================" "DarkGray"
    Write-Host "`n"
}

function Draw-Progress {
    param([int]$Percent, [string]$Task)
    # Barra estilo: [||||||||||.....]
    $barSize = 40
    $filled = [math]::Round(($Percent / 100) * $barSize)
    $empty = $barSize - $filled
    
    $barFill = "|" * $filled
    $barEmpty = "." * $empty
    
    # Limpa a linha atual e escreve por cima
    Write-Host -NoNewline "`r     "
    Write-Host -NoNewline "[" -ForegroundColor DarkGray
    Write-Host -NoNewline $barFill -ForegroundColor Cyan
    Write-Host -NoNewline $barEmpty -ForegroundColor DarkGray
    Write-Host -NoNewline "] " -ForegroundColor DarkGray
    Write-Host -NoNewline "$Percent% " -ForegroundColor Green
    Write-Host -NoNewline ":: $Task" -ForegroundColor Gray
    # Espaços extra para limpar texto antigo se a frase encolher
    Write-Host -NoNewline "                " 
}

function Log-Info { param([string]$Msg) Write-Host "`n     [+] $Msg" -ForegroundColor Yellow }
function Log-Good { param([string]$Msg) Write-Host "`n     [OK] $Msg" -ForegroundColor Green }
function Log-Bad  { param([string]$Msg) Write-Host "`n     [!!] $Msg" -ForegroundColor Red }

# =============================================================================
# EXECUÇÃO DO SCRIPT
# =============================================================================

Show-Header
Start-Sleep -Seconds 1

# --- FASE 1: PROCESSOS ---
Log-Info "INICIANDO SEQUÊNCIA DE KILL..."
$Procs = @("Cursor", "cursor", "Cursor Helper", "rg", "node")
$total = $Procs.Count
$i = 0
foreach ($p in $Procs) {
    $i++
    $pct = [int](($i / $total) * 100)
    Draw-Progress $pct "Parando: $p"
    Get-Process -Name $p -ErrorAction SilentlyContinue | Stop-Process -Force
    Start-Sleep -Milliseconds 150
}
Draw-Progress 100 "Processos Neutralizados."
Write-Host "" # Quebra linha

# --- FASE 2: BACKUP ---
Log-Info "CRIANDO COFRE SEGURO..."
$UserDir = "$env:APPDATA\Cursor\User"
$BackupDir = "$env:USERPROFILE\.cursor_backup_safe"
$Files = @("settings.json", "keybindings.json", "snippets")

if (Test-Path $BackupDir) { Remove-Item $BackupDir -Recurse -Force }
New-Item -Path $BackupDir -ItemType Directory | Out-Null

$count = 0
foreach ($f in $Files) {
    $count++
    $pct = [int](($count / ($Files.Count + 1)) * 100)
    Draw-Progress $pct "Arquivando: $f"
    if (Test-Path "$UserDir\$f") { Copy-Item "$UserDir\$f" "$BackupDir\$f" -Recurse }
    Start-Sleep -Milliseconds 300
}

# Extensões
Draw-Progress 90 "Migrando Extensões (Aguarde)..."
$ExtDir = "$env:USERPROFILE\.cursor\extensions"
if (Test-Path $ExtDir) { Move-Item $ExtDir "$BackupDir\extensions" -Force }
Draw-Progress 100 "Backup Concluído."
Write-Host ""

# --- FASE 3: LIMPEZA ---
Log-Info "LIMPANDO RASTROS DIGITAIS..."
$Targets = @(
    "$env:APPDATA\Cursor\User\globalStorage\state.vscdb",
    "$env:APPDATA\Cursor\machineid",
    "$env:APPDATA\Cursor\logs",
    "$env:APPDATA\Cursor\Code Cache",
    "$env:APPDATA\Cursor\blob_storage",
    "$env:APPDATA\Cursor\GPUCache"
)
$tCount = 0
foreach ($t in $Targets) {
    $tCount++
    $pct = [int](($tCount / $Targets.Count) * 100)
    Draw-Progress $pct "Deletando: $(Split-Path $t -Leaf)"
    if (Test-Path $t) { Remove-Item $t -Recurse -Force }
    Start-Sleep -Milliseconds 100
}
Draw-Progress 100 "Limpeza Efetuada."
Write-Host ""

# --- FASE 4: IDENTIDADE ---
Log-Info "REESCREVENDO IDENTIDADE DO SISTEMA..."
$Reg = "HKLM:\SOFTWARE\Microsoft\Cryptography"
$Guid = [System.Guid]::NewGuid().ToString()
try {
    Set-ItemProperty -Path $Reg -Name "MachineGuid" -Value $Guid
    Log-Good "Novo MachineGuid: $Guid"
} catch {
    Log-Bad "Erro de Permissão no Registo (Ignorável)"
}

# --- FASE 5: STORAGE.JSON ---
Log-Info "INJETANDO TELEMETRIA FALSA..."
function Get-Hex { param($L) return -join ((1..$L) | ForEach-Object { "{0:x}" -f (Get-Random -Max 16) }) }
$NewIDs = @{
    machineId = (Get-Hex 64).ToLower();
    macMachineId = (Get-Hex 64).ToLower();
    devDeviceId = [System.Guid]::NewGuid().ToString().ToLower();
    sqmId = "{" + [System.Guid]::NewGuid().ToString().ToUpper() + "}";
    telemetryLevel = "off"
}
$SFile = "$env:APPDATA\Cursor\User\globalStorage\storage.json"
$GSDir = "$env:APPDATA\Cursor\User\globalStorage"

if (!(Test-Path $GSDir)) { New-Item -Path $GSDir -ItemType Directory | Out-Null }
@{ telemetry = $NewIDs } | ConvertTo-Json | Set-Content $SFile -Encoding UTF8
Log-Good "IDs Blindados Injetados."

# --- FASE 6: RESTAURO ---
Log-Info "RESTAURANDO AMBIENTE..."
if (Test-Path $BackupDir) {
    Copy-Item "$BackupDir\*" "$UserDir" -Recurse -Force -ErrorAction SilentlyContinue
    if (Test-Path "$BackupDir\extensions") {
        if (Test-Path "$ExtDir") { Remove-Item "$ExtDir" -Recurse -Force }
        Move-Item "$BackupDir\extensions" "$ExtDir" -Force
    }
    Remove-Item $BackupDir -Recurse -Force
    Log-Good "Configurações restauradas com sucesso."
}

# --- FIM ---
Write-Host "`n"
Center-Text "=============================================" "DarkGray"
Center-Text "         RESET CONCLUÍDO COM SUCESSO         " "Green"
Center-Text "=============================================" "DarkGray"
Write-Host "`n"
Write-Host "     1. Abra o Cursor." -ForegroundColor Gray
Write-Host "     2. Crie uma NOVA CONTA (Não use a antiga)." -ForegroundColor Gray
Write-Host "`n"
Read-Host "     Pressione Enter para fechar..."
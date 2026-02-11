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

# --- FASE 3: LIMPEZA PROFUNDA (FIX CHAT LOADING) ---
Log-Info "LIMPANDO CACHES E WORKSPACES..."

# 1. Limpeza Prioritária (Garante que o Chat volte a funcionar)
# Apaga diretamente o culpado sem depender de loops complexos
$ChatBugFolder = "$env:APPDATA\Cursor\User\workspaceStorage"
if (Test-Path $ChatBugFolder) {
    Remove-Item $ChatBugFolder -Recurse -Force -ErrorAction SilentlyContinue
}

# 2. Limpeza Geral (Outros lixos)
$Trash = @(
    "$env:APPDATA\Cursor\User\globalStorage",
    "$env:APPDATA\Cursor\User\History",
    "$env:APPDATA\Cursor\Code Cache",
    "$env:APPDATA\Cursor\GPUCache",
    "$env:APPDATA\Cursor\logs",
    "$env:APPDATA\Cursor\blob_storage",
    "$env:APPDATA\Cursor\machineid"
)

$i = 0
foreach ($item in $Trash) {
    $i++
    # Calcula porcentagem visual
    $pct = [int](($i / $Trash.Count) * 100)
    
    # Nome simples para não quebrar o visual
    $name = Split-Path $item -Leaf
    Draw-Progress $pct "Limpando: $name"
    
    if (Test-Path $item) {
        Remove-Item $item -Recurse -Force -ErrorAction SilentlyContinue
    }
    Start-Sleep -Milliseconds 50
}

Draw-Progress 100 "Limpeza Completa."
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

# --- FASE 6: RESTAURO INTELIGENTE ---
Log-Info "RESTAURANDO AMBIENTE..."

if (Test-Path $BackupDir) {
    if (!(Test-Path $UserDir)) { New-Item -Path $UserDir -ItemType Directory | Out-Null }

    # 1. Inicia o Robocopy em segundo plano (Job)
    $Job = Start-Job -ScriptBlock {
        param($Source, $Dest)
        # /MT:32 = Multi-thread (Rápido) | /NFL /NDL = Silencioso
        robocopy $Source $Dest /E /MOVE /IS /IT /MT:32 /NFL /NDL /NJH /NJS
    } -ArgumentList $BackupDir, $UserDir

    # 2. Inicia o cronômetro
    $StopWatch = [System.Diagnostics.Stopwatch]::StartNew()
    $AlertTriggered = $false
    $Animation = @("|", "/", "-", "\")
    $Frame = 0

    # 3. Loop de espera enquanto o Job roda
    Write-Host "     " -NoNewline
    while ($Job.State -eq 'Running') {
        # Exibe um "spinner" girando para mostrar que não travou
        $Spin = $Animation[$Frame % 4]
        Write-Host -NoNewline "`b$Spin"
        $Frame++
        Start-Sleep -Milliseconds 200

        # Lógica do 1 Minuto
        if ($StopWatch.Elapsed.TotalSeconds -gt 60 -and -not $AlertTriggered) {
            Write-Host "`n"
            Write-Host "     [!] DETECTADA GRANDE QUANTIDADE DE EXTENSÕES" -ForegroundColor Yellow
            Write-Host "         O processo já dura mais de 1 minuto." -ForegroundColor Yellow
            Write-Host "         Não feche a janela! O Robocopy continua trabalhando..." -ForegroundColor Gray
            Write-Host "         Aguardando término... " -NoNewline
            $AlertTriggered = $true
        }
    }
    
    # 4. Finalização
    Receive-Job $Job | Out-Null # Recebe o resultado para limpar a memória
    Remove-Job $Job
    Write-Host "`bOK" -ForegroundColor Green # Substitui o spinner por OK

    # Garante limpeza final
    Remove-Item $BackupDir -Recurse -Force -ErrorAction SilentlyContinue
    Log-Good "Ambiente restaurado com sucesso."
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
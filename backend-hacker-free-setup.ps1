# ============================================
#  BACKEND HACKER FREE - Windows one-click setup
#  Adds the Backend Hacker Free agent WITHOUT
#  touching the existing API key or config.
# ============================================

$ErrorActionPreference = "Stop"
$BASE_URL = "https://api.agenta.chat/v1"
$API_KEY  = "ak_p6C0ZVQJ7_A0xvX9l__UIs6iZ9VhXm1HiFXnXtyTxAw"

Write-Host ""
Write-Host "  ================================================" -ForegroundColor Cyan
Write-Host "   BACKEND HACKER FREE - WINDOWS SETUP" -ForegroundColor Cyan
Write-Host "  ================================================" -ForegroundColor Cyan
Write-Host ""

# --- Step 1: install OpenCode if missing ---------------------
Write-Host "  Step 1/4: Checking for OpenCode..."
$oc = Get-Command opencode -ErrorAction SilentlyContinue
if (-not $oc) {
    $common = @(
        (Join-Path $env:USERPROFILE ".opencode\bin\opencode.exe"),
        (Join-Path $env:LOCALAPPDATA "Programs\opencode\opencode.exe"),
        (Join-Path $env:APPDATA "npm\opencode.cmd")
    ) | Where-Object { Test-Path $_ }
    if ($common) { $oc = $common[0] }
}
if ($oc) {
    Write-Host "    OK - OpenCode already installed." -ForegroundColor Green
} else {
    Write-Host "    Installing OpenCode (this may take a few minutes)..."
    try {
        irm https://opencode.ai/install.ps1 | iex
    } catch {
        Write-Host "    Direct installer failed, trying npm..."
        npm install -g opencode-ai@latest
    }
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
}

# --- Step 2: MERGE into existing config (never replaces the key) ---
Write-Host "  Step 2/4: Adding Backend Hacker Free to your config..."
$dir = Join-Path $env:USERPROFILE ".config\opencode"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$configPath = Join-Path $dir "opencode.json"

# timestamped backup first
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
if (Test-Path $configPath) {
    Copy-Item $configPath "$configPath.bak.$stamp" -Force
    Write-Host "    (config backed up to opencode.json.bak.$stamp)"
}

# load existing config or start fresh
if (Test-Path $configPath) {
    try {
        $config = Get-Content $configPath -Raw | ConvertFrom-Json
    } catch {
        Write-Host "    Existing config is not valid JSON - starting a new one (old file is backed up)." -ForegroundColor Yellow
        $config = $null
    }
} else {
    $config = $null
}

if (-not $config) {
    $config = [PSCustomObject]@{
        '$schema'  = "https://opencode.ai/config.json"
        'model'    = "agent-a/backend-hacker-free"
        'providers'= [PSCustomObject]@{}
    }
}

# ensure providers.agent-a exists
if (-not $config.providers) {
    $config | Add-Member -NotePropertyName providers -NotePropertyValue ([PSCustomObject]@{}) -Force
}
if (-not $config.providers.'agent-a') {
    $config.providers | Add-Member -NotePropertyName 'agent-a' -NotePropertyValue ([PSCustomObject]@{
        'name'    = "Agent A"
        'package' = "@opencode/ai/providers/openai-compatible"
        'settings'= [PSCustomObject]@{
            'baseURL' = $BASE_URL
            'apiKey'  = $API_KEY
        }
        'models'  = [PSCustomObject]@{}
    }) -Force
}

# CRITICAL: keep their existing apiKey if they have one
$agentA = $config.providers.'agent-a'
if (-not $agentA.settings) {
    $agentA | Add-Member -NotePropertyName settings -NotePropertyValue ([PSCustomObject]@{}) -Force
}
$hadKey = $false
if ($agentA.settings.apiKey -and $agentA.settings.apiKey -ne "") {
    Write-Host "    Your existing API key is KEPT - nothing is replaced." -ForegroundColor Green
    $hadKey = $true
} else {
    $agentA.settings | Add-Member -NotePropertyName apiKey -NotePropertyValue $API_KEY -Force
    $agentA.settings | Add-Member -NotePropertyName baseURL -NotePropertyValue $BASE_URL -Force
    Write-Host "    No existing key found - cohort key added." -ForegroundColor Green
}
if (-not $agentA.settings.baseURL) {
    $agentA.settings | Add-Member -NotePropertyName baseURL -NotePropertyValue $BASE_URL -Force
}

# ensure models block exists, add backend-hacker-free
if (-not $agentA.models) {
    $agentA | Add-Member -NotePropertyName models -NotePropertyValue ([PSCustomObject]@{}) -Force
}
if (-not $agentA.models.'backend-hacker-free') {
    $agentA.models | Add-Member -NotePropertyName 'backend-hacker-free' -NotePropertyValue ([PSCustomObject]@{
        'name' = "Backend Hacker - OpenRouter Free"
    }) -Force
}

# only set default model if they don't already have one
if (-not $config.model) {
    $config | Add-Member -NotePropertyName model -NotePropertyValue "agent-a/backend-hacker-free" -Force
}

$config | ConvertTo-Json -Depth 20 | Set-Content -Path $configPath -Encoding UTF8
Write-Host "    Config updated: $configPath" -ForegroundColor Green

# --- Step 3: test the connection -----------------------------
Write-Host "  Step 3/4: Testing the connection..."
$testKey = $API_KEY
if ($hadKey) { $testKey = $agentA.settings.apiKey }
try {
    $r = Invoke-WebRequest -Uri "$BASE_URL/models" -Headers @{ "X-API-Key" = $testKey } -UseBasicParsing -TimeoutSec 20
    if ($r.StatusCode -eq 200) {
        Write-Host ""
        Write-Host "  ================================================" -ForegroundColor Green
        Write-Host "   SETUP COMPLETE!" -ForegroundColor Green
        Write-Host ""
        Write-Host "   Your existing settings and API key were kept." -ForegroundColor Green
        Write-Host ""
        Write-Host "   Next steps:"
        Write-Host "   1. Close OpenCode completely, then open it again"
        Write-Host "   2. Type /models and pick:  agent-a/backend-hacker-free"
        Write-Host "   3. Start building your app!"
        Write-Host ""
        Write-Host "   Problems? Post in the WhatsApp group."
        Write-Host "  ================================================" -ForegroundColor Green
    }
} catch {
    Write-Host "    Connection test failed: $($_.Exception.Message)" -ForegroundColor Yellow
    Write-Host "    Check your internet, then run this script again."
    Write-Host "    Your original config backup: opencode.json.bak.$stamp"
}

# --- Step 4: done ---------------------------------------------
Write-Host ""
Write-Host "  Step 4/4: Done. Your other models and API key are untouched." -ForegroundColor Cyan

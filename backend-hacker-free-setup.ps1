# ============================================
#  BACKEND HACKER FREE - Windows one-click setup
#  Run this in PowerShell if OpenCode's free
#  models stopped working. It configures the
#  Backend Hacker Free agent with credits for you.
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
Write-Host "  Step 1/3: Checking for OpenCode..."
$oc = Get-Command opencode -ErrorAction SilentlyContinue
if (-not $oc) {
    # also check common install locations in case it's installed but not on PATH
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
    # refresh PATH for current session
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
}

# --- Step 2: write the config --------------------------------
Write-Host "  Step 2/3: Configuring the Backend Hacker Free agent..."
$dir = Join-Path $env:USERPROFILE ".config\opencode"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$configPath = Join-Path $dir "opencode.json"
if (Test-Path $configPath) {
    Copy-Item $configPath "$configPath.backup" -Force
    Write-Host "    (previous config backed up to opencode.json.backup)"
}

$config = @{
    '$schema' = "https://opencode.ai/config.json"
    'model'   = "agent-a/backend-hacker-free"
    'providers' = @{
        'agent-a' = @{
            'name'    = "Agent A"
            'package' = "@opencode/ai/providers/openai-compatible"
            'settings' = @{
                'baseURL' = $BASE_URL
                'apiKey'  = $API_KEY
            }
            'models' = @{
                'backend-hacker-free' = @{
                    'name' = "backend-hacker-free"
                }
            }
        }
    }
}
$config | ConvertTo-Json -Depth 10 | Set-Content -Path $configPath -Encoding UTF8
Write-Host "    Config written to $configPath" -ForegroundColor Green

# --- Step 3: test the connection -----------------------------
Write-Host "  Step 3/3: Testing the connection..."
try {
    $r = Invoke-WebRequest -Uri "$BASE_URL/models" -Headers @{ "X-API-Key" = $API_KEY } -UseBasicParsing -TimeoutSec 20
    if ($r.StatusCode -eq 200) {
        Write-Host ""
        Write-Host "  ================================================" -ForegroundColor Green
        Write-Host "   SETUP COMPLETE!" -ForegroundColor Green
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
}
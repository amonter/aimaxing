# ============================================
#  AI MAXING CHALLENGE - config-only setup
#  For users who ALREADY have OpenCode installed.
#  Does NOT install anything - only writes the
#  Agent A provider config with AI Maxing Builder.
# ============================================

$ErrorActionPreference = "Stop"
$BASE_URL = "https://api.agenta.chat/v1"
$API_KEY  = "ak_p6C0ZVQJ7_A0xvX9l__UIs6iZ9VhXm1HiFXnXtyTxAw"

Write-Host ""
Write-Host "  ================================================" -ForegroundColor Cyan
Write-Host "   AI MAXING CHALLENGE - CONFIG SETUP" -ForegroundColor Cyan
Write-Host "  ================================================" -ForegroundColor Cyan
Write-Host ""

$dir = Join-Path $env:USERPROFILE ".config\opencode"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$configPath = Join-Path $dir "opencode.json"
if (Test-Path $configPath) {
    Copy-Item $configPath "$configPath.backup" -Force
    Write-Host "  (previous config backed up to opencode.json.backup)"
}

$config = @{
    '$schema' = "https://opencode.ai/config.json"
    'model'   = "agent-a/aimaxing-builder"
    'providers' = @{
        'agent-a' = @{
            'name'    = "Agent A"
            'package' = "@opencode/ai/providers/openai-compatible"
            'settings' = @{
                'baseURL' = $BASE_URL
                'apiKey'  = $API_KEY
            }
            'models' = @{
                'aimaxing-builder' = @{
                    'name' = "aimaxing-builder"
                }
            }
        }
    }
}
$config | ConvertTo-Json -Depth 10 | Set-Content -Path $configPath -Encoding UTF8
Write-Host "  Config written to: $configPath" -ForegroundColor Green

# --- test the connection -------------------------------------
try {
    $r = Invoke-WebRequest -Uri "$BASE_URL/models" -Headers @{ "X-API-Key" = $API_KEY } -UseBasicParsing -TimeoutSec 20
    if ($r.StatusCode -eq 200) {
        Write-Host ""
        Write-Host "  ================================================" -ForegroundColor Green
        Write-Host "   DONE! Now:" -ForegroundColor Green
        Write-Host ""
        Write-Host "   1. Close OpenCode COMPLETELY (check the system"
        Write-Host "      tray near the clock - quit it there too)"
        Write-Host "   2. Open OpenCode again"
        Write-Host "   3. Type /models and pick agent-a/aimaxing-builder"
        Write-Host ""
        Write-Host "   Problems? Post in the WhatsApp group."
        Write-Host "  ================================================" -ForegroundColor Green
    }
} catch {
    Write-Host "  Connection test failed: $($_.Exception.Message)" -ForegroundColor Yellow
    Write-Host "  Check your internet, then run this script again."
}

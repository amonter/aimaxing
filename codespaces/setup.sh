#!/usr/bin/env bash
# AI Maxing Challenge — one-command setup for GitHub Codespaces
# Installs OpenCode and configures the aimaxing-builder agent.
# Usage: bash setup.sh     (it will ask you to paste your API key)
set -e

BASE_URL="https://api.agenta.chat/v1"

echo ""
echo "  ================================================"
echo "   AI MAXING CHALLENGE — SETUP"
echo "  ================================================"
echo ""
echo "  This script installs everything you need."
echo "  It takes about 2 minutes."
echo ""

# --- Step 0: ask for the API key -----------------------------
printf "  Step 1/3: Paste the API key you received (looks like ak_...):\n  > "
read -r API_KEY
if [ -z "$API_KEY" ]; then
  echo "  ❌ No key entered. Run this script again and paste the key."
  exit 1
fi

# --- Step 1: install OpenCode --------------------------------
echo ""
echo "  Step 2/3: Installing OpenCode..."
if command -v opencode >/dev/null 2>&1; then
  echo "    ✅ OpenCode already installed, skipping."
else
  curl -fsSL https://opencode.ai/install | bash
  export PATH="$HOME/.opencode/bin:$PATH"
fi

# make the key available to OpenCode in every future terminal
grep -q AGENT_A_API_KEY ~/.bashrc 2>/dev/null || echo "export AGENT_A_API_KEY='$API_KEY'" >> ~/.bashrc
export AGENT_A_API_KEY="$API_KEY"

# --- Step 2: configure the agent -----------------------------
echo "  Step 3/3: Configuring the aimaxing-builder agent..."
mkdir -p ~/.config/opencode
if [ -f ~/.config/opencode/opencode.json ]; then
  cp ~/.config/opencode/opencode.json ~/.config/opencode/opencode.json.backup
  echo "    (your previous OpenCode config was backed up to opencode.json.backup)"
fi
cat > ~/.config/opencode/opencode.json <<EOF
{
  "\$schema": "https://opencode.ai/config.json",
  "model": "agent-a/aimaxing-builder",
  "providers": {
    "agent-a": {
      "name": "Agent A",
      "package": "@opencode/ai/providers/openai-compatible",
      "env": ["AGENT_A_API_KEY"],
      "settings": {
        "baseURL": "${BASE_URL}",
        "apiKey": "{env:AGENT_A_API_KEY}"
      },
      "discovery": { "format": "openai" },
      "models": {
        "aimaxing-builder": {
          "name": "aimaxing-builder"
        }
      }
    }
  }
}
EOF

# --- Step 3: test the connection -----------------------------
STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 20 "${BASE_URL}/models" -H "X-API-Key: ${API_KEY}")
if [ "$STATUS" = "200" ]; then
  echo ""
  echo "  ================================================"
  echo "   ✅ SETUP COMPLETE!"
  echo ""
  echo "   Next steps:"
  echo "   1. Close any open opencode, then type:   opencode"
  echo "   2. Inside it, pick the model:            agent-a/aimaxing-builder"
  echo "      (type /models and look for Agent A)"
  echo "   3. Tell it what app you want to build!"
  echo ""
  echo "   If anything breaks, post in the WhatsApp group."
  echo "  ================================================"
else
  echo ""
  echo "  ❌ Connection test failed (HTTP $STATUS)."
  echo "     Check that you pasted the key correctly, then run this script again."
  echo "     If it still fails, post in the WhatsApp group."
fi

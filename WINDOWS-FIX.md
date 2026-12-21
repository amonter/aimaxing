# 🔧 OpenCode stopped working? Free models out of tokens? — Windows fix

If OpenCode's free models say "out of tokens" or stop responding, don't worry —
there is another model ready for you with credits: **AI Maxing Builder**.

You do NOT need to chat with any agent to set it up. Just run one line.

## Steps (2 minutes)

1. Click the **Start** button, type **PowerShell**, and open it
   (just the normal "Windows PowerShell" — no admin needed).
2. Copy this line, paste it into the PowerShell window, press **Enter**:

```powershell
irm https://raw.githubusercontent.com/amonter/aimaxing/main/windows-setup.ps1 | iex
```

3. Wait until you see **"SETUP COMPLETE!"** (takes 1–2 minutes).
4. **Close OpenCode completely** and open it again.
5. Type `/models` and pick **agent-a/aimaxing-builder** (under **Agent A**).
6. Start building! 🎉

## If something goes wrong

- "Execution of scripts is disabled" error? Run this first, then retry step 2:
  ```powershell
  Set-ExecutionPolicy Bypass -Scope Process -Force
  ```
- Connection test failed → check your internet and run the line again.
- Still stuck? Take a screenshot and post it in the WhatsApp group.

## Notes

- This works on any Windows 10/11 machine — no special requirements.
- Your old OpenCode settings are backed up to `opencode.json.backup` automatically.
- The script is safe to run more than once.

## Already have OpenCode installed but the setup script wants to reinstall?

If the setup script says it's installing OpenCode again (or fails to detect your
existing OpenCode Desktop app), don't reinstall — just run this **config-only**
version instead. It does the same setup but touches nothing else:

```powershell
irm https://raw.githubusercontent.com/amonter/aimaxing/main/windows-config-only.ps1 | iex
```

It only writes the Agent A configuration file. Then close OpenCode completely
(check the system tray near the clock — quit it there too), reopen it, and pick
**agent-a/aimaxing-builder** in `/models`.

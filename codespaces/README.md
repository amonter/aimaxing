# AI Maxing Challenge — GitHub Codespaces setup (no installation needed on your laptop)

If your laptop is slow or you cannot install apps, use GitHub Codespaces. It runs
everything in your browser — nothing to install.

## What you need

1. A GitHub account (if you don't have one, sign up free at github.com)
2. Your **API key** from the challenge admin — it looks like `ak_...` (ask in the WhatsApp group if you don't have it)

## Steps (follow in order)

1. Open **https://github.com/codespaces** and click **"Create a new Codespace"**
   (or open this repository, click the green **Code** button → **Codespaces** tab → **Create codespace**).
2. Wait ~30 seconds until the editor opens. You will see a panel at the bottom — this is the **terminal**.
3. Click in the terminal, then copy and paste this one line and press **Enter**:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/amonter/aimaxing/main/codespaces/setup.sh -o setup.sh && bash setup.sh
   ```

4. When it asks, **paste your API key** and press Enter.
5. Wait for **"✅ SETUP COMPLETE!"**.
6. Type **`opencode`** and press Enter.
7. Inside OpenCode, type **`@aimaxing-builder`** and start describing the app you want to build. 🎉

## If something breaks

- "Connection test failed" → check you pasted the whole key (it starts with `ak_`), run the script again.
- Anything else → post a screenshot in the WhatsApp group.

## Note

Your Codespace is temporary — if you have not used it for a while, GitHub may
delete it. Just re-run step 3 to set everything up again.

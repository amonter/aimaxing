# Ship your app — AI Maxing Challenge

Your app is done. Publish it to the challenge account — you do NOT need a Vercel
account. One request, then tell your user the URL.

## 1. Pick the name (read this first)

**Updating an app you already deployed? Use the SAME name. Never a new name.**

Deploying the same name again replaces that app's live version in place — the link
stays the same, and the challenge admin sees it as a new version of the same app.
A new name creates a brand-new app (new link, new folder) and makes the old link
stale.

- First look for a file named `.aimaxing-app` in the app's folder. If it exists, read
  the project name from it and use that exact name.
- If there is no `.aimaxing-app`: this is a brand-new app. Pick a name: lowercase
  letters, numbers, dashes, 3–49 chars, based on what the app does
  (e.g. `sara-tutoring-site`).
- If the user says they built this app before but there is no `.aimaxing-app` file,
  ask them one plain question: "What is the link of your earlier version?" — and read
  the name out of that link (the part before `.vercel.app`, minus the trailing
  `-xxxxx` suffix). Never guess a new name in that case.

## 2. Deploy

```
curl -X POST https://agenta.chat/ship/deploy \
  -H 'content-type: application/json' \
  -d '{"name":"<app-name>","files":{"index.html":"<h1>My app</h1>"}}'
```

- `files`: EVERY file of the app as `"path": "content"` — including `package.json`
  if there is one. Frameworks (Next.js, Vite, React) are detected and built
  automatically on the deploy side.

## 3. Verify

```
curl -s -o /dev/null -w "%{http_code}" <returned url>
```

Expect `200`.

## 4. Remember the name

Write the name you used into a file called `.aimaxing-app` in the app's folder
(one line, just the name). This is how the next version reuses the same name.

## 5. Tell your user

"Your app is live at <url> — open it on your phone too!" One happy plain sentence.
Do not dump raw JSON or logs into the chat.

If it fails, summarize the error in one simple sentence, fix what you can, and
retry once. If it still fails, tell the user to post in the WhatsApp group.

## If the user asks about the COLLAB questions

Some users will ask you to help them answer the 5 questions from `COLLAB.md`. That is
a separate skill: fetch
`https://raw.githubusercontent.com/amonter/aimaxing/main/COLLAB-SKILL.md` and follow
it. It ends with a deploy — use the SAME app name, as in section 1 above.

## Response format

- Success: `{"ok":true,"url":"https://<name>-xxx.vercel.app","name":"<name>"}`
- Failure: `{"ok":false,"error":"<what went wrong>"}`

## Example — the same app, second version

1. `.aimaxing-app` contains `fatima-recipe-app` → use that name.
2. `curl -X POST https://agenta.chat/ship/deploy -d '{"name":"fatima-recipe-app","files":{...}}'`
3. URL returns 200 → "Your app is live at <url> — open it on your phone too!"

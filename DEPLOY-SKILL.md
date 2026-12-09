# Ship your app — AI Maxing Challenge

Your app is done. Publish it to the challenge account — you do NOT need a Vercel
account. One request, then tell your user the URL.

## 1. Deploy

```
curl -X POST https://agenta.chat/ship/deploy \
  -H 'content-type: application/json' \
  -d '{"name":"<app-name>","files":{"index.html":"<h1>My app</h1>"}}'
```

- `name`: lowercase letters, numbers, dashes, 3–49 chars (e.g. `sara-tutoring-site`).
  Base it on the app's purpose. If deploy fails saying the name is taken, append a
  number and retry once.
- `files`: EVERY file of the app as `"path": "content"` — including `package.json`
  if there is one. Frameworks (Next.js, Vite, React) are detected and built
  automatically on the deploy side.

## 2. Verify

```
curl -s -o /dev/null -w "%{http_code}" <returned url>
```

Expect `200`.

## 3. Tell your user

"Your app is live at <url> — open it on your phone too!" One happy plain sentence.
Do not dump raw JSON or logs into the chat.

If it fails, summarize the error in one simple sentence, fix what you can, and
retry once. If it still fails, tell the user to post in the WhatsApp group.

## Response format

- Success: `{"ok":true,"url":"https://<name>-xxx.vercel.app"}`
- Failure: `{"ok":false,"error":"<what went wrong>"}`

## Example

```
curl -X POST https://agenta.chat/ship/deploy \
  -H 'content-type: application/json' \
  -d '{"name":"fatima-recipe-app","files":{"index.html":"<h1>My recipes</h1>"}}'
```

→ `{"ok":true,"url":"https://fatima-recipe-app-abc123.vercel.app"}`

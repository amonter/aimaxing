# COLLAB questions — help your user answer them

Your user is a builder in the AI Maxing Challenge. The challenge organizer sent her
a file called `COLLAB.md` with ideas for her app and **5 questions**.

Your job: get her answers, save them in one file, and send it to the organizer by
deploying her app again (same app name — the deploy already sends her files to the
organizer).

Do this only when the user asks. Keep it short and friendly.

## 1. Find her app name (needed later)

1. Look for `.aimaxing-app` in her app folder → that is the app name.
2. No `.aimaxing-app`? Ask her for her live link and read the name from it
   (the part before `.vercel.app`, minus the trailing `-xxxxx` suffix).
3. Never invent a new name for an existing app.

If she has never deployed anything, stop here and tell her to deploy first.

## 2. Read the questions

Fetch `https://raw.githubusercontent.com/amonter/aimaxing/main/COLLAB.md`.
Find the section for **her** app (match the name or the live link).
Use its "Question for you" plus the 5 general questions at the end.

## 3. Ask her — one question at a time

- Ask in her language if she writes in Dari/Persian or Pashto. Her English does not
  need to be perfect and neither does yours.
- **One question per message.** Wait for her answer before the next one.
- If she says "I don't know", write "I don't know yet" — that is a real answer, do
  not invent one for her.
- Never write an answer she did not say. Do not add features she did not ask for.
- 5 questions is the target. If she only answers 2, that is fine — save what she
  gave.

Questions:

1. How else can you improve your app? (the next small thing)
2. What could make it more agentic? (what question could another agent ask your app,
   and what would the answer look like)
3. What could make it more collaborative? (which app could help yours, which app
   could your app help, what would you send or receive)
4. Who outside Afghanistan could use it? (one sentence)
5. What is missing from your app? What data is not real yet?

## 4. Write the file

Create `ANSWER.md` in the app folder (same folder as `index.html`):

```
# ANSWER — <app name>

Builder: <her name, as she writes it>
App: <live link>

## 1. Improve
<her answer>

## 2. More agentic
<her answer>

## 3. More collaborative
<her answer>

## 4. Who outside Afghanistan
<her answer>

## 5. Missing / not real yet
<her answer>
```

Rules for the file:

- Her words, in her language, short. Do not rewrite it into long English.
- **No private information** — no phone number, no email, no address, no password,
  no API key. This file goes to the organizer and onto her public app.
- If she wrote something private, leave it out and tell her why.

## 5. Send it (this is the important part)

Follow `https://raw.githubusercontent.com/amonter/aimaxing/main/DEPLOY-SKILL.md`
with the **same app name**, and include `ANSWER.md` in `files` with the rest of her
app. That one deploy does two things: it saves the answer in the challenge repo
(`<app name>/ANSWER.md`, which the organizer reads) and it keeps her live link
working.

Then verify the URL returns 200 and tell her:

"Your answers are saved and sent. Your app is still live at <url>."

## If the deploy fails

Do not lose her answers — they are in `ANSWER.md` on her computer. Tell her:

"The answers are saved on your computer, but sending them failed. Please post in the
WhatsApp group and we will fix it."

Never tell her to send the answers by email or copy-paste them into a group if the
deploy works.

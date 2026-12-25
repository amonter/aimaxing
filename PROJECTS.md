# AI Maxing Challenge — Cohort Projects

**15 apps built in 2 weeks by Afghan women, using AI agents end to end.**
The builders are architects and designers — problem choice, use case, UX, copy,
language, cultural fit. The AI agents are the engineering team — database, APIs,
business logic, deploy. (13 builders named below; 2 intakes still being matched to
their builder.)

Every app is live, public, and free to open. Built on the **Agent A** infrastructure
(AI Maxing Challenge), deployed on Vercel, source in a private repo with one folder
per app plus a per-app `AGENTS.md` so any agent can pick up the codebase and work on
it.

**Live links verified 2026-12-25.**

---

## Why this matters

Most hackathon output dies at the demo. These are not wireframes: three of the apps
have full backends (auth, database, payments, rate limiting), two more read and
write a hosted database, and most are built for a real Afghan user — Dari/Pashto
first, offline-first, low-bandwidth, no credit card.

The second half of the story is what we are showing partners: **each app is a
service, not a website.** Every one of them can expose an agentic interface —
structured data + an API + a manifest — so another agent or a partner platform can
call it (check today's prices, find the nearest clinic, verify a skill, list
handicrafts, compare medicine prices) without a human in the middle.

---

## The apps

### 1. Nejat — نجات — Emergency help, faster
**Builder:** Parwana Rezaei · https://nejat-v3.vercel.app

**What it does:** Offline-first emergency and first-aid PWA for Afghanistan. SOS
sheet, emergency call flows, share your location, find nearby hospitals and clinics,
first-aid guidance — English + Dari, plus Pashto strings, and the district dataset
ships as machine-readable `open-data/v1` JSON.

**Unique value prop:** It has to work when the network doesn't. Everything is
cached and bilingual, and the emergency content is not a page of prose — it is
structured data (schema + regions + districts) that any tool can read.

**Agentic service:** `emergency-nearby(location) → hospitals, clinics, first-aid steps`.
Plus a read-only open dataset of Afghan districts (`open-data/v1`) that other apps
can consume — the closest thing the cohort has to shared public infrastructure.

---

### 2. QISTINO — Buy today, pay smarter
**Builder:** Narges Dowlatshahi · https://qistino.vercel.app

**What it does:** An Afghanistan-first installment ("buy now, pay later") platform
connecting customers with local merchants: storefronts, installment plans, merchant
and admin dashboards, request → approval workflow. English + Dari. Real Flask
backend with payments, migrations, and a full Day-4 security-hardening pass.

**Unique value prop:** The only app in the cohort with a security story that would
survive a real audit: strict static-file allowlist, hash-based CSP, atomic DB
transitions (no double-approve under concurrency), dummy-hash login timing parity,
IP-wide failed-login budget, integer minor units + explicit ISO currency codes.

**Agentic service:** `check_installment_plan(merchant, product, amount) → monthly
payment, eligibility`. A merchant's agent can quote an installment plan; a buyer's
agent can compare offers. Payments and money decisions stay human-approved by design.

---

### 3. ShopPilot — a small shop's whole back office
**Builder:** Zainab Hayat · https://shopilot-52.vercel.app

**What it does:** Trilingual (Dari / Pashto / English) seller dashboard + customer
storefront for small shops: seller auth, products with variants and images, orders
with status history, notifications, optional Instagram messaging, optional
OpenAI-compatible assistant, PWA offline shell. Live on a real Neon Postgres
database with 10 tables.

**Unique value prop:** The most complete real multi-user product in the cohort —
register → create product → storefront → order with atomic stock decrement →
notification, all persisted. Three languages throughout, on a phone, with an
offline shell.

**Agentic service:** `create_order(shop, items)` / `update_price(product, ...)` /
"an assistant that answers a shop's customers in Dari." A seller's agent can run
the shop; a buyer's agent can place and track an order.

---

### 4. RE:SOURCE — a second life for everything
**Builder:** Marwa Yosofi ("Safa") · https://resource-reuse-platform.vercel.app

**What it does:** AI-powered resource reuse and community sharing platform for
Herat: one photo of an item → analysis → "six possible futures" (donate, exchange,
fair price, transform, recycle). Listings, requests, messaging, impact tracking,
community stories and needs, accounts, admin workspace. Node backend with its own
router, SQLite/Postgres, scrypt + HMAC sessions.

**Unique value prop:** Photo-driven *decision support*, not just a classifieds page —
and it already publishes a machine-readable contract: `/.well-known/ai-plugin.json`,
`/openapi.json` and `/api/agent-info` are live and return 200.

**Agentic service:** `analyse_item(photo) → category, condition, second-life options`
and `find_matches(listing)`. The only cohort app with a published OpenAPI spec —
built to be called by other agents.

---

### 5. HerMarket AI — skills into businesses
**Builder:** Nahida Alizada · https://hermarket-ai.vercel.app

**What it does:** A global, AI-powered platform that helps women turn skills and
ideas into sustainable businesses. Homepage plus an AI Business Coach.

**Unique value prop:** The broadest ambition in the cohort — a coach, not a tool. It
meets a woman with a skill and no business plan and walks her to one.

**Agentic service:** `coach(business_idea, context) → next steps, pricing, customers`.
Framed as a global product, Asia-first, built with an Afghan woman's starting point
in mind.

---

### 6. ProofPoint — don't just claim it, prove it
**Builder:** Arzo Sarwari · https://proofpoint-app.vercel.app

**What it does:** Skills you can prove. Five core skills, practical challenges with a
measurable rubric (1–4 criteria) and examples of acceptable evidence, an evidence
vault that saves offline, a four-stage verification tracker, and a profile where you
choose which *human-verified* skills to show — sharing is optional and revocable.
Installable offline PWA.

**Unique value prop:** In a market where a CV claims anything, ProofPoint collects
*evidence* against a rubric and makes verification a recorded, revocable act. The
sharing model (private by default, opt-in, revocable) is the trust primitive.

**Agentic service:** `verify_skill(candidate, skill) → evidence, verification date`.
A partner's agent can ask "is this claim proven?" and get back something auditable.

---

### 7. BidFlow OS — government contracting, organised
**Builder:** Husna Azizi · https://bidflow-os-89.vercel.app

**What it does:** A bid-management workspace for a government-contracting bid
manager: track federal RFQs through sourcing → analysing → preparing → questions/QC →
submitted, with a supplier network, distributor directory (LOA status), an agent
mail-triage inbox, and a compliance/certifications tracker.

**Unique value prop:** The only B2B operator tool in the cohort — and its customer
is an Afghan woman running US federal bids from Kabul. Deep domain fit, not a demo
generic.

**Agentic service:** `triage_bid(email) → which RFQ, which stage, what deadline` and
`next_action(rfq)`. The inbox and the stage machine are the two automation surfaces.

---

### 8. RiseVoya AI — discover opportunities, shape your future
**Builder:** Shakila Jafari · https://risevoya-ai.vercel.app

**What it does:** An eligibility and accessibility checker for women, starting with
Afghan women. 19 opportunities, each compared against a user's situation, returning
three separate verdicts — eligibility, suitability, accessibility — each with reasons.

**Unique value prop:** "Available" is not the same as "accessible". Most opportunity
listings answer one boolean; RiseVoya answers the question women actually have —
*can I actually do this?* — and shows its reasoning. 100 % local, no accounts, no
network, so the answer is private by construction.

**Agentic service:** `check_opportunities(profile) → meets / needs-confirmation /
does-not-meet, with reasons`. A scholarship or NGO agent can wire this in front of
any opportunity list.

---

### 9. BazaarAI — Afghan handicrafts catalog
**Builder:** Bushra Afzali · https://bazaarai-crafts-74.vercel.app

**What it does:** A digital catalogue of Afghan handicrafts and handmade products:
a landing page with a culture introduction, then a product catalogue where each card
opens a detail view with the craft's region, cultural background, materials and
description.

**Unique value prop:** The cultural copy *is* the product — region, craft lineage,
materials — turning a product list into a cultural record, in an export-ready form
for Afghan artisans.

**Agentic service:** `list_crafts(region?) → products, materials, story`. Sells
Afghan handicrafts into any partner marketplace through an API instead of a PDF.

---

### 10. Learning English by Game
**Builder:** Atifa Rahimi · https://learn-english-by-game-55.vercel.app

**What it does:** A 100 % free, self-paced English learning site: Beginner (A1–A2),
Intermediate (B1–B2), Advanced (C1–C2). 15 + 11 learning chapters, lessons, games,
chapter tests, final exams, results review and certificates. No accounts, no paid
services, no external requests.

**Unique value prop:** An entire CEFR ladder, offline-capable, with exams and
certificates — data-light and free at the point of use, which is the only thing that
works for a cohort on limited mobile data.

**Agentic service:** `next_lesson(student) → exercise, score, level`. Progress is
local today; a learner's agent can set the sequence, mark the exam, and call the
next step.

---

### 11. Smart Medicine Finder
**Builder:** Mozhgan Alizay · https://smart-medicine-finder-53.vercel.app

**What it does:** Search medicines by name, brand, generic name or use; read
plain-language guidance (uses, how it works, dosage, side effects, precautions,
contraindications, interactions, storage); compare sample prices in AFN and
pharmacy availability in Kabul.

**Unique value prop:** Plain-language medicine guidance in a country with a
shortage of pharmacists — and a price/availability comparison in the local currency
(AFN, integer, no floating-point money).

**Agentic service:** `lookup_medicine(name or use) → guidance, price, availability`.
A pharmacy or health-line bot can answer "what is this and what does it cost?"

---

### 12. BazaarPrice AFG — today's prices, Herat and Kabul
**Builder:** (in review) · https://bazaarprice-afg-multilang-63.vercel.app

**What it does:** Today's market prices for Herat and Kabul, trilingual (Dari /
Pashto / English): a public read of the latest price per item, and a simple form to
submit a price. Next.js + Supabase.

**Unique value prop:** Crowd-sourced price truth — the piece of market information
Afghan households need most, in three languages, readable by anyone.

**Agentic service:** `price_today(item, city) → price, date, source`, and
`submit_price(item, city, price)`. The most obviously API-shaped app in the cohort:
prices are a dataset other agents will query.

---

### 13. PowerCheck AFG — is the power on?
**Builder:** (in review) · https://powercheck-afg-outages-47.vercel.app

**What it does:** Electricity and water outage status by area, trilingual (Dari /
Pashto / English): active outage per area and utility, start/end in Asia/Kabul
time, today's outage hours, the reason, and a form to report an outage.

**Unique value prop:** Real-time by the people who are in the dark — the report is
made from the street, not from a utility's switchboard. Trilingual with correct
Kabul-day and midnight-crossing logic.

**Agentic service:** `outage_status(area) → power, water, hours, reason`. A daily
planner agent can schedule around the outage window.

---

### 14. FINDIT — School Lost & Found
**Builder:** Tahmina Akrami · https://findit-lost-and-found.vercel.app

**What it does:** A school lost-and-found: report a found item, search for a lost
one, and claim your belongings. Accounts, item browse, posting.

**Unique value prop:** A school, not a city — the smallest possible trust circle, so
a single lost bag actually gets back to its owner. A matching problem an agent can
do better than a bulletin board: two people describing the same bag in different
words.

**Agentic service:** `report_lost(description)` / `match_found(description) → candidate
matches`. **Status:** live; source intake pending (ask the fellow for the zip).

---

### 15. NEGAAR Carpet AI — V2
**Builder:** Negar Rezaee · https://negaar-v2.vercel.app

**What it does:** A marketing landing page plus an AI carpet design studio preview
for an Afghan carpet business — pattern families (Baluchi, Bokhara, Herati,
Turkmen), sample variation images, heritage story. Bilingual English / Persian.
Studio at `/studio.html`.

**Unique value prop:** Heritage craft plus AI, in the category with real export
value: a producer can show a customer a pattern and a variation instead of a photo
of a rug.

**Agentic service:** pattern / design variation generation for carpet producers.
**Status:** static site (no backend yet), canonical source is the separate private
repo `amonter/negaar-v2`.

---

## What we can show a partner in 10 minutes

| Demo | App | Why it lands |
|---|---|---|
| Emergency help that works with no network | Nejat | offline-first + open district data |
| A real installments quote with an audited backend | QISTINO | the security story |
| A shop run end to end on a phone in 3 languages | ShopPilot | real Neon database, real orders |
| One photo → six second lives | RE:SOURCE | already has a live OpenAPI spec |
| "Is this claim proven?" | ProofPoint | evidence, not a CV |
| "Can I actually do this opportunity?" | RiseVoya | three verdicts with reasons |
| Today's tomato price in Herat | BazaarPrice AFG | the most API-shaped dataset |

## The ask

The 2-week sprint ends **27 December**. What these builders need next is **real
usage and real feedback** — a partner whose agent or platform calls one of these
services is worth more than another feature.

Every app has a `README.md` + `AGENTS.md` in its folder, so onboarding a new
engineer or another agent takes minutes, not days.

*Built in the AI Maxing Challenge on Agent A infrastructure · source of truth:
private repo `amonter/aimaxing-projects` (one folder per app, `MANIFEST.md` resolves
"which folder is current") · 2026-12-25.*

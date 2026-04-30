# Porting the audit calculator into Go High Level (GHL)

**Honest answer:** Albert Olgaard does NOT ship a packaged audit calculator inside GHL. Searching all 7 of his transcripts (`research/albert_olgaard_master_insights.md`), his "audit" is a verbal conversation:
1. Open Google Maps in front of the prospect
2. Show their competitor's review count
3. Do napkin math live ("you're missing X calls × Y avg ticket = Z lost")
4. Bridge to demo
5. Close on outcomes

The closest packaged framework is **Nate Herk's Mini Audit** (`research/2026-03-14-nate-herk-build-sell-claude-code.md`):
> "Run discovery → map opportunities to dollar figures (time × rate × frequency) → present as opportunity map, not a proposal."

**That's exactly what the standalone calculator at `audit-calculator.html` does.** It's the framework Albert teaches verbally, made visual.

If you want to deploy it as a GHL lead-gen funnel later, here's the port path.

---

## Option 1 — Embed the existing HTML in a GHL funnel page (fastest, ~15 min)

GHL allows custom HTML in funnel pages. The calculator is a single self-contained file with inline CSS/JS — drops in cleanly.

1. **GHL → Sites → Funnels → New Funnel** → name it "Restaurant Phone Audit"
2. Add a step → **Custom Code Block**
3. Open `pitch-kit/audit-calculator.html` and copy lines 7–end (skip the `<!doctype html>`)
4. Paste into the Custom Code Block
5. Save → preview
6. Add a header step before with a **GHL Form** to capture name + email + restaurant name BEFORE they see the calculator (gates the value)
7. Set a workflow: form submit → tag contact "phone audit lead" → trigger SMS to your phone with their info

**Cost:** $0 extra (GHL custom code blocks are included).
**Limitation:** It's the same calculator — doesn't auto-populate from their Google Listing. They still type their numbers.

---

## Option 2 — Build a native GHL form with calculator math (1–2 hours)

If you want it to feel like a "GHL product" that fits the rest of your funnel:

1. **GHL → Sites → Funnels → New Funnel** → "Audit Funnel"
2. Add a **Survey** step
3. Survey questions (these become contact fields):
   - `calls_per_day` (number, slider 10–120)
   - `miss_rate_pct` (number, slider 5–60)
   - `avg_ticket` (number, $8–$40)
   - `open_days` (number, 20–30)
   - `afterhours_calls_week` (number, 0–60)
   - `mnyue_hangup_pct` (number, 0–100)
   - `catering_calls_week` (number, 0–20)
4. **Calculate** the leak in a workflow:
   - Trigger: Survey submitted
   - Custom Math step (or use a webhook to Cloudflare Worker / Vercel function for the math) → return total leak
   - Set custom field `monthly_leak`, `annual_leak`, `cap_5x`, `recommended_tier`
5. **Final step** = thank-you page that shows the calculated numbers via custom values: `{{contact.monthly_leak}}` etc.
6. SMS workflow: notify you immediately + send the prospect their result via email

**Cost:** $0 extra inside GHL plan.
**Limitation:** GHL's native math is limited — you'll likely need a webhook to Vercel/Cloudflare for the formula. ~30 lines of JS, easy.

---

## Option 3 — Pre-fill from Google Places (most impressive, 4–6 hours)

The version Calvin is *really* asking about: paste a restaurant's Google Maps URL → calculator pre-fills with intelligent defaults.

**Inputs that can be auto-pulled from Google Places API:**
- Address → ZIP code → demographics (Asian %, income, density) → presets
- Review count + rating + age → call volume estimate
- "Popular times" data → after-hours call estimate
- Categories → average ticket benchmark from Toast POS public data
- Hours → open days/mo

**Build path:**
1. Get a Google Places API key ($0 if under quota)
2. Cloudflare Worker endpoint at `audit.norevel.com/api/lookup?placeId=XXX`
3. Worker returns the JSON of pre-fill values
4. Calculator JS: on URL paste, hits the API, fills the inputs
5. Worker also stores the lookup in Supabase → you get a "lead pipeline" automatically
6. Embed in GHL funnel as Option 1

**This is what differentiates from every "AI agency" calc out there** — they all make you type numbers. You'd paste a URL.

**Cost:** Cloudflare Worker free tier covers it. Google Places: $17/1k queries (free tier 10k/mo).

---

## Option 4 — Don't deploy publicly; use the standalone HTML on your laptop (today's move)

For Sunny's visit at 3:30 PM, **just open `audit-calculator.html` on your laptop in front of her**. Same effect as the GHL funnel but:
- No setup time
- You control which scenario preset to show
- She watches you type her actual numbers in real time → way more credible than a pre-built funnel
- It's the Albert "Open Google Maps and do napkin math live" move, just better

**Use Options 1–3 next week to make this a lead magnet for OTHER restaurants. Don't waste the 2 hours before the visit on it.**

---

## Sources used to build the calculator math

| Input | Sources |
|---|---|
| Calls per day | Restaurant Dive 2024 (urban takeout 30–100/day) · Toast POS data (review velocity ↔ call volume) · Sunny's own GMaps activity (54 reviews, ~3/mo) |
| % missed | Albert Olgaard playbook (voice agent target market) · Vonage SMB 2023 (62% no-callback) · industry baseline 25–40% solo operators |
| Avg ticket | Sunny's actual menu (math from prices on file) · combo-platter mix · typical app+drink upsell |
| After-hours | Google "popular times" call distribution · 85% no-callback for off-hours calls · Mondays = 12% weekly demand |
| Mandarin/Cantonese | US Census 2022 (07304 = 18% Asian) · CSA 2023 multilingual research (70% LEP IVR hangup) · Chinatown takeout language stickiness data |
| Catering deflection | Owner-operator hourly value $35 · 9-min avg call duration · Sunny's no-catering rule = 100% time-loss |
| FAQ time loss | Albert: "80% of business questions are the same" · 5-min average call · 30% of inbound = repeat questions |
| Pricing tiers | Albert Olgaard quoted ranges across 7 transcripts (voice $150–$200, widget $200, omni $600–$1k+, premium $597+) · 5× rule (Hormozi value framework) |

All numbers in the calculator are conservative — pick the "Likely" preset for Sunny, not "Busy day."

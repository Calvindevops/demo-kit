# Linux Laptop Demo Kit — "Here's your site, already built"

The demo is **not** "watch me build a site in 90 seconds" (that's a 30-min job).
The demo **is**: open the laptop, show her her own finished restaurant site, then explain the engine that made it.

Total counter time: **~3 minutes** to a "wow, that's mine?" moment.

---

## What's pre-built and ready

`apps/sunny-norevel/` is a complete Sunny Hibachi landing page (263-line `page.tsx`) with:

| Element | Real data | Source |
|---|---|---|
| Brand & hero | Neon "Sunny Hibachi" + tagline "Hibachi combos from $9.50" | Generated |
| Address | 446 West Side Ave, Jersey City, NJ 07304 | Public |
| Phone | (201) 499-3666 | Public |
| Menu | All 19 items with **dual pricing** (pickup / delivery) | Vapi audit |
| Testimonials | 6 real Google reviews (Aldo, Robin, Claire, Kiara, Ling, Elasia) | Google Maps |
| Hours | 11AM–9PM Tue–Sat, 11AM–8PM Sun, closed Mon | Public |
| FAQ | 6 questions incl. "why pickup vs delivery prices differ", "do you do catering?" | Audit |
| Order CTAs | Grubhub · UberEats · DoorDash | Public |
| Visual | Full-page hibachi food background, neon sign, scroll reveal | Built |

Screenshot of the homepage hero is in `pitch-kit/sunny-site-hero.png` — already included on page 1 of the leave-behind PDF.

> ⚠️ **Hours discrepancy to confirm with Sunny in person:**
> The Vapi voice prompt currently says "Lunch 11–3, Dinner 4:30–9:30." The website says "11AM–9PM straight through." These conflict. Ask her which is right and update before launch.

---

## Pre-walk-in (do at home, on wifi)

```bash
cd /home/calvi/norevel/sunny-vapi-demo/pitch-kit
bash prep-demo.sh
```

Then open these 3 Chrome tabs in this order so they're ready on the laptop:

1. **Tab 1** → `http://localhost:3000` (her site — start dev server first)
2. **Tab 2** → `https://dashboard.vapi.ai` (call log; you'll show this if she asks how it works)
3. **Tab 3** → `pitch-kit/one-pager.pdf` open as a backup if the laptop hiccups

In a separate terminal pane, leave this running:

```bash
cd /home/calvi/norevel/apps/sunny-norevel && npm run dev
```

Verified startup time: **344ms.** First paint: **~200ms** with cache warm.

---

## The 3-minute counter show

### Step 1 — open the laptop, screen toward her (5 sec)
Don't say anything. Let her look. She'll see her own restaurant on the screen — the hero image, her phone number, her menu prices.

### Step 2 — when she reacts, say one sentence (5 sec)
> "That's your site. I built it from your Google listing and the call I recorded."

Pause. Let it land. Don't oversell.

### Step 3 — scroll slowly through the page (60 sec)
Narrate as you scroll, **in her language**:

- *(hero)* "Hibachi combos from nine-fifty — same line you'd say to a regular."
- *(testimonials)* "Aldo Perez. Robin Crespo. Claire Ryan. These are your actual reviews from Google."
- *(menu)* "Both prices on every item — pickup and delivery. Same way you do it."
- *(FAQ)* "And it answers the questions people always ask: why pickup is cheaper, do you do catering, parking on West Side Ave."

### Step 4 — link it to the phone agent (30 sec)
> "The site and the phone helper are the same thing under the hood. You saw the menu on screen — the AI on this number knows the same menu, same prices, same answers. Try it." 

Hand her her phone. Have her dial **862-350-0237**. Order a chicken hibachi.

### Step 5 — close (15 sec)
> "I can put your real domain on this site this week. Hook the phone helper to your line in fifteen minutes. You decide which one we turn on first."

Then shut up. Let her talk.

---

## What to say when she pushes back

| She says | You say |
|---|---|
| "Where'd you get my reviews/photos/menu?" | "All public — Google Maps listing and the call I recorded last week. I haven't touched anything that isn't yours." |
| "How much does the site cost?" | "Site is included if we run the phone helper. Otherwise it's a one-time fee — but let's see if the phone helper makes sense first, that's the part that pays you back." |
| "I already have a site / I'm on Grubhub" | "Grubhub takes a cut on every order. This site links to Grubhub if you want, or sends them straight to your phone. Up to you." |
| "Looks good but I'm too busy to deal with this" | "That's the whole point. I do the setup. You confirm two things — the menu and the phone forward — and we go live. Total of your time: 15 minutes." |
| "Send me an email about it" | "Will do — but here's the one-pager and the demo number. Call it tonight when the rush dies. If it sounds wrong I won't bother you again." |

---

## If something breaks during the demo

| Problem | Recovery (≤10 sec) |
|---|---|
| Dev server won't start | "One sec — let me show you the screenshot version." Open `pitch-kit/sunny-site-hero.png` full-screen. The screenshot is real and looks the same. |
| Wifi drops on her end | Pivot to phone demo — Vapi runs on Twilio, no wifi needed. "Forget the laptop, dial 862-350-0237." |
| Page styling looks wrong (cold cache) | Refresh once. If still off: "First load is cold — production version is instant." |
| She asks something the site doesn't cover | "Good catch — the site's editable in 30 seconds. What would you want it to say?" Then write it down. |

---

## Backup artifacts on this laptop

| Asset | Path |
|---|---|
| Vapi assistant config | `/home/calvi/norevel/sunny-vapi-demo/` |
| Sunny landing page (Next.js) | `/home/calvi/norevel/apps/sunny-norevel/` |
| 3-page packet PDF (leave-behind) | `/home/calvi/norevel/sunny-vapi-demo/pitch-kit/one-pager.pdf` |
| Hero screenshot (offline backup) | `/home/calvi/norevel/sunny-vapi-demo/pitch-kit/sunny-site-hero.png` |
| Counter scripts | `/home/calvi/norevel/sunny-vapi-demo/pitch-kit/scripts.md` |

Demo phone: **+1 (862) 350-0237** · Calvin cell: **336-317-3904**

# Demo Kit — AI phone agent pitch (restaurant edition)

Field-tested pitch kit for selling a Vapi-powered AI phone agent to a small takeout/delivery restaurant. Built around a real shop (Sunny Hibachi, Jersey City) and the frameworks from Albert Olgaard ("stop selling AI"), Nate Herk (Mini Audit), and Chris Lee (5-metric pipeline).

> **Kit is for the operator.** It assumes you're the one walking in with a laptop. If you want to ship it as a marketing funnel, see `ghl-port-guide.md`.

## What's inside

### Leave-behind & calculator
| File | What it is |
|---|---|
| `one-pager.pdf` | 4-page leave-behind: phone-call audit, 5-leak opportunity map with sources, 5×-rule pricing tiers, menu, sample call transcript |
| `one-pager.html` | Source for the PDF — edit, re-render with `render-pdf.sh` |
| `audit-calculator.html` | Live phone-leak calculator, runs offline. Open on the laptop in front of the owner; type real numbers; watch the leak update. TailormadeAI-style 2×2 hero + collapsible advanced inputs + tier ROI table |
| `audit-calc-screenshot.png` | Preview image of the calculator |
| `sunny-site-hero.png` | Reference screenshot of the companion Next.js site (not in this repo) |

### Frameworks & scripts
| File | What it is |
|---|---|
| `playbook.md` | The 3 moves you actually use at the counter (stop selling AI · assumptive close · already-created-it demo). Albert + Chris Lee frameworks distilled |
| `scripts.md` | Counter pitch · text · voicemail · 9 objection responses (drop the package, never the price). Discovery questions for finding the pain |
| `demo-runbook.md` | Laptop runbook — what to type, what to say, recovery moves if wifi dies |
| `ghl-port-guide.md` | How to redeploy this kit as a Go High Level lead-gen funnel (4 options, $0–$17/mo) |

### Live-edit demos (the "watch me change it" wow moments)
| File | What it is |
|---|---|
| **`tools-required.md`** | Prereqs · what runs where · pre-flight checklist · what NOT needed |
| **`agent-recipes.md`** | Change the agent live: greeting, voice, bilingual open, system-prompt edit, silence timeout. Each recipe in 60 sec or less. |
| **`site-recipes.md`** | Change the site live via Claude Code: hero, address, featured item, brand color, holiday banner. Each in 15–90 sec. |
| `vapi-pull.sh` | Fetch current Vapi config → `assistant.current.json` (rollback bundle) |
| `vapi-patch.sh` | PATCH the assistant from a JSON file or stdin |
| `recipes/*.json` | Pre-built patch payloads — drop in via `bash vapi-patch.sh recipes/01-first-message.json` |

### Operational
| File | What it is |
|---|---|
| `prep-demo.sh` | Pre-walk-in health check (Vapi line + Next.js cache + PDF presence) |
| `render-pdf.sh` | Re-render the leave-behind PDF after you tweak `one-pager.html` |
| `.env.example` | Required env vars: `VAPI_API_KEY`, `ASSISTANT_ID`, `DEMO_NUMBER`, `OPERATOR_PHONE` |

## Setup

```bash
git clone https://github.com/Calvindevops/demo-kit.git
cd demo-kit
cp .env.example .env
# fill in VAPI_API_KEY, ASSISTANT_ID, DEMO_NUMBER, OPERATOR_PHONE
chmod +x prep-demo.sh render-pdf.sh
bash prep-demo.sh
```

Open the calculator in any browser:
```bash
xdg-open audit-calculator.html   # Linux
open audit-calculator.html       # macOS
```

Print the PDF before the visit. That's the leave-behind.

## The pitch in 30 seconds

1. **Don't sell AI.** Sell time saved + money made. (Albert Olgaard)
2. **Find the pain first.** Ask one of the 4 discovery questions in `scripts.md`. If she shrugs, leave the packet and walk.
3. **Show, don't tell.** Open the laptop. Either the calculator (her real numbers, live) or her finished site. The "wow" moment closes.
4. **Assumptive close, never yes/no.** "Want me to forward your line tomorrow morning, or tonight after dinner?" — two options, both forward.
5. **If she pushes on price, drop the package, never the price.** Voice-only is $197. Voice + site is $497. L3/L4 are month-2+ conversations.

## What this is NOT

- A product. The Vapi assistant lives in your own Vapi account; this repo is the sales artifacts that go around it.
- A clone-friendly template. Specifics (menu, address, dual pricing math) are tuned for the example restaurant. Adapt to your client.
- A complete agency-in-a-box. See `playbook.md` and `ghl-port-guide.md` for the bigger picture.

## License

MIT. Do whatever; attribution appreciated. Frameworks credited to Albert Olgaard, Nate Herk, Chris Lee in the source files.

## Credits

- Calculator schema patterned after the ROI calculator at [tailormadeai.io](https://www.tailormadeai.io)
- Voice agent runs on [Vapi](https://vapi.ai) + [Anthropic Claude Haiku 4.5](https://anthropic.com)
- Sales frameworks: Albert Olgaard ("Stop Selling AI"), Nate Herk ("Mini Audit"), Chris Lee ("5-metric pipeline")

# Tools required — what the laptop needs before the visit

Three categories: **must-have** (you can't demo without them), **nice-to-have** (smoother demo), **optional** (only if you go deep).

## Must-have

| Tool | Why | How |
|---|---|---|
| **Vapi account + API key** | Pull/patch the assistant live. Without this you can't run any agent recipe. | https://dashboard.vapi.ai → API Keys → Create. Paste into `.env`. |
| **Vapi assistant deployed** | The thing this kit pitches against. | Set `ASSISTANT_ID` in `.env`. If you don't have one yet, ship one with `vapi assistant create` (CLI) or via dashboard. |
| **Twilio number wired to the assistant** | Owner needs a number she can dial. | Buy in Vapi dashboard → Phone Numbers → Add. ~$1.15/mo. Set `DEMO_NUMBER` in `.env`. |
| **Bash + curl + python3** | The kit's helpers (`vapi-patch.sh`, `vapi-pull.sh`, `render-pdf.sh`) all assume these. | Pre-installed on macOS, Linux, WSL. On Windows-only, install Git Bash. |
| **A working phone** | Yours, to dial the demo number for owner-facing tests. | Make sure the demo number is saved as a contact. |
| **Printed PDF leave-behind** | What you actually hand the owner. | Render with `bash render-pdf.sh`, print 1 copy. |

## Nice-to-have (for the live-edit demo)

| Tool | Why | How |
|---|---|---|
| **Claude Code** (or Cursor / GitHub Copilot agent mode) | The "watch me change the site live" demo. Without this, you can show the finished site but not the speed of iteration. | https://claude.com/claude-code · log in once before the visit · clone the companion site repo |
| **Companion Next.js site** | The thing Claude Code edits in front of the owner. | Clone Calvin's `sunny-norevel` repo (when public) or any Next.js + Tailwind v4 scaffold |
| **Node 20+ / npm** | Run the dev server. | https://nodejs.org · `node -v` should print 20.x or higher |
| **Chrome / Firefox** | Preview localhost:3000 + open `audit-calculator.html` and `one-pager.pdf` | Already on every laptop |
| **gh CLI** | Pull the demo-kit on a fresh laptop, push edits, create new repos. | `brew install gh` · `apt install gh` · or https://cli.github.com |

## Optional (deeper / later visits)

| Tool | Why |
|---|---|
| **ElevenLabs account + API key** | Voice clone the owner's actual voice for the agent. ~$22/mo. Adds a wow-factor for visit #2. |
| **ffmpeg** | Strip / convert the recording you make for the voice clone. |
| **jq** | Pretty-print Vapi JSON when reading `assistant.current.json`. Optional — `python3 -m json.tool` works too. |
| **Hotspot on your phone** | Wifi backup if the restaurant's connection sucks. |
| **VS Code** | Editing the kit files visually rather than via Claude Code. |
| **Excalidraw / a tablet** | Sketch the rollout plan in front of her if she wants a visual. |

## Pre-flight checklist (run the day of)

```bash
cd ~/demo-kit                    # or wherever you cloned it
cp .env.example .env             # if you haven't yet
# fill in VAPI_API_KEY, ASSISTANT_ID, DEMO_NUMBER, OPERATOR_PHONE
bash prep-demo.sh                # full check (Vapi + site cache + PDF)
bash vapi-pull.sh                # confirms agent reachable
ls one-pager.pdf                 # confirms leave-behind exists
```

If `prep-demo.sh` prints all `✓`, you're ready. If anything is `✗`, fix before you drive.

## What runs where

```
┌────────────────────────────────────────────────────────────────────┐
│  YOUR LAPTOP                                                       │
│  ┌──────────────────────┐  ┌──────────────────────────────────┐   │
│  │ audit-calculator.html│  │ apps/sunny-norevel  (Next.js)    │   │
│  │ runs offline (file://)│  │ npm run dev → localhost:3000     │   │
│  └──────────────────────┘  └──────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────────┐ │
│  │ Claude Code session (terminal pane) → edits site files       │ │
│  └──────────────────────────────────────────────────────────────┘ │
└──────────────────────────────────────────┬─────────────────────────┘
                                           │
                                  ╔════════▼═════════╗
                                  ║ Vapi (cloud)     ║
                                  ║ api.vapi.ai      ║
                                  ║   • assistant    ║
                                  ║   • Twilio glue  ║
                                  ║   • Anthropic    ║
                                  ║     (Claude H45) ║
                                  ╚══════════════════╝
                                           │
                                  ╔════════▼═════════╗
                                  ║ Twilio (cloud)   ║
                                  ║ +1-862-350-0237  ║
                                  ╚══════════════════╝
                                           │
                                           ▼
                                   📞 Owner's phone
```

## What you should NOT need

- A backend server you maintain (Vapi runs on the cloud)
- A database (the kit doesn't persist anything; week-1 ops can use Supabase/GHL later)
- A GHL account (only needed if you redeploy the calculator as a funnel — see `ghl-port-guide.md`)
- An LLM key from Anthropic / OpenAI directly (Vapi handles model routing)
- Docker or Kubernetes (none of this needs containers locally)
- A staging deploy of the site (Vercel deploys on push; preview URLs are auto-generated)

## What can break + how to recover

| Symptom | Likely cause | Fix |
|---|---|---|
| `prep-demo.sh` says "VAPI_API_KEY not set" | `.env` file missing or empty | `cp .env.example .env` and fill it in |
| `vapi-pull.sh` says HTTP 401 | Wrong key (private vs public) or revoked key | Regenerate in Vapi dashboard |
| `vapi-patch.sh` says HTTP 400 | JSON body has a wrong field name | Run `vapi-pull.sh` and copy field names from the saved file |
| Dial the demo number, dead silence | Twilio number not wired or assistant offline | Vapi dashboard → Phone Numbers → confirm assistantId is set |
| Localhost:3000 won't start | `npm install` not run, or stale `.next` cache | `rm -rf .next && npm install && npm run dev` |
| Claude Code edits the wrong file | Ambiguous prompt | Be specific: include the file path and the surrounding context |

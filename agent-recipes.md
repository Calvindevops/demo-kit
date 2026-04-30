# Agent recipes — change it live, in front of the owner

Goal: the owner says "can it say X instead?" — you change it, hang up, dial again, and **she hears the new version 30 seconds later**.

## Setup (once, on home wifi)

```bash
cp .env.example .env
# fill in VAPI_API_KEY, ASSISTANT_ID
chmod +x vapi-pull.sh vapi-patch.sh
bash vapi-pull.sh             # baseline saved to assistant.current.json
```

## How each recipe works

`recipes/*.json` files are diffs — partial Vapi `PATCH /assistant/{id}` bodies. The Vapi API merges them with the current state, so you only ship the fields you want to change. Nothing else is touched.

```bash
bash vapi-patch.sh recipes/01-first-message.json
# → ✓ patched · firstMsg: 'Hello, this is Sunny Hibachi...'
```

The change is **live the next time anyone calls.** No restart, no deploy.

---

## Recipe 1 — Change the greeting (most common owner request)

**Goal:** "Make her open with my actual line, not the generic one."

```bash
bash vapi-patch.sh recipes/01-first-message.json
```

What it sends:
```json
{ "firstMessage": "Hello, this is Sunny Hibachi — pickup or delivery today?" }
```

**Live demo move:** ask the owner what she usually says when she picks up. Edit the JSON in front of her, run the patch, dial the demo line, hear the new greeting. **Total time: ~45 seconds.**

```bash
# Quick edit without an editor:
echo '{"firstMessage": "Hi this is Sunny, what can I get started for you?"}' \
  | bash vapi-patch.sh -
```

---

## Recipe 2 — Swap the voice

**Goal:** "Try a different voice — the current one is too American / too young / too soft."

```bash
bash vapi-patch.sh recipes/02-swap-voice-paige.json
```

Vapi voice IDs you can drop in (provider `vapi`):
- `Emma` — warm, neutral US (current default for the kit)
- `Paige` — slightly older, more casual
- `Cole` — male, warm, NJ-ish
- `Hana` — clearer enunciation, good for accent-heavy customers
- `Elliot` — male, lower register, calmer

For ElevenLabs cloned voices, change the body to:
```json
{ "voice": { "provider": "11labs", "voiceId": "<your-elevenlabs-voice-id>" } }
```

---

## Recipe 3 — Make the greeting bilingual on pickup

**Goal:** "Open in Chinese for my Mandarin regulars."

```bash
bash vapi-patch.sh recipes/03-bilingual-greeting.json
```

Body:
```json
{ "firstMessage": "你好, Sunny Hibachi — pickup or delivery? 中文 OK." }
```

The full system prompt already has Mandarin/Cantonese language detection (see `playbook.md`). This recipe just front-loads the bilingual signal.

---

## Recipe 4 — Push a brand-new system prompt

**Goal:** "Teach it about a menu change / new hours / a holiday closure."

```bash
# Pull current
bash vapi-pull.sh
# Edit the system prompt by hand (use jq or python)
python3 -c "
import json
d = json.load(open('assistant.current.json'))
sp = next(x for x in d['model']['messages'] if x['role']=='system')
sp['content'] = sp['content'] + '\n\n## Holiday closure: Closed Dec 25 — agent should tell callers we open back up Dec 26.'
json.dump({'model': {**d['model'], 'messages': d['model']['messages']}}, open('recipes/holiday.json','w'))
print('wrote recipes/holiday.json')
"
bash vapi-patch.sh recipes/holiday.json
```

**Pro tip:** the system prompt is ~19,000 chars. Editing the full thing every time is fragile. For small changes prefer recipe 1 / 2 / 3 (specific fields). For bigger changes, edit `assistant.current.json` and PATCH only the `model` field.

---

## Recipe 5 — Tighten or loosen the silence timeout

**Goal:** "She talks slowly / customers pause a lot — the agent shouldn't cut them off."

```bash
echo '{"silenceTimeoutSeconds": 45}' | bash vapi-patch.sh -
```

Reasonable range: `15` (rushed/transactional) to `45` (older customer base, slow phones, multilingual code-switching).

---

## How to test the change

1. Run the patch.
2. Wait 5 seconds. (No deploy delay — it's live, but Vapi caches a model warm-up window.)
3. Dial `+1 (862) 350-0237` (or your `DEMO_NUMBER`).
4. Hear the change in the first sentence.

If you don't hear it, run `bash vapi-pull.sh` again and grep the saved JSON to confirm the patch took.

## What recipes can NOT do

- **Change voice provider mid-call** — only between calls.
- **Add a NEW phone number** — that's a Twilio operation, see `ghl-port-guide.md`.
- **Hot-reload the system prompt mid-call** — has to be the next call.
- **Roll back without a baseline** — that's why `vapi-pull.sh` exists. Always pull before you patch.

If you ship a bad patch and need to roll back fast:
```bash
# the pulled file IS the rollback bundle
bash vapi-patch.sh assistant.current.json
```

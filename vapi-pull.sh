#!/usr/bin/env bash
# Fetch the current Vapi assistant config and save to ./assistant.current.json
# Run this before vapi-patch.sh so you have a baseline to diff against.
set -euo pipefail

cd "$(dirname "$0")"
[[ -f .env ]] && { set -a; source .env; set +a; }

: "${VAPI_API_KEY:?VAPI_API_KEY not set in .env}"
: "${ASSISTANT_ID:?ASSISTANT_ID not set in .env}"

OUT="${1:-assistant.current.json}"

http=$(curl -sS -o "$OUT" -w '%{http_code}' \
  "https://api.vapi.ai/assistant/$ASSISTANT_ID" \
  -H "Authorization: Bearer $VAPI_API_KEY")

[[ "$http" == "200" ]] || { echo "✗ HTTP $http — check VAPI_API_KEY / ASSISTANT_ID"; cat "$OUT"; exit 1; }

# Print a compact summary
python3 - "$OUT" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
m = d.get("model", {})
sp = next((x.get("content","") for x in m.get("messages", []) if x.get("role")=="system"), "")
print(f"  ✓ saved {sys.argv[1]}")
print(f"  assistant : {d.get('id')}  ({d.get('name','')})")
print(f"  model     : {m.get('provider')}/{m.get('model')}  maxTokens={m.get('maxTokens')}  temp={m.get('temperature')}")
print(f"  voice     : {d.get('voice',{}).get('provider')}/{d.get('voice',{}).get('voiceId')}")
print(f"  firstMsg  : {d.get('firstMessage','')[:80]}")
print(f"  endCall   : {d.get('endCallPhrases')}  silence={d.get('silenceTimeoutSeconds')}s")
print(f"  sys prompt: {len(sp):,} chars")
PY

#!/usr/bin/env bash
# Patch the Vapi assistant.
# Usage:
#   bash vapi-patch.sh recipes/01-first-message.json
#   echo '{"firstMessage":"Hi from the live demo!"}' | bash vapi-patch.sh -
set -euo pipefail

cd "$(dirname "$0")"
[[ -f .env ]] && { set -a; source .env; set +a; }

: "${VAPI_API_KEY:?VAPI_API_KEY not set in .env}"
: "${ASSISTANT_ID:?ASSISTANT_ID not set in .env}"

ARG="${1:-}"
if [[ "$ARG" == "-" || -z "$ARG" ]]; then
  BODY=$(cat)
else
  [[ -f "$ARG" ]] || { echo "✗ file not found: $ARG"; exit 1; }
  BODY=$(cat "$ARG")
fi

# Validate JSON before sending
echo "$BODY" | python3 -c "import json,sys; json.loads(sys.stdin.read())" \
  || { echo "✗ payload is not valid JSON"; exit 1; }

http=$(curl -sS -o /tmp/vapi-patch-result.json -w '%{http_code}' \
  -X PATCH "https://api.vapi.ai/assistant/$ASSISTANT_ID" \
  -H "Authorization: Bearer $VAPI_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$BODY")

if [[ "$http" != "200" ]]; then
  echo "✗ HTTP $http"
  cat /tmp/vapi-patch-result.json
  exit 1
fi

python3 - <<'PY'
import json
d = json.load(open("/tmp/vapi-patch-result.json"))
m = d.get("model", {})
print("  ✓ patched", d.get("id"))
print("  firstMsg     :", d.get("firstMessage","")[:80])
print("  voiceId      :", d.get("voice",{}).get("voiceId"))
print("  endCallPhrases:", d.get("endCallPhrases"))
print("  silence      :", d.get("silenceTimeoutSeconds"),"s")
print("  maxTokens    :", m.get("maxTokens"))
sp = next((x.get("content","") for x in m.get("messages", []) if x.get("role")=="system"), "")
print("  sys prompt   :", f"{len(sp):,} chars")
PY

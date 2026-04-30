#!/usr/bin/env bash
# Pre-walk-in prep script. Run on home wifi BEFORE driving to Sunny's.
# Warms caches so the in-store demo is instant.
set -euo pipefail

# Load env (VAPI_API_KEY, ASSISTANT_ID, DEMO_NUMBER) from .env if present
if [[ -f "$(dirname "$0")/.env" ]]; then
  set -a; source "$(dirname "$0")/.env"; set +a
fi

ROOT="${SUNNY_ROOT:-$HOME/norevel}"
KIT="${KIT:-$(cd "$(dirname "$0")" && pwd)}"
SITE="${SITE:-$ROOT/apps/sunny-norevel}"

if [[ -z "${VAPI_API_KEY:-}" ]]; then
  echo "✗ VAPI_API_KEY not set — copy .env.example to .env and fill in your key"; exit 1
fi
ASSISTANT_ID="${ASSISTANT_ID:?ASSISTANT_ID not set in .env}"
DEMO_NUMBER="${DEMO_NUMBER:-+18623500237}"

ok()   { printf '  \033[32m✓\033[0m %s\n' "$1"; }
warn() { printf '  \033[33m!\033[0m %s\n' "$1"; }
fail() { printf '  \033[31m✗\033[0m %s\n' "$1"; exit 1; }

echo "== sunny-hibachi pre-walk-in prep =="
echo

# 1. Vapi line healthy?
echo "[1/4] checking Vapi assistant + phone line..."
status=$(curl -sS -o /dev/null -w '%{http_code}' \
  "https://api.vapi.ai/assistant/$ASSISTANT_ID" \
  -H "Authorization: Bearer $VAPI_API_KEY")
[[ "$status" == "200" ]] && ok "assistant $ASSISTANT_ID reachable" || fail "assistant unreachable (HTTP $status)"
status=$(curl -sS "https://api.vapi.ai/phone-number" \
  -H "Authorization: Bearer $VAPI_API_KEY" \
  | grep -c "$DEMO_NUMBER" || true)
[[ "$status" -ge 1 ]] && ok "demo number $DEMO_NUMBER live" || warn "demo number not found in Vapi — re-run deploy.sh"

# 2. Site deps installed?
echo "[2/4] warming Next.js dev cache..."
if [[ -d "$SITE/node_modules" ]]; then
  ok "node_modules already present"
else
  warn "installing deps (one-time, ~60s)..."
  (cd "$SITE" && npm install --silent) && ok "deps installed"
fi

# 3. Trigger a build of .next/ so the first dev hit is hot
if [[ -d "$SITE/.next" ]]; then
  ok ".next cache present"
else
  warn "warming .next (one-time, ~30s)..."
  (cd "$SITE" && timeout 45 npx next build 2>/dev/null || true)
  [[ -d "$SITE/.next" ]] && ok ".next cache warmed" || warn ".next still cold (demo will still work, just slower first paint)"
fi

# 4. PDF present?
echo "[3/4] checking one-pager PDF..."
if [[ -f "$KIT/one-pager.pdf" ]]; then
  ok "one-pager.pdf ready ($(du -h "$KIT/one-pager.pdf" | cut -f1))"
else
  warn "PDF missing — run: bash $KIT/render-pdf.sh"
fi

# 5. Print quick reference
echo "[4/4] you're walking in with:"
cat <<EOF

  📞 Demo number ............ $DEMO_NUMBER
  📄 Leave-behind PDF ....... $KIT/one-pager.pdf
  💻 Live site demo ......... cd $SITE && npm run dev
  💬 Pitch scripts .......... $KIT/scripts.md
  🎬 Counter runbook ........ $KIT/demo-runbook.md

  Operator cell: ${OPERATOR_PHONE:-set in .env}

EOF
ok "ready. drive safe."

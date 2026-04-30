#!/usr/bin/env bash
# Render one-pager.html → one-pager.pdf using Chrome headless.
set -euo pipefail
KIT="/home/calvi/norevel/sunny-vapi-demo/pitch-kit"
HTML="$KIT/one-pager.html"
PDF="$KIT/one-pager.pdf"

[[ -f "$HTML" ]] || { echo "missing $HTML"; exit 1; }

CHROME=$(command -v google-chrome || command -v chromium || command -v chromium-browser || true)
[[ -n "$CHROME" ]] || { echo "no chrome/chromium found"; exit 1; }

"$CHROME" --headless --disable-gpu --no-sandbox \
  --print-to-pdf="$PDF" \
  --no-pdf-header-footer \
  --virtual-time-budget=2000 \
  "file://$HTML" >/dev/null 2>&1

if [[ -f "$PDF" ]]; then
  echo "✓ wrote $PDF ($(du -h "$PDF" | cut -f1))"
else
  echo "✗ render failed"
  exit 1
fi

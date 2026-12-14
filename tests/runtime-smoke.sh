#!/usr/bin/env bash
# Real headless-Chrome runtime test: loads the game, runs #selftest=1
# (logic assertions + AI-vs-AI full battles on all 3 levels), checks output.
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="${CHROME:-$HOME/.cache/ms-playwright/chromium_headless_shell-1200/chrome-headless-shell-linux64/chrome-headless-shell}"
DOM=$("$CHROME" --no-sandbox --disable-gpu --virtual-time-budget=8000 \
  --dump-dom "file://$PWD/game/index.html#selftest=1" 2>/dev/null)
echo "$DOM" | sed -n 's/<[^>]*>/ /g p' | tr ' ' '\n' | grep -A2 SELFTEST || true
echo "$DOM" | grep -o 'SELFTEST [A-Z]*' | head -1
echo "$DOM" | grep -o 'INFO level[^<]*' || true
echo "$DOM" | grep -q 'SELFTEST PASS' && echo "runtime-smoke: PASS" || { echo "runtime-smoke: FAIL"; exit 1; }

#!/usr/bin/env bash
# Real headless-Chrome renders of game/index.html (deterministic staged scenes).
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="${CHROME:-$HOME/.cache/ms-playwright/chromium_headless_shell-1200/chrome-headless-shell-linux64/chrome-headless-shell}"
GAME="file://$PWD/game/index.html"
mkdir -p screenshots
shot() {
  "$CHROME" --no-sandbox --disable-gpu --hide-scrollbars \
    --window-size=1400,900 --force-device-scale-factor=1 \
    --virtual-time-budget=5000 \
    --screenshot="/tmp/$1.png" "$GAME#$2" 2>/dev/null
  python3 -c "from PIL import Image; im=Image.open('/tmp/$1.png').convert('RGB'); im.save('screenshots/$1.jpg',quality=82)"
  echo "screenshots/$1.jpg"
}
shot 01-bannerfall-move-range  "shot=play"
shot 02-archer-attack-range    "shot=range"
shot 03-enemy-turn             "shot=enemy"
shot 04-crownfall-victory      "shot=victory"
ls -la screenshots/

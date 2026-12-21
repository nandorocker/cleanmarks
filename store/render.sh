#!/usr/bin/env bash
# Render store listing images from store/assets/src/*.html with headless Chrome.
set -euo pipefail
cd "$(dirname "$0")/assets"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
render() { # file width height output
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size="$2,$3" --virtual-time-budget=5000 \
    --screenshot="$PWD/$4" "file://$PWD/src/$1" >/dev/null 2>&1
}
render screenshot-1.html 1280 800 screenshot-1-1280x800.png
render promo-small.html 440 280 promo-small-440x280.png
file *.png

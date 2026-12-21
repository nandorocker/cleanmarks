#!/usr/bin/env bash
# Build both targets and zip them into dist/ for release or manual install.
set -euo pipefail
cd "$(dirname "$0")/.."

version=$(node -p "require('./package.json').version")

npm run build:chrome
npm run build:firefox

rm -f dist/cleanmarks-*.zip
for target in chrome firefox; do
  (cd "dist/$target" && zip -qr "../cleanmarks-$target-$version.zip" .)
done

# Source archive for Firefox (AMO) review of bundled code.
git archive --format=zip --prefix=cleanmarks/ -o "dist/cleanmarks-source-$version.zip" HEAD

ls -1 dist/cleanmarks-*.zip

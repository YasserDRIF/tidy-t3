#!/usr/bin/env bash
# Checks and builds a folder made by prepare.sh, and packs it.
#   scripts/build.sh <folder> <output folder>
# Needs Vite+ (vp) with the Node version from the checkout's package.json.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
dir="$1" out="$(mkdir -p "$2" && cd "$2" && pwd)"
cd "$dir"

if [[ "$(cat .git/tidy-lockfile)" == frozen ]]; then vp i --frozen-lockfile; else vp i --no-frozen-lockfile; fi

# T3 Code's own packages can report errors under this command, so only the frontend's count.
node_modules/.bin/effect-tsgo tsrs -p apps/web/tsconfig.json --noEmit > typecheck.log 2>&1 || true
if grep -E '^(\./)?(apps/web|packages/client-runtime)/.*error TS' typecheck.log; then exit 1; fi

cd apps/web
unset VITE_HTTP_URL VITE_WS_URL VITE_SIDEBAR_MACHINES
# Release notes and downloads of T3 Code come from its own repo, not from the one running this build.
export T3CODE_DESKTOP_UPDATE_REPOSITORY=pingdotgg/t3code
vp build --outDir dist
vp exec playwright install chromium-headless-shell
node scripts/verify-built-boot.ts

cp "$here/LICENSE" "$here/NOTICE.md" dist/
tar --exclude='*.map' -czf "$out/frontend.tar.gz" -C dist .
cd "$out"
if command -v sha256sum >/dev/null; then sha256sum frontend.tar.gz; else shasum -a 256 frontend.tar.gz; fi \
  | cut -d' ' -f1 > frontend.tar.gz.sha256

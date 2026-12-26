#!/usr/bin/env bash
# Puts this project's changes on top of a T3 Code release.
#   scripts/prepare.sh <tag> <folder>
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
tag="$1" dir="$2" base="$(cat "$here/patch/BASE")"

git init -q "$dir"
cd "$dir"
git remote add origin https://github.com/pingdotgg/t3code.git
git sparse-checkout set --no-cone '/*' '!/.repos/' '!/apps/mobile/modules/t3-terminal/Vendor/**/*.a'
# The release the patch was made on, so a file that changed since can still be merged.
for ref in "$tag" "$base"; do
  git rev-parse -q --verify "refs/tags/$ref" >/dev/null \
    || git fetch -q --no-tags --depth=1 origin "refs/tags/$ref:refs/tags/$ref"
done
git checkout -q --detach "$tag"
git apply --3way --whitespace=nowarn "$here/patch/frontend.patch"
# The lockfile is generated. When it moved on, the install step adds our two packages again.
if git apply --3way --whitespace=nowarn "$here/patch/lockfile.patch" 2>/dev/null; then
  echo "frozen" > "$dir/.git/tidy-lockfile"
else
  git checkout -q "$tag" -- pnpm-lock.yaml
  echo "update" > "$dir/.git/tidy-lockfile"
fi
node "$here/scripts/brand.mjs" "$dir"

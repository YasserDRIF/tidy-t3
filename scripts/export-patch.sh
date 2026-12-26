#!/usr/bin/env bash
# Maintainer: writes the patch files from a T3 Code checkout whose branch has the changes on top
# of a release tag.
#   scripts/export-patch.sh <checkout> [branch]
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
repo="$1" branch="${2:-my-frontend}"
tag="$(git -C "$repo" describe --tags --abbrev=0 --match 'v*' "$branch")"
git -C "$repo" diff --binary "$tag" "$branch" -- . ':!pnpm-lock.yaml' > "$here/patch/frontend.patch"
git -C "$repo" diff --binary "$tag" "$branch" -- pnpm-lock.yaml > "$here/patch/lockfile.patch"
echo "$tag" > "$here/patch/BASE"

# Words that must never be shared, one per line. The file stays on the maintainer's computer.
private="${TIDY_PRIVATE_WORDS:-$HOME/.config/tidy-t3/private-words}"
if [[ ! -s "$private" ]]; then echo "No list of private words at $private." >&2; exit 1; fi
if grep -E '^\+' "$here/patch/frontend.patch" | grep -inFf "$private" | cut -c1-200; then
  echo "The patch contains private words (above). Nothing should be pushed." >&2
  exit 1
fi
echo "Exported $branch on $tag."

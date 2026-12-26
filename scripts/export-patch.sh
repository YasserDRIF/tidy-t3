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

# Nothing private may be shared. See the script for where the list of words is.
if ! "$here/scripts/check-private.py" patch; then
  echo "The patch may contain private data (above). Nothing should be pushed." >&2
  exit 3
fi
echo "Exported $branch on $tag."

#!/usr/bin/env bash
# Maintainer: shares the changes of a T3 Code checkout. Exports the patch and pushes it to main,
# where the build workflow takes over. Does nothing when the changes are the same as last time.
#   scripts/publish.sh <checkout> [branch]
# TIDY_GH_USER picks the GitHub account of gh to push with. Exit 3: private data, nothing pushed.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
repo="$1" branch="${2:-my-frontend}"
cd "$here"

if [[ "$(git branch --show-current)" != main || -n "$(git status --porcelain)" ]]; then
  echo "$here has uncommitted changes or is not on main." >&2
  exit 1
fi
if [[ -n "${TIDY_GH_USER:-}" ]]; then
  GH_TOKEN="$(gh auth token -u "$TIDY_GH_USER")"
  export GH_TOKEN
fi
remote() { git -c credential.helper= -c credential.helper='!gh auth git-credential' "$@"; }
remote pull -q --ff-only

# The shared patch can already fit a newer T3 Code than this checkout. Then the checkout goes
# first: it is shared again once it has moved on.
tag="$(git -C "$repo" describe --tags --abbrev=0 --match 'v*' "$branch")"
if [[ "$(printf '%s\n' "$tag" "$(cat patch/BASE)" | sort -V | tail -1)" != "$tag" ]]; then
  echo "The shared changes are already made on $(cat patch/BASE), newer than $tag."
  exit 0
fi

# The changes without the line numbers and hashes that move with every T3 Code release.
content() { grep -avE '^(index |@@ )' patch/frontend.patch | git hash-object --stdin; }
before="$(content)"
undo() { git checkout -q -- patch; }
trap undo EXIT
"$here/scripts/export-patch.sh" "$repo" "$branch"

# A base that gets old makes merging harder, so it moves along once a week.
age=$(( $(date +%s) - $(git log -1 --format=%ct -- patch/BASE) ))
if [[ "$(content)" == "$before" ]] && { (( age < 7 * 86400 )) || git diff --quiet -- patch; }; then
  undo
  if [[ "$(git rev-parse HEAD)" == "$(git rev-parse '@{upstream}')" ]]; then
    echo "Nothing new to share."
    exit 0
  fi
else
  git add patch
  git commit -q -m "feat: update the changes, now made on $(cat patch/BASE)"
fi
trap - EXIT
"$here/scripts/check-private.py" history || exit 3
remote push -q origin main
echo "Shared $(git rev-parse --short HEAD)."

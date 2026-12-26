#!/bin/zsh
# Keeps the Tidy frontend on the version of the installed T3 Code (Nightly) app.
# Downloads a finished build; the current one stays in place until the new one is checked.
#   ~/.tidy-t3/update.sh
set -u
zmodload zsh/system
REPO="${TIDY_REPO:-YasserDRIF/tidy-t3}"
ROOT="${TIDY_HOME:-$HOME/.tidy-t3}"
RELEASES="${TIDY_RELEASES:-https://github.com/$REPO/releases/download}"
LIVE="${ROOT:?}/frontend"
log() { print -r -- "$(date '+%F %T') $*"; }

mkdir -p "$ROOT"
: >> "$ROOT/lock"
zsystem flock -t 0 "$ROOT/lock" 2>/dev/null || { log "Another update is running."; exit 1; }

app="${TIDY_APP:-}"
if [[ -z "$app" ]]; then
  for app in "/Applications/T3 Code (Nightly).app" "$HOME/Applications/T3 Code (Nightly).app" ""; do
    [[ -d "$app" ]] && break
  done
fi
version=$(/usr/bin/plutil -extract CFBundleShortVersionString raw -o - "$app/Contents/Info.plist" 2>/dev/null) \
  || { log "T3 Code (Nightly) is not installed. Get it from https://t3.codes/download."; exit 1; }

fetch() { /usr/bin/curl --fail --silent --show-error --location --retry 3 --connect-timeout 20 "$@"; }
work=$(mktemp -d "$ROOT/download.XXXXXX") || exit 1
trap 'rm -rf "${work:?}"' EXIT

url="$RELEASES/v$version/frontend.tar.gz"
if ! fetch -o "$work/sha256" "$url.sha256" 2>"$work/error"; then
  if /usr/bin/grep -q 404 "$work/error"; then
    log "There is no Tidy build for T3 Code $version yet. It is tried again every 30 minutes."
  else
    log "Could not check for updates: $(<"$work/error")"
  fi
  exit 2
fi
expected=$(<"$work/sha256")
[[ "$expected" =~ '^[0-9a-f]{64}$' ]] || { log "The checksum file is damaged."; exit 1; }
if [[ -f "$LIVE/index.html" && "$(cat "$ROOT/installed" 2>/dev/null)" == "$expected" ]]; then
  log "Up to date with T3 Code $version."
  exit 0
fi

log "Downloading Tidy for T3 Code $version"
fetch -o "$work/frontend.tar.gz" "$url" || { log "The download failed."; exit 1; }
actual=$(/usr/bin/shasum -a 256 "$work/frontend.tar.gz" | cut -d' ' -f1)
[[ "$actual" == "$expected" ]] || { log "The download does not match its checksum, so it was not installed."; exit 1; }
mkdir "$work/new" && /usr/bin/tar -xzf "$work/frontend.tar.gz" -C "$work/new" && [[ -f "$work/new/index.html" ]] \
  || { log "The download could not be unpacked."; exit 1; }

# Renames only, so T3 Code never loads a half-written build. It reloads by itself afterwards.
if [[ -d "$LIVE" ]]; then mv "$LIVE" "$work/old" || exit 1; fi
if ! mv "$work/new" "$LIVE"; then
  [[ -d "$work/old" ]] && mv "$work/old" "$LIVE"
  log "The new build could not be put in place."
  exit 1
fi
print -r -- "$expected" > "$ROOT/installed"
log "Installed Tidy for T3 Code $version."

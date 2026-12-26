#!/bin/zsh
# Installs Tidy, an unofficial frontend for the T3 Code (Nightly) desktop app on the Mac.
#   curl -fsSL https://raw.githubusercontent.com/YasserDRIF/tidy-t3/main/install.sh | zsh
# It writes to ~/.tidy-t3 and adds one background job that looks for updates.
set -eu
REPO="${TIDY_REPO:-YasserDRIF/tidy-t3}"
SOURCE="${TIDY_SOURCE:-https://raw.githubusercontent.com/$REPO/main}"
ROOT="${TIDY_HOME:-$HOME/.tidy-t3}"
AGENTS="${TIDY_AGENTS:-$HOME/Library/LaunchAgents}"
LABEL="${TIDY_LABEL:-io.github.yasserdrif.tidy-t3}"

[[ "$(uname)" == Darwin ]] || { print "This installer is for the Mac. See the README for Windows and Linux."; exit 1; }
mkdir -p "$ROOT" "$AGENTS"
for file in update.sh uninstall.sh; do
  /usr/bin/curl -fsSL "$SOURCE/$file" -o "$ROOT/$file.new"
  mv "$ROOT/$file.new" "$ROOT/$file"
  chmod +x "$ROOT/$file"
done

# 2 means there is no build for this app version yet; the background job installs it later.
result=0
"$ROOT/update.sh" || result=$?
(( result == 0 || result == 2 )) || exit $result

plist="$AGENTS/$LABEL.plist"
cat > "$plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$LABEL</string>
  <key>ProgramArguments</key>
  <array><string>/bin/zsh</string><string>$ROOT/update.sh</string></array>
  <key>WatchPaths</key>
  <array><string>/Applications/T3 Code (Nightly).app/Contents/Info.plist</string></array>
  <key>StartInterval</key><integer>1800</integer>
  <key>StandardOutPath</key><string>$ROOT/update.log</string>
  <key>StandardErrorPath</key><string>$ROOT/update.log</string>
</dict>
</plist>
PLIST
/bin/launchctl bootout "gui/$UID/$LABEL" 2>/dev/null || true
/bin/launchctl bootstrap "gui/$UID" "$plist"

print
if (( result == 2 )); then
  print "Almost there. A build for your version of T3 Code is not ready yet."
  print "Update T3 Code to the newest nightly, or wait: it installs by itself once it is ready."
  print "Then do the last step:"
else
  print "Tidy is ready. One last step:"
fi
print "  1. In T3 Code, choose View > Use Custom Frontend..."
print "  2. Paste this folder and choose Trust and Use:"
print
print "     $ROOT/frontend"
print
print "To go back: View > Restore Bundled Frontend. To remove it: $ROOT/uninstall.sh"

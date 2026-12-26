#!/bin/zsh
# Removes Tidy: its background job and what it put in ~/.tidy-t3.
set -u
ROOT="${TIDY_HOME:-$HOME/.tidy-t3}"
LABEL="${TIDY_LABEL:-io.github.yasserdrif.tidy-t3}"
plist="${TIDY_AGENTS:-$HOME/Library/LaunchAgents}/$LABEL.plist"

/bin/launchctl bootout "gui/$UID/$LABEL" 2>/dev/null
rm -f "$plist"
# Only what Tidy made, so a folder set by mistake loses nothing else.
rm -rf "${ROOT:?}/frontend"
rm -f "${ROOT:?}"/{update.sh,uninstall.sh,installed,lock,update.log}
rmdir "${ROOT:?}" 2>/dev/null
print "Tidy is removed. If T3 Code still shows it, choose View > Restore Bundled Frontend."

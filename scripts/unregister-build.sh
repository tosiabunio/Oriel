#!/bin/zsh
# Takes a built copy of the app out of Launch Services and its Finder extension out of
# the extensions macOS knows: otherwise the Finder could run the extension of a build
# folder, which opens that copy instead of the installed app. (Debug builds have none.)
# Usage: scripts/unregister-build.sh <app>
set -euo pipefail
APP=${1:?usage: scripts/unregister-build.sh <app>}
APP=${APP:A}
[[ "$APP" != /Applications/* ]] || { print -u2 "$APP is an installed app"; exit 1; }
pluginkit -r "$APP/Contents/PlugIns/OriCmdFinder.appex" 2>/dev/null || true
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -u "$APP" 2>/dev/null || true

#!/usr/bin/env bash
# macOS: run the laptop bridge at login as launchd user agents (the
# counterpart of evo-bridge.service on Linux). Run again after moving the repo
# or changing bridge/macos/EvoLink.swift.
#   bridge/install-launchd.sh            build EvoLink, install and start both
#   bridge/install-launchd.sh --remove   stop and remove them
#
# Two agents: EvoLink.app holds the Bluetooth link (macOS lets only an app
# bundle use Bluetooth; it asks for permission the first time), and
# evo-bridge.js serves HTTP and talks to EvoLink over a Unix socket.
# Logs: ~/Library/Logs/evo-bridge.log and ~/Library/Logs/evo-link.log
set -euo pipefail
domain="gui/$(id -u)"
agents="$HOME/Library/LaunchAgents"
bridge_label=dk.madebypless.evo-bridge
link_label=dk.madebypless.evo-link

for l in "$bridge_label" "$link_label"; do launchctl bootout "$domain/$l" 2>/dev/null || true; done
if [[ "${1:-}" == --remove ]]; then
  rm -f "$agents/$bridge_label.plist" "$agents/$link_label.plist"
  echo "removed the evo-bridge and evo-link agents"
  exit 0
fi

here="$(cd "$(dirname "$0")" && pwd)"
node="$(command -v node)" || { echo "node not found (brew install node)" >&2; exit 1; }
command -v swiftc >/dev/null || { echo "swiftc not found: xcode-select --install" >&2; exit 1; }

# Build and ad-hoc sign the helper app.
app="$here/macos/build/EvoLink.app"
mkdir -p "$app/Contents/MacOS"
cp "$here/macos/Info.plist" "$app/Contents/Info.plist"
swiftc -O -swift-version 5 -o "$app/Contents/MacOS/EvoLink" "$here/macos/EvoLink.swift"
codesign --force -s - "$app"

sock="$HOME/.config/evo-bridge/link.sock"
mkdir -p "$agents" "$HOME/Library/Logs" "$(dirname "$sock")"
chmod 700 "$(dirname "$sock")"
xml() { printf '%s' "$1" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g'; }

agent() { # label, log name, program arguments...
  local label="$1" logfile="$HOME/Library/Logs/$2.log"; shift 2
  {
    cat <<HEAD
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$label</string>
  <key>ProgramArguments</key>
  <array>
HEAD
    for a in "$@"; do printf '    <string>%s</string>\n' "$(xml "$a")"; done
    cat <<TAIL
  </array>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><dict><key>SuccessfulExit</key><false/></dict>
  <key>ThrottleInterval</key><integer>5</integer>
  <key>ProcessType</key><string>Interactive</string>
  <key>StandardOutPath</key><string>$(xml "$logfile")</string>
  <key>StandardErrorPath</key><string>$(xml "$logfile")</string>
</dict>
</plist>
TAIL
  } > "$agents/$label.plist"
  launchctl bootstrap "$domain" "$agents/$label.plist"
}

agent "$link_label" evo-link "$app/Contents/MacOS/EvoLink" "$sock"
agent "$bridge_label" evo-bridge "$node" "$here/evo-bridge.js"
echo "installed $link_label and $bridge_label"
echo "logs: ~/Library/Logs/evo-link.log, ~/Library/Logs/evo-bridge.log"

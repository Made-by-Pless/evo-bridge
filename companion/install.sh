#!/usr/bin/env bash
# Adds "Evo companion" to the application menu. Run again after moving the repo.
#   companion/install.sh            install the menu entry (macOS: an app
#                                   in ~/Applications)
#   companion/install.sh --remove   remove it (and the login autostart entry)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

if [[ "$(uname)" == Darwin ]]; then
  # macOS: ~/Applications/Evo Companion.app, running the app with PySide6 and
  # PyObjC from a venv in the repo (.venv).
  app="$HOME/Applications/Evo Companion.app"
  if [[ "${1:-}" == --remove ]]; then
    launchctl bootout "gui/$(id -u)/dk.madebypless.evo-companion" 2>/dev/null || true
    rm -rf "$app" "$HOME/Library/LaunchAgents/dk.madebypless.evo-companion.plist"
    echo "removed $app"
    exit 0
  fi
  venv="$here/../.venv"
  if ! "$venv/bin/python" -c 'import PySide6.QtSvg, AppKit' 2>/dev/null; then
    py="$(command -v python3)" || { echo "python3 not found (brew install python)" >&2; exit 1; }
    "$py" -m venv "$venv"
    "$venv/bin/pip" install -q PySide6-Essentials pyobjc-framework-Cocoa
  fi
  venv="$(cd "$venv" && pwd)"
  rm -rf "$app"
  mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
  cat > "$app/Contents/MacOS/Evo Companion" <<LAUNCH
#!/bin/sh
exec "$venv/bin/python" "$here/evo-companion.py" "\$@"
LAUNCH
  chmod +x "$app/Contents/MacOS/Evo Companion"
  cat > "$app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleIdentifier</key><string>dk.madebypless.evo-companion</string>
  <key>CFBundleName</key><string>Evo Companion</string>
  <key>CFBundleExecutable</key><string>Evo Companion</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST
  # The icon: the SVG rendered at every size iconutil wants.
  iconset="$(mktemp -d)/AppIcon.iconset"
  mkdir -p "$iconset"
  QT_QPA_PLATFORM=offscreen "$venv/bin/python" - "$here/evo-companion.svg" "$iconset" <<'PY'
import sys
from PySide6.QtGui import QGuiApplication, QImage, QPainter
from PySide6.QtSvg import QSvgRenderer
from PySide6.QtCore import Qt
app = QGuiApplication(sys.argv)
svg, out = QSvgRenderer(sys.argv[1]), sys.argv[2]
for size in (16, 32, 128, 256, 512):
    for scale in (1, 2):
        px = size * scale
        img = QImage(px, px, QImage.Format.Format_ARGB32)
        img.fill(Qt.GlobalColor.transparent)
        p = QPainter(img)
        svg.render(p)
        p.end()
        img.save(f"{out}/icon_{size}x{size}{'@2x' if scale == 2 else ''}.png")
PY
  iconutil -c icns "$iconset" -o "$app/Contents/Resources/AppIcon.icns"
  rm -rf "$(dirname "$iconset")"
  echo "installed $app"
  exit 0
fi
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
entry="$apps/evo-companion.desktop"
autostart="${XDG_CONFIG_HOME:-$HOME/.config}/autostart/evo-companion.desktop"

if [[ "${1:-}" == --remove ]]; then
  rm -f "$entry" "$autostart"
  echo "removed $entry"
  exit 0
fi

/usr/bin/python3 -c 'import PySide6' 2>/dev/null || {
  echo "PySide6 is missing: sudo dnf install python3-pyside6" >&2
  exit 1
}
# Exec needs quoting for paths with spaces etc. (Desktop Entry spec).
q="$(printf '%s' "$here/evo-companion.py" | sed -e 's/[\\"`$]/\\&/g' -e 's/%/%%/g')"
mkdir -p "$apps"
cat > "$entry" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Evo companion
Comment=Status and settings for the Timebox Evo bridge
Exec="$q"
Icon=$here/evo-companion.svg
Terminal=false
Categories=Utility;
StartupWMClass=evo-companion
DESKTOP
command -v update-desktop-database >/dev/null && update-desktop-database "$apps" 2>/dev/null || true
echo "installed $entry"

#!/usr/bin/env bash
# Apply an Ubuntu/GNOME-style layout (left dock + top bar) to KDE Plasma.
# Reversible with ./restore-layout.sh
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CFG="$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc"

# Snapshot current layout before changing anything.
if [[ -f "$CFG" ]]; then
    cp -f "$CFG" "$HERE/appletsrc.prev.$(date +%Y%m%d-%H%M%S)"
fi

echo "Applying Ubuntu-style layout..."
qdbus-qt6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript \
    "$(cat "$HERE/ubuntu-layout.js")"
echo "Done. If something looks off, run: $HERE/restore-layout.sh"

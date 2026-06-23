#!/usr/bin/env bash
# Restore the KDE Plasma panel layout that existed before apply-ubuntu-layout.sh.
# Copies the saved original config back, then restarts plasmashell.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CFG="$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc"
ORIG="$HERE/appletsrc.original"

if [[ ! -f "$ORIG" ]]; then
    echo "ERROR: $ORIG not found — cannot restore." >&2
    exit 1
fi

# Keep a copy of the current (Ubuntu-style) layout in case you want it back.
[[ -f "$CFG" ]] && cp -f "$CFG" "$HERE/appletsrc.ubuntu-style"

echo "Restoring original layout..."
cp -f "$ORIG" "$CFG"

# A file restore needs plasmashell to reload, so restart it.
echo "Restarting plasmashell..."
kquitapp6 plasmashell 2>/dev/null || true
sleep 1
# Detach so plasmashell keeps running after this script exits.
setsid plasmashell >/dev/null 2>&1 < /dev/null &
disown 2>/dev/null || true

echo "Done. Original panel layout restored."

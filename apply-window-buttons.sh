#!/usr/bin/env bash
# Install the "Yaru Visible" Aurorae window decoration and switch KWin to it.
# Gives Ubuntu-style always-visible round buttons (min/max/close) on the right,
# with an orange close button. Reversible with ./restore-window-buttons.sh
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME="YaruVisible"
SRC="$HERE/aurorae/$THEME"
DEST="$HOME/.local/share/aurorae/themes/$THEME"

# Snapshot current decoration settings before changing anything.
SNAP="$HERE/kwinrc.deco.prev.$(date +%Y%m%d-%H%M%S)"
{
    echo "[org.kde.kdecoration2]"
    echo "library=$(kreadconfig6 --file kwinrc --group org.kde.kdecoration2 --key library 2>/dev/null)"
    echo "theme=$(kreadconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme 2>/dev/null)"
    echo "ButtonsOnLeft=$(kreadconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnLeft 2>/dev/null)"
    echo "ButtonsOnRight=$(kreadconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnRight 2>/dev/null)"
} > "$SNAP"
echo "Saved current decoration settings to: $SNAP"

echo "Installing theme to $DEST ..."
mkdir -p "$DEST"
cp -f "$SRC"/* "$DEST"/

echo "Switching KWin to the Aurorae '$THEME' decoration..."
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.kwin.aurorae
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme "__aurorae__svg__$THEME"
# Buttons on the right, in Ubuntu order: minimize (I), maximize (A), close (X).
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnLeft ""
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnRight "IAX"

echo "Reloading KWin..."
qdbus-qt6 org.kde.KWin /KWin org.kde.KWin.reconfigure 2>/dev/null || true

echo "Done. If the buttons look wrong, run: $HERE/restore-window-buttons.sh"
echo "(If KWin didn't pick it up, log out and back in.)"

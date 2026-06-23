#!/usr/bin/env bash
# Revert KWin to the default Breeze window decoration (undo apply-window-buttons.sh).
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Restoring the default Breeze window decoration..."
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.breeze
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme "Breeze"
# Drop our custom button layout so Breeze uses its own defaults.
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnLeft --delete 2>/dev/null || true
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key ButtonsOnRight --delete 2>/dev/null || true

echo "Reloading KWin..."
qdbus-qt6 org.kde.KWin /KWin org.kde.KWin.reconfigure 2>/dev/null || true

echo "Done. Back to default Breeze buttons."
echo "(The installed theme is left in ~/.local/share/aurorae/themes/YaruVisible/ — delete it to fully remove.)"

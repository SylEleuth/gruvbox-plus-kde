#!/usr/bin/env bash
# Optional: install all Gruvbox Plus components for the current user (same result as
# using "Install from File..." in System Settings). Does NOT apply anything.
set -euo pipefail
cd "$(dirname "$0")"
[ -d dist-plasma6 ] || ./make-archives-plasma6.sh >/dev/null
D=$HOME/.local/share
mkdir -p "$D/color-schemes" "$D/aurorae/themes"
tar -xzf dist-plasma6/gruvbox-plus-colors.tar.gz -C "$D/color-schemes"
for v in dark light; do
  tar -xzf "dist-plasma6/gruvbox-plus-$v-window-decoration.tar.gz" -C "$D/aurorae/themes"
  for pair in "gruvbox-plus-$v-plasma-style:Plasma/Theme" "gruvbox-plus-$v-global-theme:Plasma/LookAndFeel"; do
    f=dist-plasma6/${pair%%:*}.tar.gz; t=${pair##*:}
    if kpackagetool6 --type "$t" --list | grep -qw "GruvboxPlus${v^}"; then
      kpackagetool6 --type "$t" --upgrade "$f"
    else
      kpackagetool6 --type "$t" --install "$f"
    fi
  done
done
echo "Installed. Pick them in System Settings > Appearance & Style (or Colors / Plasma Style / Window Decorations / Global Theme)."

#!/usr/bin/env bash
# Builds the installable Plasma 6 archives into ./dist-plasma6/
set -euo pipefail
cd "$(dirname "$0")"
OUT=dist-plasma6
rm -rf "$OUT"; mkdir -p "$OUT"
T() { tar --owner=0 --group=0 --numeric-owner --sort=name -czf "$OUT/$1" "${@:2}"; }

# Colors page: archive with the .colors files at top level (extracted into color-schemes/)
T gruvbox-plus-colors.tar.gz -C color-scheme GruvboxPlusDark.colors GruvboxPlusLight.colors

for v in Dark Light; do
  l=$(echo "$v" | tr A-Z a-z)
  # Plasma Style page (kpackage Plasma/Theme)
  T "gruvbox-plus-$l-plasma-style.tar.gz" -C plasma/desktoptheme "GruvboxPlus$v"
  # Window Decorations page (Aurorae, KWin/Aurorae)
  T "gruvbox-plus-$l-window-decoration.tar.gz" -C aurorae "GruvboxPlus$v"
  # Global Theme page (kpackage Plasma/LookAndFeel)
  T "gruvbox-plus-$l-global-theme.tar.gz" -C plasma/look-and-feel "GruvboxPlus$v"
done
ls -l "$OUT"

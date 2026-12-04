# Installing Gruvbox Plus on KDE Plasma 6

Tested on Plasma 6.8.3 (Wayland). Prebuilt archives are in `dist-plasma6/`
(rebuild with `./make-archives-plasma6.sh`).

In **System Settings**, each page has a *"Install from File..."* button (top-right /
under the "Get New..." button). Pick the matching archive:

| Settings page | Archive | What you get |
|---|---|---|
| Appearance & Style > **Colors** | `gruvbox-plus-colors.tar.gz` | GruvboxPlusDark + GruvboxPlusLight color schemes |
| Appearance & Style > **Plasma Style** | `gruvbox-plus-dark-plasma-style.tar.gz` / `gruvbox-plus-light-plasma-style.tar.gz` | Plasma style (panel, widgets, popups) |
| Appearance & Style > **Window Decorations** | `gruvbox-plus-dark-window-decoration.tar.gz` / `gruvbox-plus-light-window-decoration.tar.gz` | Aurorae decoration (macOS-style buttons) |
| Appearance & Style > **Global Theme** | `gruvbox-plus-dark-global-theme.tar.gz` / `gruvbox-plus-light-global-theme.tar.gz` | One-click bundle: selects color scheme + Plasma style + decoration + splash + icon theme |

Notes:

* The **Global Theme** only *references* the other parts, so install the Colors, Plasma Style and
  Window Decorations archives first (or run `./install-plasma6.sh`, which does all of it).
* The Global Theme selects the icon theme `Gruvbox-Plus-Dark` / `Gruvbox-Plus-Light` and the
  Breeze widget style and cursors. Get the icons from
  <https://github.com/SylEleuth/gruvbox-plus-icon-pack>; without them Plasma falls back to the
  default icons.
* Installing never changes your active look. Apply a theme from the same Settings page afterwards.

## Command line (optional)

```sh
./install-plasma6.sh            # installs everything for the current user, applies nothing
# or one by one:
kpackagetool6 --type Plasma/Theme       --install dist-plasma6/gruvbox-plus-dark-plasma-style.tar.gz
kpackagetool6 --type Plasma/LookAndFeel --install dist-plasma6/gruvbox-plus-dark-global-theme.tar.gz
tar -xzf dist-plasma6/gruvbox-plus-colors.tar.gz -C ~/.local/share/color-schemes
tar -xzf dist-plasma6/gruvbox-plus-dark-window-decoration.tar.gz -C ~/.local/share/aurorae/themes
# apply:
plasma-apply-lookandfeel --apply GruvboxPlusDark     # whole global theme
plasma-apply-colorscheme GruvboxPlusDark
plasma-apply-desktoptheme GruvboxPlusDark
```

## What changed for Plasma 6

* Plasma style / Global theme / Aurorae now ship a `metadata.json` with `KPackageStructure`
  (`Plasma/Theme`, `Plasma/LookAndFeel`, `KWin/Aurorae`), `KPlugin.Id` and
  `X-Plasma-API-Minimum-Version: 6.0` (the Plasma 5 `X-Plasma-API` key was dropped).
* The Global Theme's legacy `metadata.desktop` was replaced by `metadata.json`; its `defaults`
  now also set the splash (`ksplashrc`) and the widget style name as `Breeze`.
* Aurorae keeps a (cleaned) `metadata.desktop` next to the new `metadata.json`.
* Splash QML imports modernised to unversioned Qt 6 imports.
* Color schemes: `General/ColorScheme` now matches the file name; removed a duplicate `Contrast` key.

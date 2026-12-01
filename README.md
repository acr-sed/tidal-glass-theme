# Tidal Glass

A deep-sea glass theme for Omarchy 4 with a companion Quickshell plugin. The *Undertow* wallpaper shows through the navy bar. Menus and notifications use denser surfaces for readable text. A cyan-to-lilac border marks the active window.

![Tidal Glass with the three-color Tidal Lens widget over the Undertow wallpaper](preview.png)

## Install

Tested on Omarchy 4.0.4 with its built-in Quickshell bar. The theme and the plugin can be installed independently.

**Theme.** The first command shows your current theme so you can switch back. The second installs and activates Tidal Glass.

```sh
omarchy theme current
omarchy theme install https://github.com/acr-sed/tidal-glass-theme.git
```

**Plugin.** Tidal Lens adds a glass button to the bar. Click it, or press Space while it has focus, to open Omarchy’s theme picker. It works on horizontal and vertical bars.

```sh
omarchy plugin add https://github.com/acr-sed/tidal-glass-theme.git --enable
```

The plugin runs in Omarchy’s Quickshell process. It passes the selected theme to `omarchy theme set`. The typography service applies the shell’s font while Tidal Glass is selected, then restores the previous family when the theme changes. The plugin requires no account, network service or credentials.

## Appearance

`colors.toml` supplies the application palette. `shell.toml` defines bar and menu surfaces, controls, notifications, the lock field and a 13 px base type scale. Tidal Glass prefers Adwaita Sans, with Inter and the platform sans-serif family as fallbacks. Your personal shell-size overrides take precedence. GTK follows your desktop preference, and terminal fonts retain their monospace settings.

## Optional blur, shadows and system UI aliases

For the complete look, clone a release and run the installer from your active Omarchy desktop session. Review `install-local.sh`, `extras/tidal-glass.lua` and `typography/tidal-glass-fonts` first.

```sh
git clone --branch v0.2.3 https://github.com/acr-sed/tidal-glass-theme.git
cd tidal-glass-theme
./install-local.sh
```

The installer uses Git, Bash, jq, Fontconfig and Omarchy’s desktop commands. It installs the theme and widget, then adds a theme-switch hook for Fontconfig’s system UI aliases. It backs up `~/.config/hypr/looknfeel.lua` before adding a line that loads `~/.config/hypr/tidal-glass.lua`. The fragment enables rounded corners, layer blur and shadows only while this theme is active. Existing installations must be clean and at the same revision as the installer. Applications that cache fonts may need to be reopened.

### Frosted backgrounds

Hyprland blurs the backdrop of translucent windows, Wayland popups and input-method popups. The fragment also covers the transparent bar, dock, notification cards and shell panels. Clear padding around cards and the dim area outside the theme’s menus stay sharp. The compositor sees the surfaces an application submits. Translucent controls drawn inside an opaque application window need backdrop blur from that application.

When upgrading the full installation, update both the theme and the plugin checkouts to this release, then run `./install-local.sh` from the matching release checkout. The installer upgrades unmodified fragments from releases 0.2.0 through 0.2.2 and reports a conflict if you customized the fragment.

## Switch back and remove

1. Choose your previous theme with `omarchy theme switcher`. This also releases the typography override and lets the optional font hook remove its alias.
2. If you used the full installer, remove the line loading `tidal-glass.lua` from `~/.config/hypr/looknfeel.lua`. Then remove the installed fragment and the `tidal-glass-fonts` hook in `~/.config/omarchy/hooks/theme-set.d/`. Run `hyprctl reload` and `hyprctl configerrors`.
3. Remove the components you installed.

```sh
omarchy plugin remove io.github.acr-sed.tidal-glass
omarchy theme remove tidal-glass
```

## Development

From the repository root on Omarchy with Qt 6 tooling:

```sh
omarchy plugin validate .
QT_QPA_PLATFORMTHEME= QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software /usr/lib/qt6/bin/qmltestrunner -input tests
```

## License and artwork

The project uses the [MIT license](LICENSE), including the bundled artwork to the extent the contributors hold rights in it. *Undertow* was generated for this project using OpenAI ImageGen. The preview is a close-up of the actual widget rendered over the wallpaper. Fonts are supplied by the host system. Tidal Glass is an independent project inspired by Apple’s Liquid Glass design language.

# Omarchy for Bazzite & Fedora

Fedora and Bazzite adaptation of [omacom/omarchy](https://github.com/omacom/omarchy): an Omarchy-styled Hyprland session (`Omarchy (Hyprland uwsm)`), dictation + Omarchy Radio integration, and native Fedora/Bazzite RPM ports for **all 27 Omarchy application/tool repositories**.

## Repository Contents

- `config/hypr/` — Modular `hyprland.conf` setup (`monitors.conf`, `envs.conf`, `input.conf`, `looknfeel.conf`, `bindings.conf`, `autostart.conf`), plus Tokyo Night **Waybar** and **Wofi** configurations.
- `config/applications/Omarchy Radio.desktop` — Desktop launcher for `https://radio.omarchy.org`.
- `scripts/omarchy-dictation` — Dictation dispatcher (`Alt + Space`) supporting `voxtype`, `hex`, and `superwhisper`.
- `packaging/fedora/terra-xwayland-compat.spec` — Compatibility `Provides: xorg-x11-server-Xwayland(x86-64)` RPM so `hyprland` from `copr:lionheartp:Hyprland` resolves cleanly alongside Bazzite's `terra-xorg-x11-server-Xwayland`.
- `packaging/fedora/omarchy-wayland-session.spec` — Installs `/usr/share/wayland-sessions/omarchy.desktop` (`Omarchy (Hyprland uwsm)`).

## Ported Omarchy Repositories (`NightBreedLabs`)

Every non-archived application/tool repository from `omacom` is forked under `NightBreedLabs` with `packaging/fedora/<name>.spec` and `docs/FEDORA-BAZZITE.md`:

### C++ / Qt6 & Native Apps
- [NightBreedLabs/omaview](https://github.com/NightBreedLabs/omaview) — Media viewer & player *(also RPM-built & installed locally on Bazzite)*
- [NightBreedLabs/omacalc](https://github.com/NightBreedLabs/omacalc) — Calculator
- [NightBreedLabs/omawrite](https://github.com/NightBreedLabs/omawrite) — Markdown writer
- [NightBreedLabs/folio](https://github.com/NightBreedLabs/folio) — Keyboard-first file manager
- [NightBreedLabs/omasnap](https://github.com/NightBreedLabs/omasnap) — Wayland screenshot & annotation editor
- [NightBreedLabs/hype](https://github.com/NightBreedLabs/hype) — Markdown presentation editor
- [NightBreedLabs/signed](https://github.com/NightBreedLabs/signed) — PDF signer & form filler
- [NightBreedLabs/omacut](https://github.com/NightBreedLabs/omacut) — Video trimmer
- [NightBreedLabs/plain](https://github.com/NightBreedLabs/plain) — Config text editor
- [NightBreedLabs/monologue](https://github.com/NightBreedLabs/monologue) — Webcam recorder
- [NightBreedLabs/checkmate](https://github.com/NightBreedLabs/checkmate) — 3D chess game
- [NightBreedLabs/cards](https://github.com/NightBreedLabs/cards) — Klondike solitaire
- [NightBreedLabs/fantasi](https://github.com/NightBreedLabs/fantasi) — Local image generation GUI
- [NightBreedLabs/flowtunes](https://github.com/NightBreedLabs/flowtunes) — Continuous music player & generator
- [NightBreedLabs/omarchy-hyprland-titlebars](https://github.com/NightBreedLabs/omarchy-hyprland-titlebars) — Hyprland titlebar plugin

### Rust Apps & Tools
- [NightBreedLabs/herdr](https://github.com/NightBreedLabs/herdr) — Terminal/agent workspace manager
- [NightBreedLabs/omareel](https://github.com/NightBreedLabs/omareel) — Screen recorder & editor
- [NightBreedLabs/omafind](https://github.com/NightBreedLabs/omafind) — Semantic file search
- [NightBreedLabs/omarchy-screensaver](https://github.com/NightBreedLabs/omarchy-screensaver) — Wayland screensaver
- [NightBreedLabs/ttfx](https://github.com/NightBreedLabs/ttfx) — Terminal text effects
- [NightBreedLabs/gliff](https://github.com/NightBreedLabs/gliff) — Remote Hyprland Wayland streamer

### Go, C, & Web Apps
- [NightBreedLabs/aether](https://github.com/NightBreedLabs/aether) — Wallpaper palette & theme editor
- [NightBreedLabs/omarchy-speedtest](https://github.com/NightBreedLabs/omarchy-speedtest) — Network speed test CLI
- [NightBreedLabs/owe](https://github.com/NightBreedLabs/owe) — Wayland video/shader wallpaper engine
- [NightBreedLabs/omarchy-tiny-background](https://github.com/NightBreedLabs/omarchy-tiny-background) — Minimal Wayland background setter
- [NightBreedLabs/omarchy-tiny-launcher](https://github.com/NightBreedLabs/omarchy-tiny-launcher) — Minimal Wayland launcher
- [NightBreedLabs/omarchy-tiny-status](https://github.com/NightBreedLabs/omarchy-tiny-status) — Minimal Wayland status bar
- [NightBreedLabs/radio.omarchy.org](https://github.com/NightBreedLabs/radio.omarchy.org) — Omarchy Radio desktop launcher & playlist site

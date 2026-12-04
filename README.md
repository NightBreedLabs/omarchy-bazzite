# Omarchy for Bazzite & Fedora

Fedora and Bazzite adaptation of [omacom/omarchy](https://github.com/omacom/omarchy): an Omarchy-styled Hyprland session (`Omarchy (Hyprland uwsm)`) plus native Fedora/Bazzite RPM ports of Omarchy's Qt6/C++ applications.

## Repository Contents

- `config/hypr/` — Modular `hyprland.conf` setup (`monitors.conf`, `envs.conf`, `input.conf`, `looknfeel.conf`, `bindings.conf`, `autostart.conf`), plus Tokyo Night **Waybar** and **Wofi** configurations.
- `packaging/fedora/terra-xwayland-compat.spec` — Compatibility `Provides: xorg-x11-server-Xwayland(x86-64)` RPM so `hyprland` from `copr:lionheartp:Hyprland` resolves cleanly alongside Bazzite's `terra-xorg-x11-server-Xwayland`.
- `packaging/fedora/omarchy-wayland-session.spec` — Installs `/usr/share/wayland-sessions/omarchy.desktop` (`Omarchy (Hyprland uwsm)`) for Plasma Login Manager / SDDM / GDM.

## Ported Omarchy App Repositories (NightBreedLabs)

Each app is forked from `omacom/<app>` with `packaging/fedora/<app>.spec` and `docs/FEDORA-BAZZITE.md`:

- [NightBreedLabs/omaview](https://github.com/NightBreedLabs/omaview) — Media viewer & player (`omaview`)
- [NightBreedLabs/omacalc](https://github.com/NightBreedLabs/omacalc) — Calculator (`omacalc`)
- [NightBreedLabs/omawrite](https://github.com/NightBreedLabs/omawrite) — Markdown writing app (`omawrite`)
- [NightBreedLabs/folio](https://github.com/NightBreedLabs/folio) — Keyboard-first file manager (`folio`)
- [NightBreedLabs/omasnap](https://github.com/NightBreedLabs/omasnap) — Wayland screenshot & annotation editor (`omasnap`)
- [NightBreedLabs/hype](https://github.com/NightBreedLabs/hype) — Markdown presentation editor (`hype`)
- [NightBreedLabs/signed](https://github.com/NightBreedLabs/signed) — PDF signer & form filler (`signed`)
- [NightBreedLabs/omacut](https://github.com/NightBreedLabs/omacut) — Video trimmer (`omacut`)

## Quick Install on Bazzite

- **Hyprland + Omarchy Session**:
  - Build `terra-xwayland-compat` and `omarchy-wayland-session` RPMs inside a Fedora distrobox.
  - Layer them with `rpm-ostree install terra-xwayland-compat-*.rpm omarchy-wayland-session-*.rpm hyprland xdg-desktop-portal-hyprland`.
  - Copy `config/hypr/` to `~/.config/hypr/`.
  - Reboot and select **`Omarchy (Hyprland uwsm)`** at login.
- **Native Apps**:
  - Build any app inside your Fedora distrobox with `cmake` and install to `~/.local/bin/`, or build its `.rpm` with `rpmbuild -bb packaging/fedora/<app>.spec` and install on Fedora (`dnf install`) or Bazzite (`rpm-ostree install`).

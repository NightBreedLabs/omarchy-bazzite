Name:           dux-wayland-session
Version:        1.0
Release:        1
Summary:        Dux Shell session label for Hyprland in Wayland login managers
License:        MIT
BuildArch:      noarch

Requires:       hyprland
Requires:       dms

%description
Adds /usr/share/wayland-sessions/dux-hyprland.desktop labeled "Dux (Hyprland)"
launching Hyprland with ~/.config/hypr/dux-hyprland.lua.

%prep
%build
%install
mkdir -p %{buildroot}/usr/share/wayland-sessions
cat << 'EOF' > %{buildroot}/usr/share/wayland-sessions/dux-hyprland.desktop
[Desktop Entry]
Name=Dux (Hyprland)
Comment=Dux Shell on Hyprland
Exec=/usr/bin/start-hyprland -- --config /home/josenightbreed/.config/hypr/dux-hyprland.lua
TryExec=/usr/bin/start-hyprland
Type=Application
DesktopNames=Hyprland
Keywords=tiling;wayland;compositor;dux;
EOF

%files
/usr/share/wayland-sessions/dux-hyprland.desktop

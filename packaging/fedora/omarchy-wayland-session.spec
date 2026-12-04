Name:           omarchy-wayland-session
Version:        1.0
Release:        1
Summary:        Omarchy session label for Hyprland in Wayland login managers
License:        MIT
BuildArch:      noarch

Requires:       hyprland
Requires:       uwsm

%description
Adds /usr/share/wayland-sessions/omarchy.desktop labeled "Omarchy (Hyprland uwsm)"
matching https://github.com/omacom/omarchy.

%prep
%build
%install
mkdir -p %{buildroot}/usr/share/wayland-sessions
cat << 'EOF' > %{buildroot}/usr/share/wayland-sessions/omarchy.desktop
[Desktop Entry]
Name=Omarchy (Hyprland uwsm)
Comment=Omarchy Hyprland session managed by uwsm
Exec=uwsm start -g -1 -e -D Hyprland hyprland.desktop
TryExec=uwsm
Type=Application
EOF

%files
/usr/share/wayland-sessions/omarchy.desktop

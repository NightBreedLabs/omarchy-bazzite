Name:           terra-xwayland-compat
Version:        26.0.99.903
Release:        1
Summary:        Compatibility Provides for terra-xorg-x11-server-Xwayland
License:        MIT
BuildArch:      x86_64

Requires:       terra-xorg-x11-server-Xwayland
Provides:       xorg-x11-server-Xwayland(x86-64) = 26.0.99.903-1.fc45

%description
Provides xorg-x11-server-Xwayland(x86-64) satisfied by Bazzite's
terra-xorg-x11-server-Xwayland so packages like Hyprland can resolve
dependencies without replacing Terra's Xwayland.

%prep
%build
%install

%files

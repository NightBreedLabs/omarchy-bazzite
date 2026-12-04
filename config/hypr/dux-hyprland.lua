-- Dux Shell Hyprland 0.57.2 Lua configuration for Bazzite
-- Adapted from ~/.config/niri/config-dux.kdl

----------------
--- MONITORS ---
----------------

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

----------------
--- PROGRAMS ---
----------------

local mainMod     = "SUPER"
local terminal    = "konsole"
local fileManager = "dolphin"

-----------------
--- AUTOSTART ---
-----------------

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user start dux-session.target")
    hl.exec_cmd("/usr/libexec/pam_kwallet_init")
    hl.exec_cmd("/usr/bin/kwalletd6")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("/usr/bin/xembedsniproxy")
    hl.exec_cmd("dms run")
    hl.exec_cmd("dcal run --session --hidden")
    hl.exec_cmd("sleep 1 && ~/.local/bin/dux-autostart")
end)

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

---------------------
--- LOOK AND FEEL ---
---------------------

local active_border_color   = { colors = { "rgba(7aa2f7ee)", "rgba(0db9d7ee)" }, angle = 45 }
local inactive_border_color = "rgba(414868aa)"

hl.config({
    general = {
        gaps_in                 = 8,
        gaps_out                = 16,
        border_size             = 2,
        resize_on_border        = true,
        extend_border_grab_area = 8,
        hover_icon_on_border    = true,
        allow_tearing           = false,
        layout                  = "dwindle",

        col = {
            active_border   = active_border_color,
            inactive_border = inactive_border_color,
        },
    },

    decoration = {
        rounding = 8,
        shadow   = { enabled = false },
        blur     = { enabled = false },
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        background_color         = "rgb(1a1b26)",
    },

    animations = {
        enabled = true,
    },

    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        sensitivity  = 0,
        touchpad     = {
            natural_scroll = true,
            tap_to_click   = true,
        },
    },
})

------------------
--- ANIMATIONS ---
------------------

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("quick",        { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global",     enabled = true, speed = 8,   bezier = "default" })
hl.animation({ leaf = "windows",    enabled = true, speed = 3.0, bezier = "easeOutQuint" })
hl.animation({ leaf = "fade",       enabled = true, speed = 2.4, bezier = "quick" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.4, bezier = "easeOutQuint", style = "slide" })

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-------------------
--- KEYBINDINGS ---
-------------------

-- Applications (from Dux Niri profile)
hl.bind(mainMod .. " + Return",    hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B",         hl.dsp.exec_cmd("flatpak run com.brave.Browser"))
hl.bind("XF86Calculator",          hl.dsp.exec_cmd("flatpak run org.kde.kcalc"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("kate"))
hl.bind(mainMod .. " + E",         hl.dsp.exec_cmd(fileManager))

-- Dux Shell (DMS) Controls
hl.bind(mainMod .. " + Space",         hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind(mainMod .. " + CTRL + Return", hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind(mainMod .. " + SHIFT + Return",hl.dsp.exec_cmd("dms ipc call dash toggle wallpaper"))
hl.bind(mainMod .. " + S",             hl.dsp.exec_cmd("dms ipc call control-center toggle"))
hl.bind(mainMod .. " + SHIFT + C",     hl.dsp.exec_cmd("dms ipc call color-picker toggle"))
hl.bind(mainMod .. " + SHIFT + S",     hl.dsp.exec_cmd("dms ipc call settings focusOrToggle"))
hl.bind(mainMod .. " + D",             hl.dsp.exec_cmd("dms ipc call dash toggle overview"))
hl.bind(mainMod .. " + ALT + C",       hl.dsp.exec_cmd("dcal toggle"))
hl.bind(mainMod .. " + L",             hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind(mainMod .. " + ALT + L",       hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind("XF86ScreenSaver",              hl.dsp.exec_cmd("dms ipc call lock lock"), { locked = true })
hl.bind(mainMod .. " + SHIFT + Q",     hl.dsp.exec_cmd("dms ipc call powermenu toggle"))
hl.bind(mainMod .. " + V",             hl.dsp.exec_cmd("dms ipc call clipboard toggle"))

-- Window management
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + J",         hl.dsp.layout("togglesplit"))

-- Focus & swap
hl.bind(mainMod .. " + left",          hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",         hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",            hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",          hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + CTRL + left",   hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + CTRL + right",  hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + CTRL + up",     hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + CTRL + down",   hl.dsp.window.swap({ direction = "d" }))

-- Workspaces 1-10
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Mouse
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272",  hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",  hl.dsp.window.resize(), { mouse = true })

-- Media & brightness via Dux Shell (DMS)
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("dms ipc call audio increment 3"),       { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("dms ipc call audio decrement 3"),       { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("dms ipc call audio mute"),              { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("dms ipc call audio micmute"),           { locked = true })
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("dms ipc call mpris next"),              { locked = true })
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("dms ipc call mpris previous"),          { locked = true })
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("dms ipc call mpris playPause"),         { locked = true })
hl.bind("XF86AudioPause",        hl.dsp.exec_cmd("dms ipc call mpris playPause"),         { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd('dms ipc call brightness increment 5 ""'), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd('dms ipc call brightness decrement 5 ""'), { locked = true, repeating = true })

-- Exit Hyprland session
hl.bind(mainMod .. " + ALT + E", hl.dsp.exit())

--------------------
--- WINDOW RULES ---
--------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

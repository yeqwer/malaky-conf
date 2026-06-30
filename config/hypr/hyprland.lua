-- ─────────────────────────────────────────────────────────────
--  HYPRLAND — main config (native Lua, Hyprland 0.55+)
-- ─────────────────────────────────────────────────────────────

---------------------
---- MY PROGRAMS ----
---------------------

terminal    = "kitty"
fileManager = "kitty yazi"
ipc         = "qs -c noctalia-shell ipc call"

require("monitors")
require("keybinds")
require("workspaces")

-- GPU-specific environment, written by the installer to gpu/active.lua
-- (NVIDIA / AMD / Intel). Absent when "skip" was chosen — pcall ignores that.
pcall(require, "gpu.active")

-- Noctalia palette. Returns a loader function so colors are re-read on every
-- `hyprctl reload` (Noctalia reloads after a theme change). See palette.lua.
local colors = require("palette")()

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("qs -c noctalia-shell")
    -- tty autologin signs in without a password, so lock the screen at startup.
    -- Wait for the shell IPC to be ready: retry lock until the call succeeds.
    hl.exec_cmd("bash -c 'for i in $(seq 1 100); do qs -c noctalia-shell ipc call lockScreen lock && break; sleep 0.1; done'")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XDG_SESSION_TYPE", "wayland")

-- Single file picker: Qt apps (Telegram, etc.) get their open/save dialog
-- through xdg-desktop-portal. The apps' own UI is not recolored, and Noctalia
-- draws its own QML picker and is unaffected by this.
hl.env("QT_QPA_PLATFORMTHEME", "xdgdesktopportal")

-- Cursor theme/size/search path is set in ~/.config/uwsm/env — the correct
-- place for session-wide variables under UWSM (it does not export XCURSOR_PATH
-- itself). GPU variables live in gpu/<vendor>.lua (selected by the installer).

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 20,
        border_size      = 2,
        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",

        col              = {
            -- Gradient from the Noctalia palette. For a solid color use:
            -- active_border = colors.primary,
            active_border   = { colors = { colors.primary, colors.secondary }, angle = 45 },
            inactive_border = colors.surface,
        },
    },

    decoration = {
        rounding         = 10,
        rounding_power   = 2,
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow           = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur             = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
        -- Let apps raise their own window on an activation request
        -- (xdg-activation): clicking a Telegram/Discord notification or opening
        -- a link from the browser will focus the relevant window.
        focus_on_activate       = true,
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout    = "us,ru",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "grp:win_space_toggle",
        kb_rules     = "",

        follow_mouse = 1,
        sensitivity  = 0,

        touchpad     = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

-- File picker (yazi in kitty via termfilechooser) — floating, centered.
-- kitty is launched with --title 'termfilechooser' (see yazi-wrapper.sh).
hl.window_rule({
    name   = "termfilechooser-picker",
    match  = { title = "^termfilechooser$" },
    float  = true,
    size   = "60% 65%",
    center = true,
})

-- Telegram: semi-transparent window (the blurred desktop shows through the
-- chat). The whole window is uniformly transparent (sidebar/text/bubbles too).
-- For a clean chat canvas, remove the chat background image in Telegram
-- (Settings -> Chat background). Values: active inactive (1.0 = opaque).
hl.window_rule({
    name    = "telegram-opacity",
    match   = { class = "^org\\.telegram\\.desktop$" },
    opacity = "0.90 0.85",
})

-- User overrides (kept across updates; created by the installer if missing).
pcall(require, "custom")

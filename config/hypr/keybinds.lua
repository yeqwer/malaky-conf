-- ─────────────────────────────────────────────────────────────
--  KEYBINDS
-- ─────────────────────────────────────────────────────────────

local M = "SUPER"

--------------------------
---- APPLICATIONS ----
--------------------------

hl.bind(M .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(M .. " + E", hl.dsp.exec_cmd("kitty yazi"))
hl.bind(M .. " + C", hl.dsp.exec_cmd("zeditor"))
hl.bind(M .. " + Q", hl.dsp.window.close())
hl.bind(M .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"))
hl.bind(M .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(M .. " + J", hl.dsp.layout("togglesplit"))


--------------------------
---- NOCTALIA ----
--------------------------

hl.bind(M .. " + Z", hl.dsp.exec_cmd(ipc .. " launcher toggle"))
hl.bind(M .. " + O", hl.dsp.exec_cmd(ipc .. " controlCenter toggle"))
hl.bind(M .. " + I", hl.dsp.exec_cmd(ipc .. " settings toggle"))
hl.bind(M .. " + L", hl.dsp.exec_cmd(ipc .. " lockScreen lock"))
hl.bind(M .. " + P", hl.dsp.exec_cmd(ipc .. " sessionMenu toggle"))


--------------------------
---- FOCUS (arrows) ----
--------------------------

hl.bind(M .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(M .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(M .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(M .. " + down", hl.dsp.focus({ direction = "down" }))


--------------------------
---- WORKSPACES ----
--------------------------

-- Switch: arrows (r±1 = within the current monitor's workspaces, incl. empty).
hl.bind(M .. " + CTRL + left", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(M .. " + CTRL + right", hl.dsp.focus({ workspace = "r+1" }))

-- Switch: side mouse buttons (275 = back, 276 = forward).
hl.bind(M .. " + CTRL + mouse:275", hl.dsp.focus({ workspace = "r-1" }), { mouse = true })
hl.bind(M .. " + CTRL + mouse:276", hl.dsp.focus({ workspace = "r+1" }), { mouse = true })

-- Switch: number keys 1-9.
for i = 1, 9 do
    hl.bind(M .. " + " .. i, hl.dsp.focus({ workspace = i }))
end


--------------------------
---- MOVE WINDOWS ----
--------------------------

-- To another tile: ALT + arrows.
hl.bind(M .. " + ALT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(M .. " + ALT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(M .. " + ALT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(M .. " + ALT + down", hl.dsp.window.move({ direction = "down" }))

-- To another workspace: ALT + left/right (r±1 = within the current monitor).
hl.bind(M .. " + ALT + left", hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(M .. " + ALT + right", hl.dsp.window.move({ workspace = "r+1" }))

-- To another workspace: ALT + side mouse buttons.
hl.bind(M .. " + ALT + mouse:275", hl.dsp.window.move({ workspace = "r-1" }), { mouse = true })
hl.bind(M .. " + ALT + mouse:276", hl.dsp.window.move({ workspace = "r+1" }), { mouse = true })

-- To workspace by number: ALT + digit.
for i = 1, 9 do
    hl.bind(M .. " + ALT + " .. i, hl.dsp.window.move({ workspace = i }))
end


--------------------------
---- SCRATCHPAD ----
--------------------------

hl.bind(M .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(M .. " + ALT + S", hl.dsp.window.move({ workspace = "special:magic" }))


--------------------------
---- MOUSE (drag/resize) ----
--------------------------

hl.bind(M .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(M .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


--------------------------
---- MEDIA ----
--------------------------

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"),
    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })


--------------------------
---- SCREENSHOTS ----
--------------------------

-- PRINT: freeze frame → select region → save to ~/Pictures/Screenshots + clipboard + notification.
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -z -m region -o ~/Pictures/Screenshots"))
-- SUPER+SHIFT+S: freeze frame → select region → clipboard only.
hl.bind(M .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -z -m region --clipboard-only"))


--------------------------
---- COLOR PICKER ----
--------------------------

-- SUPER+SHIFT+C: pick a pixel color → hex to clipboard.
hl.bind(M .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a -f hex"))

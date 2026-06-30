-- ─────────────────────────────────────────────────────────────
--  MONITORS — example layout (NOT loaded automatically)
-- ─────────────────────────────────────────────────────────────
--
-- The repo author's setup: two stacked 1440p monitors, the top one flipped
-- 180°. To use a fixed layout instead of auto-detect, copy the calls below
-- into custom.lua, or translate them into ~/.config/hypr/monitors.conf for
-- nwg-displays. Find your output names with: hyprctl monitors

-- Top monitor, rotated 180°.
hl.monitor({
    output    = "DP-1",
    mode      = "2560x1440@180.00",
    position  = "0x0",
    scale     = "1",
    transform = 2,
})

-- Bottom monitor.
hl.monitor({
    output   = "DP-2",
    mode     = "2560x1440@180.00",
    position = "0x1440",
    scale    = "1",
})

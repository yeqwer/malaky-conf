-- ─────────────────────────────────────────────────────────────
--  WORKSPACES
-- ─────────────────────────────────────────────────────────────

----------------------
---- WORKSPACE RULES ----
----------------------

-- Workspaces are NOT bound to monitors (like end-4).
-- Ownership is dynamic: a workspace is created on the monitor where it was
-- first opened and stays there. SUPER+n then jumps to its owner monitor.
-- Cycling r±1 (see keybinds.lua) only walks workspaces of the current monitor.
-- The "always-visible 10 workspaces" are drawn by the Noctalia bar, not Hyprland.

-- Scratchpad (SUPER+S, special:magic): larger outer gaps shrink the window
-- area, so the popup is slightly smaller than the main workspaces
-- (which use gaps_out = 20, see hyprland.lua).
hl.workspace_rule({ workspace = "special:magic", gaps_out = 40 })


----------------------
---- LAYER RULES ----
----------------------

-- slurp selection overlay (hyprshot region): no animation, for an instant grab.
hl.layer_rule({
    name    = "no-anim-selection",
    match   = { namespace = "^selection$" },
    no_anim = true,
})

-- hyprpicker freeze overlay (hyprshot -z and the color picker): no animation.
hl.layer_rule({
    name    = "no-anim-hyprpicker",
    match   = { namespace = "^hyprpicker$" },
    no_anim = true,
})



-------------------
----- CURVES ------
-------------------


hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("easy", { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })


-------------------
---- ANIMATIONS ---
-------------------


hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })

---- WINDOWS ----

hl.animation({ leaf = "windowsIn", enabled = true, speed = 1.3, bezier = "easeInOutCubic", style = "popin 30%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "easeInOutCubic", style = "gnomed" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 1.3, bezier = "easeInOutCubic" })

---- FADE ----

hl.animation({ leaf = "fade", enabled = true, speed = 1.2, bezier = "easeInOutCubic" })
-- hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
-- hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
-- hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
-- hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

---- LAYERS ----

hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 1, bezier = "linear", style = "slidevert" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1, bezier = "linear", style = "slidevert" })


---- WORKSPACES ----

hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "slide" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.2, bezier = "easeInOutCubic", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.4, bezier = "easeInOutCubic", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 2, bezier = "easeInOutCubic", style = "slidefadevert" })

---- ZOOM ----

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

-- ─────────────────────────────────────────────────────────────
--  NOCTALIA PALETTE
--  Parses the Noctalia-generated hyprlang file
--  noctalia/noctalia-colors.conf into a Lua table.
-- ─────────────────────────────────────────────────────────────
--
-- This module returns a LOADER FUNCTION, not a ready table.
-- That matters: require() caches modules, so returning the table directly
-- would mean colors never get re-read on `hyprctl reload` (Noctalia triggers
-- one after a theme change). A function re-reads the file on every call ->
-- on every config reload.

local path = os.getenv("HOME") .. "/.config/hypr/noctalia/noctalia-colors.conf"

-- Fallback for when the file does not exist yet (first run, before a theme is generated).
local defaults = {
    primary       = "rgb(e6b450)",
    surface       = "rgb(0b0e14)",
    secondary     = "rgb(aad94c)",
    error         = "rgb(d95757)",
    tertiary      = "rgb(39bae6)",
    surface_lowest = "rgb(0e1218)",
}

return function()
    local colors = {}
    for k, v in pairs(defaults) do colors[k] = v end

    local f = io.open(path, "r")
    if f then
        for line in f:lines() do
            -- Match lines like:  $primary = rgb(e6b450)
            -- Capture the name and the full color token (rgb(...) or rgba(...)).
            local name, value = line:match("^%s*%$([%w_]+)%s*=%s*(rgba?%b())")
            if name and value then
                colors[name] = value
            end
        end
        f:close()
    end

    return colors
end

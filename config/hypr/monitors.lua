-- ─────────────────────────────────────────────────────────────
--  MONITORS
-- ─────────────────────────────────────────────────────────────
--
-- Default: auto-detect every output, so the config works on any machine.
--
-- If ~/.config/hypr/monitors.conf exists (the file nwg-displays writes from
-- its GUI), its `monitor=` lines are parsed and applied here, overriding the
-- auto default. A native Lua config cannot `source` a hyprlang file, which is
-- why nwg-displays output is not picked up automatically — so we parse it,
-- the same way palette.lua parses the colors file. Arrange your displays in
-- nwg-displays and reload; it just works.
--
-- A ready layout (dual 1440p, top monitor flipped 180°) lives in
-- monitors.example.lua — copy lines from there into monitors.conf or here.

-- Auto default for all outputs.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- Apply nwg-displays output, if present.
local path = os.getenv("HOME") .. "/.config/hypr/monitors.conf"
local f = io.open(path, "r")
if f then
    for line in f:lines() do
        -- monitor=NAME,RES,POS,SCALE[,transform,N][,...]
        local body = line:match("^%s*monitor%s*=%s*(.+)")
        if body then
            local fields = {}
            for field in (body .. ","):gmatch("([^,]*),") do
                fields[#fields + 1] = (field:gsub("^%s*(.-)%s*$", "%1"))
            end

            local name = fields[1]
            if name and name ~= "" then
                if fields[2] == "disable" then
                    hl.monitor({ output = name, disabled = true })
                else
                    local spec = {
                        output   = name,
                        mode     = (fields[2] ~= nil and fields[2] ~= "") and fields[2] or "preferred",
                        position = (fields[3] ~= nil and fields[3] ~= "") and fields[3] or "auto",
                        scale    = (fields[4] ~= nil and fields[4] ~= "") and fields[4] or "auto",
                    }
                    -- Optional trailing keyword pairs, e.g. "transform,2".
                    for i = 5, #fields - 1 do
                        if fields[i] == "transform" then
                            spec.transform = tonumber(fields[i + 1])
                        end
                    end
                    hl.monitor(spec)
                end
            end
        end
    end
    f:close()
end

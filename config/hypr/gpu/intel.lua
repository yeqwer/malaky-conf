-- ─────────────────────────────────────────────────────────────
--  GPU profile — Intel (Mesa / iHD)
-- ─────────────────────────────────────────────────────────────
-- Selected by the installer; copied to gpu/active.lua.
-- Use "i965" instead of "iHD" on older (pre-Broadwell) iGPUs.

hl.env("LIBVA_DRIVER_NAME", "iHD")

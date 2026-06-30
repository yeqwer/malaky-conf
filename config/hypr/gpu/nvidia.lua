-- ─────────────────────────────────────────────────────────────
--  GPU profile — NVIDIA (proprietary driver, Wayland)
-- ─────────────────────────────────────────────────────────────
-- Selected by the installer; copied to gpu/active.lua. Requires the
-- nvidia / nvidia-utils / egl-wayland packages.

hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")

-- Hybrid laptops / multi-GPU may also need an explicit DRM device order, e.g.:
-- hl.env("AQ_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card0")

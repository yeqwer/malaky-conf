#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  update.sh — pull the latest dotfiles and re-run the installer.
#
#  Your override files (hypr/custom.lua, kitty/custom.conf,
#  noctalia/settings.user.json) and the runtime files apps own
#  (noctalia/settings.json, kitty/current-theme.conf) are left alone.
# ─────────────────────────────────────────────────────────────
set -euo pipefail

DOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -d "$DOT/.git" ]; then
    echo "==> Pulling latest changes…"
    git -C "$DOT" pull --ff-only
else
    echo "!! $DOT is not a git clone — skipping pull."
fi

# Reuse the same module selection as last time, if recorded.
STATE="$DOT/.install-state"
if [ -z "${DF_MODULES:-}" ] && [ -f "$STATE" ]; then
    # shellcheck disable=SC1090
    source "$STATE"
fi

echo "==> Re-running installer…"
exec "$DOT/install.sh" "$@"

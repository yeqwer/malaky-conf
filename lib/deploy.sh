#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  deploy.sh — put config files into $XDG_CONFIG_HOME.
#  Copies by default; symlinks when LINK=1 (author/dev mode).
#  Backs up any user file that would be overwritten and differs.
# ─────────────────────────────────────────────────────────────

: "${XDG_CONFIG_HOME:=$HOME/.config}"
: "${DF_CONFIG:?DF_CONFIG must point to the repo config dir}"
: "${BACKUP_DIR:=$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)}"

_backup() {
    # $1 = existing dest path (file) that differs from what we are deploying
    local dest="$1" rel="${1#"$XDG_CONFIG_HOME"/}"
    mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    cp -a "$dest" "$BACKUP_DIR/$rel"
    echo "    backed up: $rel  ->  ${BACKUP_DIR/#$HOME/~}/$rel"
}

# deploy REL — REL is relative to config/ (e.g. "hypr" or "starship.toml").
deploy() {
    local rel="$1"
    local src="$DF_CONFIG/$rel" dest="$XDG_CONFIG_HOME/$rel"
    [ -e "$src" ] || { echo "    skip (missing in repo): $rel"; return 0; }

    if [ "${LINK:-0}" = "1" ]; then
        if [ -e "$dest" ] && [ ! -L "$dest" ]; then _backup "$dest"; rm -rf "$dest"; fi
        mkdir -p "$(dirname "$dest")"
        ln -sfn "$src" "$dest"
        echo "    linked:   $rel"
        return 0
    fi

    if [ -d "$src" ]; then
        local f r d
        while IFS= read -r -d '' f; do
            r="${f#"$src"/}"
            d="$dest/$r"
            if [ -f "$d" ] && [ ! -L "$d" ] && ! cmp -s "$f" "$d"; then _backup "$d"; fi
            mkdir -p "$(dirname "$d")"
            cp -af "$f" "$d"
        done < <(find "$src" -type f -print0)
        echo "    deployed: $rel/"
    else
        if [ -f "$dest" ] && [ ! -L "$dest" ] && ! cmp -s "$src" "$dest"; then _backup "$dest"; fi
        mkdir -p "$(dirname "$dest")"
        cp -af "$src" "$dest"
        echo "    deployed: $rel"
    fi
}

# copy_if_absent SRC DEST — write only when DEST does not exist yet.
# Used for files that an app owns/regenerates at runtime (seed once).
copy_if_absent() {
    local src="$1" dest="$2"
    [ -e "$src" ] || return 0
    [ -e "$dest" ] && return 0
    mkdir -p "$(dirname "$dest")"
    cp -a "$src" "$dest"
    echo "    seeded:   ${dest/#$HOME/~}"
}

# seed_dir_if_absent SRCDIR DESTDIR — copy each file only if missing at dest.
# Additive: keeps the user's own files of the same kind (e.g. colorschemes).
seed_dir_if_absent() {
    local srcdir="$1" destdir="$2" f r
    [ -d "$srcdir" ] || return 0
    while IFS= read -r -d '' f; do
        r="${f#"$srcdir"/}"
        copy_if_absent "$f" "$destdir/$r"
    done < <(find "$srcdir" -type f -print0)
}

# ensure_stub DEST CONTENT — create a user-override file only if it is missing.
ensure_stub() {
    local dest="$1" content="$2"
    [ -e "$dest" ] && return 0
    mkdir -p "$(dirname "$dest")"
    printf '%s' "$content" > "$dest"
    echo "    override: ${dest/#$HOME/~} (created, yours to edit)"
}

#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  merge-json.sh — deep-merge JSON (user values win).
# ─────────────────────────────────────────────────────────────

# merge_json BASE USER OUT
#   OUT = BASE recursively merged with USER (jq '*'); USER keys override BASE.
#   If USER is missing, OUT is just a copy of BASE.
merge_json() {
    local base="$1" user="$2" out="$3"
    if [ ! -f "$base" ]; then
        echo "    merge skipped (no base): ${out/#$HOME/~}"
        return 0
    fi
    mkdir -p "$(dirname "$out")"
    if [ -f "$user" ]; then
        if jq -s '.[0] * .[1]' "$base" "$user" > "$out.tmp" 2>/dev/null; then
            mv "$out.tmp" "$out"
            echo "    merged:   ${out/#$HOME/~}  (+ overrides)"
        else
            rm -f "$out.tmp"
            echo "    !! merge failed (invalid JSON?); left ${out/#$HOME/~} untouched"
            return 1
        fi
    else
        cp -a "$base" "$out"
        echo "    wrote:    ${out/#$HOME/~}"
    fi
}

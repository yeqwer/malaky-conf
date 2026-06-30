#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  ui.sh — gum-backed prompts with plain-shell fallbacks.
# ─────────────────────────────────────────────────────────────

_have_gum() { command -v gum >/dev/null 2>&1; }

c_info()  { printf '\033[1;34m%s\033[0m\n' "$*"; }
c_ok()    { printf '\033[1;32m%s\033[0m\n' "$*"; }
c_warn()  { printf '\033[1;33m%s\033[0m\n' "$*"; }
c_err()   { printf '\033[1;31m%s\033[0m\n' "$*" >&2; }
c_head()  { printf '\n\033[1;35m==> %s\033[0m\n' "$*"; }

# ui_choose_multi "Title" item1 item2 ...   -> prints selected items (one/line)
# Pre-selection: prefix an item with "*" to mark it pre-checked.
ui_choose_multi() {
    local title="$1"; shift
    local items=("$@") selected=() opts=()
    local it
    for it in "${items[@]}"; do
        if [[ "$it" == \** ]]; then selected+=("${it#\*}"); opts+=("${it#\*}");
        else opts+=("$it"); fi
    done

    if _have_gum; then
        local sel_args=()
        for it in "${selected[@]}"; do sel_args+=(--selected "$it"); done
        gum choose --no-limit --header "$title" "${sel_args[@]}" "${opts[@]}"
        return
    fi

    # Fallback: numbered toggle menu.
    c_info "$title" >&2
    local i
    for i in "${!opts[@]}"; do
        local mark=" "; printf -v _ '%s' ""
        [[ " ${selected[*]} " == *" ${opts[$i]} "* ]] && mark="x"
        printf '  [%s] %d) %s\n' "$mark" "$((i+1))" "${opts[$i]}" >&2
    done
    printf 'Enter numbers to TOGGLE (space-separated), then Enter (empty = keep defaults): ' >&2
    local line; read -r line
    local n
    for n in $line; do
        local idx=$((n-1))
        [ "$idx" -ge 0 ] && [ "$idx" -lt "${#opts[@]}" ] || continue
        local val="${opts[$idx]}"
        if [[ " ${selected[*]} " == *" $val "* ]]; then
            selected=("${selected[@]/$val/}")
        else
            selected+=("$val")
        fi
    done
    for it in "${selected[@]}"; do [ -n "$it" ] && echo "$it"; done
}

# ui_choose_one "Title" item1 item2 ...  -> prints one selected item
ui_choose_one() {
    local title="$1"; shift
    if _have_gum; then
        gum choose --header "$title" "$@"
        return
    fi
    c_info "$title" >&2
    local i
    for i in "$@"; do printf '  - %s\n' "$i" >&2; done
    select choice in "$@"; do [ -n "$choice" ] && { echo "$choice"; return; }; done
}

# ui_confirm "Question"  -> returns 0 (yes) / 1 (no)
ui_confirm() {
    local q="$1"
    if _have_gum; then gum confirm "$q"; return; fi
    printf '%s [y/N] ' "$q" >&2; local a; read -r a; [[ "$a" =~ ^[Yy] ]]
}

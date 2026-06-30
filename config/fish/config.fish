if status is-interactive
    # No greeting
    set fish_greeting

    # Auto-start Hyprland via UWSM on tty1 login.
    # `uwsm check may-start` already excludes normal terminals inside a session
    # and SSH, so this block does not fire in kitty/SSH.
    if command -q uwsm; and uwsm check may-start
        exec uwsm start hyprland.desktop
    end

    # Starship with transient prompt
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end

    # Terminal colors from Noctalia (instead of end-4's quickshell)
    if test -f ~/.local/state/noctalia/generated/terminal/sequences.txt
        cat ~/.local/state/noctalia/generated/terminal/sequences.txt
    end

    # Aliases (celar/claer/pamcan = typo-tolerant duplicates)
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    alias pamcan pacman

    # Lazy aliases
    alias lzg "lazygit"
    alias lzd "lazydocker"
    alias lzs "lazyspotify"

    # Claude
    alias c "claude"
    alias cr "claude --resume"
    alias cc "claude --continue"

    if test "$TERM" != "linux"
        alias ls 'eza --icons'
    end
    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end

    # 1Password ssh-agent
    set -gx SSH_AUTH_SOCK ~/.1password/agent.sock

    # mise path
    fish_add_path ~/.local/share/mise/shims

    # y: run yazi and cd into the directory it was left in
    function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	command rm -f -- "$tmp"
    end
end

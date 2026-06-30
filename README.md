# malaky's dotfiles

Arch Linux + **Hyprland** (native Lua config) + **Noctalia** (Quickshell).
One command on a fresh Arch install gives you the whole desktop.

![desktop](https://example.com/screenshot.png) <!-- replace with a real screenshot -->

## Install

```bash
git clone https://github.com/<you>/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

The installer:

1. installs an AUR helper (`yay`) and bootstrap tools (`git`, `base-devel`, `jq`, `gum`) if missing;
2. installs the needed packages (official repos + AUR);
3. copies the configs into `~/.config` (backing up anything it would overwrite);
4. asks for your **GPU** (NVIDIA / AMD / Intel / skip) and sets the matching env.

Then log out and back in on **tty1** — fish auto-starts Hyprland via UWSM.

## Update

```bash
~/dotfiles/update.sh
```

Pulls the latest commit and re-runs the installer (idempotent). Your personal
files are never clobbered — see below.

## What's included

Everything below is installed as one set (no optional modules at the moment):

- **hypr** (Hyprland, native Lua), **fish**, **kitty**, **uwsm/env**
- **xdg-desktop-portal** (+ termfilechooser → yazi file picker)
- **noctalia** — settings (seeded once) + colorschemes
- **yazi**, **starship**, **btop**, **cava**, **gtk**, **nwg-displays**

Not included (personal/app state): browsers, Discord/Telegram/Steam/Spotify, 1Password, caches.

## Making it yours (overrides that survive updates)

Each app keeps a personal file the installer creates but never overwrites:

- **Hyprland** — `~/.config/hypr/custom.lua` (loaded last, wins over the base).
- **kitty** — `~/.config/kitty/custom.conf` (`include`d at the end).
- **fish** — drop any `*.fish` into `~/.config/fish/conf.d/` (auto-sourced).
- **Noctalia** — `~/.config/noctalia/settings.user.json` (deep-merged when seeding).

`settings.json` and `kitty/current-theme.conf` are owned by Noctalia at runtime,
so the installer only *seeds* them on first install. Delete a file and re-run to
re-seed it from the repo.

## Monitors

Defaults to auto-detect, so it works anywhere. To set a fixed layout, edit your
displays in **nwg-displays** (GUI) — its output (`~/.config/hypr/monitors.conf`)
is parsed by `hypr/monitors.lua` and applied. (A native Lua config can't
`source` a hyprlang file, so we parse it instead.) An example layout is in
`config/hypr/monitors.example.lua`.

## GPU

`hypr/gpu/{nvidia,amd,intel}.lua` hold the per-vendor env. The installer writes
`hypr/gpu/active.lua` pointing at your choice. Re-run the installer to change.

## Manual system steps (not done by the installer)

The installer does **not** touch the bootloader, Secure Boot, or autologin.
For tty1 autologin into the fish session, configure a getty override, e.g.:

```ini
# /etc/systemd/system/getty@tty1.service.d/autologin.conf
[Service]
ExecStart=
ExecStart=-/usr/bin/agetty --autologin <user> --noclear %I $TERM
```

## Developing this repo (author)

Run with `LINK=1 ~/dotfiles/install.sh` to **symlink** instead of copy, so edits
in `~/.config` are edits in the repo.

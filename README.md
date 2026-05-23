# i3 Everforest Desktop Dotfiles

Portable backup of my i3/X11 desktop setup, including Polybar, Picom, Rofi, terminal themes, and wallpaper assets.

## What is included

```text
.config/
  i3/          i3 window manager config
  polybar/     Everforest Polybar config and helper scripts
  picom/       compositor config
  rofi/        launcher theme/config
  alacritty/   terminal config/themes used by i3
  kitty/       extra terminal config/themes
Pictures/
  wallpapers/  wallpaper referenced by the i3 config
install.sh     safe installer for another machine
```

## Requirements

Core desktop packages:

- `i3-wm` / `i3-gaps` compatible i3 build
- `polybar`
- `picom`
- `rofi`
- `alacritty`
- `feh`
- `dex`
- `xss-lock`, `i3lock`
- `network-manager-applet` (`nm-applet`)
- `xfce4-notifyd` or another notification daemon
- `JetBrainsMono Nerd Font`

Polybar helper script dependencies:

- `bash`, `awk`, `sed`, `coreutils`
- `xrandr`
- `pactl` / PulseAudio or PipeWire Pulse compatibility
- `brightnessctl`
- `powerprofilesctl`
- `nmcli`, optionally `nmtui` and `impala`
- `bluetoothctl`, optionally `bluetui` and `blueman-manager`
- `notify-send`
- optional: `btop`, `pulsemixer`, `wiremix`, `alsamixer`, `cal`

## Install on a new system

Clone this repository wherever you keep dotfiles:

```bash
git clone <repo-url> ~/new
cd ~/new
./install.sh
```

The installer copies the tracked folders into the matching locations under your home directory. Existing files are moved to:

```text
~/.dotfiles-backup/<timestamp>/
```

To keep the repo as the live source of truth instead of copying files, install with symlinks:

```bash
./install.sh --symlink
```

Then restart i3:

```bash
i3-msg restart
```

If Polybar does not appear immediately:

```bash
~/.config/polybar/launch.sh
```

## Notes for different hardware

- Polybar battery module is currently configured for `BAT1` and `ACAD` in `.config/polybar/config.ini`. On another machine, check names with:

  ```bash
  ls /sys/class/power_supply
  ```

  Then update the `[module/battery]` values if needed.

- The wallpaper path expected by i3 is:

  ```text
  ~/Pictures/wallpapers/pinterest-24769866696761917.jpg
  ```

- The config uses Nerd Font icons. Missing glyphs usually mean the Nerd Font is not installed or not selected.

## Useful keybindings

- `Mod+Enter` — open Alacritty
- `Mod+d` — app launcher via Rofi
- `Mod+Shift+d` — run launcher via Rofi
- `Mod+Tab` — window switcher via Rofi
- `Mod+Shift+c` — reload i3 config
- `Mod+Shift+r` — restart i3
- `Mod+r` — resize mode
- `Mod+1..0` — switch workspaces
- `Mod+Shift+1..0` — move window to workspace

## Updating this repo from the current machine

From this repo root:

```bash
rsync -a --delete --exclude='*.bak' ~/.config/i3/ .config/i3/
rsync -a --delete --exclude='*.bak' ~/.config/polybar/ .config/polybar/
rsync -a --delete --exclude='*.bak' ~/.config/picom/ .config/picom/
rsync -a --delete --exclude='*.bak' ~/.config/rofi/ .config/rofi/
rsync -a --delete --exclude='*.bak' ~/.config/alacritty/ .config/alacritty/
rsync -a --delete --exclude='*.bak' ~/.config/kitty/ .config/kitty/
rsync -a ~/Pictures/wallpapers/pinterest-24769866696761917.jpg Pictures/wallpapers/
git status
```

Commit and push after reviewing changes.

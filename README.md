# Dotfiles

My personal Arch Linux configuration files, organized as GNU Stow packages.

Originally forked from [ruthlesscalm's dotfiles](https://github.com/ruthlesscalm/dotfiles), then heavily adapted for my i3wm workflow.

## Contents

### Stow packages

| Package | Description |
|---|---|
| `dunst` | Notification daemon configuration |
| `eww` | Desktop widgets |
| `i3` | i3 window manager |
| `kitty` | Terminal emulator |
| `nvim` | Neovim configuration |
| `polybar` | Status bar |
| `rofi` | Application launcher and custom menus |
| `scripts` | User scripts (`~/.config/scripts`) |
| `systemd-user` | User systemd units (battery notifications) |
| `xorg` | X startup files (`.xinitrc`, `.xprofile`) |
| `zsh` | Zsh shell configuration |

### System config (installed by scripts, not stowed)

| Path | Description |
|---|---|
| `keyd/` | Key remapping daemon configs and layout switcher |
| `systemd/` | System sleep/logind settings and battery charge limit |
| `packages/arch.txt` | Package list generated from `pacman -Qqe` |

## Installation

### Bootstrap a fresh Arch install

```bash
git clone git@github.com:towards-that/dotfiles.git ~/dotfiles
cd ~/dotfiles
./bootstrap.sh
```

`bootstrap.sh` will:

- Install packages from `packages/arch.txt` (official packages via `pacman`, AUR packages via `yay` if installed)
- Stow each dotfiles package into `$HOME`
- Run `keyd/install.sh` and `systemd/install.sh`
- Enable the user `battery-notify.service`

To skip package installation and only apply configs:

```bash
./bootstrap.sh --no-packages
```

### Manual stow

The repository has `.stowrc` configured with `--target=$HOME`, so from the repo root:

```bash
stow i3 kitty polybar rofi scripts dunst eww systemd-user xorg zsh
```

`stow */` is also safe: `keyd/`, `systemd/`, and `packages/` contain a `.stow-local-ignore` so they are skipped by Stow and are installed via their own scripts.

Install system components separately:

```bash
./keyd/install.sh          # default: qwerty (invokes sudo internally)
./keyd/install.sh dvorak   # or choose another layout
./systemd/install.sh
```

**Note:** Review package conflicts before stowing. Back up existing configuration files before installation.

## Keybindings and features

### Keyd layouts

Keyd layouts live in `keyd/layouts/` (`qwerty`, `dvorak`, `gallium`, `pine`).

Switch layouts interactively with `$mod+t` (Rofi) or directly:

```bash
toggle-keyboard-layout --list
toggle-keyboard-layout dvorak
layout  # cycles to the next layout
```

`keyd/install.sh` symlinks `/etc/keyd/default.conf` to the selected layout so the switcher can detect and change it.

### Dropdown terminal

`$mod+grave` toggles a Kitty dropdown terminal in the i3 scratchpad, using the `dropdown` window class.

### Notifications (dunst)

| Shortcut | Action |
|---|---|
| `$mod+n` | Pop notification history |
| `$mod+Shift+n` | Close all notifications |
| `$mod+x` | Toggle notification pause |

Notifications are automatically paused while the screen is locked and restored on unlock.

### Clipboard (CopyQ + Rofi)

`$mod+v` opens the clipboard history in Rofi with text previews, image thumbnails, and `Alt+Delete` deletion with confirmation. `$mod+Shift+v` toggles the CopyQ window.

### Battery

- `battery-notify.service` sends low-battery/critical warnings and hibernates at 5%.
- `systemd` installs `battery-charge-limit.service` and `/etc/battery-charge-limit.conf` (`CHARGE_LIMIT=80`). The service only runs on laptops that expose `charge_control_end_threshold` in sysfs.

### Polybar

Polybar is launched automatically by i3. `$mod+p` toggles it. The bar includes workspaces, window title, date/time, volume, battery, memory, CPU, Wi-Fi, network usage, Bluetooth, and system tray.

### Screenshots and power

- `$mod+F2` / `$mod+Shift+F2`: Flameshot region/full screenshot
- `$mod+z`: lock screen
- `$mod+u`: Rofi power menu
- `$mod+Shift+z`: choose auto-lock/suspend timeout (10/30/60 min or off)

## Credits

- Original dotfiles: [ruthlesscalm's repository](https://github.com/ruthlesscalm/dotfiles)

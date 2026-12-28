# Dotfiles

My personal Linux configuration files, maintained and adapted to my workflow.

This repository originally started as a fork of my friend's dotfiles. Since then, I've made many changes, added my own configurations, and adapted most of the setup to suit my preferences. 
Original dotfiles: [ruthlesscalm's repository](https://github.com/ruthlesscalm/dotfiles)

## Contents

| Package | Description |
|---|---|
| `i3` | i3 window manager |
| `eww` | Desktop widgets |
| `kitty` | Terminal emulator |
| `nvim` | Neovim configuration |
| `polybar` | Status bar |
| `rofi` | Application launcher |
| `zsh` | Zsh shell configuration |
| `fish` | Fish shell configuration |
| `dunst` | Notification daemon |
| `keyd` | Keyboard remapping |
| `kanata` | Keyboard customization |
| `qutebrowser` | Browser configuration |
| `copyq` | Clipboard manager |
| `xsettingsd` | X settings daemon |
| `scripts` | Custom utility scripts |
| `tmux` | Terminal multiplexer |
| `vim` | Vim configuration |
| `xinit` | X initialization |

## Installation

uConfigurations are organised as GNU Stow packages.

Clone the repository:

```bash
git clone git@github.com:towards-that/dotfiles.git
cd dotfiles
```

Install a package:

```bash
stow i3
stow kitty
stow nvim
```

Install all packages:

```bash
stow */
```

**Note:** Review package conflicts before stowing. Back up existing configuration files before installation.

## Credits

- Original dotfiles: [ruthlesscalm's repository](https://github.com/ruthlesscalm/dotfiles)
- Neovim configuration: Based on the original configuration, with ongoing personal modifications.

---

Currently Maintained by [towards-that](https://github.com/towards-that).

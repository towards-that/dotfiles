#!/usr/bin/env bash

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

SKIP_PACKAGES=0
if [[ "${1:-}" == "--no-packages" ]]; then
    SKIP_PACKAGES=1
elif [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
    cat <<'EOF'
Usage: ./bootstrap.sh [--no-packages]

Installs packages from packages/arch.txt, stows the dotfiles packages,
and installs the system keyd/systemd configuration.

Options:
  --no-packages  Skip package installation and only stow/install configs.
  -h, --help     Show this help.
EOF
    exit 0
fi

if [[ ! -f /etc/arch-release ]]; then
    echo "This bootstrap script is intended for Arch Linux." >&2
    exit 1
fi

if ! command -v stow >/dev/null 2>&1; then
    echo "Installing stow..."
    sudo pacman -S --needed --noconfirm stow
fi

if [[ "$SKIP_PACKAGES" -eq 0 ]]; then
    mapfile -t wanted_packages < <(grep -vE '^\s*(#|$)' "$REPO_DIR/packages/arch.txt")
    official_packages=()
    aur_packages=()

    for pkg in "${wanted_packages[@]}"; do
        pacman -Q "$pkg" >/dev/null 2>&1 && continue

        if pacman -Si "$pkg" >/dev/null 2>&1; then
            official_packages+=("$pkg")
        else
            aur_packages+=("$pkg")
        fi
    done

    if (( ${#official_packages[@]} > 0 )); then
        echo "Installing official packages: ${official_packages[*]}"
        sudo pacman -S --needed --noconfirm "${official_packages[@]}"
    fi

    if (( ${#aur_packages[@]} > 0 )); then
        if command -v yay >/dev/null 2>&1; then
            echo "Installing AUR packages: ${aur_packages[*]}"
            yay -S --needed --noconfirm "${aur_packages[@]}"
        else
            echo "WARNING: Missing AUR packages and yay is not installed:" >&2
            printf '  %s\n' "${aur_packages[@]}" >&2
            echo "Install an AUR helper (e.g. yay) and rerun ./bootstrap.sh" >&2
        fi
    fi
fi

# Stowable dotfile packages. Non-stow directories (keyd/systemd/packages) are
# ignored via their .stow-local-ignore files.
STOW_PACKAGES=(
    dunst
    eww
    i3
    kitty
    polybar
    rofi
    scripts
    systemd-user
    xorg
    zsh
)

if [[ -d "$REPO_DIR/nvim/.config/nvim" ]]; then
    STOW_PACKAGES+=(nvim)
fi

for pkg in "${STOW_PACKAGES[@]}"; do
    echo "Stowing $pkg..."
    stow --target="$HOME" --restow "$pkg"
done

echo "Installing keyd configuration..."
KEYD_LAYOUT="${KEYD_LAYOUT:-qwerty}"
"$REPO_DIR/keyd/install.sh" "$KEYD_LAYOUT"

echo "Installing systemd power/battery configuration..."
"$REPO_DIR/systemd/install.sh"

if command -v systemctl >/dev/null 2>&1; then
    systemctl --user daemon-reload 2>/dev/null || true
    systemctl --user enable --now battery-notify.service 2>/dev/null || true
fi

echo
echo "Bootstrap complete."

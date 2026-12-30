#!/usr/bin/env bash

set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo install -d -m 755 /etc/keyd

sudo install -o root -g root -m 644 \
    "$DIR/etc/keyd/default.conf" \
    /etc/keyd/default.conf

sudo systemctl enable --now keyd
sudo keyd reload

echo "Keyd configuration installed successfully."

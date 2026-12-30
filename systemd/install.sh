#!/usr/bin/env bash

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo install -D -m 644 \
    "$DIR/etc/systemd/sleep.conf.d/hibernate-after-suspend.conf" \
    /etc/systemd/sleep.conf.d/hibernate-after-suspend.conf

sudo install -D -m 644 \
    "$DIR/etc/systemd/logind.conf.d/power-management.conf" \
    /etc/systemd/logind.conf.d/power-management.conf

echo "Power management configuration installed."
echo "Reboot to apply logind changes."

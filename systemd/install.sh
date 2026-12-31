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

# Battery charge limit
sudo install -D -m 755 \
    "$DIR/usr/local/bin/battery-charge-limit" \
    /usr/local/bin/battery-charge-limit

if [[ ! -e /etc/battery-charge-limit.conf ]]; then
    sudo install -D -m 644 \
        "$DIR/etc/battery-charge-limit.conf" \
        /etc/battery-charge-limit.conf
    echo "Installed default /etc/battery-charge-limit.conf (80%)."
else
    echo "Keeping existing /etc/battery-charge-limit.conf."
fi

sudo install -D -m 644 \
    "$DIR/etc/systemd/system/battery-charge-limit.service" \
    /etc/systemd/system/battery-charge-limit.service

sudo systemctl daemon-reload

if compgen -G '/sys/class/power_supply/BAT*/charge_control_end_threshold' >/dev/null; then
    sudo systemctl enable --now battery-charge-limit.service
    echo "Battery charge limit service enabled."
else
    echo "Battery charge threshold not supported by this laptop; skipping service enable."
fi

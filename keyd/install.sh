#!/usr/bin/env bash

set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAYOUT="${1:-qwerty}"
TARGET="$DIR/layouts/$LAYOUT.conf"
LINK="/etc/keyd/default.conf"

if [[ ! -f "$TARGET" ]]; then
    echo "Unknown keyd layout: $LAYOUT" >&2
    echo "Available layouts:" >&2
    for f in "$DIR"/layouts/*.conf; do
        [[ -e "$f" ]] || continue
        printf '  - %s\n' "$(basename "$f" .conf)" >&2
    done
    exit 1
fi

sudo install -d -m 755 /etc/keyd
sudo ln -sfn "$TARGET" "$LINK"
sudo systemctl enable --now keyd
sudo systemctl restart keyd

echo "Installed keyd layout '$LAYOUT' -> $TARGET"
echo "Active configuration: $LINK"

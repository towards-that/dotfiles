#!/bin/sh

# X11 resources
xinitdir="/etc/X11/xinit"

for resources in "$xinitdir/.Xresources" "$HOME/.Xresources"; do
    if [ -f "$resources" ]; then
        if [ -x /usr/bin/cpp ]; then
            xrdb -merge "$resources"
        else
            xrdb -nocpp -merge "$resources"
        fi
    fi
done

# Keyboard mappings
for keymap in "$xinitdir/.Xmodmap" "$HOME/.Xmodmap"; do
    [ -f "$keymap" ] && xmodmap "$keymap"
done

# System Xinit hooks
if [ -d "$xinitdir/xinitrc.d" ]; then
    for f in "$xinitdir/xinitrc.d"/?*.sh; do
        [ -x "$f" ] && . "$f"
    done
    unset f
fi

# Desktop environment
export XDG_CURRENT_DESKTOP=i3
export XDG_SESSION_TYPE=x11
export MOZ_USE_XINPUT2=1

# GNOME Keyring
eval "$(/usr/bin/gnome-keyring-daemon --start --components=pkcs11,secrets,ssh)"
export SSH_AUTH_SOCK

# Import session environment
systemctl --user import-environment DISPLAY XAUTHORITY
dbus-update-activation-environment --systemd --all

# Start window manager
exec i3

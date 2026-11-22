#!/bin/sh
# Install the KibaOS Plymouth theme (Arch / mkinitcpio). Run as root.
set -e
DEST=/usr/share/plymouth/themes/kibaos
install -d "$DEST"
cp -f "$(dirname "$0")"/*.png "$(dirname "$0")"/kibaos.plymouth "$(dirname "$0")"/kibaos.script "$DEST"/
command -v plymouth-set-default-theme >/dev/null || { echo "Install 'plymouth' first: pacman -S plymouth"; exit 1; }
# Make sure the plymouth hook is in /etc/mkinitcpio.conf HOOKS (after 'base udev', before 'encrypt'/'filesystems'):
grep -q 'plymouth' /etc/mkinitcpio.conf || echo "NOTE: add 'plymouth' to HOOKS in /etc/mkinitcpio.conf"
plymouth-set-default-theme -R kibaos
echo "Done. Add 'quiet splash' to your kernel cmdline if not already set."

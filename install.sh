#!/bin/bash
# Copyright (C) 2026 moau-prog
set -e
cd "$(dirname "$0")"
DEST=/usr/share/sddm/themes/frieren-glass
[ -e "$DEST" ] && { echo "$DEST already exists, nothing changed."; exit 1; }
sudo cp -r frieren-glass "$DEST"
echo "Installed to $DEST"
echo "To activate: sudo mkdir -p /etc/sddm.conf.d && printf '[Theme]\nCurrent=frieren-glass\n' | sudo tee /etc/sddm.conf.d/frieren-glass.conf"

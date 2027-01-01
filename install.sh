#!/bin/sh
# Installs Canary for this user: ./install.sh, and ./install.sh --remove takes it away again.
set -e
here=$(cd "$(dirname "$0")" && pwd)
data="${XDG_DATA_HOME:-$HOME/.local/share}"
bin="$HOME/.local/bin"
icons="$data/icons/hicolor/scalable/apps"
if [ "$1" = --remove ]; then
    rm -f "$bin/canary" "$icons/canary.svg" "$data/applications/canary.desktop"
    echo "Canary is gone"
    exit
fi
[ -x "$here/canary" ] || { echo "there is no program here yet, run ./build.sh first"; exit 1; }
mkdir -p "$bin" "$icons" "$data/applications"
install -m 755 "$here/canary" "$bin/canary"
install -m 644 "$here/canary.svg" "$icons/canary.svg"
cat > "$data/applications/canary.desktop" <<END
[Desktop Entry]
Type=Application
Name=Canary
GenericName=Task manager
Comment=What is running, what it takes, and a way to end it
Exec="$bin/canary"
Icon=canary
Terminal=false
Categories=System;Monitor;
Keywords=task;manager;process;cpu;memory;kill;
END
echo "Canary is in the app menu"

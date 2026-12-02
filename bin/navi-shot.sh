#!/usr/bin/env bash
# NAVI // screenshot — copies to the clipboard
#   navi-shot.sh       region (slurp)
#   navi-shot.sh -a    full active monitor
set -euo pipefail

mkdir -p "$HOME/Pictures"
stamp=$(date +%Y%m%d-%H%M%S)

if [ "${1:-}" = "-a" ]; then
    grim -o current - | wl-copy
else
    area=$(slurp -b) || exit 1
    grim -g "$area" - | wl-copy
fi

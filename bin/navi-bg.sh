#!/usr/bin/env bash
# NAVI // background
# the pale "screen". uses hyprpaper if you have it (AUR),
# otherwise the session simply runs on black — still very lain.
set -euo pipefail

bg=""
for cand in "$HOME/.navi/bg.png" "$HOME/.local/share/navi-os/bg.png"; do
    [ -f "$cand" ] && bg="$cand" && break
done

if [ -n "$bg" ] && command -v hyprpaper >/dev/null 2>&1; then
    hyprpaper -l "$bg" 2>/dev/null || true
fi
exit 0

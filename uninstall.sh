#!/usr/bin/env bash
# NAVI // uninstall
# restores your previous configs (backed up at install time)
# and removes everything navi-os installed.
set -euo pipefail

say() { printf '\033[32mNAVI\033[0m :: %s\n' "$*"; }

restore() {
    local f="$1"
    local latest
    latest="$(ls -1t "$f".bak.* 2>/dev/null | head -1 || true)"
    if [ -n "$latest" ]; then
        mv -f "$latest" "$f"
        say "restored $f (from $latest)"
    else
        rm -f "$f"
        say "removed $f (no backup existed — navi wrote it)"
    fi
}

restore "$HOME/.config/hyprland/hyprland.conf"
restore "$HOME/.config/kitty/kitty.conf"
restore "$HOME/.config/dunst/dunstrc"
rm -f "$HOME/.config/hyprland/hyprland.conf.navi" \
      "$HOME/.config/kitty/kitty.conf.navi" \
      "$HOME/.config/dunst/dunstrc.navi"

# only remove kitty/dunst config dirs if we emptied them
rmdir "$HOME/.config/kitty" 2>/dev/null || true
rmdir "$HOME/.config/dunst" 2>/dev/null || true
rmdir "$HOME/.config/hyprland" 2>/dev/null || true

rm -rf "$HOME/.config/navi"
rm -f  "$HOME/.local/bin/navi-bar" \
       "$HOME/.local/bin/navi-menu.sh" \
       "$HOME/.local/bin/navi-bg.sh" \
       "$HOME/.local/bin/navi-shot.sh"
rm -rf "$HOME/.local/share/navi-os"

# strip rc additions
for f in "$HOME/.bashrc" "$HOME/.zshrc"; do
    if [ -f "$f" ] && grep -qs "navi-os" "$f"; then
        sed -i '/# >>> navi-os/,/# <<< navi-os/d' "$f"
        say "stripped navi-os blocks from $f"
    fi
done

say "navi has left the network. your previous configs are restored."

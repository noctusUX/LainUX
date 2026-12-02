#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  NAVI // installer — arch linux
#
#    curl -fsSL https://raw.githubusercontent.com/noctusUX/LainUX/main/install.sh | sh
#
#  also works locally from a checkout:
#    git clone https://github.com/noctusUX/LainUX && ./LainUX/install.sh
# ─────────────────────────────────────────────────────────────
set -eu

REPO="https://github.com/noctusUX/LainUX"
SRC=""
TMP=""
SUDO=""
if [ "$(id -u)" -ne 0 ]; then SUDO="sudo"; fi

say() { printf '\033[32mNAVI\033[0m :: %s\n' "$*"; }
die() { printf '\033[31mNAVI\033[0m :: %s\n' "$*" >&2; exit 1; }

cleanup() { [ -n "$TMP" ] && rm -rf "$TMP"; }
trap cleanup EXIT

# ── 1. source files ─────────────────────────────────────────
# running as a file (./install.sh) → local checkout; piped in ($0 is sh) → clone
case "$0" in
    */install.sh) SRC="$(cd "$(dirname "$0")" && pwd)" ;;
esac
if [ -n "$SRC" ]; then
    say "installing from local checkout: $SRC"
fi
if [ -z "$SRC" ]; then
    command -v git >/dev/null 2>&1 || die "git not found"
    TMP="$(mktemp -d)"
    say "cloning $REPO"
    git clone --depth 1 "$REPO" "$TMP/navi" || die "clone failed"
    SRC="$TMP/navi"
fi
[ -f "$SRC/config/hyprland.conf" ] || die "source layout is wrong (config/hyprland.conf missing)"

# ── 2. platform check ───────────────────────────────────────
command -v pacman >/dev/null 2>&1 || die "this installer targets arch (pacman not found)"

# ── 3. dependencies ─────────────────────────────────────────
say "installing dependencies"
$SUDO pacman -S --needed --noconfirm \
    hyprland kitty wofi dunst \
    grim slurp wl-clipboard brightnessctl \
    python python-tk \
    ttf-fira-code terminus-font \
    pipewire pipewire-pulse pulseaudio-utils

# ── 4. back up existing configs ─────────────────────────────
TS="$(date +%Y%m%d%H%M%S)"
backup() {
    local f="$1"
    [ -f "$f" ] || return 0
    if [ -f "$f.navi" ]; then
        say "navi config already in place for $f — keeping original backup"
        return 0
    fi
    cp -a "$f" "$f.bak.$TS"
    say "backed up $f -> $f.bak.$TS"
}
mkdir -p "$HOME/.config/hyprland" "$HOME/.config/kitty" "$HOME/.config/dunst"
backup "$HOME/.config/hyprland/hyprland.conf"
backup "$HOME/.config/kitty/kitty.conf"
backup "$HOME/.config/dunst/dunstrc"

# ── 5. install files ────────────────────────────────────────
say "installing files"
mkdir -p "$HOME/.config/navi" "$HOME/.local/bin" "$HOME/.local/share/navi-os"
install -m644 "$SRC/config/hyprland.conf" "$HOME/.config/hyprland/hyprland.conf"
install -m644 "$SRC/config/kitty.conf"    "$HOME/.config/kitty/kitty.conf"
install -m644 "$SRC/config/dunstrc"       "$HOME/.config/dunst/dunstrc"
# sentinel: marks configs installed by navi-os (keeps reinstalls from
# piling up backups and clobbering the original user backup)
touch "$HOME/.config/hyprland/hyprland.conf.navi" \
      "$HOME/.config/kitty/kitty.conf.navi" \
      "$HOME/.config/dunst/dunstrc.navi"
install -m644 "$SRC/config/wofi.css"      "$HOME/.config/navi/wofi.css"
install -m755 "$SRC/bin/navi-bar"         "$HOME/.local/bin/navi-bar"
install -m755 "$SRC/bin/navi-menu.sh"     "$HOME/.local/bin/navi-menu.sh"
install -m755 "$SRC/bin/navi-bg.sh"       "$HOME/.local/bin/navi-bg.sh"
install -m755 "$SRC/bin/navi-shot.sh"     "$HOME/.local/bin/navi-shot.sh"
[ -f "$SRC/assets/bg.png" ] && \
    install -m644 "$SRC/assets/bg.png" "$HOME/.local/share/navi-os/bg.png"

# ── 6. PATH ─────────────────────────────────────────────────
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *)
        if [ -f "$HOME/.bashrc" ] && ! grep -qs "navi-os-path" "$HOME/.bashrc"; then
            say "adding ~/.local/bin to PATH (~/.bashrc)"
            printf '\n# >>> navi-os-path >>>\nexport PATH="$HOME/.local/bin:$PATH"\n# <<< navi-os-path <<<\n' \
                >> "$HOME/.bashrc"
        fi
        ;;
esac

# ── 7. shell prompt ─────────────────────────────────────────
prompt_block() {
    cat <<'EOF'

# >>> navi-os >>>
# terminal prompt, styled after navi (serial experiments lain)
PS1='\[\e[1;32m\]navi@lain\[\e[0m\]\[\e[32m\]:\w\$ \[\e[0m\]'
# <<< navi-os <<<
EOF
}
add_prompt() {
    local f="$1"
    [ -f "$f" ] || touch "$f"
    if grep -qs "navi-os >>>" "$f"; then
        say "prompt already set in $f"
    else
        prompt_block >> "$f"
        say "styled prompt added to $f"
    fi
}
add_prompt "$HOME/.bashrc"
[ -f "$HOME/.zshrc" ] && add_prompt "$HOME/.zshrc"

# ── 8. done ─────────────────────────────────────────────────
cat <<'EOF'

  ┌─────────────────────────────────────────────────────┐
  │  NAVI // installed                                  │
  │                                                     │
  │  start now:        exec hyprland        (from tty)  │
  │  or: log into the "Hyprland" session in your        │
  │       display manager (gdm / sddm)                  │
  │                                                     │
  │  keys:           SUPER T  terminal                 │
  │                  SUPER D  run app                   │
  │                  SUPER M  system menu               │
  │                  SUPER S  screenshot (to clipboard)  │
  │                                                     │
  │  the pale background screen:                        │
  │    the installer shipped a pale bg.png — it is      │
  │    rendered by hyprpaper (AUR: yay -S hyprpaper).   │
  │    no hyprpaper? the session runs on black,         │
  │    which is also very lain.                         │
  │                                                     │
  │  uninstall:      uninstall.sh from the same repo    │
  │  restore:        configs are backed up as           │
  │                  *.conf.bak.<timestamp>             │
  └─────────────────────────────────────────────────────┘

EOF

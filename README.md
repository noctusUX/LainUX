# NAVI

> *"I'm Navi. I'm here to help you."*
> — a hyprland configuration styled after the Navi interface from **Serial Experiments Lain**

Pale screen. Black terminal. Phosphor green mono. No rounding, no animation,
no noise — just the interface.

## What you get

- **hyprland** — dwindle layout, zero gaps inside, 1px green frame on the
  active window, no rounding, no animations (instant, like a terminal should be)
- **kitty** — black on `#33ff33` phosphor green, beam cursor, Fira Code
- **navi bar** — a pale top strip: `NAVI // v1.0` · clock · workspace · battery · volume
  (left click = terminal, right click = system menu)
- **wofi** launcher + **navi system menu** (suspend / reboot / shutdown / log out)
- **dunst** — pale notification cards with a green frame
- **shell prompt** — `navi@lain:~$` in phosphor green (bash + zsh)
- screenshots to the clipboard (`SUPER+S` region, `SUPER+SHIFT+S` full)

## Install (Arch)

```sh
curl -fsSL https://raw.githubusercontent.com/USER/REPO/main/install.sh | sh
```

or from a checkout:

```sh
git clone https://github.com/USER/REPO navi-os && ./navi-os/install.sh
```

The installer:

1. installs dependencies via pacman (hyprland, kitty, wofi, dunst, grim, slurp,
   wl-clipboard, brightnessctl, python-tk, Fira Code, pipewire)
2. **backs up** any existing hyprland / kitty / dunst config as `*.conf.bak.<timestamp>`
3. drops the configs, the bar, and the helper scripts into place
4. adds the `navi@lain` prompt and `~/.local/bin` to your PATH

Then either `exec hyprland` from a tty, or log into the **Hyprland** session
in your display manager.

### The pale background

The repo ships a pale `bg.png`. It's rendered by
[hyprpaper](https://aur.archlinux.org/packages/hyprpaper) (AUR):

```sh
yay -S hyprpaper
```

Drop your own image at `~/.navi/bg.png` and it takes priority. Without
hyprpaper the session runs on plain black — the green terminal still does
all the talking.

## Keys

| key | action |
|---|---|
| `SUPER T` / `RETURN` / `SPACE` | terminal |
| `SUPER D` | app launcher (wofi) |
| `SUPER M` | system menu |
| `SUPER Q` | close window |
| `SUPER F` / `V` | fullscreen / float |
| `SUPER H J K L` | focus · `SUPER+SHIFT` moves |
| `SUPER 1-0` | workspaces · `SUPER P/N` prev/next |
| `SUPER+SHIFT ↑/↓` | volume · `←/→` brightness |
| `SUPER S` / `SUPER+SHIFT S` | screenshot region / full (→ clipboard) |
| bar: left / right click | terminal / system menu |

## Customizing

Everything lives in these files after install:

| file | what |
|---|---|
| `~/.config/hyprland/hyprland.conf` | layout, gaps, borders, binds |
| `~/.config/kitty/kitty.conf` | terminal colors / font |
| `~/.config/navi/wofi.css` | launcher styling |
| `~/.config/dunst/dunstrc` | notifications |
| `~/.local/bin/navi-bar` | the bar (colors at the top) |

Palette, in one place:

| role | color |
|---|---|
| navi green (frames, accents) | `#0aa84a` |
| phosphor (terminal text) | `#33ff33` |
| the screen | `#f4f4f4` |
| inactive frame | `#8a8a8a` |

Prefer the chunkier CRT look? `sudo pacman -S terminus-font` (installed by
default) and swap `Fira Code` for `Terminus` in the kitty + hyprland configs.

## Uninstall

```sh
curl -fsSL https://raw.githubusercontent.com/USER/REPO/main/uninstall.sh | sh
```

Restores your pre-install configs from the backups and removes everything
navi touched.

## Layout

```
config/   hyprland, kitty, dunst, wofi
bin/      navi-bar, navi-menu.sh, navi-bg.sh, navi-shot.sh
assets/   bg.png (the pale screen)
install.sh / uninstall.sh
```

---

*the network is watching. MIT licensed.*

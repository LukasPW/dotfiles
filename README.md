# Dotfiles

Personal dotfiles managed with a bare git repository. Config files are tracked with paths relative to `$HOME`, so they land where programs expect them on checkout.

---
## NOTE 
Feel free to point out issues in the issues tab but I will be developing this setup for myself first until further notice. As such I will **not** prioritize any issues found by others and strongly encourage you to either fork this repo and make your own config derived of it, or just wait for a potential future release intended for public use.

---

## Supported Compositors

- MangoWM (main)
- Hyprland
- Niri
- Sway / SwayFX

---

## Setup

### 1. Clone the repo

```bash
git clone --bare --depth 1 https://github.com/LukasPW/dotfiles.git "$HOME/.dotfiles"
```

### 2. Define the alias

```bash
alias dotfiles='git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
```

Add this to your `.bashrc` or `.zshrc` to persist it across sessions.

### 3. Check out the files

```bash
dotfiles checkout
```

If git complains about existing files conflicting with the checkout, this moves them to a backup folder and tries again:

```bash
dotfiles checkout 2>&1 | grep "^[[:space:]]" | sed 's/^[[:space:]]*//' | while IFS= read -r f; do
  mkdir -p "$HOME/.dotfiles-backup/$(dirname "$f")"
  mv "$HOME/$f" "$HOME/.dotfiles-backup/$f"
done
dotfiles checkout
```

### 4. Hide untracked files

Prevents `dotfiles status` from cluttering output with every untracked file in `$HOME`:

```bash
dotfiles config --local status.showUntrackedFiles no
```

---

## Install Dependencies / Recommended Programs

This is meant to be modular and not depend heavily on specific programs, but right now swapping one out means manually editing every config file and quickshell module it affects. Feel free to do that, just know only the recommended path is fully supported for now.

### Arch Linux

```sh
root: pacman -S matugen rofi quickshell thunar fzf ripgrep swayidle awww kitty grim slurp libnotify networkmanager network-manager-applet
```

### NixOS
Just use the flake in the repo, if you install the dotfiles correctly the .zshrc comes with the alias:
```sh
fnrs#<hostname>
# Alternatively
root: nixos-rebuild switch --flake ~/myNixOS/<hostname>
```

### Gentoo Linux (openrc)

```sh
root: emerge -av x11-misc/matugen x11-misc/rofi  gui-apps/quickshell xfce-base/thunar app-shells/fzf sys-apps/ripgrep gui-apps/swayidle gui-apps/awww x11-terms/kitty gui-apps/grim gui-apps/slurp x11-libs/libnotify net-misc/networkmanager gnome-extra/nm-applet
```

# Dotfiles

Personal dotfiles managed with a bare git repository. Config files are tracked with paths relative to `$HOME`, so they land where programs expect them on checkout.

---
## NOTE 
Feel free to point out issues in the issues tab but I will be Developing this setup for myself first untill further notice. As such I will **not** prioritize any issues found by others and strongly encourage you to either fork this repo and make your own config derived of it or just waiting for a potential future release intended for public use.

---

## Setup

### 1. Clone the repo

```bash
git clone --bare git@github.com:LukasPW/dotfiles.git "$HOME/.dotfiles"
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

If git complains about existing files conflicting with the checkout, back them up and remove them, then try again:

```bash
mkdir -p "$HOME/.dotfiles-backup"
dotfiles checkout 2>&1 | grep "^\s" | awk '{print $1}' | xargs -I{} mv "$HOME/{}" "$HOME/.dotfiles-backup/{}"
dotfiles checkout
```

### 4. Hide untracked files

Prevents `dotfiles status` from cluttering output with every untracked file in `$HOME`:

```bash
dotfiles config --local status.showUntrackedFiles no
```

---

## Install Dependencies / Recommended Programs

While intended to be modular and not heavily dependant on specific programs you would have to do manual changes to each config file and quickshell module the change would
effect in the current state, if you want to swap out any of the recommended programs feel free but remember that as of now only the recommended path is fully supported.

### Arch linux

```sh
root: pacman -S matugen rofi quickshell thunar fzf ripgrep swayidle awww kitty grim slurp libnotify networkmanager nm-applet
```

### NixOS
Just use the flake in the repo, if you install the dofiles correctly the .zshrc comes with the alias:
```sh
fnrs#<hostname>
```

### Gentoo Linux (openrc)

```sh
root: emerge -av x11-misc/matugen x11-misc/rofi  gui-apps/quickshell xfce-base/thunar app-shells/fzf sys-apps/ripgrep gui-apps/swayidle gui-apps/awww x11-terms/kitty gui-apps/grim gui-apps/slurp x11-libs/libnotify net-misc/networkmanager gnome-extra/nm-applet
```

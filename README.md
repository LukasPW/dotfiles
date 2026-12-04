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

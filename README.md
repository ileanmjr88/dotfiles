# dotfiles

Public, portable config I want on every machine (including work laptops):

- `nvim/` — AstroNvim config → `~/.config/nvim`
- `gitconfig` — git settings and aliases → `~/.gitconfig`

## Install

```sh
git clone https://github.com/ileanmjr88/dotfiles.git ~/github/dotfiles
~/github/dotfiles/install.sh
# or set the git identity at the same time:
GIT_NAME="Your Name" GIT_EMAIL="you@work.com" ~/github/dotfiles/install.sh
```

Existing real files/dirs at the target paths are moved to `*.bak.<timestamp>` first.

## Per-machine git settings

`gitconfig` deliberately has **no `[user]` section**. Name, email, and credential
helper go in the untracked `~/.gitconfig.local`, which is included last so it
overrides anything in the shared config:

```sh
git config -f ~/.gitconfig.local user.name  "Your Name"
git config -f ~/.gitconfig.local user.email "you@work.com"
```

## Neovim requirements

Neovim ≥ 0.10, git, a Nerd Font, a C compiler, `ripgrep`, `fd`, and Node LTS
(for some language servers).

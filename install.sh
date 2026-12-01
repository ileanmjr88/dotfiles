#!/usr/bin/env bash
# Symlink these dotfiles into $HOME. Safe to re-run.
#   ./install.sh
# Optional: set your git identity for this machine in one go:
#   GIT_NAME="Your Name" GIT_EMAIL="you@work.com" ./install.sh
set -euo pipefail

DOTFILES_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
STAMP=$(date +%Y%m%d%H%M%S)

# Link $1 -> $2, backing up anything real (non-symlink) already at $2.
link(){
    local src=$1 dst=$2
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mv "$dst" "$dst.bak.$STAMP"
        echo "backed up $dst -> $dst.bak.$STAMP"
    fi
    ln -sfn "$src" "$dst"
    echo "linked $dst -> $src"
}

link "$DOTFILES_DIR/nvim"      "$HOME/.config/nvim"
link "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"

# Per-machine git settings (identity, credential helper) live outside the repo.
LOCAL="$HOME/.gitconfig.local"
touch "$LOCAL"
if ! git config -f "$LOCAL" --get credential.helper >/dev/null; then
    if [ "$(uname)" = "Darwin" ]; then
        git config -f "$LOCAL" credential.helper osxkeychain
    fi
fi
[ -n "${GIT_NAME:-}" ]  && git config -f "$LOCAL" user.name  "$GIT_NAME"
[ -n "${GIT_EMAIL:-}" ] && git config -f "$LOCAL" user.email "$GIT_EMAIL"

if ! git config -f "$LOCAL" --get user.email >/dev/null; then
    cat <<MSG

No git identity set for this machine yet. Run:
  git config -f ~/.gitconfig.local user.name  "Your Name"
  git config -f ~/.gitconfig.local user.email "you@example.com"
MSG
fi

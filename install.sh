#!/bin/zsh
#
# Sets up dotfiles on a new machine by creating symlinks and configuring
# ZDOTDIR. Run from anywhere — the script resolves its own location.
#
# Usage: ./install.sh

set -euo pipefail

DOTFILES="${0:A:h}"

info()    { print -- "  $1" }
success() { print -- "✓ $1" }

# Create a symlink, skipping if the target already points to the right place.
link() {
  local src="$1" dst="$2"
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    info "already linked: $dst"
  else
    mkdir -p "${dst:h}"
    ln -sf "$src" "$dst"
    success "linked $dst → $src"
  fi
}

print "\nDotfiles: $DOTFILES\n"

# --- Zsh ---
# Set ZDOTDIR so zsh loads .zshrc/.zprofile directly from this repo.
# /etc/zshenv is sourced before anything else, for every shell invocation.
ZSHENV_LINE="export ZDOTDIR=\"${DOTFILES}/zsh\""
if grep -qF "$ZSHENV_LINE" /etc/zshenv 2>/dev/null; then
  info "already set: ZDOTDIR in /etc/zshenv"
else
  print -- "$ZSHENV_LINE" | sudo tee -a /etc/zshenv > /dev/null
  success "set ZDOTDIR in /etc/zshenv"
fi

# --- Neovim ---
link "${DOTFILES}/nvim" "${HOME}/.config/nvim"

# --- tmux ---
link "${DOTFILES}/tmux.conf" "${HOME}/.tmux.conf"

# --- Alacritty ---
link "${DOTFILES}/alacritty.toml" "${HOME}/.config/alacritty/alacritty.toml"

print "\nDone.\n"

#!/bin/bash
set -uo pipefail

DOTFILES_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

if command -v brew >/dev/null 2>&1; then
  brew bundle --file="$DOTFILES_DIR/Brewfile"
else
  echo "Homebrew not found; skipping Brewfile"
fi

# Set up fish shell as the default shell if it is installed and not already active
fish_location=$(command -v fish)
if ! grep -Fxq "$fish_location" /etc/shells; then
  echo "Adding $fish_location to /etc/shells"
  echo "$fish_location" | sudo tee -a /etc/shells >/dev/null
fi
if [ "${SHELL:-}" != "$fish_location" ]; then
  chsh -s "$fish_location"
fi

mkdir -p ~/bin
mkdir -p ~/go/bin

echo "Sourcing setup.fish..."
fish -c "source '$DOTFILES_DIR/setup.fish'"
#!/bin/bash
set -uo pipefail

# brew bundle install

# Set up fish shell as default shell if not already set
fish_location=$(which fish)
if ! grep -q "$fish_location" /etc/shells; then
  echo "Adding $fish_location to /etc/shells"
  echo "$fish_location" | sudo tee -a /etc/shells
  chsh -s "$fish_location"
fi

mkdir -p ~/bin
mkdir -p ~/go/bin

echo "Sourcing setup.fish..."
fish -c "source setup.fish"
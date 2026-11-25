#!/bin/bash
set -uo pipefail

link_if_does_not_exist() {
  local local_file="$1"
  local target_file="$2"

  if [ ! -e "$target_file" ]; then
    ln -s "$(pwd)/$local_file" "$target_file"
    echo "Linked $local_file to $target_file"
  else
    echo "Skipped linking $local_file to $target_file (already exists)"
  fi
}

mkdir -p "$HOME/.config"

link_if_does_not_exist files/fish ~/.config/fish
link_if_does_not_exist files/git ~/.config/git
link_if_does_not_exist files/.gitconfig ~/.gitconfig
link_if_does_not_exist files/ghostty ~/.config/ghostty
link_if_does_not_exist files/jj ~/.config/jj
link_if_does_not_exist files/.vimrc ~/.vimrc
# TODO: Consider VSCode settings

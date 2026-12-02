#!/usr/bin/env bash

install_vimrc() {
  ensure_link "$DOTFILES_DIR/vimrc" "$HOME/.vimrc"
}

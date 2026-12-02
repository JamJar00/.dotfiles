#!/usr/bin/env bash

install_bashrc() {
  ensure_link "$DOTFILES_DIR/bashrc" "$HOME/.bashrc"
}

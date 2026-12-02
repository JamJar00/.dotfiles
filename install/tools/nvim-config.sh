#!/usr/bin/env bash

install_nvim_config() {
  ensure_link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
}

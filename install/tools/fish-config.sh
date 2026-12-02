#!/usr/bin/env bash

install_fish_config() {
  ensure_link "$DOTFILES_DIR/config.fish" "$HOME/.config/fish/config.fish"
}

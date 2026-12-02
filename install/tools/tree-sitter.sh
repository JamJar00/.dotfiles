#!/usr/bin/env bash

install_tree_sitter() {
  if is_macos; then
    brew_install tree-sitter
    return
  fi
  require_linux "tree-sitter"
  if ! command -v cargo >/dev/null 2>&1; then
    install_rustup
    export PATH="$HOME/.cargo/bin:$PATH"
  fi
  apt_install libclang-dev
  if ! command -v tree-sitter >/dev/null 2>&1; then
    cargo install tree-sitter-cli --locked
  fi
}

#!/usr/bin/env bash

install_rustup() {
  if command -v rustup >/dev/null 2>&1; then
    return
  fi
  if is_macos; then
    brew_install rustup-init
    rustup-init -y
  else
    require_linux rustup
    apt_install curl
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  fi
}

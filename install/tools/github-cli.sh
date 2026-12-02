#!/usr/bin/env bash

install_github_cli() {
  command -v gh >/dev/null 2>&1 && return
  if is_macos; then
    brew_install gh
    return
  fi
  require_linux gh
  apt_install wget
  sudo install -d -m 0755 /etc/apt/keyrings
  local keyring
  keyring="$(mktemp)"
  wget -qO "$keyring" https://cli.github.com/packages/githubcli-archive-keyring.gpg
  sudo install -m 0644 "$keyring" /etc/apt/keyrings/githubcli-archive-keyring.gpg
  rm -f -- "$keyring"
  printf 'deb [arch=%s signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main\n' \
    "$(dpkg --print-architecture)" |
    sudo tee /etc/apt/sources.list.d/github-cli.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y gh
}

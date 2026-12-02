#!/usr/bin/env bash

install_fish() {
  if command -v fish >/dev/null 2>&1; then
    return
  fi
  if is_macos; then
    brew_install fish
  elif is_linux; then
    apt_install software-properties-common
    if ! grep -Rqs 'ppa:fish-shell/release-3' /etc/apt/sources.list /etc/apt/sources.list.d 2>/dev/null; then
      sudo add-apt-repository -y ppa:fish-shell/release-3
    fi
    sudo apt-get update
    sudo apt-get install -y fish
  else
    fail "Fish installation is unsupported on this platform"
  fi
}

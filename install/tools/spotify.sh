#!/usr/bin/env bash

install_spotify() {
  if is_macos; then
    brew_cask_install spotify
    return
  fi
  if is_windows; then
    ensure_winget_application spotify
    return
  fi
  if command -v spotify >/dev/null 2>&1; then
    return
  fi
  require_linux spotify
  apt_install curl gnupg
  sudo install -d /etc/apt/keyrings
  curl -fsSL https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc |
    sudo gpg --dearmor --yes -o /etc/apt/keyrings/spotify.gpg
  echo "deb [signed-by=/etc/apt/keyrings/spotify.gpg] https://repository.spotify.com stable non-free" |
    sudo tee /etc/apt/sources.list.d/spotify.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y spotify-client
}

#!/usr/bin/env bash

install_unityhub() {
  command -v unityhub >/dev/null 2>&1 && return
  require_linux unityhub
  apt_install curl gnupg
  sudo install -d /etc/apt/keyrings
  curl -fsSL https://hub.unity3d.com/linux/keys/public |
    sudo gpg --dearmor -o /etc/apt/keyrings/unityhub.gpg
  echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/unityhub.gpg] https://hub.unity3d.com/linux/repos/deb stable main" |
    sudo tee /etc/apt/sources.list.d/unityhub.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y unityhub
}

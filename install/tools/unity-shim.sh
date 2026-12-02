#!/usr/bin/env bash

install_unity_shim() {
  mkdir -p "$HOME/.local/unity-shim"
  if [[ ! -e "$HOME/.local/unity-shim/code" ]]; then
    : > "$HOME/.local/unity-shim/code"
    chmod +x "$HOME/.local/unity-shim/code"
  fi
}

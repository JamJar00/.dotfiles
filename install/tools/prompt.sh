#!/usr/bin/env bash

install_prompt() {
  local bin="$HOME/.local/bin/prompt"
  if [[ -x "$bin" ]]; then
    return
  fi
  if is_linux; then
    apt_install curl
  fi
  mkdir -p -- "$HOME/.local/bin"
  curl -fsSL https://github.com/JamJar00/prompt/releases/download/v1.1.0/prompt -o "$bin"
  chmod +x "$bin"
}

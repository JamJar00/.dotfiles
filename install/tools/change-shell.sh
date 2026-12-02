#!/usr/bin/env bash

change_shell() {
  local fish_path
  fish_path="$(command -v fish)"
  if [[ "${SHELL:-}" == "$fish_path" ]]; then
    return
  fi
  sudo chsh "$(id -un)" --shell "$fish_path"
}

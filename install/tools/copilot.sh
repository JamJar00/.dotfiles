#!/usr/bin/env bash

install_copilot() {
  if ! command -v npm >/dev/null 2>&1; then
    install_node
  fi
  if ! npm list --global @github/copilot --depth=0 >/dev/null 2>&1; then
    npm install --global @github/copilot
  fi
}

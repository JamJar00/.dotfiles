#!/usr/bin/env bash

brew_cask_install() {
  require_command brew
  if ! brew list --cask --versions "$1" >/dev/null 2>&1; then
    brew install --cask "$1"
  fi
}

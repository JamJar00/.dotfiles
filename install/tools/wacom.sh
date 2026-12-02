#!/usr/bin/env bash

install_wacom() {
  is_macos || fail "The Wacom driver task is only supported on macOS"
  brew_cask_install wacom-tablet
}

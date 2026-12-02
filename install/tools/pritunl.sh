#!/usr/bin/env bash

install_pritunl() {
  is_macos || fail "Pritunl is currently supported only on macOS"
  brew_cask_install pritunl
}

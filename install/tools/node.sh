#!/usr/bin/env bash

install_node() {
  command -v node >/dev/null 2>&1 && command -v npm >/dev/null 2>&1 && return
  if is_macos; then
    brew_install node
  elif is_linux; then
    apt_install nodejs npm
  else
    fail "Node.js installation is unsupported on this platform"
  fi
}

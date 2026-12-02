#!/usr/bin/env bash

install_openvpn_connect() {
  is_macos || fail "OpenVPN Connect is currently supported only on macOS"
  brew_cask_install openvpn-connect
}

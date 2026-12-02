#!/usr/bin/env bash

install_rclone() {
  if is_linux; then
    apt_install rclone
  else
    fail "rclone is currently configured only for Linux"
  fi
}

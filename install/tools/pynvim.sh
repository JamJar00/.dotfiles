#!/usr/bin/env bash

install_pynvim() {
  if is_macos && ! command -v pip3 >/dev/null 2>&1; then
    brew_install python
  fi
  ensure_python_module pynvim
}

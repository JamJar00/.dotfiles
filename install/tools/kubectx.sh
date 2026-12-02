#!/usr/bin/env bash

install_kubectx() {
  if is_macos; then
    brew_install kubectx
    return
  fi
  require_linux kubectx
  if [[ ! -x /opt/kubectx/kubectx ]]; then
    sudo git clone https://github.com/ahmetb/kubectx /opt/kubectx
  fi
  for tool in kubectx kubens; do
    if [[ ! -e "/usr/local/bin/$tool" ]]; then
      sudo ln -s "/opt/kubectx/$tool" "/usr/local/bin/$tool"
    fi
  done
}

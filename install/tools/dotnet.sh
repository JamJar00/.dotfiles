#!/usr/bin/env bash

install_dotnet() {
  command -v dotnet >/dev/null 2>&1 && return
  require_linux dotnet
  apt_install dotnet-sdk-10.0
}

#!/usr/bin/env bash

append_line_once() {
  local file="$1" line="$2"
  mkdir -p -- "$(dirname -- "$file")"
  touch "$file"
  grep -Fqx -- "$line" "$file" || printf '%s\n' "$line" >> "$file"
}

ensure_brew_formula() {
  require_command brew
  brew_install "$1"
}

ensure_dotnet_global_tool() {
  local tool="$1"
  if dotnet tool list --global | awk 'NR > 2 { print $1 }' | grep -Fxq "$tool"; then
    return
  fi
  dotnet tool install --global "$tool"
}

ensure_python_cli() {
  local tool="$1"
  if command -v "$tool" >/dev/null 2>&1; then
    return
  fi
  if ! command -v pipx >/dev/null 2>&1; then
    if is_macos; then
      brew_install pipx
    else
      apt_install pipx
    fi
  fi
  pipx install "$tool"
}

ensure_python_module() {
  local module="$1"
  if is_linux; then
    apt_install python3 python3-pip
  fi
  if python3 -m pip show "$module" >/dev/null 2>&1; then
    return
  fi
  require_command pip3
  pip3 install --user "$module"
}

brew_cask_install() {
  require_command brew
  if ! brew list --cask --versions "$1" >/dev/null 2>&1; then
    brew install --cask "$1"
  fi
}

ensure_winget_application() {
  require_command winget
  local id
  case "$1" in
    spotify) id=Spotify.Spotify ;;
    *) fail "No Windows package mapping for $1" ;;
  esac
  if ! winget list --id "$id" --exact 2>/dev/null | grep -Fq "$id"; then
    winget install --id "$id" --exact --silent --accept-package-agreements --accept-source-agreements
  fi
}

#!/usr/bin/env bash

log() {
  printf '[dotfiles] %s\n' "$*"
}

fail() {
  printf '[dotfiles] error: %s\n' "$*" >&2
  exit 1
}

require_command() {
  command -v "$1" >/dev/null 2>&1 || fail "Required command not found: $1"
}

is_macos() {
  [[ "$(uname -s)" == Darwin ]]
}

is_linux() {
  [[ "$(uname -s)" == Linux ]]
}

is_windows() {
  case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) return 0 ;;
    *) return 1 ;;
  esac
}

is_container() {
  [[ -f /.dockerenv || -f /run/.containerenv ]] && return 0
  local marker
  for marker in "${REMOTE_CONTAINERS:-}" "${CODESPACES:-}" "${DEVCONTAINER:-}"; do
    case "$marker" in
      true|TRUE|yes|YES|1) return 0 ;;
    esac
  done
  return 1
}

detect_profile() {
  local host os
  host="$(hostname -s 2>/dev/null || hostname)"

  if is_container; then
    printf '%s\n' devcontainer
    return
  fi

  if is_macos; then
    os=macos
  elif is_windows; then
    os=windows
  elif is_linux; then
    os=linux
  else
    fail "Unsupported operating system: $(uname -s)"
  fi

  case "$host:$os" in
    FXJXWHJ0W0.local:macos|FXJXWHJ0W0:macos) printf '%s\n' macos ;;
    FEATHERS:*) printf '%s\n' feathers ;;
    FLUFFLES:linux) printf '%s\n' fluffles-linux ;;
    FLUFFLES:windows) printf '%s\n' fluffles-windows ;;
    *) fail "No install inventory configured for host '$host' ($os)" ;;
  esac
}

ensure_link() {
  local source_path destination
  source_path="$1"
  destination="$2"
  mkdir -p -- "$(dirname -- "$destination")"

  if [[ -L "$destination" && "$(readlink -- "$destination")" == "$source_path" ]]; then
    return
  fi
  if [[ -e "$destination" || -L "$destination" ]]; then
    fail "Refusing to replace existing path: $destination"
  fi

  ln -s -- "$source_path" "$destination"
}

apt_install() {
  is_linux || fail "APT package installation is only supported on Linux"
  require_command apt-get

  local missing=() package
  for package in "$@"; do
    if ! dpkg-query -W -f='${Status}' "$package" 2>/dev/null | grep -q 'install ok installed'; then
      missing+=("$package")
    fi
  done
  if ((${#missing[@]})); then
    sudo apt-get update
    sudo apt-get install -y "${missing[@]}"
  fi
}

brew_install() {
  require_command brew
  local missing=() package
  for package in "$@"; do
    if ! brew list --formula --versions "$package" >/dev/null 2>&1 &&
      ! brew list --cask --versions "$package" >/dev/null 2>&1; then
      missing+=("$package")
    fi
  done
  if ((${#missing[@]})); then
    brew install "${missing[@]}"
  fi
}

require_linux() {
  is_linux || fail "$1 is currently supported only on Linux"
}

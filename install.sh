#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$DOTFILES_DIR/install/lib.sh"

if (($#)); then
  [[ $# == 2 && "$1" == --task ]] ||
    fail "Usage: ./install.sh [--task wacom|clean-caches]"
  case "$2" in
    wacom|clean-caches) exec "$DOTFILES_DIR/install/tasks/$2.sh" ;;
    *) fail "Unknown task '$2'. Available tasks: wacom, clean-caches" ;;
  esac
fi

profile="$(detect_profile)"
system_script="$DOTFILES_DIR/install/systems/$profile.sh"
[[ -x "$system_script" ]] || fail "No install script configured for profile '$profile'"
exec "$system_script"

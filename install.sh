#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$DOTFILES_DIR/install/lib.sh"

(($# == 0)) || fail "Usage: ./install.sh (run optional tasks with 'mise run <task>')"

profile="$(detect_profile)"
system_script="$DOTFILES_DIR/install/systems/$profile.sh"
[[ -x "$system_script" ]] || fail "No install script configured for profile '$profile'"

ensure_link "$DOTFILES_DIR/config/mise" "$HOME/.config/mise"

export MISE_ENV="$profile"
"$system_script"

curl -fsSL https://mise.run | sh
# The activation script is emitted dynamically by mise.
# shellcheck disable=SC1090
source <("$HOME/.local/bin/mise" activate bash)
cd "$DOTFILES_DIR"
mise bootstrap

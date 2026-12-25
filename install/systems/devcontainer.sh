#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$DOTFILES_DIR/install/bootstrap.sh"

log "Installing devcontainer tools"
install_fish
change_shell

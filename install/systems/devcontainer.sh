#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$DOTFILES_DIR/install/bootstrap.sh"

log "Installing devcontainer tools"
install_fish
install_fish_config
install_prompt
change_shell
install_nvim_config
install_pynvim
install_nvim
install_pyright

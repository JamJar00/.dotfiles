#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$DOTFILES_DIR/install/bootstrap.sh"

log "Installing Fluffles Linux tools"
install_base
install_aws
install_docker
install_dotnet
install_github_cli
install_libresprite
install_spotify
install_terraform
install_copilot
install_rclone
install_unityhub
install_nmap
install_unity_shim

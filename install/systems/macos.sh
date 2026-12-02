#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$DOTFILES_DIR/install/bootstrap.sh"

log "Installing macOS tools"
install_base
install_csharp_ls
install_helm
install_kubectx
install_kubernetes_cli
install_terraform_ls
install_tflint
install_tfsec
install_minikube
install_shellcheck
install_openvpn_connect
install_pritunl
install_spotify

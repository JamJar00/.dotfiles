#!/usr/bin/env bash

if [[ -z "${DOTFILES_DIR:-}" ]]; then
  DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
fi

source "$DOTFILES_DIR/install/lib.sh"
for tool_file in "$DOTFILES_DIR"/install/tools/*.sh; do
  source "$tool_file"
done
source "$DOTFILES_DIR/install/groups/base.sh"

#!/usr/bin/env bash
set -euo pipefail

if command -v npm >/dev/null 2>&1; then
  npm cache clean --force
fi
rm -rf -- "$HOME/.cargo/registry/cache" "$HOME/.cargo/git"
if command -v poetry >/dev/null 2>&1; then
  poetry cache clear --all
fi

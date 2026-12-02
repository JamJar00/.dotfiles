#!/usr/bin/env bash

install_gitconfig() {
  local host
  host="$(hostname -s 2>/dev/null || hostname)"
  case "$host" in
    FXJXWHJ0W0.local|FXJXWHJ0W0)
      git config --global --replace-all user.email "jamie.read@and.digital"
      git config --global --replace-all user.name "Jamie Read"
      git config --global --replace-all user.signingkey "35CB40304B7613F7DBCFE4FACE897D0FD28C0605"
      ;;
    FEATHERS)
      git config --global --replace-all user.email "hey@jread.dev"
      git config --global --replace-all user.name "Jamie Read"
      git config --global --replace-all user.signingkey "3240166C4C19F9D184AB9248AAC8EBC0C2A8A5E2"
      ;;
    *) return ;;
  esac
  git config --global --replace-all core.editor nvim
  git config --global --replace-all init.defaultBranch main
  git config --global --replace-all commit.gpgsign true
  git config --global --replace-all push.default current
  git config --global --replace-all push.autoSetupRemote true
  git config --global --replace-all include.path .gitconfig.local
}

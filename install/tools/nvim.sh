#!/usr/bin/env bash

install_nvim() {
  if ! command -v nvim >/dev/null 2>&1; then
    if is_macos; then
      brew_install neovim
    elif is_linux; then
      apt_install curl
      require_command curl
      local archive
      archive="$(mktemp)"
      curl -fsSL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz -o "$archive"
      sudo tar -C /opt -xzf "$archive"
      rm -f -- "$archive"
      export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
      append_line_once "$HOME/.bashrc" 'export PATH="$PATH:/opt/nvim-linux-x86_64/bin"'
      if [[ -f "$HOME/.config/fish/config.fish" ]]; then
        append_line_once "$HOME/.config/fish/config.fish" 'fish_add_path "/opt/nvim-linux-x86_64/bin"'
      fi
    else
      fail "Neovim installation is unsupported on this platform"
    fi
  fi

  ensure_link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

  require_command nvim
  nvim --headless '+Lazy! sync' +qa

  if is_macos && ! command -v pip3 >/dev/null 2>&1; then
    brew_install python
  fi
  ensure_python_module pynvim
}

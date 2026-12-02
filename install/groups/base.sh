#!/usr/bin/env bash

install_base() {
  install_bashrc
  install_fish_config
  install_gitconfig
  install_vimrc

  install_fish
  install_node
  install_nvim
  install_prompt
  install_poetry
  install_pyright
}

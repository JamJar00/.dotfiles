#!/usr/bin/env bash

install_aws() {
  command -v aws >/dev/null 2>&1 && return
  require_linux aws
  apt_install curl unzip
  local temp_dir
  temp_dir="$(mktemp -d)"
  curl -fsSL https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip -o "$temp_dir/awscliv2.zip"
  unzip -q "$temp_dir/awscliv2.zip" -d "$temp_dir"
  sudo "$temp_dir/aws/install"
  rm -rf -- "$temp_dir"
}

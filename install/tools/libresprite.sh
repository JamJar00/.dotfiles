#!/usr/bin/env bash

install_libresprite() {
  command -v libresprite >/dev/null 2>&1 && return
  require_linux libresprite
  apt_install curl unzip
  local temp_dir
  temp_dir="$(mktemp -d)"
  curl -fsSL https://github.com/LibreSprite/LibreSprite/releases/download/v1.1/libresprite-development-linux-x86_64.zip \
    -o "$temp_dir/libresprite.zip"
  unzip -q "$temp_dir/libresprite.zip" -d "$temp_dir"
  chmod +x "$temp_dir/LibreSprite-x86_64.AppImage"
  sudo install -m 0755 "$temp_dir/LibreSprite-x86_64.AppImage" /usr/local/bin/libresprite
  mkdir -p "$HOME/.local/share/applications"
  cat > "$HOME/.local/share/applications/libresprite.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=LibreSprite
Comment=A free and open source sprite editor
Exec=libresprite
Terminal=false
EOF
  rm -rf -- "$temp_dir"
}

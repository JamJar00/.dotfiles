#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
source "$DOTFILES_DIR/install/lib.sh"

fail_test() {
  printf 'not ok - %s\n' "$*" >&2
  exit 1
}

assert_equal() {
  [[ "$1" == "$2" ]] || fail_test "$3 (expected '$2', got '$1')"
}

assert_function_module() {
  local function_name="$1" module="$2"
  grep -Fq "$function_name()" "$DOTFILES_DIR/install/tools/$module.sh" ||
    fail_test "$function_name has a dedicated module"
}

is_container() { [[ "${TEST_CONTAINER:-}" == true ]]; }
is_macos() { [[ "${TEST_OS:-}" == macos ]]; }
is_linux() { [[ "${TEST_OS:-}" == linux ]]; }
is_windows() { [[ "${TEST_OS:-}" == windows ]]; }
hostname() { printf '%s\n' "${TEST_HOST:-unknown}"; }
uname() {
  case "${TEST_OS:-}" in
    macos) printf 'Darwin\n' ;;
    linux) printf 'Linux\n' ;;
    windows) printf 'MINGW64_NT\n' ;;
    *) printf 'Unknown\n' ;;
  esac
}

TEST_CONTAINER=true TEST_HOST=FLUFFLES TEST_OS=linux
assert_equal "$(detect_profile)" devcontainer "container profile takes precedence"
unset TEST_CONTAINER

TEST_HOST=FXJXWHJ0W0 TEST_OS=macos
assert_equal "$(detect_profile)" macos "Mac profile selection"
TEST_HOST=FEATHERS TEST_OS=macos
assert_equal "$(detect_profile)" feathers "FEATHERS profile selection"
TEST_HOST=FLUFFLES TEST_OS=linux
assert_equal "$(detect_profile)" fluffles-linux "Fluffles Linux profile selection"
TEST_OS=windows
assert_equal "$(detect_profile)" fluffles-windows "Fluffles Windows profile selection"

source "$DOTFILES_DIR/install/bootstrap.sh"
for function_name in install_base install_fish install_nvim install_aws install_docker install_unityhub install_spotify; do
  declare -F "$function_name" >/dev/null || fail_test "Installer function is loaded: $function_name"
done
assert_function_module install_aws aws
assert_function_module install_github_cli github-cli
assert_function_module install_spotify spotify
assert_function_module install_wacom wacom

for system_script in "$DOTFILES_DIR"/install/systems/*.sh; do
  [[ -x "$system_script" ]] || fail_test "System script is executable: $system_script"
  bash -n "$system_script"
done
grep -Fxq install_aws "$DOTFILES_DIR/install/systems/fluffles-linux.sh" ||
  fail_test "Fluffles Linux script calls its tool functions"
grep -Fxq install_unity_shim "$DOTFILES_DIR/install/systems/fluffles-linux.sh" ||
  fail_test "Fluffles Linux script retains its custom shim step"
grep -Fxq install_pyright "$DOTFILES_DIR/install/systems/devcontainer.sh" ||
  fail_test "Devcontainer script keeps the reduced tool set"

printf 'ok - installer profile and module tests\n'

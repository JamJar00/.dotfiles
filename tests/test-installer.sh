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
hostname() { printf '%s\n' "${TEST_HOST:-unknown}"; }
uname() {
  case "${TEST_OS:-}" in
    macos) printf 'Darwin\n' ;;
    linux) printf 'Linux\n' ;;
    *) printf 'Unknown\n' ;;
  esac
}

TEST_CONTAINER=true TEST_HOST=FLUFFLES TEST_OS=linux
assert_equal "$(detect_profile)" devcontainer "container profile takes precedence"
unset TEST_CONTAINER

TEST_HOST=FXJXWHJ0W0 TEST_OS=macos
if output="$(detect_profile 2>&1)"; then
  fail_test "Removed Mac profile is not selectable"
fi
[[ "$output" == *"No install inventory configured"* ]] ||
  fail_test "Unsupported Mac profile reports a clear error"
TEST_HOST=FEATHERS TEST_OS=macos
assert_equal "$(detect_profile)" feathers "FEATHERS profile selection"
TEST_HOST=FLUFFLES TEST_OS=linux
assert_equal "$(detect_profile)" fluffles "Fluffles profile selection"

source "$DOTFILES_DIR/install/bootstrap.sh"
for function_name in install_fish install_docker install_unityhub install_spotify; do
  declare -F "$function_name" >/dev/null || fail_test "Installer function is loaded: $function_name"
done
assert_function_module install_spotify spotify

[[ -x "$DOTFILES_DIR/install.sh" ]] || fail_test "Merged installer is executable"
bash -n "$DOTFILES_DIR/install.sh"
if output="$(bash "$DOTFILES_DIR/install.sh" --task wacom 2>&1)"; then
  fail_test "The old --task installer interface is rejected"
fi
[[ "$output" == *"mise run <task>"* ]] ||
  fail_test "Installer directs optional tasks to mise"

for system_script in "$DOTFILES_DIR"/install/systems/*.sh; do
  [[ -x "$system_script" ]] || fail_test "System script is executable: $system_script"
  bash -n "$system_script"
done
for task_script in "$DOTFILES_DIR"/mise-tasks/*; do
  [[ -x "$task_script" ]] || fail_test "Mise task is executable: $task_script"
  bash -n "$task_script"
done
if grep -Eq 'install_(aws|github_cli|terraform|copilot|rclone)' "$DOTFILES_DIR/install/systems/fluffles.sh"; then
  fail_test "Fluffles script excludes tools managed by mise"
fi
grep -Fxq install_unity_shim "$DOTFILES_DIR/install/systems/fluffles.sh" ||
  fail_test "Fluffles script retains its custom shim step"

grep -Fq 'activate bash' "$DOTFILES_DIR/bashrc" ||
  fail_test "Bash configuration activates mise"
grep -Fq 'export MISE_ENV=fluffles' "$DOTFILES_DIR/bashrc" ||
  fail_test "Bash configuration selects the Fluffles mise environment"
grep -Fq 'activate fish' "$DOTFILES_DIR/config/fish/config.fish" ||
  fail_test "Fish configuration activates mise"
grep -Fq 'set -gx MISE_ENV fluffles' "$DOTFILES_DIR/config/fish/config.fish" ||
  fail_test "Fish configuration selects the Fluffles mise environment"
grep -Fq 'mise run wacom' "$DOTFILES_DIR/README.md" ||
  fail_test "README documents maintenance tasks through mise"
grep -Fq './install.sh --task' "$DOTFILES_DIR/README.md" &&
  fail_test "README has no obsolete --task syntax"

printf 'ok - installer profile and module tests\n'

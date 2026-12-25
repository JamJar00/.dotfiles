# Repository guidance

## Build and validation

This is a dotfiles repository, not a compiled application. `./install.sh` is the
interactive installer and is stateful; do not run it in an environment where
package installation or home-directory symlinks are unintended.

- Run the installer test: `bash tests/test-installer.sh`
- Check Bash syntax across installer code: `bash -n install.sh install/lib.sh install/bootstrap.sh install/systems/*.sh install/tools/*.sh mise-tasks/* tests/test-installer.sh`
- Lint Shell scripts when ShellCheck is available: `shellcheck install.sh install/lib.sh install/bootstrap.sh install/systems/*.sh install/tools/*.sh mise-tasks/* tests/test-installer.sh`
- Run a maintenance task: `mise run wacom` or `mise run clean-caches`

There is no separate unit-test runner or build step. The test script is the
smallest test command and can be run directly as shown above.

## Architecture

`install.sh` is the entry point:

1. `detect_profile()` in `install/lib.sh` selects `devcontainer`, `feathers`, or
   `fluffles` from container markers and host names.
2. It links `config/mise` to `~/.config/mise`, exports `MISE_ENV` to the profile,
   and executes `install/systems/<profile>.sh`.
3. `install/bootstrap.sh` loads `install/lib.sh` and every module in
   `install/tools/*.sh`. System scripts compose the exported `install_*` functions
   for that machine profile.
4. After the system-specific installer, `install.sh` installs/activates mise and
   runs `mise bootstrap`.

Mise owns shared tool versions and dotfile placement. `config/mise/config.toml`
contains the common tools and dotfile symlinks/templates;
`config/mise/config.<profile>.toml` contains profile-specific tools. Mise
tasks are executable scripts in `mise-tasks/`; they are not separate task
definitions in the TOML file.

`config/nvim/` is the standalone Neovim configuration. `init.lua` sets editor
options and keymaps, `lua/config/lazy.lua` bootstraps lazy.nvim and imports
`lua/plugins/*.lua`, and each plugin module owns the configuration for one
plugin or closely related plugin set.

## Repository conventions

- Bash installer scripts use `set -euo pipefail` and resolve repository paths
  from `BASH_SOURCE`, rather than assuming the current directory.
- Shared helpers belong in `install/lib.sh` or `install/tools/helpers.sh`.
  Keep package/platform behavior in a named `install_<tool>()` module under
  `install/tools/`.
- Tool modules are discovered dynamically: `install/bootstrap.sh` sources every
  `install/tools/*.sh`. A system script must explicitly call the functions it
  needs.
- Use `apt_install` and `brew_install` for idempotent package installation.
  Platform branches use `is_macos`, `is_linux`, `require_linux`, and
  `require_command`; container detection precedes host/profile detection.
- `ensure_link` is intentionally non-destructive: it refuses to replace existing
  home-directory paths instead of overwriting user configuration.
- Keep host-specific composition in `install/systems/<profile>.sh`; keep reusable
  tool installation in `install/tools/<tool>.sh`.
- Add executable maintenance scripts under `mise-tasks/` with Bash strict mode.
  The script name becomes the mise task name.
- Preserve dotfile symlinks and template relationships declared in
  `config/mise/config.toml`; do not duplicate symlinks in installer scripts.

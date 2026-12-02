# Dotfiles

Install and manage dotfiles and development tools with the Bash installer.

## Usage

Clone the repository with its submodules, then run `./install.sh`. The installer
automatically selects the devcontainer or matching host/OS system script.
Runnable system scripts live in `install/systems/`. Each system script
calls reusable tool installers from `install/tools/`, so the installed set and
any system-specific custom steps are easy to edit independently.

Optional maintenance tasks can be run with `./install.sh --task wacom` or
`./install.sh --task clean-caches`.

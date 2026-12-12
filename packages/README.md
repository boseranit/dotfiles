# Packages

This directory records package provenance without hiding installation behind a
large machine-specific script.

- `system/<distribution>.txt` contains the shared OS-level foundation.
- `../machines/<machine>/packages/` contains sparse package additions.
- `standalone.md` records tools installed directly from an upstream publisher.
- [`windows.md`](windows.md) records the Windows laptop's Chocolatey and
  WinGet applications, manual installs, and system tweaks.
- Portable command-line tools belong in the tracked Pixi global manifest at
  `home/.pixi/manifests/pixi-global.toml`.

## Rule of thumb

1. One project? Lock its runtime, compilers and dependencies in that project's Pixi environment.
2. Host integration? Use APT (backports by exception) or Windows Update and the hardware vendor.
3. Shared command, including Neovim? Use Pixi global if it works on both platforms. Constrain breaking upgrades.
4. Editor only? Use lazy.nvim for plugins, nvim-treesitter for parsers and Mason for servers not already supplied.
5. Otherwise use the publisher or the Windows app list. Record machine-only tools in the profile or `windows.md`.

One owner per command. Keep private runtimes off the shared PATH; don't
install a second copy and rely on PATH order.

## Python ownership

APT owns the host `python3` interpreter for operating-system scripts and basic
tool compatibility. Do not install project packages into it with `pip`.
Project Python versions, libraries, and development tools belong in each
project's Pixi manifest and lock file. BasedPyright uses a private Python
in Pixi's Node environment; neither `python` nor `pip` is exposed globally.

# WSL Debian

Debian 13 (Trixie) on WSL2, x86-64. Select with:

```sh
./bootstrap.sh --machine wsl-debian
```

## Differences from the shared base

- `xclip` integrates with the X/WSLg clipboard provider.
- VimTeX uses Debian's `latexmk` and opens PDFs with Windows SumatraPDF through
  the shared WSL adapter.
- Linux Neovim remains independent of the Windows installation.

To keep Windows npm shims and other Windows tools off the Debian PATH, set
`appendWindowsPath=false` under `[interop]` in `/etc/wsl.conf` without
disabling interop. Set the viewer explicitly in `~/.config/dotfiles/local/shell.sh`:

```sh
export SUMATRAPDF='/mnt/c/Program Files/SumatraPDF/SumatraPDF.exe'
```

Save work, then run `wsl --terminate Debian` in PowerShell and reopen Debian.
Check `type -a nvim node npm tree-sitter codex` and open a PDF from VimTeX.

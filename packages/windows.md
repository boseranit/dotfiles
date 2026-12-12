# Windows laptop

`Ranit-A15`, an Asus TUF Gaming A15 running Windows 11 Home. This lists what is
installed and the Windows tweaks worth reapplying, so the laptop can be
rebuilt. The dotfiles themselves are set up by the
[Windows setup](../README.md#windows-setup) steps. Pixi, Neovim, Oh My Pi, RTK,
and psmux are in [standalone.md](standalone.md).
Vendor drivers and utilities (Armoury Crate, MyASUS, NVIDIA, AMD) come with the
laptop.

## Chocolatey

Chocolatey owns most applications. From an elevated PowerShell:

```powershell
choco install git gh github-desktop llvm strawberryperl 7zip fzf rsync unzip `
  putty anaconda3 miktex sumatrapdf imagemagick ffmpeg exiftool scrcpy opencode `
  autohotkey vial-kb powertoys everything treesizefree notepadplusplus `
  googlechrome firefox opera discord zoom obs-studio vlc irfanview `
  irfanviewplugins onlyoffice steam
```

- LLVM Clang, Strawberry Perl, and 7-Zip are needed by Neovim (see the
  [editor README](../home/.config/nvim/README.md)). Strawberry Perl also
  provides `g++` and runs `latexmk` for MiKTeX.
- Anaconda installs to `C:\tools\Anaconda3` and includes `pip`.
- Check for updates with `choco outdated`; upgrade with `choco upgrade all -y`.

## WinGet

For applications Chocolatey does not provide:

```powershell
'Microsoft.PowerShell', 'Microsoft.VisualStudioCode', 'OpenAI.ChatGPT',
'CrystalDewWorld.CrystalDiskInfo', 'Graphviz.Graphviz', 'Logitech.OptionsPlus',
'Seafile.Seafile', 'WireGuard.WireGuard', 'PawelSalawa.SQLiteStudio',
'Upscayl.Upscayl', 'SuperUltra.superwhisper', 'ACLAP.DownloadHelperCoApp' |
  ForEach-Object { winget install --id $_ --exact }
wsl --install -d Debian
```

Then set up WSL with [machines/wsl-debian](../machines/wsl-debian/README.md).
Codex and GitHub Copilot CLI are global npm packages:
`npm install -g @openai/codex @github/copilot`.

## Manual installs

- QMK MSYS, for building Iris firmware: see the
  [Iris guide](../hardware/keyboards/iris-rev7/README.md).
- Foxit PhantomPDF, BitTorrent, Keymapp, Lichess Local Engine, and Start11
  (through Steam).
- Trading platforms, from each broker.

## Configuration

Run these from an elevated PowerShell.

Add Anaconda and the personal `My-Scripts` folder (holds `runcpp`, which
compiles and runs a C++17 file with `g++`) to the system `PATH`:

```powershell
$add = 'C:\tools\Anaconda3', 'C:\tools\Anaconda3\Library\bin',
  'C:\tools\Anaconda3\Scripts', 'C:\Program Files\Graphviz\bin',
  "$HOME\Documents\My-Scripts"
$path = [Environment]::GetEnvironmentVariable('Path', 'Machine') -split ';'
[Environment]::SetEnvironmentVariable('Path',
  (($path + $add) | Where-Object { $_ } | Select-Object -Unique) -join ';',
  'Machine')
```

Disable the Microsoft Compatibility Telemetry task (named
`Microsoft Compatibility Appraiser` on older builds):

```powershell
Disable-ScheduledTask -TaskPath '\Microsoft\Windows\Application Experience\' `
  -TaskName 'Microsoft Compatibility Appraiser Exp'
```

Show **Hibernate after** in Power Options:

```powershell
reg add 'HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\238C9FA8-0AAD-41ED-83F4-97BE242C8F20\9d7815a6-7ee4-497e-8888-515a05f02364' /v Attributes /t REG_DWORD /d 2 /f
```

Restore **New > Text Document** in Explorer's context menu:

```powershell
reg add 'HKCR\.txt\ShellNew' /v NullFile /t REG_SZ /f
reg add 'HKCR\.txt\ShellNew' /v ItemName /t REG_EXPAND_SZ /d '@%SystemRoot%\system32\notepad.exe,-470' /f
```

If the entry appears without a name, also point `.txt` at a `txtfile` class
named "Text Document"
([details](https://superuser.com/questions/629813/create-new-text-document-option-missing-from-context-menu)).

Generate an SSH key with `ssh-keygen -t ed25519` and add it to GitHub; `gh`
uses SSH for Git operations.

The [AutoHotkey scripts](../windows/autohotkey/README.md) remap the laptop
keyboard; they do not start automatically.

## Overlaps to resolve

These break the one-owner-per-tool rule in [README.md](README.md):

- `ripgrep` (Chocolatey) and `jq` (WinGet) duplicate Pixi's `rg` and `jq`.
- The Neovim on `PATH` is Chocolatey's `neovim` 0.12.4 in `C:\tools\neovim`,
  not the pinned release in standalone.md.
- `nodejs` (Chocolatey) duplicates Pixi's `node`; it is first on `PATH`, so the
  global npm packages above currently use it. The global npm `tree-sitter-cli`
  duplicates Pixi's `tree-sitter`.
- `ccls` (Chocolatey) is unused; Neovim uses Mason's `clangd`.

## Dropped from the 2023 list

IObit Uninstaller, Google Drive, Sublime Text 3 and its plugins, Microsoft
Office (ONLYOFFICE instead), Mathematica, TikzEdt, FL Studio and its plugins,
the separate `pip` install, and CMake/Make (use them per project through Pixi).

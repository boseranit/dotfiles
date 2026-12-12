# Windows laptop

`Ranit-A15`, an Asus TUF Gaming A15 running Windows 11 Home. Use this list to
rebuild the laptop. The dotfiles themselves are set up by the
[Windows setup](../README.md#windows-setup) steps. Pixi, Codex, Oh My Pi, RTK,
and psmux are in [standalone.md](standalone.md). Neovim, `rg`, `fd`, `jq`,
Node.js, and Tree-sitter CLI come from Pixi global (`pixi global sync`); do not
also install them with Chocolatey, WinGet, or npm.
Vendor drivers and utilities (Armoury Crate, MyASUS, NVIDIA, AMD) come with the
laptop.

## Chocolatey

Chocolatey owns most applications. From an elevated PowerShell:

```powershell
choco install git gh github-desktop llvm strawberryperl 7zip fzf rsync unzip `
  putty miktex sumatrapdf imagemagick ffmpeg scrcpy `
  autohotkey vial-kb powertoys everything treesizefree notepadplusplus `
  googlechrome firefox opera discord zoom obs-studio vlc irfanview `
  irfanviewplugins onlyoffice steam
```

- LLVM Clang, Strawberry Perl, and 7-Zip are needed by Neovim (see the
  [editor README](../home/.config/nvim/README.md)). Strawberry Perl also
  provides `g++` and runs `latexmk` for MiKTeX.
- If an existing project needs Anaconda, keep `anaconda3` installed but use
  [Anaconda Prompt](https://www.anaconda.com/docs/getting-started/reference/faq)
  only. Its Scripts directory shadows Pixi's Ruff; Library\bin also shadows
  Strawberry's OpenSSL, `pg_config`, `xmlcatalog` and `xmllint`.
- Review `choco outdated`, then `choco upgrade` the selected package names.

## WinGet

Keep these apps separate from Chocolatey. Use `winget upgrade --id <ID> --exact`
for these IDs, not `--all`: [WinGet also sees apps installed by other means](https://learn.microsoft.com/en-us/windows/package-manager/winget/list).

```powershell
'Microsoft.PowerShell', 'Microsoft.VisualStudioCode', 'OpenAI.ChatGPT',
'CrystalDewWorld.CrystalDiskInfo', 'Graphviz.Graphviz', 'Logitech.OptionsPlus',
'Seafile.Seafile', 'WireGuard.WireGuard', 'PawelSalawa.SQLiteStudio',
'Upscayl.Upscayl', 'SuperUltra.superwhisper', 'ACLAP.DownloadHelperCoApp',
'OliverBetz.ExifTool' |
  ForEach-Object { winget install --id $_ --exact }
# PowerShell 7 is already installed above. Avoid adding a second copy.
winget install --id GitHub.Copilot --exact --skip-dependencies
wsl --install -d Debian
```

Then set up WSL with [machines/wsl-debian](../machines/wsl-debian/README.md).

## Manual installs

- [OpenCode CLI](https://opencode.ai/docs/): use the Windows x64 release
  binary in `~\.local\bin`. Its [Chocolatey package](https://community.chocolatey.org/packages/opencode/1.17.18)
  pulls in a second ripgrep. The [ExifTool installer](https://oliverbetz.de/pages/Artikel/ExifTool-for-Windows)
  above keeps its private Perl off PATH, unlike the Chocolatey shim.

- QMK MSYS, for building Iris firmware: see the
  [Iris guide](../hardware/keyboards/iris-rev7/README.md).
- Foxit PhantomPDF, BitTorrent, Keymapp, Lichess Local Engine, and Start11
  (through Steam).
- Trading platforms, from each broker.

## Configuration

In **Environment Variables**, keep `C:\Program Files\Git\cmd`, LLVM's `bin`,
Strawberry's C and Perl paths and `C:\Program Files\Graphviz\bin` on the
machine PATH. Keep Git's `bin` and `usr\bin` private to Git Bash. Put
`%USERPROFILE%\.pixi\bin`, `%USERPROFILE%\.local\bin` and
`%USERPROFILE%\Documents\My-Scripts` on the **user** PATH only. `runcpp` uses
Strawberry's `g++` for C++17.

In a new PowerShell session, check that the portable tools resolve only to
Pixi and that the other commands each have one provider:

```powershell
where.exe nvim rg fd jq node npm npx tree-sitter ruff basedpyright basedpyright-langserver latex2text
Get-Command pwsh,perl,clangd,codex,copilot,opencode,exiftool -All
```

Run the [editor checks](../home/.config/nvim/README.md). `git config --global --edit`
should wait for Neovim to exit. Quit without saving.

Run the following tweaks from an elevated PowerShell.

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

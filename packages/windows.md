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
'GitHub.Copilot', 'OliverBetz.ExifTool' |
  ForEach-Object { winget install --id $_ --exact }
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

## Migrating the laptop

Close Neovim. In PowerShell 7, from the updated checkout, preview the links,
then relink the manifest before syncing. Check the existing environments first:
[Pixi](https://pixi.prefix.dev/latest/reference/cli/pixi/global/update/) can
remove environments not in the manifest.

```powershell
pixi global list
.\bootstrap.ps1 -DryRun
.\bootstrap.ps1
pixi global sync
& "$HOME\.pixi\bin\nvim.exe" --version
& "$HOME\.pixi\bin\basedpyright.exe" --version
& "$HOME\.pixi\bin\ruff.exe" --version
```

Stop if these fail. Stage the OpenCode binary **outside PATH** first
([same version](https://github.com/anomalyco/opencode/releases/tag/v1.17.18)
to avoid changing majors). Check for scripts that call `ralphy`; switch them
to `npm exec --package=ralphy-cli@4.7.2 -- ralphy` before removing it.
Use the old Node's npm as your normal user, before uninstalling Node:

```powershell
$npm = 'C:\Program Files\nodejs\npm.cmd'
& $npm ls -g --depth=0
& $npm uninstall -g @openai/codex @github/copilot tree-sitter-cli ralphy-cli
& $npm ls -g --depth=0
winget uninstall --id jqlang.jq --exact
```

Only proceed when no needed globals remain. In elevated PowerShell, remove
OpenCode **before** its ripgrep dependency. Check `C:\tools\neovim` contains
only the old package; its uninstaller removes that tree.

```powershell
choco uninstall opencode && choco uninstall ripgrep
choco uninstall exiftool ccls neovim
choco uninstall nodejs && choco uninstall nodejs.install
```

Follow the PATH instructions below. Reopen Terminal as the normal user, put
the staged OpenCode binary in `~\.local\bin`, then run:

```powershell
irm https://chatgpt.com/codex/install.ps1 | iex
winget install --id GitHub.Copilot --exact
winget install --id OliverBetz.ExifTool --exact
```

Restart Terminal and psmux. `where.exe nvim rg fd jq node npm npx tree-sitter ruff basedpyright basedpyright-langserver latex2text`
should list only Pixi launchers. Use `Get-Command perl,clangd,codex,copilot,opencode,exiftool -All`
to check the other owners. Run `nvim --headless "+Lazy! restore" +qa`.
In Neovim remove the old copies with `:MasonUninstall ruff basedpyright clangd`,
then follow the [editor migration and checks](../home/.config/nvim/README.md).
Test Git's editor with `git config --global --edit`: it should wait until
Neovim exits. Quit without saving.

## Configuration

In **Environment Variables**, keep `C:\Program Files\Git\cmd`, LLVM's `bin`,
Strawberry's C and Perl paths and `C:\Program Files\Graphviz\bin` on the
machine PATH. Keep Git's `bin` and `usr\bin` private to Git Bash. Put
`%USERPROFILE%\.pixi\bin`, `%USERPROFILE%\.local\bin` and
`%USERPROFILE%\Documents\My-Scripts` on the **user** PATH only. `runcpp` uses
Strawberry's `g++` for C++17.

Remove these entries from **both** PATH scopes, not just the front of PATH:

- `C:\tools\Anaconda3`, its `Library\bin` and `Scripts` directories.
- `C:\Program Files\nodejs`, `%APPDATA%\npm`, `C:\tools\neovim\nvim-win64\bin`
  and the old `jqlang.jq` WinGet package directory, if left behind.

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

## Dropped from the 2023 list

IObit Uninstaller, Google Drive, Sublime Text 3 and its plugins, Microsoft
Office (ONLYOFFICE instead), Mathematica, TikzEdt, FL Studio and its plugins,
the separate `pip` install, and CMake/Make (use them per project through Pixi).

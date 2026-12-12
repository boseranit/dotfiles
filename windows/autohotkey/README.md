# AutoHotkey scripts

AutoHotkey v1 scripts for the laptop's built-in keyboard (an Asus TUF A15).
The Chocolatey `autohotkey` package installs v2; its launcher runs these with
the v1.1 interpreter installed beside it (`AutoHotkeyU64.exe`).

| Script | What it does |
| --- | --- |
| `colemakDH.ahk` | Colemak Mod-DH letters on the ANSI layout (by scan code), plus most of `keyboardRemappings.ahk` (not LCtrl→Alt). `Ctrl+.` suspends it. |
| `keyboardRemappings.ahk` | Laptop keys without a layout change: F1–F3 swapped with mute and volume, F7/F8 brightness (`Win+Numpad5` resets to 60%), CapsLock→Backspace, `[]` swapped with `{}`, RCtrl→Win, LWin and LAlt→Ctrl, LCtrl→Alt, and Ctrl plus the key at QWERTY `M` (Colemak-DH `H`) sends Backspace. |
| `numpad_mode.ahk` | Digits 1–0 and `+` on the home row; Backspace, `(` and `)` at QWERTY `N`, `M`, `,`; `-` on CapsLock; other letters stay Colemak-DH. `Ctrl+/` suspends it. |
| `detectkey.ahk` | Opens AutoHotkey's key history to look up scan codes for new mappings. |
| `AlwaysOnTop.ahk` | `Ctrl+Space` toggles always-on-top for the active window. |

Run either `colemakDH.ahk` or `keyboardRemappings.ahk`, not both. The remaps
also apply to the Iris, which already sends Colemak from its firmware, so
suspend `colemakDH.ahk` while typing on it.

None of them starts automatically. Double-click a script to run it once. To
start one at logon with administrator rights, so its hotkeys also work in
elevated windows, run from an elevated PowerShell:

```powershell
$script = "$HOME\dotfiles\windows\autohotkey\colemakDH.ahk"
Register-ScheduledTask -TaskName 'AutoHotkey colemakDH' -RunLevel Highest `
  -Trigger (New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME) `
  -Action (New-ScheduledTaskAction `
    -Execute 'C:\Program Files\AutoHotkey\AutoHotkeyU64.exe' `
    -Argument "`"$script`"") `
  -Settings (New-ScheduledTaskSettingsSet -ExecutionTimeLimit 0 `
    -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries)
```

`-ExecutionTimeLimit 0` stops Task Scheduler from ending the script after its
default three days. Without elevation, a shortcut in `shell:startup` also works.

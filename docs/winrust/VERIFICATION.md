# Release verification · r3

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md)

Tested in an online Windows 11 x64 Sandbox (build 26100). The test downloaded the [official WinRust v0.9.1 installer](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) and installed topbar and rust-explorer. WinRust ran with ReplaceExplorer enabled, NativeDesktop off, and no Windows Explorer shell process.

| Check | Observed result |
| --- | --- |
| Installer | The shipping EXE installed into an empty directory. All 27 payload checksums passed. The ZIP contains the same 27 payload files plus an internal checksum list. The installer has its own distribution metadata. |
| Desktop | Setup identified the official desktop executable, saved a verified backup and installed the matching component. The WinRust supervisor restarted the desktop. The rs-desktop window responded. |
| First launch | PecoFence 0.5.7 started with native icons visible, duplicate Desktop fence suppressed, and upstream update checks off. Settings rendered in WebView2. |
| File membership | The CLI created a virtual fence and assigned a temporary file. The file stayed on the desktop. |
| Menu | Registered the optional WinRust command and launched the exact EXE and arguments from its TSV entry. Fence count increased from 5 to 6. |
| Bridge | Connected under a non-admin token. The WinRust list showed 4 icons before PecoFence, 1 while the three items were in fences, and 4 after normal timed exit. |
| Rollback | Disconnected the profile, removed the menu entry, restored the stock hash and restarted the desktop. Uninstall retained the test file and configuration. |
| Automated tests | 51 WinRust desktop tests and the PecoFence platform test for the replacement executable passed. |

The tests restarted the desktop process inside Sandbox. A full Windows reboot, interactive UAC flow, physical drag-and-drop, mouse selection of the menu, multiple monitors and other WinRust releases were outside this run. The public packages are unsigned. Use the release checksums and keep the original backup.

## SHA-256

- Official WinRust.exe used only for testing — 9bf04ae36bc8feb0d2078b42ebd7ac976dc4fc24ebcc512547348954387c82dc
- Official rust-explorer.exe — 0db4c715b5986dbba5d3a30e681714e893de8e03a5433fb5719768a5589bda64
- Packaged rust-explorer.exe — b08227f0c1f7c44d53f136192b319dfb8c59b6b7a1925138b63e298e3074622a

Only the patched desktop component and required notices accompany PecoFence. Install WinRust separately. Keep existing custom shells intact if the version or hash check fails.

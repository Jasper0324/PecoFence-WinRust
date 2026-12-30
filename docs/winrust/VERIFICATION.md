# Release verification · r4

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md)

Tested in an online Windows 11 x64 Sandbox (build 26100). The test downloaded the [official WinRust v0.9.1 installer](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) and installed the Explorer replacement with its taskbar dependency. WinRust ran with ReplaceExplorer enabled, NativeDesktop off, and no Windows Explorer shell process.

| Check | Observed result |
| --- | --- |
| Installer | The EXE installed into an empty directory. After uninstall and restoration, the portable ZIP was extracted into a separate clean folder. All 27 internal checksums passed for each edition. |
| Documentation | The English, Simplified Chinese, Traditional Chinese and Japanese guides from each package matched the four source files byte for byte, including upstream credits, repository links and Explorer replacement instructions. |
| Desktop | Setup identified the official desktop executable, saved a verified backup and installed the matching component. The WinRust supervisor restarted the desktop. The rs-desktop window responded. |
| First launch | PecoFence 0.5.7 started with native icons visible, duplicate Desktop fence suppressed, and upstream update checks off. WebView2 responded in both editions. |
| File membership | The CLI created a virtual fence and assigned a temporary file. The file stayed on the desktop. |
| Menu | Registered the optional WinRust command and launched the exact EXE and arguments from its TSV entry. Fence count increased from 5 to 6. |
| Bridge | Connected under a non-admin token. The WinRust list showed 4 icons before PecoFence, 1 while the three items were in fences, and 4 after normal timed exit. |
| Rollback | Disconnected the profile, removed the menu entry, restored the stock hash and restarted the desktop. Uninstall retained the test file and configuration. |
| Automated tests | The r3 run passed 51 WinRust desktop tests and the PecoFence platform test. The seven packaged EXE and DLL files and the integration scripts are unchanged. This r4 run repeated installation and runtime checks in both editions. |

The tests restarted the desktop process inside Sandbox. A full Windows reboot, interactive UAC flow, physical drag-and-drop, mouse selection of the menu, multiple monitors and other WinRust releases were outside this run. The public packages are unsigned. Use the release checksums and keep the original backup.

## Package checksums

~~~text
8937edd0ba6721a53854dbc0a99511dd467a9f47cf2c670667e471f11657f9eb  PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64-setup.exe
07c410bdef0695d47d9b274bd10e5305a6d3ecb2f161d390d1a004db21436c53  PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64.zip
~~~

## SHA-256

- Official WinRust.exe used only for testing — 9bf04ae36bc8feb0d2078b42ebd7ac976dc4fc24ebcc512547348954387c82dc
- Official rust-explorer.exe — 0db4c715b5986dbba5d3a30e681714e893de8e03a5433fb5719768a5589bda64
- Packaged rust-explorer.exe — b08227f0c1f7c44d53f136192b319dfb8c59b6b7a1925138b63e298e3074622a

Only the patched desktop component and required notices accompany PecoFence. Install WinRust separately. Keep existing custom shells intact if the version or hash check fails.

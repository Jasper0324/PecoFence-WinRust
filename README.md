# PecoFence-WinRust

**Unofficial PecoFence compatibility edition for the WinRust replacement desktop shell.**

English | [简体中文](docs/winrust/README.zh-CN.md) | [繁體中文](docs/winrust/README.zh-TW.md) | [日本語](docs/winrust/README.ja.md)

> **Original author: [DayuanJiang](https://github.com/DayuanJiang), creator of [PecoFence](https://github.com/DayuanJiang/PecoFence), and its contributors.**
>
> This independent derivative is based on PecoFence v0.5.7 under Apache-2.0. The companion patch targets [WinRust](https://github.com/HuhDept/WinRust) v0.9.1; credit to HuhDept, Lemxy and the WinRust contributors. This is not an official product, release, endorsement or code-signing identity of either upstream project.

## Why this project exists

Replacing the Windows desktop shell with WinRust changes the desktop icon host. An unmodified PecoFence may be unable to attach its fences correctly. This edition aims to keep the WinRust replacement desktop active, rather than requiring the Windows Explorer desktop to return.

**Both parts are required:** this modified PecoFence source and the companion WinRust desktop patch. Building PecoFence alone does not fix duplicate desktop icons in an unmodified WinRust shell.

## What is included

- WinRust-aware desktop anchoring and optional integration with its native desktop context menu.
- Improved roll-up and hover expansion, top-edge docking, and resize snapping to icon-cell dimensions.
- Separate title and item typography, customizable colors and sizes, an item-count visibility switch, opacity controls and system accent support.
- Adjustable darkened collapsed title areas and enhanced Liquid Glass styling, including live wallpaper support on compatible setups.
- Companion WinRust desktop patch: hide only icons claimed by live, visible, responsive ordinary fences; restore ordinary icons when fences exit or cannot be verified. Strict desktop layout prevents icon overlap.
- No deletion of the underlying desktop files, and no unrelated Oxid customization.

## Build and use

1. Use Windows 11 x64, Rust stable MSVC (see Cargo.toml for the minimum), Visual Studio Build Tools with the Desktop development with C++ workload and Windows SDK, and Microsoft Edge WebView2 Runtime.
2. Build the portable edition using the [build and integration guide](docs/winrust/BUILD.md). Keep the .portable and .winrust marker files beside the executable.
3. Apply the [companion WinRust v0.9.1 desktop patch](compatibility/winrust-v0.9.1/README.md) in a separate official WinRust checkout. Compile and test the matching rust-explorer binary before replacing the installed component.
4. Point the bridge marker at the new portable configuration as documented in the integration guide. You can then double-click the PecoFence shortcut. The --open-settings option opens the existing settings window; --portable is for the quiet startup entry.

No installers, user configuration, personal paths, logs, or generated build directories are published. The licensed upstream WebView2 loader remains a source-checkout build dependency.

## Versions and compatibility

| Component | Base |
| --- | --- |
| PecoFence | v0.5.7, commit 7301651a6743ce260c88de71e6aef68f2ec4e873 |
| WinRust companion | v0.9.1, commit 4ff03850167daf2408a3c9e5fb5c513812ba3102 |

The customized combination has been used on a Windows 11 PC. It has not been validated across every Windows version, multi-monitor configuration, virtual desktop, graphics driver or wallpaper engine. The bridge intentionally fails open when a fence cannot be identified reliably, including unsupported layouts. Preserve backups, test before deploying, and do not blindly apply these patches to later versions. Official updates may replace custom executables; rebase and rebuild the matching patch first.

## Source layout

- crates/, ui/, locales/, vendor/: source and dependencies.
- patches/pecofence-v0.5.7-winrust.patch: complete changes against the PecoFence baseline.
- compatibility/winrust-v0.9.1/: companion WinRust patch, guide and license notices.
- menu-integration/: optional native WinRust menu registration and rollback scripts.
- [MODIFICATIONS.md](MODIFICATIONS.md): changed-file notices.
- [Original upstream README](README.upstream.md).

## License and credits

PecoFence: [DayuanJiang](https://github.com/DayuanJiang) and the PecoFence contributors; original [Apache-2.0 license](LICENSE) and [NOTICE](NOTICE) retained. Changes are marked and licensed under Apache-2.0. WinRust: [HuhDept](https://github.com/HuhDept/WinRust), Lemxy and contributors; original MIT and Apache-2.0 licenses included in the companion directory. Third-party components retain their own licenses. Nothing in this repository implies upstream endorsement.

Please keep bug reports about this derivative distinct from official upstream issues.
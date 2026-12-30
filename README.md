# PecoFence-WinRust

**Unofficial PecoFence compatibility edition for the WinRust replacement desktop shell.**

English | [简体中文](docs/winrust/README.zh-CN.md) | [繁體中文](docs/winrust/README.zh-TW.md) | [日本語](docs/winrust/README.ja.md)

> **Original authors and acknowledgments**
>
> - **PecoFence v0.5.7** · Original author [DayuanJiang](https://github.com/DayuanJiang) · [DayuanJiang/PecoFence](https://github.com/DayuanJiang/PecoFence)
> - **WinRust v0.9.1** · Original author [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust](https://github.com/HuhDept/WinRust)
>
> Thanks to DayuanJiang, Lemxy, the HuhDept team and everyone who contributes to both projects.
>
> This independent derivative is based on PecoFence v0.5.7 under Apache-2.0. This is not an official product, release, endorsement or code-signing identity of either upstream project.

## Changes from official PecoFence v0.5.7

**Desktop organizer for the WinRust replacement desktop.** Group files and shortcuts into fences while WinRust continues to draw the desktop, show loose icons and handle the desktop menu.

- **Desktop host.** This edition finds the `rs-desktop` window owned by `rust-explorer.exe`. It leaves global icon visibility to WinRust. The optional right-click command creates a PecoFence group.
- **Duplicate icons.** The bridge hides a desktop copy only while its ordinary fence is visible, responsive and uniquely identifiable. Exit PecoFence and the icon returns. Multiple layouts, grouped tabs and repeated titles can leave duplicates visible.
- **Docking.** A top-edge fence can reverse direction while opening or retracting as the pointer crosses the title. Grid snapping already exists upstream. This build adjusts resizing and hit testing at the edges.
- **Appearance.** Choose a separate title font, a title bar color, system accent tint and collapsed title shading. Hide the count while keeping the arrow. Glass highlights and wallpaper handling have also changed.
- **Installation.** The named `winrust-enhanced` instance uses its own local profile. On first launch r4 leaves loose icons visible, hides the duplicate Desktop fence and disables upstream update checks. Existing profiles keep their settings.

## Download & install

**[Download the Windows 11 x64 installer (EXE)](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64-setup.exe)**

**Requires [WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) with “Explorer replacement” enabled.** WinRust’s `rust-explorer` must replace Windows Explorer as the desktop shell. If it already manages your desktop, go straight to the PecoFence installer.

The installer is unsigned. Check its SHA-256, back up your layout and exit other copies of PecoFence.

1. **Run the installer.** Choose an empty folder and open **Configure WinRust compatibility** when setup finishes.
2. **Check the desktop.** Enter `1` in the compatibility tool. Continue only if you see `official v0.9.1`, `ReplaceExplorer=True` and `NativeDesktop=False`.
3. **Install the bridge.** Enter `2`, approve the administrator prompt and confirm the replacement. After it succeeds, close the administrator window and restart Windows.
4. **Connect PecoFence.** Reopen **Configure WinRust compatibility** from Start. Choose `3` to open Settings, keep the default icon settings and exit PecoFence normally. Back in the tool, choose `4` to confirm the connection, then `3` to launch.

Optionally, choose `5` to add **New PecoFence fence** to the WinRust desktop menu.

<details>
<summary>Installing WinRust for the first time or checking the desktop mode</summary>

In the WinRust installer, choose **Explorer replacement** and follow the prompts. WinRust selects the required taskbar component automatically. **File manager** alone leaves the Windows desktop in place.

Use the default paths, keep Native Desktop off and sign out and back in. Settings requires WebView2 Runtime.

Stop if the tool reports an unknown or customized desktop. This package includes only the modified WinRust desktop component, `rust-explorer.exe`, for official v0.9.1. Recheck compatibility after a WinRust update.

</details>

<details>
<summary>Verify the SHA-256 checksum</summary>

Open PowerShell in your download folder and run the command below. Compare the complete hash with the matching filename in [SHA256SUMS.txt](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/SHA256SUMS.txt). Stop if it differs.

~~~powershell
Get-FileHash .\PecoFence-WinRust-*-x64* -Algorithm SHA256 |
    Format-List Path, Hash
~~~

</details>

<details>
<summary>Use the portable ZIP</summary>

[Download the portable ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64.zip). Extract it to a permanent folder, double-click `Setup.cmd` as a normal user and start at step 2 above. After restarting, use `Setup.cmd` in place of the Start menu shortcut in step 4.

Each edition keeps its own `Enhanced/config/`. Back up your layout, disconnect the old copy and remove its menu before switching. Settings do not migrate automatically. If scripts are blocked, verify the files and follow your device's PowerShell policy.

</details>

### Everyday use

- **Create a fence:** right-click an empty desktop area and choose the registered PecoFence entry, or enable the new-fence rectangle option in General and drag a rectangle on empty desktop space.
- **Organize:** drag an existing desktop icon into an ordinary fence. Drag it back out to ungroup it. Use a temporary shortcut to test first; the underlying desktop file is not deleted.
- **Customize:** right-click a fence or open Settings → Fences to rename it, set separate title/item fonts, colors, opacity, theme, and hide item count.
- **Dock and resize:** enable top docking for a fence, hover its title to expand, and enable whole-row/column resize snapping in Settings for tidy icon grids.
- **Start automatically:** enable Start with Windows in General. To reopen settings anytime, double-click `Open-Settings.cmd`; do not run an official PecoFence updater over this modified copy.

### Undo or troubleshoot

In setup choose **6 — Disconnect**, exit PecoFence, then **8** if the optional menu was registered. Choose **7 — Restore original WinRust**, confirm, and reboot. If the installer reports an unknown version/hash, stop; it deliberately refuses to touch other builds. With the bridge connected, exiting PecoFence should restore ordinary desktop icons. Do not delete desktop files to resolve duplicates.

Uninstall from Windows Settings → Apps → Installed apps. Local settings are retained. For the portable edition, back up your profile before removing the extracted directory.

[Full quick-start guide](release-tools/QUICK-START.md) · [Build from source](docs/winrust/BUILD.md)

## Build and use

1. Use Windows 11 x64, Rust stable MSVC (see Cargo.toml for the minimum), Visual Studio Build Tools with the Desktop development with C++ workload and Windows SDK, and Microsoft Edge WebView2 Runtime.
2. Build the portable edition using the [build and integration guide](docs/winrust/BUILD.md). Keep the .portable and .winrust marker files beside the executable.
3. Apply the [companion WinRust v0.9.1 desktop patch](compatibility/winrust-v0.9.1/README.md) in a separate official WinRust checkout. Compile and test the matching rust-explorer binary before replacing the installed component.
4. Point the bridge marker at the new portable configuration as documented in the integration guide. You can then double-click the PecoFence shortcut. The --open-settings option opens the existing settings window; --portable is for the quiet startup entry.

The source tree contains no user configuration, personal paths, logs, or generated build directories. The licensed upstream WebView2 loader remains a source-checkout build dependency.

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

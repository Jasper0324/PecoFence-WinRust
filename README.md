# PecoFence-WinRust

**Unofficial PecoFence compatibility edition for the WinRust replacement desktop shell.**

English | [简体中文](docs/winrust/README.zh-CN.md) | [繁體中文](docs/winrust/README.zh-TW.md) | [日本語](docs/winrust/README.ja.md)

> **Original author: [DayuanJiang](https://github.com/DayuanJiang), creator of [PecoFence](https://github.com/DayuanJiang/PecoFence), and its contributors.**
>
> This independent derivative is based on PecoFence v0.5.7 under Apache-2.0. The companion patch targets [WinRust](https://github.com/HuhDept/WinRust) v0.9.1; credit to HuhDept, Lemxy and the WinRust contributors. This is not an official product, release, endorsement or code-signing identity of either upstream project.

**[Windows x64 · EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)** · [ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip) · [SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/SHA256SUMS.txt)

## Changes from official PecoFence v0.5.7

**Desktop organizer for the WinRust replacement desktop.** Group files and shortcuts into fences while WinRust continues to draw the desktop, show loose icons and handle the desktop menu.

- **Desktop host.** This edition finds the `rs-desktop` window owned by `rust-explorer.exe`. It leaves global icon visibility to WinRust. The optional right-click command creates a PecoFence group.
- **Duplicate icons.** The bridge hides a desktop copy only while its ordinary fence is visible, responsive and uniquely identifiable. Exit PecoFence and the icon returns. Multiple layouts, grouped tabs and repeated titles can leave duplicates visible.
- **Docking.** A top-edge fence can reverse direction while opening or retracting as the pointer crosses the title. Grid snapping already exists upstream. This build adjusts resizing and hit testing at the edges.
- **Appearance.** Choose a separate title font, a title bar color, system accent tint and collapsed title shading. Hide the count while keeping the arrow. Glass highlights and wallpaper handling have also changed.
- **Installation.** The named `winrust-enhanced` instance uses its own local profile. On first launch r3 leaves loose icons visible, hides the duplicate Desktop fence and disables upstream update checks. Existing profiles keep their settings.

**WinRust author** [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust](https://github.com/HuhDept/WinRust) · maintainers and contributors credited in the upstream project.

## Download & install

Install **topbar** first, then **rust-explorer** in the official WinRust installer. Installing the file manager alone does not switch desktops.

**[Download PecoFence-WinRust for Windows x64](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip)** · [Release notes and SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r3)

**Requires [official WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) installed separately.** This download is not a WinRust distribution. It contains PecoFence, the small version-specific compatibility component (`rust-explorer.exe`), and setup/rollback scripts. The component is essential: stock WinRust alone cannot prevent duplicate icons or restore them reliably when fences disappear.

**Check before installing the bridge.** In WinRust enable Replace Explorer and turn off Native Desktop. Sign out and back in. Option **1** should show `ReplaceExplorer=True`, `NativeDesktop=False` and `official v0.9.1`. Stop for an unknown build. The package is unsigned. Verify the chosen download in PowerShell and compare the entire hash with the release checksum.

~~~powershell
Get-FileHash -Path '.\PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64*' -Algorithm SHA256 | Format-List Path,Hash
~~~

Setup uses RemoteSigned only for its PowerShell processes. If a downloaded ZIP is blocked, verify and review it before using Properties → Unblock on the ZIP, then extract again. Respect managed-device policy.

New r3 profiles already use the required icon settings. Verify them on first launch. Use one ordinary layout and a unique fence name for the first test.

### Choose an edition

- **[Installer (EXE)](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)** — recommended if you want a standard Windows installation. Verify `SHA256SUMS.txt`, run the setup wizard, choose a new empty directory (default: `%LOCALAPPDATA%\Programs\PecoFence-WinRust`), and optionally create a desktop shortcut. The wizard registers the application in Windows Installed apps and creates Start menu shortcuts. It does not install WinRust or replace its shell automatically.
- **Portable ZIP** (link above) — extract to a permanent directory; no Windows installation entry.

Both editions use the same compatible PecoFence and desktop bridge, with local configuration in `Enhanced/config/`. Exit any other PecoFence copy and disconnect/unregister its own bridge/menu before switching editions. Back up your layout; migration is not automatic.

**Installer edition (EXE):** First complete step 1 (install official WinRust v0.9.1). Run the EXE wizard instead of extracting a ZIP. Save your work and exit other PecoFence instances. At the end, open the compatibility setup, or use Start → PecoFence-WinRust → Configure WinRust compatibility. Select **1** to check status, **2** to install the bridge, confirm UAC and the file swap, close the elevated PowerShell window after success, then restart Windows. After restarting, follow step 4 below (**3 → set desktop icons → exit → 4 → reopen**), and optionally step 5 (**5**). No ZIP download is needed.

**Uninstall the installer edition:** run the compatibility setup first; choose 6 to disconnect, exit PecoFence, choose 8 if the menu was registered, and choose 7 to restore the stock desktop if you no longer need the patch. Reboot after restoring. Then open Windows Settings → Apps → Installed apps → PecoFence-WinRust → Uninstall. Configuration and user files are retained; the uninstaller will refuse while this copy is still running or has its own active bridge/menu. The installer itself never modifies the WinRust shell without explicit approval in the separate compatibility tool.

### Installation (no compiler required)

1. Download `WinRust.exe` from the [official v0.9.1 release](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1), install WinRust with its replacement desktop (not native Windows desktop mode), and confirm v0.9.1 is installed. Requires Windows 11 x64, default installation paths and WebView2 Runtime.
2. Download the PecoFence ZIP above, verify its SHA-256 against the release checksum, and extract to a permanent folder. Back up existing desktop files/layouts; exit other PecoFence instances. Keep the extracted folder intact.
3. Double-click `Setup.cmd` normally (not as administrator). Select **1 — Check status**. Only proceed if the official v0.9.1 desktop component is recognized. Select **2 — Install matching desktop bridge**, approve the UAC and file-swap confirmation, then restart Windows yourself.
4. After restarting, run `Open-Settings.cmd` (or setup option **3**). In **General → Windows desktop icons**, choose **Shown, without the Desktop fence**. The compatibility bridge, not PecoFence's global hide option, handles duplicate icons. Exit PecoFence normally once to save the configuration, then choose setup option **4 — Connect**. Launch `Open-Settings.cmd` again.
5. Optional: choose setup option **5** to add the PecoFence entry to WinRust's desktop right-click menu.

### Everyday use

- **Create a fence:** right-click an empty desktop area and choose the registered PecoFence entry, or enable the new-fence rectangle option in General and drag a rectangle on empty desktop space.
- **Organize:** drag an existing desktop icon into an ordinary fence. Drag it back out to ungroup it. Use a temporary shortcut to test first; the underlying desktop file is not deleted.
- **Customize:** right-click a fence or open Settings → Fences to rename it, set separate title/item fonts, colors, opacity, theme, and hide item count.
- **Dock and resize:** enable top docking for a fence, hover its title to expand, and enable whole-row/column resize snapping in Settings for tidy icon grids.
- **Start automatically:** enable Start with Windows in General. To reopen settings anytime, double-click `Open-Settings.cmd`; do not run an official PecoFence updater over this modified copy.

### Undo or troubleshoot

In setup choose **6 — Disconnect**, exit PecoFence, then **8** if the optional menu was registered. Choose **7 — Restore original WinRust**, confirm, and reboot. If the installer reports an unknown version/hash, stop; it deliberately refuses to touch other builds. With the bridge connected, exiting PecoFence should restore ordinary desktop icons. Do not delete desktop files to resolve duplicates.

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

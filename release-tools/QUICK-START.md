# PecoFence-WinRust: ready-to-use integration package

English | [简体中文](docs/QUICK-START.zh-CN.md) | [繁體中文](docs/QUICK-START.zh-TW.md) | [日本語](docs/QUICK-START.ja.md)

**Unofficial release:** PecoFence v0.5.7 + WinRust v0.9.1 x64, package revision r1.

Original PecoFence creator: [DayuanJiang](https://github.com/DayuanJiang) and project contributors. Companion WinRust based on [HuhDept/WinRust](https://github.com/HuhDept/WinRust), Lemxy and its contributors. Original license notices are retained in Enhanced/ and WinRust/. This is not an official or signed upstream release.

## Before you start

- Requires Windows 11 x64 with **the stock WinRust v0.9.1 replacement desktop component** installed in the default locations, and Microsoft Edge WebView2 Runtime.
- An existing differently modified WinRust shell is unsupported: the installer refuses unknown binary hashes. Other WinRust versions require a matching port and build.
- Save your work. Exit any other PecoFence instance normally. Back up any existing layout and the WinRust executable; the installer additionally keeps and verifies the original stock executable.
- Download the ZIP from the project's release page, compare the ZIP SHA-256 with SHA256SUMS.txt, then extract it to a permanent folder. These custom binaries are unsigned; review their source and only use them if you trust the package.
- Do not run the official PecoFence/WinRust updater over the customized executables. New releases require a matching patch.

## Quick start (no compiler needed)

1. Open Setup.cmd normally. Select **1 — Check status**. Confirm official WinRust v0.9.1 is installed and recognized.
2. Select **2 — Install matching WinRust desktop bridge**. Review the administrator approval and the change confirmation. The tool verifies exact version and SHA-256, preserves the original, and refuses mismatched files. After success, save work and **restart Windows yourself**. The script never stops the shell or automatically reboots.
3. After reboot, use Setup.cmd option 3 or Open-Settings.cmd to start the portable PecoFence. Let it create Enhanced/config/config.json. Keep the .portable and .winrust files next to pecofence.exe.
4. Option **4 — Connect this portable copy** (run normally, not as administrator). This points the current user's bridge marker at the actual portable config, without modifying an unrelated marker or layout. If requested, set hideRealIcons=false and hideInboxWhenIconsShown=true in PecoFence. With the app running, the included CLI can set them:
~~~powershell
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideRealIcons false
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideInboxWhenIconsShown true
~~~
5. Optional: choose option 5 to register the WinRust desktop menu item, or omit it. Use the portable settings UI to create and organize fences.

If the setup script is restricted by your Windows PowerShell policy, review the scripts and use PowerShell under your normal organization's approved execution policy. This package does not alter that policy. You can also run the commands in release-tools/Bridge.ps1 with the documented action from PowerShell.

## Restore / troubleshoot

- Choose option 6 to remove only this copy's own bridge marker. Ordinary desktop icons should reappear. Exit PecoFence normally.
- Choose option 8 if the menu was registered, then option 7 to restore the verified original WinRust executable. Save work and restart yourself. The restore refuses unknown binaries or missing/unverified backups.
- If installation is interrupted or a binary hash is unexpected, stop and preserve the backup files. Do not delete actual desktop files or reinstall over your PecoFence config.
- The desktop bridge deliberately restores ordinary icons when fences are not verifiable. Multi-layout/tab scenarios or unsupported displays may show loose icons.

## Files in the package

- Enhanced/: new portable PecoFence executable, CLI, watchdog, shell helper, menu DLL, WebView2 loader, two portable/WinRust markers and licenses. Config is created locally only when launched.
- WinRust/: version-specific patched rust-explorer.exe and license notices; no other components.
- release-tools/ and menu-integration/: transparent, reviewable PowerShell/VBS scripts.
- release-manifest.json and SHA256SUMS.txt: versions, commit and binary hashes.
- Setup.cmd / Open-Settings.cmd: interactive entry points.

No user layout, shortcuts, paths, credentials, user configuration, or locally installed proprietary data is included. See [the public repository](https://github.com/Jasper0324/PecoFence-WinRust) for the source and two upstream patch baselines.
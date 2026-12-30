# Build and integration guide

[Project README](../../README.md) · Windows x64 · PecoFence 0.5.7 + WinRust 0.9.1

## 1. Build the modified PecoFence in a fresh checkout

Install Rust stable with the x86_64-pc-windows-msvc target, Visual Studio Build Tools (MSVC, Windows SDK), and WebView2 Runtime. Open an x64 Developer PowerShell from Visual Studio and change to the repository root.

~~~powershell
cargo build --release --locked -p pecofence -p pecofence-watchdog -p pecofence-shell
cargo build --release --locked -p pecofence-cli -p pecofence-menu
~~~

Create a new, empty portable output directory (do not use one containing an existing configuration):

~~~powershell
New-Item -ItemType Directory Enhanced
Copy-Item target/release/pecofence.exe,target/release/pecofence-watchdog.exe,target/release/pecofence-shell.exe,target/release/pecofence-cli.exe,target/release/pecofence_menu.dll Enhanced
Copy-Item third_party/webview2/WebView2Loader.x64.dll Enhanced/WebView2Loader.dll
Copy-Item LICENSE,NOTICE Enhanced
Copy-Item third_party/webview2/LICENSE.txt Enhanced/LICENSE-WebView2Loader.txt
New-Item -ItemType File Enhanced/.portable,Enhanced/.winrust
python scripts/write-license-notices.py Enhanced/THIRD-PARTY-LICENSES.txt
~~~

The empty .portable marker keeps settings in the portable config directory. The .winrust marker enables this edition's compatibility mode and named instance (winrust-enhanced). Double-clicking a shortcut configured with --open-settings opens the settings UI, even when the app is running. An autostart entry using --portable stays quiet if another instance already exists. Do not run official auto-update over the modified binaries.

Stop any other PecoFence instance normally before first launch. Back up your existing config directory before restoring a layout. This distribution intentionally contains no user's configuration.

## 2. Build the matching modified WinRust desktop component

Follow the [WinRust companion guide](../../compatibility/winrust-v0.9.1/README.md). Its desktop patch targets the exact official v0.9.1 commit and introduces no dependency on customized Oxid. Use a separate clean WinRust checkout; build only the relevant component, and keep official binaries as backups. Do not blindly overwrite a different version or restart the shell during an important task.

## 3. Configure and optionally register the menu

Once the portable PecoFence has created config/config.json, create the bridge marker pointing to that actual absolute path (see companion guide). The normal configuration retains native icons and suppresses the inbox's duplicated desktop icon view; qualified, live fences alone claim native desktop icons. Optional menu integration requires the Enhanced/ and menu-integration/ directories beside one another. Use the script's Register action to add its right-click item, and Unregister to roll it back. The Windows installer and portable ZIP are available under Releases.

## 4. Test and rollback

Check that desktop icons remain accessible when PecoFence is not running; add a temporary shortcut to an ordinary fence and verify it is no longer duplicated; exit PecoFence normally and check icons reappear. Check docking, drag and resize in a noncritical test layout. Back up real desktop files and settings before changing the shell. If the new component is not working, restore the original matching WinRust binary and restart Windows if needed. Removing the bridge marker disables PecoFence claims on native desktop icons.

The source snapshot was made from the two pinned upstream versions; official future versions need a fresh port and compatibility testing. No guarantee is made for all machines or configurations.
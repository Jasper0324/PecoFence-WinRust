# WinRust v0.9.1 companion desktop patch

Upstream: [HuhDept/WinRust](https://github.com/HuhDept/WinRust), v0.9.1, commit 4ff03850167daf2408a3c9e5fb5c513812ba3102. Upstream authors HuhDept, Lemxy and contributors retain their copyrights; MIT / Apache-2.0 notices are included. This patch marks modifications as a diff against the upstream source. It does not contain personal Oxid modifications.

## Apply in a separate source checkout

~~~powershell
git clone --branch v0.9.1 --depth 1 https://github.com/HuhDept/WinRust.git WinRust-peco
cd WinRust-peco
git rev-parse HEAD
git apply --check "absolute-path-to/pecofence-desktop.patch"
git apply "absolute-path-to/pecofence-desktop.patch"
cargo build --release --locked -p rust-explorer
cargo test --release --locked -p rust-explorer desk::
~~~

Confirm the commit matches the pinned version. Compile in a Developer PowerShell, test in an isolated environment, and back up the original installed rust-explorer.exe and settings before replacing it. The change replaces a Windows desktop shell component; never overwrite a running shell or use the v0.9.1 binary on a different version without porting the patch. Restart Windows if needed. Other WinRust components do not need to be replaced.

## Configure the bridge

Run the modified portable PecoFence once to create config/config.json. Point the marker at the actual file:

~~~powershell
$config = (Resolve-Path "path-to-your-Enhanced/config/config.json").Path
$dir = Join-Path $env:APPDATA "rust-explorer"
New-Item -ItemType Directory -Force $dir | Out-Null
[IO.File]::WriteAllText((Join-Path $dir "pecofence-config.txt"), $config, [Text.UTF8Encoding]::new($false))
~~~

The PecoFence settings must include hideRealIcons=false and hideInboxWhenIconsShown=true. The bridge only recognizes unambiguous, responsive, visible ordinary virtual desktop fences in a single layout without grouped tabs. It restores native icons on exit, uncertainty, unavailable configuration, or unresponsive fences; it does not delete desktop files. Multi-layout or inconsistent window states intentionally fail open.

Optional menu integration: preserve the Enhanced/ and menu-integration/ directories next to each other. Run menu-integration/Manage-WinRustMenu.ps1 -Action Register in PowerShell to register the custom right-click item; -Action Unregister rolls it back. To hide the native new storage grid entry, write 1 to %APPDATA%/rust-explorer/hide-native-fence-menu; remove the file or set it to 0 to restore that option. Only the patched version understands this marker.

The official update channel does not know about this custom patch. Port and test against newer versions before applying them. The source and the direct diff are provided for review; never use a stale binary with a mismatched shell.
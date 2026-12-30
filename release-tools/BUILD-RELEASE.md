# Release build notes

The public package is generated from the PecoFence source commit 10525ba83c62e620784bf84e1c021271347191e7 and the companion WinRust v0.9.1 patch in compatibility/winrust-v0.9.1/. Use a neutral, account-independent Cargo target path for QuickJS C source paths. The release includes only the patched desktop component from WinRust.

Build in an x64 Developer PowerShell as described in docs/winrust/BUILD.md. For a public binary release, retain the upstream static CRT flag, set CARGO_PROFILE_RELEASE_DEBUG=0, strip debugging information, and pass Rust --remap-path-prefix options mapping all local account/workspace and Cargo registry paths to generic build paths. QuickJS also compiles C source with MSVC, which may embed __FILE__ paths. Pass /experimental:deterministic and /pathmap:LOCAL_BUILD_ROOT=GENERIC_BUILD_ROOT through the C compiler flags; verify the mapping in a small C fixture first. Retain assertions rather than disabling them. Check each generated EXE/DLL for local usernames, machine-specific source paths or credentials in both ASCII and UTF-16 before distribution. Do not upload PDBs or target directories.

Package the Enhanced/ binaries and licensed loader, compatibility-bridge/rust-explorer.exe from the matching independent checkout, official license notices, this directory's Setup.ps1 and Bridge.ps1, and the optional menu-integration scripts. Copy Setup.cmd to the package root. Include QUICK-START.md and its translated guides, the release manifest with stock and patched executable SHA-256 values, per-file SHA-256 checksum manifest, and a separate ZIP checksum. Never copy the running portable application's config, snapshots, plugins, personal shortcuts, settings, logs or history.

The installer is opt-in: the user selects an action, reviews administrator approval, and confirms the exact file swap. It refuses unexpected versions and hashes, uses the official backup for restoration, and does not automatically restart Windows or modify security policy. Tests should cover install/restore using a temporary fixture and the verified stock binary, not a live shell.

## Optional Windows EXE installer

The separately downloadable installer uses the same verified r3 public binaries, with current multilingual documentation. It is a per-user Inno Setup installation with its own product identity, Start menu shortcuts and a Windows Installed apps entry. It intentionally retains the isolated portable-style configuration (`Enhanced/config/`) so the WinRust bridge can use the same safe layout. The installer does not install WinRust, start a competing instance silently, or change the desktop shell without a separate user-confirmed action.

Obtain the exact published r3 ZIP and the official pinned Inno Setup 7.1.0 compiler from packaging/inno/toolchain.json. Verify the compiler hash, then run:

~~~powershell
.\release-tools\Build-Installer.ps1 -PortableZip PATH_TO_R2_ZIP -Iscc PATH_TO_ISCC_EXE -OutputDir OUTPUT_DIRECTORY
~~~

The build verifies the ZIP and every file, refreshes four localized guides, and compiles the explicit file allowlist. Run again with `-TestIdentity` to produce a distinct isolated test installer; **never distribute the test executable**. Test in an empty fixture directory and exercise the uninstaller without launching PecoFence or touching the actual WinRust shell. Check the installed payload hashes, app registration, retained synthetic config, and exact removal of installer-owned files. The installer refuses unrelated nonempty folders and refuses to uninstall an active owned bridge/menu or a running installed instance. Always disconnect, unregister and (if appropriate) restore official WinRust via Setup.cmd before uninstalling.

The Inno Setup engine is used for this free noncommercial release. Upstream authors and license notices are retained.

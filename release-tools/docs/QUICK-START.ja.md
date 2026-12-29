# PecoFence-WinRust — クイックスタート

[English](../QUICK-START.md) | [简体中文](QUICK-START.zh-CN.md) | [繁體中文](QUICK-START.zh-TW.md) | 日本語

原作者：[DayuanJiang](https://github.com/DayuanJiang) 氏と [PecoFence](https://github.com/DayuanJiang/PecoFence) の貢献者。WinRust は [HuhDept](https://github.com/HuhDept/WinRust)、Lemxy と貢献者によるものです。PecoFence v0.5.7 と WinRust v0.9.1 を基にした非公式改変版です。

## ダウンロードとインストール

**[PecoFence-WinRust Windows x64 ポータブル版](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r2/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r2-x64.zip)** · [リリースノートと SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r2)

**[公式 WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) を別途インストールしてください。** WinRust 本体やインストーラーは同梱しません。PecoFence、バージョン専用の必要なデスクトップ互換コンポーネント（`rust-explorer.exe`）、導入・復元スクリプトのみです。アイコン重複の防止とフェンス終了時のアイコン復元には、このコンポーネントが必要です。

### エディションの選択

- **[インストーラー EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r2/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r2-x64-setup.exe)**：通常の Windows インストールを希望する場合におすすめです。`SHA256SUMS-installer.txt` を確認し、ウィザードで新しい空のフォルダー（既定は `%LOCALAPPDATA%\Programs\PecoFence-WinRust`）を選択します。デスクトップショートカットは任意です。インストール済みアプリに登録し、スタートメニューにショートカットを作成します。WinRust 本体やシェルの置き換えは自動で行いません。
- **ポータブル ZIP**（上記リンク）：恒久的なフォルダーに展開するだけで、Windows アプリ一覧への登録はありません。

両版の機能は同じです。設定はそれぞれの `Enhanced/config/` に保存されます。切り替え前にレイアウトをバックアップし、旧版 PecoFence を終了して互換連携とメニュー登録を解除してください。設定は自動移行しません。

**インストーラー EXE 版の手順：** 先に公式 WinRust v0.9.1 を導入し、置き換えデスクトップを有効にします（下記手順 1）。レイアウトをバックアップし、他の PecoFence を終了してください。EXE ウィザードを実行します（ZIP の取得は不要）。完了後、互換性の設定を開くか、スタートメニュー **PecoFence-WinRust → WinRust 互換性の設定** を使用します。**1** で状態を確認し、**2** でパッチを導入、管理者権限と変更を承認します。成功後、管理者 PowerShell ウィンドウを閉じ、Windows を再起動します。再起動後に手順 4（**3 → デスクトップアイコンの設定 → 終了 → 4 → 再起動**）を実施し、任意で手順 5（**5**）を行ってください。

**アンインストール：** 互換性の設定で 6 を選択して連携解除し、PecoFence を通常終了、メニュー登録済みなら 8 を選択します。パッチ不要の場合は 7 で公式 WinRust を復元し再起動してください。その後、Windows 設定 → アプリ → インストール済みアプリ → PecoFence-WinRust → アンインストールを実行します。実行中、または自身の連携やメニューが残っている場合は拒否します。設定とユーザーファイルは保持し、WinRust シェルは勝手に上書きしません。

### インストール手順（ビルド不要）

1. [公式 WinRust v0.9.1 リリース](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) から `WinRust.exe` を取得し、WinRust の置き換えデスクトップを有効にして導入します（Windows 標準デスクトップモードではありません）。Windows 11 x64、既定のインストール先、WebView2 Runtime が必要です。
2. 上記 PecoFence ZIP をダウンロードし、リリースの SHA-256 を確認して、恒久的なフォルダーに展開してください。既存のデスクトップファイルとレイアウトをバックアップし、他の PecoFence を通常終了します。
3. 通常のユーザー権限で `Setup.cmd` を開き、**1 — Check status** を選択します。公式 v0.9.1 と確認できたら **2 — Install** を選択し、管理者権限と変更を承認してから、ご自身で Windows を再起動してください。
4. 再起動後、`Open-Settings.cmd`（または **3**）を実行します。一般設定の Windows デスクトップアイコンを **表示し、「デスクトップ」フェンスは表示しない** に設定し、全体のアイコン非表示は選択しないでください。一度通常終了し設定を保存後、**4 — Connect** を選択して、`Open-Settings.cmd` を再度起動します。
5. 任意：**5** を選択し、WinRust デスクトップの右クリックメニューに PecoFence を追加できます。

### 日常の使い方

- **フェンスの作成：** デスクトップの空白を右クリックして登録した PecoFence 項目を選ぶか、一般設定で矩形ドラッグ時の新規フェンスボタンを有効にし、左ドラッグで範囲を指定します。
- **整理：** デスクトップのショートカットやファイルを通常フェンスへドラッグし、外へドラッグすると分類を解除できます。まずテスト用ショートカットで確認してください。元のファイルは削除しません。
- **カスタマイズ：** フェンスを右クリック、または設定のフェンスページで名前、タイトルと項目のフォント・色、不透明度、テーマ、項目数の表示を調整します。
- **ドッキングとサイズ：** 上端ドッキングを有効にすると、タイトルにマウスを置いて展開できます。行・列単位のサイズスナップも有効にできます。
- **自動起動：** 一般設定の Windows と同時起動を有効にします。設定を再度開くには `Open-Settings.cmd` を使用してください。公式アップデーターで改変版を上書きしないでください。

### 復元とトラブルシューティング

Setup の **6 — Disconnect** で連携を解除し、PecoFence を通常終了します。メニュー登録済みの場合は **8** を選択し、**7 — Restore** で公式 WinRust コンポーネントを復元して再起動します。バージョンやハッシュが一致しない場合は中止してください。正常に連携されている場合、PecoFence 終了時に通常のデスクトップアイコンが戻ります。重複を解消するためにデスクトップファイルを削除しないでください。


互換コンポーネントは公式署名がなく、デスクトップシェルに変更を加えます。作業を保存し、ソースを確認してから導入してください。WinRust 更新時には対応パッチが必要です。実際の Windows 11 と隔離環境での置換・復元テストは実施済みですが、すべての新規導入環境では未検証です。

## コマンドラインによる代替手順

デスクトップアイコンの設定が見つからない場合、PecoFence の実行中に展開先で PowerShell を開きます。

~~~powershell
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideRealIcons false
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideInboxWhenIconsShown true
~~~

PowerShell の実行ポリシーにより Setup.cmd が制限されている場合は、スクリプトを確認し、環境で許可されたポリシーに従ってください。本パッケージはポリシーを変更しません。Enhanced の .portable、.winrust、ローカル生成の config および公式版バックアップを保持してください。

[GitHub](https://github.com/Jasper0324/PecoFence-WinRust) · [Source / Build](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/docs/winrust/BUILD.md)

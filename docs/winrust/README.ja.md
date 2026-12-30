# PecoFence-WinRust

**WinRust の置き換えデスクトップシェル向け、非公式の PecoFence 互換・拡張版。**

[English](../../README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | 日本語

> **原作者：[DayuanJiang](https://github.com/DayuanJiang) 氏（[PecoFence](https://github.com/DayuanJiang/PecoFence) の開発者）および原プロジェクトの貢献者の皆様。**
>
> Apache-2.0 ライセンスの PecoFence v0.5.7 を基にした独立した改変版です。付属パッチは [WinRust](https://github.com/HuhDept/WinRust) v0.9.1 を対象としています。HuhDept、Lemxy、および WinRust の貢献者の皆様にも感謝します。本プロジェクトは両上流プロジェクトの公式製品・リリース・推奨・署名版ではありません。

**[Windows x64 · EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)** · [ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip) · [SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/SHA256SUMS.txt)

## 公式 PecoFence v0.5.7 からの変更点

**WinRust のデスクトップ置き換えモード向けに調整した整理ツールです。** ファイルやショートカットをフェンスにまとめ、壁紙、未分類のアイコン、デスクトップメニューは引き続き WinRust が管理します。

- **デスクトップとの連携**　`rust-explorer.exe` が作成した `rs-desktop` ウィンドウを認識します。アイコン全体の表示は WinRust に任せ、右クリックメニューにフェンス作成コマンドを追加できます。
- **重複表示の抑制**　同名のフェンスがなく、通常のフェンスが表示されて応答している間だけ、対応するデスクトップアイコンを隠します。終了すると元に戻ります。複数のレイアウト、グループ化したタブ、同名のフェンスでは重複が残ることがあります。
- **画面上端への固定**　ポインターの動きに合わせて展開と折りたたみを途中で反転できます。既存のグリッド吸着に加え、端でのサイズ変更とマウスの判定範囲を調整しました。
- **外観**　タイトル専用のフォントと背景色、システムのアクセントカラー、折りたたみ時の暗さを設定できます。矢印を残して件数だけを隠せます。ガラスの光沢とライブ壁紙の処理も調整しました。
- **設定の分離**　専用の `winrust-enhanced` インスタンスとローカル設定を使います。r3 の初期設定では未分類アイコンを表示し、重複する「デスクトップ」フェンスと上流版の更新確認を無効にします。既存の設定は維持されます。

**WinRust 原作者** [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust 公式リポジトリ](https://github.com/HuhDept/WinRust) · メンテナーと貢献者の皆様にも感謝します。

## ダウンロードとインストール

公式 WinRust インストーラーで **topbar**、続いて **rust-explorer** を導入します。ファイルマネージャー単体ではデスクトップは切り替わりません。

**[PecoFence-WinRust Windows x64 ポータブル版](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip)** · [リリースノートと SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r3)

**[公式 WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) を別途インストールしてください。** WinRust 本体やインストーラーは同梱しません。PecoFence、バージョン専用の必要なデスクトップ互換コンポーネント（`rust-explorer.exe`）、導入・復元スクリプトのみです。アイコン重複の防止とフェンス終了時のアイコン復元には、このコンポーネントが必要です。

**導入前にデスクトップモードを確認してください。** WinRust で Replace Explorer を有効、Native Desktop を無効にしてサインインし直します。**1** で `ReplaceExplorer=True`、`NativeDesktop=False`、`official v0.9.1` を確認します。不明なビルドでは中止してください。インストーラーは未署名です。PowerShell でダウンロードしたファイルのハッシュを計算し、リリースの検証ファイルと照合してください。

~~~powershell
Get-FileHash -Path '.\PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64*' -Algorithm SHA256 | Format-List Path,Hash
~~~

セットアップは起動した PowerShell プロセスに限り RemoteSigned を使います。ZIP がブロックされた場合、検証と内容確認の後で ZIP のプロパティからブロックを解除し、再度展開します。管理端末では組織のポリシーに従ってください。

r3 の初回起動時は必要なアイコン設定が適用済みです。設定を確認してください。 最初のテストでは単一レイアウトで名前が重複しない通常のフェンスを使ってください。

### エディションの選択

- **[インストーラー EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)**：通常の Windows インストールを希望する場合におすすめです。`SHA256SUMS.txt` を確認し、ウィザードで新しい空のフォルダー（既定は `%LOCALAPPDATA%\Programs\PecoFence-WinRust`）を選択します。デスクトップショートカットは任意です。インストール済みアプリに登録し、スタートメニューにショートカットを作成します。WinRust 本体やシェルの置き換えは自動で行いません。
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

[詳しいクイックスタート](../../release-tools/docs/QUICK-START.ja.md) · [ソースからビルド](BUILD.md)

## ビルドと使用方法

1. Windows 11 x64、Rust stable MSVC（最低バージョンは Cargo.toml 参照）、Visual Studio Build Tools の C++ デスクトップ開発ワークロード、Windows SDK、および Microsoft Edge WebView2 Runtime を準備してください。
2. [ビルド・統合手順](BUILD.md) に従ってポータブル版をビルドし、実行ファイルの横に .portable と .winrust のマーカーファイルを残してください。
3. 別の公式 WinRust ソース作業ディレクトリで [対応するデスクトップパッチ](../../compatibility/winrust-v0.9.1/README.md) を適用し、同じバージョンの rust-explorer をコンパイルしてテストしてから、置き換えを検討します。
4. 手順に従い、ブリッジマーカーがポータブル版の設定ファイルを指すようにします。ショートカットの --open-settings は実行中の設定ウィンドウを開き、--portable は自動起動用です。

個人設定、非公開パス、実行ログ、ビルド生成ディレクトリは公開しません。上流で許諾されている WebView2 loader はビルド依存ファイルとしてライセンス付きで保持します。

## 対応バージョンと制限

PecoFence v0.5.7 の基準コミット：7301651a6743ce260c88de71e6aef68f2ec4e873。WinRust v0.9.1 の基準コミット：4ff03850167daf2408a3c9e5fb5c513812ba3102。

この組み合わせは Windows 11 PC で実際に使用しましたが、すべての Windows バージョン、マルチモニター、仮想デスクトップ、GPU ドライバー、壁紙エンジンでは未検証です。フェンスを確実に識別できない場合は安全を優先して通常アイコンを表示します。導入前にバックアップとテストを行い、新しい版へ古いパッチをそのまま適用しないでください。公式アップデートで改変実行ファイルが上書きされることがあるため、その際はパッチを移植・再ビルド・検証してください。

## ファイルとライセンス

- crates/、ui/、locales/、vendor/：ソースコードと依存関係。
- patches/pecofence-v0.5.7-winrust.patch：PecoFence の基準版に対する変更。
- compatibility/winrust-v0.9.1/：WinRust の対応パッチ、導入説明、ライセンス。
- menu-integration/：任意のデスクトップメニュー登録・ロールバック用スクリプト。
- [変更記録](../../MODIFICATIONS.md)、[Apache-2.0](../../LICENSE)、[NOTICE](../../NOTICE)、[上流 README](../../README.upstream.md)。

PecoFence 原作者 DayuanJiang 氏と貢献者は著作権を保持し、本版の変更は Apache-2.0 に従います。WinRust パッチには HuhDept、Lemxy と貢献者の MIT / Apache-2.0 ライセンスと帰属表示を保持しています。第三者のコンポーネントはそれぞれのライセンスに従います。両上流プロジェクトの公式推奨を意味しません。本改変版の問題は上流の公式 Issue と区別してください。

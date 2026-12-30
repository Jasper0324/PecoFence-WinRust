# PecoFence-WinRust

**WinRust の置き換えデスクトップシェル向け、非公式の PecoFence 互換・拡張版。**

[English](../../README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | 日本語

> **原作者と謝辞**
>
> - **PecoFence v0.5.7** · 原作者 [DayuanJiang](https://github.com/DayuanJiang) · [DayuanJiang/PecoFence](https://github.com/DayuanJiang/PecoFence)
> - **WinRust v0.9.1** · 原作者 [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust](https://github.com/HuhDept/WinRust)
>
> DayuanJiang 氏、Lemxy 氏、HuhDept チーム、両プロジェクトの貢献者の皆様に感謝します。
>
> Apache-2.0 ライセンスの PecoFence v0.5.7 を基にした独立した改変版です。本プロジェクトは両上流プロジェクトの公式製品・リリース・推奨・署名版ではありません。

## 公式 PecoFence v0.5.7 からの変更点

**WinRust のデスクトップ置き換えモード向けに調整した整理ツールです。** ファイルやショートカットをフェンスにまとめ、壁紙、未分類のアイコン、デスクトップメニューは引き続き WinRust が管理します。

- **デスクトップとの連携**　`rust-explorer.exe` が作成した `rs-desktop` ウィンドウを認識します。アイコン全体の表示は WinRust に任せ、右クリックメニューにフェンス作成コマンドを追加できます。
- **重複表示の抑制**　同名のフェンスがなく、通常のフェンスが表示されて応答している間だけ、対応するデスクトップアイコンを隠します。終了すると元に戻ります。複数のレイアウト、グループ化したタブ、同名のフェンスでは重複が残ることがあります。
- **画面上端への固定**　ポインターの動きに合わせて展開と折りたたみを途中で反転できます。既存のグリッド吸着に加え、端でのサイズ変更とマウスの判定範囲を調整しました。
- **外観**　タイトル専用のフォントと背景色、システムのアクセントカラー、折りたたみ時の暗さを設定できます。矢印を残して件数だけを隠せます。ガラスの光沢とライブ壁紙の処理も調整しました。
- **設定の分離**　専用の `winrust-enhanced` インスタンスとローカル設定を使います。r4 の初期設定では未分類アイコンを表示し、重複する「デスクトップ」フェンスと上流版の更新確認を無効にします。既存の設定は維持されます。

## ダウンロードとインストール

**[Windows 11 x64 インストーラーをダウンロード（EXE）](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64-setup.exe)**

**[WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) の「エクスプローラーの置き換え」が必要です。** Windows 標準のエクスプローラーを WinRust の `rust-explorer` に置き換え、デスクトップを管理させます。すでに置き換え済みなら、そのまま PecoFence を導入してください。

インストーラーは未署名です。SHA-256 を照合し、レイアウトをバックアップして、ほかの PecoFence を終了してください。

1. **インストーラーを実行します。** 空のフォルダーを選び、完了後に「WinRust 互換性の設定」を開きます。
2. **デスクトップを確認します。** 互換性ツールで `1` を入力し、`official v0.9.1`、`ReplaceExplorer=True`、`NativeDesktop=False` のすべてが表示される場合のみ続行します。
3. **互換コンポーネントを導入します。** `2` を入力して管理者権限と置き換えを承認します。成功したら管理者ウィンドウを閉じ、Windows を再起動します。
4. **PecoFence を接続します。** スタートから「WinRust 互換性の設定」を開き直します。`3` で設定を開き、アイコン設定は既定のまま PecoFence を通常終了します。ツールで `4` を選んで接続を確認し、`3` で起動します。

任意で `5` を選ぶと、WinRust デスクトップの右クリックメニューに「PecoFence フェンスを作成」が追加されます。

<details>
<summary>WinRust を初めて導入する場合・デスクトップモードを確認する場合</summary>

WinRust 公式インストーラーで **「エクスプローラーの置き換え」** を選び、画面の案内に従ってください。必要なタスクバーも自動で選択されます。「ファイル マネージャー」だけでは Windows 標準のデスクトップが残ります。

既定の場所にインストールし、Native Desktop を無効にしてサインインし直します。PecoFence の設定画面には WebView2 ランタイムが必要です。

不明なビルドや独自に変更したデスクトップは上書きしないでください。付属の WinRust コンポーネントは公式 v0.9.1 向けに変更した `rust-explorer.exe` のみです。WinRust の更新後は互換性を再確認してください。

</details>

<details>
<summary>SHA-256 の照合方法</summary>

ダウンロード先で PowerShell を開き、次のコマンドを実行します。[SHA256SUMS.txt](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/SHA256SUMS.txt) の同じファイル名の欄とハッシュ全体を照合してください。一致しなければ実行を中止します。

~~~powershell
Get-FileHash .\PecoFence-WinRust-*-x64* -Algorithm SHA256 |
    Format-List Path, Hash
~~~

</details>

<details>
<summary>ポータブル版 ZIP を使う場合</summary>

[ポータブル版 ZIP をダウンロード](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64.zip)して常用するフォルダーに展開します。一般ユーザーとして `Setup.cmd` をダブルクリックし、上の手順 2 から進めてください。再起動後の手順 4 ではスタートメニューの代わりに `Setup.cmd` を開きます。

各版の設定はそれぞれの `Enhanced/config/` に保存され、自動移行されません。切り替え前にバックアップを取り、旧版の接続とメニュー登録を解除します。スクリプトがブロックされた場合はファイルを検証し、端末の PowerShell 実行ポリシーに従ってください。

</details>

### 日常の使い方

- **フェンスの作成：** デスクトップの空白を右クリックして登録した PecoFence 項目を選ぶか、一般設定で矩形ドラッグ時の新規フェンスボタンを有効にし、左ドラッグで範囲を指定します。
- **整理：** デスクトップのショートカットやファイルを通常フェンスへドラッグし、外へドラッグすると分類を解除できます。まずテスト用ショートカットで確認してください。元のファイルは削除しません。
- **カスタマイズ：** フェンスを右クリック、または設定のフェンスページで名前、タイトルと項目のフォント・色、不透明度、テーマ、項目数の表示を調整します。
- **ドッキングとサイズ：** 上端ドッキングを有効にすると、タイトルにマウスを置いて展開できます。行・列単位のサイズスナップも有効にできます。
- **自動起動：** 一般設定の Windows と同時起動を有効にします。設定を再度開くには `Open-Settings.cmd` を使用してください。公式アップデーターで改変版を上書きしないでください。

### 復元とトラブルシューティング

Setup の **6 — Disconnect** で連携を解除し、PecoFence を通常終了します。メニュー登録済みの場合は **8** を選択し、**7 — Restore** で公式 WinRust コンポーネントを復元して再起動します。バージョンやハッシュが一致しない場合は中止してください。正常に連携されている場合、PecoFence 終了時に通常のデスクトップアイコンが戻ります。重複を解消するためにデスクトップファイルを削除しないでください。

インストール版は Windows の設定 → アプリ → インストールされているアプリから削除できます。ローカル設定は残ります。ポータブル版は設定をバックアップしてから展開先を削除してください。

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

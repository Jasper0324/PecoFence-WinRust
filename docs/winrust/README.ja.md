# PecoFence-WinRust

**WinRust の置き換えデスクトップシェル向け、非公式の PecoFence 互換・拡張版。**

[English](../../README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | 日本語

> **原作者：[DayuanJiang](https://github.com/DayuanJiang) 氏（[PecoFence](https://github.com/DayuanJiang/PecoFence) の開発者）および原プロジェクトの貢献者の皆様。**
>
> Apache-2.0 ライセンスの PecoFence v0.5.7 を基にした独立した改変版です。付属パッチは [WinRust](https://github.com/HuhDept/WinRust) v0.9.1 を対象としています。HuhDept、Lemxy、および WinRust の貢献者の皆様にも感謝します。本プロジェクトは両上流プロジェクトの公式製品・リリース・推奨・署名版ではありません。

## ビルド不要の統合パッケージ

**[Windows x64 統合 ZIP をダウンロード](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r1/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r1-x64.zip)** · [リリースノートと SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r1)

ポータブル PecoFence、WinRust v0.9.1 用デスクトップコンポーネント、バージョンとハッシュを検証する対話式 Setup.cmd、インストール・復元スクリプトが含まれます。ビルドは不要です。公式署名はなく、検証済みの公式 WinRust v0.9.1 デスクトップ実行ファイルのみ対応します。[クイックスタート](../../release-tools/docs/QUICK-START.ja.md) を読み、チェックサムを確認し作業を保存してから使用してください。

## プロジェクトの目的

WinRust が Windows のデスクトップシェルを置き換えると、PecoFence が使用するデスクトップアイコンのホストが変わり、フェンスを正しく表示できない場合があります。本版では Windows 標準 Explorer のデスクトップに戻さず、WinRust の置き換えデスクトップを維持することを目指しています。

**2 つのコンポーネントが必要です。** 本リポジトリの改変 PecoFence と、WinRust 用のデスクトップパッチを組み合わせてください。PecoFence だけをビルドしても、未改変の WinRust におけるアイコンの重複は解消されません。

## 主な機能

- WinRust のデスクトップへのアンカーと、オプションのデスクトップ右クリックメニュー統合。
- フェンスの自動折りたたみとホバー展開の改善、画面上端へのドッキング、アイコンセル単位のサイズスナップ。
- タイトルと項目名それぞれのフォント、色、サイズ、項目数の表示切り替え、不透明度、システムアクセントカラー。
- 折りたたみ時のタイトル領域の暗さ調整、Liquid Glass 表現の改善と、互換性のある環境での動く壁紙への対応。
- WinRust 用パッチ：正常に動作し、表示され、応答している通常フェンスが管理するアイコンのみ非表示にします。フェンスの終了や確認不能時は通常のデスクトップアイコンを復元し、厳密なグリッドによって重なりを防止します。
- 実際のデスクトップファイルは削除せず、無関係な Oxid の改変は含みません。

## ビルドと使用方法

1. Windows 11 x64、Rust stable MSVC（最低バージョンは Cargo.toml 参照）、Visual Studio Build Tools の C++ デスクトップ開発ワークロード、Windows SDK、および Microsoft Edge WebView2 Runtime を準備してください。
2. [ビルド・統合手順](BUILD.md) に従ってポータブル版をビルドし、実行ファイルの横に .portable と .winrust のマーカーファイルを残してください。
3. 別の公式 WinRust ソース作業ディレクトリで [対応するデスクトップパッチ](../../compatibility/winrust-v0.9.1/README.md) を適用し、同じバージョンの rust-explorer をコンパイルしてテストしてから、置き換えを検討します。
4. 手順に従い、ブリッジマーカーがポータブル版の設定ファイルを指すようにします。ショートカットの --open-settings は実行中の設定ウィンドウを開き、--portable は自動起動用です。

インストーラー、個人設定、非公開パス、実行ログ、ビルド生成ディレクトリは公開しません。上流で許諾されている WebView2 loader はビルド依存ファイルとしてライセンス付きで保持します。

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
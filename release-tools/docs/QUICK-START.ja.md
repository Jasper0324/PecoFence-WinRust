# PecoFence-WinRust 統合パッケージ クイックスタート

[English](../QUICK-START.md) | [简体中文](QUICK-START.zh-CN.md) | [繁體中文](QUICK-START.zh-TW.md) | 日本語

**非公式版：** PecoFence v0.5.7 + WinRust v0.9.1 x64、パッケージ r1。

原作者は [DayuanJiang](https://github.com/DayuanJiang) 氏と PecoFence 貢献者の皆様です。WinRust は [HuhDept/WinRust](https://github.com/HuhDept/WinRust)、Lemxy および貢献者の皆様に帰属します。上流と第三者のライセンス表示を保持しています。公式リリースや公式署名版ではありません。

## 使用前

Windows 11 x64、既定の場所にインストールされた未改変の WinRust v0.9.1 の置き換えデスクトップコンポーネント、WebView2 Runtime が必要です。他のバージョン・改変版には対応しません。バージョンやハッシュが一致しない場合、上書きを拒否します。作業を保存し、他の PecoFence を正常終了してレイアウトをバックアップしてください。ZIP の SHA-256 を SHA256SUMS.txt と照合し、固定したフォルダーに展開してください。改変された実行ファイルは公式署名なしです。ソースを確認し、信頼できる場合のみ使用してください。公式アップデートで改変実行ファイルを直接上書きしないでください。

## クイックセットアップ（コンパイラ不要）

1. Setup.cmd を通常のユーザー権限で開き、1 で状態を確認します。
2. 2 を選択して対応する WinRust デスクトップパッチを導入し、管理者権限と変更内容の確認に同意します。バージョン・ハッシュを確認して原版を保存します。完了したら作業を保存し、**ご自身で Windows を再起動**してください。自動再起動やシェルの強制終了は行いません。
3. 再起動後、3 または Open-Settings.cmd でポータブル PecoFence を起動し、Enhanced/config/ の設定を作成します。.portable と .winrust を削除しないでください。
4. 一般ユーザー権限で 4 を選択し、このポータブル設定をブリッジに接続します。設定の変更が必要な場合、hideRealIcons=false、hideInboxWhenIconsShown=true に設定してください。起動中は次の CLI でも変更できます。
~~~powershell
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideRealIcons false
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideInboxWhenIconsShown true
~~~
5. 必要に応じて 5 からデスクトップ右クリックメニューを登録し、フェンスを作成します。

PowerShell の実行ポリシーによりスクリプトが制限される場合は、内容を確認のうえ、組織の許可された運用ポリシーに従ってください。このパッケージは実行ポリシーを変更・回避しません。

## 復元とトラブルシューティング

6 でこのポータブル版のブリッジを切断し、PecoFence を正常終了してください。メニューを登録した場合は 8 で解除します。7 で検証済み公式 WinRust 実行ファイルを復元し、ご自身で再起動してください。バージョンやハッシュが一致しない場合は拒否します。実際のデスクトップファイルを削除したり、既存の設定を上書きしたりしないでください。

## 内容

Enhanced/ はポータブル版 PecoFence、WinRust/ は指定バージョン用のデスクトップパッチ、release-tools/ と menu-integration/ は確認可能なスクリプト、release-manifest.json と SHA256SUMS.txt はバージョンとハッシュです。個人のレイアウト、ショートカット、非公開パス、認証情報、利用履歴は含まれません。ソースコードは [公開リポジトリ](https://github.com/Jasper0324/PecoFence-WinRust) にあります。
# PecoFence-WinRust 整合包快速使用指南

[English](../QUICK-START.md) | [简体中文](QUICK-START.zh-CN.md) | 繁體中文 | [日本語](QUICK-START.ja.md)

**非官方版本：** PecoFence v0.5.7 + WinRust v0.9.1 x64，發行包 r1。

原作者：[DayuanJiang](https://github.com/DayuanJiang) 與 PecoFence 貢獻者；配套 WinRust 來源為 [HuhDept/WinRust](https://github.com/HuhDept/WinRust)、Lemxy 及貢獻者。保留上游和第三方授權及署名。本包並非上游官方簽署的發行版。

## 使用前

僅支援 Windows 11 x64、預設安裝位置的原版 WinRust v0.9.1 替換桌面元件，並需要 WebView2 Runtime。若已有其他改版或其他版本，腳本會因版本或雜湊值不符而拒絕覆寫。請先儲存工作，正常結束其他 PecoFence 執行個體及備份版面配置。比對下載 ZIP 的 SHA-256 與 SHA256SUMS.txt，再解壓至固定目錄。客製執行檔並非官方簽章；請先檢閱原始碼，僅在信任時使用。不要用官方更新直接覆蓋客製化程式。

## 快速安裝（無須編譯）

1. 正常開啟 Setup.cmd，選擇 1 檢查目前版本及檔案狀態。
2. 選擇 2 安裝配套 WinRust 桌面補丁，確認管理員授權與變更。腳本驗證版本和雜湊、保留原版；完成後儲存工作並**自行重新啟動 Windows**。不會自動關閉桌面或強制重啟。
3. 重啟後選擇 3，或開啟 Open-Settings.cmd 啟動可攜版 PecoFence，讓 Enhanced/config/ 產生設定。請保留 .portable 與 .winrust。
4. 在普通使用者模式選擇 4，連結此可攜版設定。如提示不符，在 PecoFence 中將 hideRealIcons 設為 false、hideInboxWhenIconsShown 設為 true，也可使用：
~~~powershell
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideRealIcons false
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideInboxWhenIconsShown true
~~~
5. 選擇性使用 5 註冊原生桌面右鍵選單；接著便可建立柵欄。

若 Windows PowerShell 執行原則限制腳本，請先檢閱腳本，並遵守所在環境允許的執行原則。本包不會修改或繞過其安全限制。

## 還原與疑難排解

選擇 6 解除此可攜版的橋接標記；正常結束 PecoFence。曾註冊選單則選擇 8 取消。選擇 7 還原已驗證的官方 WinRust 元件，然後自行重啟。版本或雜湊不符時會拒絕寫入。請勿刪除實際桌面檔案，保留現有設定與備份。

## 檔案

Enhanced/ 為可攜版 PecoFence；WinRust/ 為指定版本的配套桌面元件；release-tools/ 和 menu-integration/ 為可檢閱的腳本。release-manifest.json 與 SHA256SUMS.txt 提供版本及雜湊值。個人設定只在使用時於本機產生，不含任何私人版面配置、捷徑、路徑、憑據或使用紀錄。原始碼與補丁：[公開儲存庫](https://github.com/Jasper0324/PecoFence-WinRust)。
# PecoFence-WinRust

**非官方 WinRust 替換桌面相容增強版。**

[English](../../README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [日本語](README.ja.md)

> **原作者：[DayuanJiang](https://github.com/DayuanJiang)，[PecoFence](https://github.com/DayuanJiang/PecoFence) 的建立者，以及原專案貢獻者。**
>
> 本專案基於 Apache-2.0 授權的 PecoFence v0.5.7 獨立修改。配套補丁適用於 [WinRust](https://github.com/HuhDept/WinRust) v0.9.1，感謝 HuhDept、Lemxy 及 WinRust 貢獻者。本專案並非兩個上游專案的官方產品、發行版本、背書或程式碼簽章身分。

## 下載即用整合包

**[下載 Windows x64 整合 ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r1/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r1-x64.zip)** · [發行說明及 SHA-256 驗證](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r1)

內含 PecoFence 可攜版、WinRust v0.9.1 配套桌面程式、具版本與雜湊驗證的互動式 Setup.cmd，以及安裝、復原腳本。無須編譯。此包未經官方簽章，僅接受已識別的官方 WinRust v0.9.1 桌面執行檔。請先閱讀[快速使用指南](../../release-tools/docs/QUICK-START.zh-TW.md)，檢查驗證值並儲存工作。

## 專案目的

WinRust 替換 Windows 桌面後，原版 PecoFence 所依賴的桌面圖示宿主會改變，可能導致柵欄無法正常定位。本版旨在保留 WinRust 的替換桌面，而非切換回 Windows 原生檔案總管桌面。

**必須搭配使用兩部分：** 本儲存庫的 PecoFence 客製化原始碼，以及配套 WinRust 桌面補丁。單獨編譯 PecoFence 無法修正未修改的 WinRust 桌面重複圖示問題。

## 主要功能

- 相容 WinRust 桌面錨定與可選的原生桌面右鍵選單整合。
- 改善自動收合與滑鼠停留展開、螢幕頂部停靠，以及依圖示格子大小吸附調整柵欄。
- 標題與項目名稱的字型分開設定，支援色彩、字級、項目數顯示開關、不透明度與系統強調色。
- 可調整收合標題區域的變暗強度，增強流體玻璃樣式，並在相容環境下支援即時動態桌布。
- 配套 WinRust 補丁僅隱藏由正常運作、可見且有回應的普通柵欄管理的圖示；柵欄結束或無法驗證時還原普通桌面圖示，嚴格網格避免圖示重疊。
- 不刪除實際桌面檔案，不包含其他 Oxid 客製化內容。

## 編譯與使用

1. 準備 Windows 11 x64、Rust stable MSVC（最低版本請見 Cargo.toml）、Visual Studio Build Tools 的 C++ 桌面開發工作負載、Windows SDK，以及 Microsoft Edge WebView2 Runtime。
2. 依照 [編譯與整合指南](BUILD.md) 建置可攜版，並在執行檔旁保留 .portable 與 .winrust 標記檔。
3. 在獨立的官方 WinRust 原始碼中套用 [配套桌面補丁](../../compatibility/winrust-v0.9.1/README.md)，編譯並測試相同版本的 rust-explorer 後，再考慮替換。
4. 依指南設定橋接標記檔，指向可攜版設定。捷徑使用 --open-settings 開啟已執行的設定視窗；開機啟動使用 --portable。

不公開安裝程式、個人設定、私人路徑、執行紀錄或編譯產生的目錄。上游授權的 WebView2 loader 是建置相依檔案，保留其授權。

## 版本與限制

PecoFence v0.5.7 基線：7301651a6743ce260c88de71e6aef68f2ec4e873；WinRust v0.9.1 基線：4ff03850167daf2408a3c9e5fb5c513812ba3102。

此組合已在 Windows 11 電腦實際使用，尚未驗證所有 Windows 版本、多螢幕、虛擬桌面、顯示卡驅動和桌布引擎。無法可靠辨識柵欄時，橋接程式會還原普通圖示，以安全為優先。使用前請備份和測試，切勿將舊補丁直接套用到新版；官方更新可能覆蓋客製化執行檔，須先移植並驗證補丁。

## 檔案與授權

- crates/、ui/、locales/、vendor/：原始碼及相依項目。
- patches/pecofence-v0.5.7-winrust.patch：PecoFence 基線修改。
- compatibility/winrust-v0.9.1/：配套桌面補丁、安裝說明及授權。
- menu-integration/：選用右鍵選單註冊和回復腳本。
- [修改紀錄](../../MODIFICATIONS.md)、[Apache-2.0](../../LICENSE)、[NOTICE](../../NOTICE)、[原專案 README](../../README.upstream.md)。

PecoFence 原作者 DayuanJiang 與貢獻者保留著作權，客製化修改繼續採用 Apache-2.0。WinRust 補丁保留 HuhDept、Lemxy 與貢獻者的 MIT / Apache-2.0 授權和署名。第三方相依項目維持各自的授權。本專案不代表原作者背書，請區分客製版與官方上游的問題。
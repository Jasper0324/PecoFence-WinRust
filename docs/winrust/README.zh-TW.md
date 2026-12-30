# PecoFence-WinRust

**非官方 WinRust 替換桌面相容增強版。**

[English](../../README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [日本語](README.ja.md)

> **原作者：[DayuanJiang](https://github.com/DayuanJiang)，[PecoFence](https://github.com/DayuanJiang/PecoFence) 的建立者，以及原專案貢獻者。**
>
> 本專案基於 Apache-2.0 授權的 PecoFence v0.5.7 獨立修改。配套補丁適用於 [WinRust](https://github.com/HuhDept/WinRust) v0.9.1，感謝 HuhDept、Lemxy 及 WinRust 貢獻者。本專案並非兩個上游專案的官方產品、發行版本、背書或程式碼簽章身分。

**[Windows x64 · EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)** · [ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip) · [SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/SHA256SUMS.txt)

## 與官方 PecoFence v0.5.7 相比有哪些調整

**這是為 WinRust 取代桌面模式改造的桌面整理工具。** 可將檔案和捷徑放進圍欄，桌布、未分類圖示和桌面選單仍由 WinRust 管理。

- **桌面整合**　辨識 `rust-explorer.exe` 建立的 `rs-desktop` 視窗。由 WinRust 控制桌面圖示的整體顯示狀態，右鍵選單可加入新增圍欄的指令。
- **避免重複圖示**　只有一般圍欄可見、正常回應且標題唯一時，相容元件才會隱藏對應的桌面圖示。結束 PecoFence 後即恢復。多個配置、群組分頁或同名圍欄可能仍會顯示重複圖示。
- **頂端停駐**　滑鼠快速移入移出時，頂端圍欄能在展開和收合途中反向切換。原版已有格線吸附，本版調整邊緣縮放和滑鼠判定範圍。
- **外觀**　可單獨指定標題字型和背景色、使用系統輔色、設定收合時標題的變暗程度，也能只隱藏數量並保留箭頭。另調整液態玻璃反光和動態桌布處理。
- **安裝與設定**　使用獨立的 `winrust-enhanced` 執行個體和本機設定。r3 新設定預設顯示未分類圖示、隱藏重複的「桌面」圍欄，並停用上游更新檢查。既有設定會保留。

**WinRust 原作者** [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust 原始碼庫](https://github.com/HuhDept/WinRust) · 感謝維護者及貢獻者。

## 下載與安裝

在 WinRust 官方安裝程式中先安裝 **topbar**，再安裝 **rust-explorer**。只安裝獨立的檔案管理員無法接管桌面。

**[下載 PecoFence-WinRust Windows x64 可攜版](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip)** · [發行說明與 SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r3)

**需自行安裝 [官方 WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1)。** 本套件不包含 WinRust 安裝程式或整套 WinRust，僅包含 PecoFence、必要的版本專用桌面相容元件（`rust-explorer.exe`）與安裝、復原腳本。此元件是解決重複圖示及圍欄結束後恢復圖示的必要部分。

**安裝相容元件前先檢查桌面模式。** 在 WinRust 啟用「取代檔案總管」（Replace Explorer），停用「原生桌面」（Native Desktop），登出後重新登入。選 **1** 應看到 `ReplaceExplorer=True`、`NativeDesktop=False` 和 `official v0.9.1`。遇到未知版本請停止。安裝檔未簽章，請用 PowerShell 計算下載檔的雜湊值，與發行頁的校驗檔逐一比對。

~~~powershell
Get-FileHash -Path '.\PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64*' -Algorithm SHA256 | Format-List Path,Hash
~~~

設定工具僅在本次 PowerShell 處理程序使用 RemoteSigned。若下載的 ZIP 遭封鎖，核對並檢閱後可在 ZIP 內容中選擇「解除封鎖」，再重新解壓縮。受管理的裝置請遵循組織原則。

r3 首次啟動已套用所需的圖示設定，確認即可。 首次測試請使用單一配置及名稱唯一的一般圍欄。

### 選擇版本

- **[安裝版 EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)**：適合標準 Windows 安裝。核對 `SHA256SUMS.txt`，執行安裝精靈並選擇新的空資料夾（預設 `%LOCALAPPDATA%\Programs\PecoFence-WinRust`），可選桌面捷徑。自動登錄至已安裝的應用程式並建立開始選單捷徑。不會自動安裝 WinRust 或取代桌面外殼。
- **可攜版 ZIP**（上方連結）：解壓縮到長期保留的位置即可，不會登錄至 Windows 應用程式清單。

兩版功能相同，設定皆儲存在各自的 `Enhanced/config/`。切換前備份版面配置、結束舊版 PecoFence 並中斷其相容連結與選單；不會自動移轉設定。

**安裝版 EXE 的完整流程：** 先安裝官方 WinRust v0.9.1 並啟用取代桌面的模式（下方第 1 步）；備份配置、結束其他 PecoFence 執行個體。執行 EXE 安裝精靈，不需再下載 ZIP。完成後開啟相容元件設定，或從開始選單 **PecoFence-WinRust → 設定 WinRust 相容元件** 啟動。先選 **1 檢查狀態**，確認版本後選 **2 安裝補丁**；核准管理員權限及變更，成功後關閉管理員 PowerShell 視窗，再自行重新啟動。重啟後依第 4 步操作（**3 → 設定桌面圖示 → 結束 → 4 → 重新開啟**），可選第 5 步（**5**）。

**解除安裝：** 先在相容元件設定選 6 中斷連結，正常結束 PecoFence；若註冊過選單，選 8；不再使用補丁時選 7 復原官方 WinRust 並重新啟動。再前往 Windows 設定 → 應用程式 → 已安裝的應用程式 → PecoFence-WinRust → 解除安裝。仍在執行或已連結自己的相容元件/選單時拒絕解除安裝。保留本機設定及個人檔案，不會擅自覆寫 WinRust 外殼。

### 安裝步驟（無需編譯）

1. 從 [官方 WinRust v0.9.1 發行頁](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) 下載 `WinRust.exe`，安裝並啟用 WinRust 取代桌面的模式，而非 Windows 原生桌面。需 Windows 11 x64、預設安裝路徑及 WebView2 Runtime。
2. 下載上方 PecoFence ZIP，核對發行頁 SHA-256，解壓縮到長期保留的位置。備份原有桌面檔案及配置，正常結束其他 PecoFence 執行個體。
3. 以一般使用者開啟 `Setup.cmd`，選 **1 檢查狀態**，確認官方 v0.9.1 後選 **2 安裝桌面相容元件**，核准管理員授權及變更，完成後自行重新啟動 Windows。
4. 重啟後執行 `Open-Settings.cmd`（或選 **3**）。在 **一般 → Windows 桌面圖示** 選擇 **顯示，不顯示「桌面」圍欄**，勿使用全域隱藏圖示。正常結束 PecoFence 一次以儲存設定，選 **4 連結設定**，再執行 `Open-Settings.cmd`。
5. 可選：選 **5** 註冊 WinRust 桌面右鍵新增圍欄選項。

### 日常使用

- **新增圍欄：** 桌面空白處按右鍵，選已註冊的 PecoFence 選項；或啟用拖曳矩形時顯示新增圍欄，再用滑鼠左鍵框選。
- **整理圖示：** 將桌面檔案或捷徑拖入一般圍欄，拖出即可取消分類。先用暫時捷徑測試，不會刪除原檔案。
- **自訂：** 右鍵圍欄或開啟設定 → 圍欄，調整名稱、標題和項目字型、顏色、不透明度、主題與項目數量顯示。
- **停駐與縮放：** 啟用頂端停駐，滑鼠懸停即可展開；開啟按整列整欄對齊。
- **開機啟動：** 在一般設定啟用隨 Windows 啟動。透過 `Open-Settings.cmd` 再次開啟設定，不要直接使用官方更新覆蓋改版。

### 復原與疑難排解

在 Setup 選 **6 中斷連結**，正常結束 PecoFence；若已註冊選單則選 **8**，再選 **7 恢復原版 WinRust 元件**後重啟。版本或雜湊不符時請停止，不會覆寫不支援的版本。正確連結後，結束 PecoFence 應恢復一般桌面圖示。不要為解決重複圖示而刪除桌面檔案。

[完整快速使用說明](../../release-tools/docs/QUICK-START.zh-TW.md) · [從原始碼建置](BUILD.md)

## 編譯與使用

1. 準備 Windows 11 x64、Rust stable MSVC（最低版本請見 Cargo.toml）、Visual Studio Build Tools 的 C++ 桌面開發工作負載、Windows SDK，以及 Microsoft Edge WebView2 Runtime。
2. 依照 [編譯與整合指南](BUILD.md) 建置可攜版，並在執行檔旁保留 .portable 與 .winrust 標記檔。
3. 在獨立的官方 WinRust 原始碼中套用 [配套桌面補丁](../../compatibility/winrust-v0.9.1/README.md)，編譯並測試相同版本的 rust-explorer 後，再考慮替換。
4. 依指南設定橋接標記檔，指向可攜版設定。捷徑使用 --open-settings 開啟已執行的設定視窗；開機啟動使用 --portable。

不公開個人設定、私人路徑、執行紀錄或編譯產生的目錄。上游授權的 WebView2 loader 是建置相依檔案，保留其授權。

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

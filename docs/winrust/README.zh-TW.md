# PecoFence-WinRust

**非官方 WinRust 替換桌面相容增強版。**

[English](../../README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [日本語](README.ja.md)

> **原作者與致謝**
>
> - **PecoFence v0.5.7** · 原作者 [DayuanJiang](https://github.com/DayuanJiang) · [DayuanJiang/PecoFence](https://github.com/DayuanJiang/PecoFence)
> - **WinRust v0.9.1** · 原作者 [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust](https://github.com/HuhDept/WinRust)
>
> 感謝 DayuanJiang、Lemxy、HuhDept 團隊及兩個專案的所有貢獻者。
>
> 本專案基於 Apache-2.0 授權的 PecoFence v0.5.7 獨立修改。本專案並非兩個上游專案的官方產品、發行版本、背書或程式碼簽章身分。

## 與官方 PecoFence v0.5.7 相比有哪些調整

**這是為 WinRust 取代桌面模式改造的桌面整理工具。** 可將檔案和捷徑放進圍欄，桌布、未分類圖示和桌面選單仍由 WinRust 管理。

- **桌面整合**　辨識 `rust-explorer.exe` 建立的 `rs-desktop` 視窗。由 WinRust 控制桌面圖示的整體顯示狀態，右鍵選單可加入新增圍欄的指令。
- **避免重複圖示**　只有一般圍欄可見、正常回應且標題唯一時，相容元件才會隱藏對應的桌面圖示。結束 PecoFence 後即恢復。多個配置、群組分頁或同名圍欄可能仍會顯示重複圖示。
- **頂端停駐**　滑鼠快速移入移出時，頂端圍欄能在展開和收合途中反向切換。原版已有格線吸附，本版調整邊緣縮放和滑鼠判定範圍。
- **外觀**　可單獨指定標題字型和背景色、使用系統輔色、設定收合時標題的變暗程度，也能只隱藏數量並保留箭頭。另調整液態玻璃反光和動態桌布處理。
- **安裝與設定**　使用獨立的 `winrust-enhanced` 執行個體和本機設定。r4 新設定預設顯示未分類圖示、隱藏重複的「桌面」圍欄，並停用上游更新檢查。既有設定會保留。

## 下載與安裝

**[下載 Windows 11 x64 安裝版（EXE）](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64-setup.exe)**

**請先啟用 [WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) 的「取代檔案總管」功能。** 需由 WinRust 的 `rust-explorer` 取代 Windows 原生檔案總管並接管桌面。若已完成取代，直接安裝 PecoFence 即可。

安裝檔未簽章，請先核對 SHA-256、備份配置並結束其他 PecoFence 執行個體。

1. **執行安裝程式。** 選擇空資料夾，安裝完成後開啟「設定 WinRust 相容元件」。
2. **檢查桌面。** 在相容性工具中輸入 `1`。確認顯示 `official v0.9.1`、`ReplaceExplorer=True` 和 `NativeDesktop=False`。任一項不符就停止。
3. **安裝相容元件。** 輸入 `2`，核准系統管理員權限並確認取代。成功後關閉系統管理員視窗，重新啟動電腦。
4. **連結圍欄。** 從開始功能表重新開啟「設定 WinRust 相容元件」。選 `3` 開啟設定，保留預設圖示選項，正常結束 PecoFence。回到相容性工具選 `4` 確認連結，再選 `3` 啟動。

選用功能 — 選 `5`，在 WinRust 桌面右鍵選單加入「新增 PecoFence 圍欄」。

<details>
<summary>首次安裝 WinRust 或檢查桌面模式</summary>

在 WinRust 官方安裝程式中選擇 **「取代檔案總管」**，依照提示完成安裝。安裝程式會自動選取所需的工作列元件。僅選「檔案管理員」會保留 Windows 原生桌面。

使用預設安裝路徑，停用「原生桌面」（Native Desktop），登出後重新登入。PecoFence 設定視窗需要 WebView2 執行階段。

若顯示未知版本或自訂元件，請勿強制覆寫。本版僅支援官方 v0.9.1，安裝檔僅附修改過的桌面元件 `rust-explorer.exe`。更新 WinRust 後請重新確認相容性。

</details>

<details>
<summary>如何核對 SHA-256？</summary>

在下載資料夾開啟 PowerShell，執行下方指令。將完整雜湊值與 [SHA256SUMS.txt](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/SHA256SUMS.txt) 中同名檔案的紀錄比對。不一致時請勿執行。

~~~powershell
Get-FileHash .\PecoFence-WinRust-*-x64* -Algorithm SHA256 |
    Format-List Path, Hash
~~~

</details>

<details>
<summary>使用可攜版 ZIP</summary>

[下載可攜版 ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64.zip)。解壓縮到長期保留的資料夾，以一般使用者身分連按兩下 `Setup.cmd`，從上方第 2 步開始。重新啟動後，第 4 步改用 `Setup.cmd` 開啟相容性工具。

兩個版本各自使用 `Enhanced/config/`，設定不會自動移轉。切換前先備份配置、中斷舊版連結並移除舊選單。若指令碼遭封鎖，請先驗證檔案並遵守裝置的 PowerShell 執行原則。

</details>

### 日常使用

- **新增圍欄：** 桌面空白處按右鍵，選已註冊的 PecoFence 選項；或啟用拖曳矩形時顯示新增圍欄，再用滑鼠左鍵框選。
- **整理圖示：** 將桌面檔案或捷徑拖入一般圍欄，拖出即可取消分類。先用暫時捷徑測試，不會刪除原檔案。
- **自訂：** 右鍵圍欄或開啟設定 → 圍欄，調整名稱、標題和項目字型、顏色、不透明度、主題與項目數量顯示。
- **停駐與縮放：** 啟用頂端停駐，滑鼠懸停即可展開；開啟按整列整欄對齊。
- **開機啟動：** 在一般設定啟用隨 Windows 啟動。透過 `Open-Settings.cmd` 再次開啟設定，不要直接使用官方更新覆蓋改版。

### 復原與疑難排解

在 Setup 選 **6 中斷連結**，正常結束 PecoFence；若已註冊選單則選 **8**，再選 **7 恢復原版 WinRust 元件**後重啟。版本或雜湊不符時請停止，不會覆寫不支援的版本。正確連結後，結束 PecoFence 應恢復一般桌面圖示。不要為解決重複圖示而刪除桌面檔案。

安裝版可在 Windows 設定 → 應用程式 → 已安裝的應用程式中解除安裝。本機設定會保留。可攜版請先備份設定，再移除解壓縮資料夾。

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

# PecoFence-WinRust

[English](../QUICK-START.md) | [简体中文](QUICK-START.zh-CN.md) | 繁體中文 | [日本語](QUICK-START.ja.md)

> **原作者與致謝**
>
> - **PecoFence v0.5.7** · 原作者 [DayuanJiang](https://github.com/DayuanJiang) · [DayuanJiang/PecoFence](https://github.com/DayuanJiang/PecoFence)
> - **WinRust v0.9.1** · 原作者 [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust](https://github.com/HuhDept/WinRust)
>
> 感謝 DayuanJiang、Lemxy、HuhDept 團隊及兩個專案的所有貢獻者。本專案為獨立維護的非官方相容版本。

在 WinRust 桌面上用圍欄整理檔案與捷徑。未分類的圖示仍由 WinRust 顯示。

## 下載與安裝

**[下載 Windows 11 x64 安裝版（EXE）](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)**

請另行安裝 [WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) 並啟用取代桌面模式。使用安裝版只需下載上方的 EXE。

安裝檔未簽章，請先核對 SHA-256、備份配置並結束其他 PecoFence 執行個體。

1. **執行安裝程式。** 選擇空資料夾，安裝完成後開啟「設定 WinRust 相容元件」。
2. **檢查桌面。** 在相容性工具中輸入 `1`。確認顯示 `official v0.9.1`、`ReplaceExplorer=True` 和 `NativeDesktop=False`。任一項不符就停止。
3. **安裝相容元件。** 輸入 `2`，核准系統管理員權限並確認取代。成功後關閉系統管理員視窗，重新啟動電腦。
4. **連結圍欄。** 從開始功能表重新開啟「設定 WinRust 相容元件」。選 `3` 開啟設定，保留預設圖示選項，正常結束 PecoFence。回到相容性工具選 `4` 確認連結，再選 `3` 啟動。

選用功能 — 選 `5`，在 WinRust 桌面右鍵選單加入「新增 PecoFence 圍欄」。

<details>
<summary>尚未安裝 WinRust，或檢查結果不符？</summary>

在 WinRust 官方安裝程式中先安裝 `topbar`，再安裝 `rust-explorer`，使用預設路徑。啟用 Replace Explorer，停用 Native Desktop，登出後重新登入。設定視窗需要 WebView2 執行階段。

若顯示未知版本或自訂元件，請勿強制覆寫。本版僅支援官方 v0.9.1，安裝檔僅附修改過的桌面元件 `rust-explorer.exe`。更新 WinRust 後請重新確認相容性。

</details>

<details>
<summary>如何核對 SHA-256？</summary>

在下載資料夾開啟 PowerShell，執行下方指令。將完整雜湊值與 [SHA256SUMS.txt](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/SHA256SUMS.txt) 中同名檔案的紀錄比對。不一致時請勿執行。

~~~powershell
Get-FileHash .\PecoFence-WinRust-*-x64* -Algorithm SHA256 |
    Format-List Path, Hash
~~~

</details>

<details>
<summary>使用可攜版 ZIP</summary>

[下載可攜版 ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip)。解壓縮到長期保留的資料夾，以一般使用者身分連按兩下 `Setup.cmd`，從上方第 2 步開始。重新啟動後再開啟 `Setup.cmd`。

兩個版本各自使用 `Enhanced/config/`，設定不會自動移轉。切換前先備份配置、中斷舊版連結並移除舊選單。若指令碼遭封鎖，請先驗證檔案並遵守裝置的 PowerShell 執行原則。

</details>

<details>
<summary>如何還原原版桌面或解除安裝？</summary>

開啟相容性工具，選 `6` 中斷連結並結束 PecoFence。若已註冊右鍵選單，選 `8` 移除。選 `7` 還原備份的 WinRust 桌面元件，確認後重新啟動。

安裝版可在 Windows 設定 → 應用程式 → 已安裝的應用程式中解除安裝。本機設定會保留。可攜版請先備份設定，再移除解壓縮資料夾。

</details>

## 日常使用

- **新增圍欄：** 桌面空白處按右鍵，選已註冊的 PecoFence 選項；或啟用拖曳矩形時顯示新增圍欄，再用滑鼠左鍵框選。
- **整理圖示：** 將桌面檔案或捷徑拖入一般圍欄，拖出即可取消分類。先用暫時捷徑測試，不會刪除原檔案。
- **自訂：** 右鍵圍欄或開啟設定 → 圍欄，調整名稱、標題和項目字型、顏色、不透明度、主題與項目數量顯示。
- **停駐與縮放：** 啟用頂端停駐，滑鼠懸停即可展開；開啟按整列整欄對齊。
- **開機啟動：** 在一般設定啟用隨 Windows 啟動。透過 `Open-Settings.cmd` 再次開啟設定，不要直接使用官方更新覆蓋改版。

<details>
<summary>找不到圖示設定時使用命令列</summary>

如找不到桌面圖示設定，在 PecoFence 執行時從解壓縮資料夾開啟 PowerShell：

~~~powershell
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideRealIcons false
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideInboxWhenIconsShown true
~~~

</details>

## 與官方 PecoFence v0.5.7 相比有哪些調整

- **桌面整合**　辨識 `rust-explorer.exe` 建立的 `rs-desktop` 視窗。由 WinRust 控制桌面圖示的整體顯示狀態，右鍵選單可加入新增圍欄的指令。
- **避免重複圖示**　只有一般圍欄可見、正常回應且標題唯一時，相容元件才會隱藏對應的桌面圖示。結束 PecoFence 後即恢復。多個配置、群組分頁或同名圍欄可能仍會顯示重複圖示。
- **頂端停駐**　滑鼠快速移入移出時，頂端圍欄能在展開和收合途中反向切換。原版已有格線吸附，本版調整邊緣縮放和滑鼠判定範圍。
- **外觀**　可單獨指定標題字型和背景色、使用系統輔色、設定收合時標題的變暗程度，也能只隱藏數量並保留箭頭。另調整液態玻璃反光和動態桌布處理。
- **安裝與設定**　使用獨立的 `winrust-enhanced` 執行個體和本機設定。r3 新設定預設顯示未分類圖示、隱藏重複的「桌面」圍欄，並停用上游更新檢查。既有設定會保留。

## 文件與原作者

[GitHub](https://github.com/Jasper0324/PecoFence-WinRust) · [建置說明](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/docs/winrust/BUILD.md) · [測試報告](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/docs/winrust/VERIFICATION.md)

這是非官方相容版本。以下列出原始碼庫、原作者和授權條款，感謝兩個專案的貢獻者。

[PecoFence](https://github.com/DayuanJiang/PecoFence) · [DayuanJiang](https://github.com/DayuanJiang) · [Apache-2.0](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/LICENSE) · [NOTICE](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/NOTICE) · [MODIFICATIONS](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/MODIFICATIONS.md)

[WinRust](https://github.com/HuhDept/WinRust) · [Lemxy](https://github.com/Lemxy) · HuhDept · [MIT / Apache-2.0](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/compatibility/winrust-v0.9.1/README.md)

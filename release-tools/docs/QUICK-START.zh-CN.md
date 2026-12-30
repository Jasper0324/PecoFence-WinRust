# PecoFence-WinRust

[English](../QUICK-START.md) | 简体中文 | [繁體中文](QUICK-START.zh-TW.md) | [日本語](QUICK-START.ja.md)

> **原作者与致谢**
>
> - **PecoFence v0.5.7** · 原作者 [DayuanJiang](https://github.com/DayuanJiang) · [DayuanJiang/PecoFence](https://github.com/DayuanJiang/PecoFence)
> - **WinRust v0.9.1** · 原作者 [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust](https://github.com/HuhDept/WinRust)
>
> 感谢 DayuanJiang、Lemxy、HuhDept 团队以及两个项目的所有贡献者。本项目为独立维护的非官方适配版。

在 WinRust 桌面上用围栏整理文件和快捷方式。未归类的图标仍由 WinRust 显示。

## 下载与安装

**[下载 Windows 11 x64 安装版（EXE）](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)**

需要单独安装 [WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) 并启用替换桌面模式。使用安装版只需下载上面的 EXE。

安装包未签名，请先核对 SHA-256、备份布局并退出其他 PecoFence 实例。

1. **运行安装包。** 选择空文件夹，安装完成后打开“配置 WinRust 兼容组件”。
2. **检查桌面。** 在兼容工具中输入 `1`。确认显示 `official v0.9.1`、`ReplaceExplorer=True` 和 `NativeDesktop=False`。任一项不符就停止。
3. **安装兼容组件。** 输入 `2`，批准管理员请求并确认替换。成功后关闭管理员窗口，重启电脑。
4. **连接围栏。** 从开始菜单重新打开“配置 WinRust 兼容组件”。选 `3` 打开设置，保留默认图标选项，正常退出 PecoFence。回到兼容工具选 `4` 确认连接，再选 `3` 启动。

选 `5` 可在 WinRust 桌面右键菜单中添加“新建 PecoFence 栅栏”。

<details>
<summary>还没安装 WinRust，或检查结果不符？</summary>

在 WinRust 官方安装器中先安装 `topbar`，再安装 `rust-explorer`，使用默认路径。启用 Replace Explorer，关闭 Native Desktop，注销后重新登录。设置窗口需要 WebView2 运行时。

若显示未知版本或自定义组件，不要强行覆盖。此版本只适配官方 v0.9.1，安装包仅附带改过的桌面组件 `rust-explorer.exe`。WinRust 更新后需重新检查兼容性。

</details>

<details>
<summary>如何校验 SHA-256？</summary>

在下载文件夹中打开 PowerShell，运行下面的命令。将完整哈希值与 [SHA256SUMS.txt](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/SHA256SUMS.txt) 中同名文件的记录比对。不一致时请勿运行。

~~~powershell
Get-FileHash .\PecoFence-WinRust-*-x64* -Algorithm SHA256 |
    Format-List Path, Hash
~~~

</details>

<details>
<summary>使用便携版 ZIP</summary>

[下载便携版 ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip)。解压到长期保留的文件夹，以普通用户身份双击 `Setup.cmd`，从上面的第 2 步开始。重启后再次打开 `Setup.cmd`。

两个版本各自使用 `Enhanced/config/`，不会自动迁移配置。切换前请备份布局，断开旧版连接并移除旧菜单。若脚本被阻止，请先核验文件并遵循设备的 PowerShell 执行策略。

</details>

<details>
<summary>如何恢复原版桌面或卸载？</summary>

打开兼容工具，选 `6` 断开连接并退出 PecoFence。注册过右键菜单就选 `8` 移除。选 `7` 还原备份的 WinRust 桌面组件，确认后重启。

安装版可在 Windows 设置 → 应用 → 已安装的应用中卸载。卸载后保留本地配置。便携版请先备份配置，再移除解压目录。

</details>

## 日常使用

- **新建围栏：** 在桌面空白处右键选择已注册的 PecoFence 菜单；也可在常规设置启用拖出矩形显示“新建栅栏”，左键框选后创建。
- **整理图标：** 把桌面快捷方式或文件拖入普通围栏，拖出可取消归类。先用临时快捷方式测试；不会删除原始桌面文件。
- **自定义：** 右键围栏或进入设置 → 栅栏，调整标题、标题与图标名称字体、颜色、透明度、主题、项目数量显示。
- **停靠与缩放：** 开启顶部停靠，鼠标悬停标题区域即可展开；启用按整行整列对齐，缩放时保持图标整齐。
- **开机启动：** 常规设置开启“随 Windows 启动”；以后双击 `Open-Settings.cmd` 打开设置。不要用官方 PecoFence 更新覆盖定制版。

<details>
<summary>找不到图标设置时使用命令行</summary>

如果找不到桌面图标设置，在 PecoFence 运行时从解压目录打开 PowerShell，执行：

~~~powershell
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideRealIcons false
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideInboxWhenIconsShown true
~~~

</details>

## 与官方 PecoFence v0.5.7 相比改了什么

- **桌面接入**　识别 `rust-explorer.exe` 创建的 `rs-desktop` 窗口。全局图标显隐交给 WinRust，可在桌面右键菜单添加新建围栏入口。
- **图标去重**　只有普通围栏可见、响应正常且标题唯一时，兼容组件才隐藏对应的桌面图标。退出 PecoFence 后图标恢复。多布局、分组标签或重名围栏可能仍显示重复图标。
- **顶部停靠**　鼠标快速移入移出时，顶部围栏可以在展开和收起途中反向切换。原版已有网格吸附，本版调整了边缘缩放和鼠标命中范围。
- **外观**　标题可单独选字体和背景色，支持系统强调色、收起时的标题变暗强度，以及只隐藏数量、保留箭头。调整了液态玻璃高光和动态壁纸处理。
- **安装与配置**　使用独立的 `winrust-enhanced` 实例和本地配置。r3 新配置默认显示散落图标、隐藏重复的“桌面”围栏，并关闭上游更新检查。已有配置保持原设置。

## 文档与原作者

[GitHub](https://github.com/Jasper0324/PecoFence-WinRust) · [编译说明](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/docs/winrust/BUILD.md) · [测试报告](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/docs/winrust/VERIFICATION.md)

本项目为非官方适配版。以下为原仓库、原作者与许可，感谢两个项目的贡献者。

[PecoFence](https://github.com/DayuanJiang/PecoFence) · [DayuanJiang](https://github.com/DayuanJiang) · [Apache-2.0](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/LICENSE) · [NOTICE](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/NOTICE) · [MODIFICATIONS](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/MODIFICATIONS.md)

[WinRust](https://github.com/HuhDept/WinRust) · [Lemxy](https://github.com/Lemxy) · HuhDept · [MIT / Apache-2.0](https://github.com/Jasper0324/PecoFence-WinRust/blob/main/compatibility/winrust-v0.9.1/README.md)

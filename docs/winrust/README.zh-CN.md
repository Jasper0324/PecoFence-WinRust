# PecoFence-WinRust

**非官方 WinRust 替换桌面兼容增强版。**

[English](../../README.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

> **原作者：[DayuanJiang](https://github.com/DayuanJiang)，[PecoFence](https://github.com/DayuanJiang/PecoFence) 的创建者，以及原项目贡献者。**
>
> 本项目基于 Apache-2.0 许可的 PecoFence v0.5.7 独立修改。配套补丁适配 [WinRust](https://github.com/HuhDept/WinRust) v0.9.1，感谢 HuhDept、Lemxy 及 WinRust 贡献者。本项目并非两个上游项目的官方产品、发布版、背书或签名身份。

**[Windows x64 · EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)** · [ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip) · [SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/SHA256SUMS.txt)

## 与官方 PecoFence v0.5.7 相比改了什么

**这是为 WinRust 替换桌面模式改造的桌面整理工具。** 文件和快捷方式可以放进围栏，桌面背景、散落图标和桌面菜单继续由 WinRust 管理。

- **桌面接入**　识别 `rust-explorer.exe` 创建的 `rs-desktop` 窗口。全局图标显隐交给 WinRust，可在桌面右键菜单添加新建围栏入口。
- **图标去重**　只有普通围栏可见、响应正常且标题唯一时，兼容组件才隐藏对应的桌面图标。退出 PecoFence 后图标恢复。多布局、分组标签或重名围栏可能仍显示重复图标。
- **顶部停靠**　鼠标快速移入移出时，顶部围栏可以在展开和收起途中反向切换。原版已有网格吸附，本版调整了边缘缩放和鼠标命中范围。
- **外观**　标题可单独选字体和背景色，支持系统强调色、收起时的标题变暗强度，以及只隐藏数量、保留箭头。调整了液态玻璃高光和动态壁纸处理。
- **安装与配置**　使用独立的 `winrust-enhanced` 实例和本地配置。r3 新配置默认显示散落图标、隐藏重复的“桌面”围栏，并关闭上游更新检查。已有配置保持原设置。

**WinRust 原作者** [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust 原仓库](https://github.com/HuhDept/WinRust) · 感谢维护者及贡献者。

## 下载与安装

在 WinRust 官方安装器中先安装 **topbar**，再安装 **rust-explorer**。仅安装独立文件管理器无法接管桌面。

**[下载 PecoFence-WinRust Windows x64 便携包](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64.zip)** · [发行说明及 SHA-256](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r3)

**需自行安装 [官方 WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1)。** 本包不包含 WinRust 安装包或整套 WinRust，仅包含 PecoFence、必需的版本专用桌面兼容组件（`rust-explorer.exe`）及安装、回滚脚本。该组件负责解决重复图标和围栏退出后的图标恢复问题，不能省略。

**安装兼容组件前先检查桌面模式。** 在 WinRust 启用“替换资源管理器”（Replace Explorer），关闭“原生桌面”（Native Desktop），注销后重新登录。选 **1** 应看到 `ReplaceExplorer=True`、`NativeDesktop=False` 和 `official v0.9.1`。遇到未知版本请停止。安装包未签名，请在 PowerShell 里计算下载文件的哈希，与发行页校验文件逐位核对。

~~~powershell
Get-FileHash -Path '.\PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64*' -Algorithm SHA256 | Format-List Path,Hash
~~~

设置工具仅在本次 PowerShell 进程中使用 RemoteSigned。若下载的 ZIP 被阻止，核验并审阅后可在 ZIP 属性中选择“解除锁定”，再重新解压。受管设备请遵循组织策略。

r3 首次启动已默认使用所需的图标设置，确认即可。 首次测试请使用单一布局和名称唯一的普通围栏。

### 选择版本

- **[安装版 EXE](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r3/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r3-x64-setup.exe)**：推荐喜欢标准安装方式的用户。核对 `SHA256SUMS.txt`，运行安装向导，选择新的空目录（默认 `%LOCALAPPDATA%\Programs\PecoFence-WinRust`），可选桌面快捷方式。自动注册到 Windows 已安装的应用并创建开始菜单快捷方式。不会自动安装 WinRust 或替换其桌面外壳。
- **便携版 ZIP**（上方链接）：解压到长期保留的目录即可，不注册到 Windows 应用列表。

两个版本功能一致，配置均保存在各自的 `Enhanced/config/`。切换版本前请备份布局，退出旧 PecoFence，并解除旧版的桥接与菜单关联；配置不会自动迁移。

**安装版 EXE 的完整流程：** 先安装官方 WinRust v0.9.1 并启用替换桌面模式（下方第 1 步）；备份布局、退出其他 PecoFence 实例。运行 EXE 安装向导，无需再下载 ZIP。安装结束后打开兼容组件设置，或通过开始菜单 **PecoFence-WinRust → 配置 WinRust 兼容组件** 打开。先选 **1 检查状态**，确认版本后选 **2 安装补丁**；确认管理员授权和变更，成功后关闭管理员 PowerShell 窗口，再自行重启电脑。重启后按第 4 步操作（**3 → 设置桌面图标 → 退出 → 4 → 重新打开**），可选第 5 步（**5**）。

**卸载安装版：** 先在兼容组件设置选 6 断开关联，正常退出 PecoFence；注册过菜单则选 8；若不再需要补丁，选 7 恢复原版 WinRust 并重启。最后在 Windows 设置 → 应用 → 已安装的应用 → PecoFence-WinRust → 卸载。安装版仍在运行或仍有自己的桥接/菜单关联时会拒绝卸载。保留本地配置和个人文件；卸载器不会擅自替换 WinRust 外壳。

### 安装步骤（无需编译）

1. 从 [WinRust v0.9.1 官方发行页](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) 下载 `WinRust.exe`，安装 WinRust 并启用替换桌面，而非 Windows 原生桌面模式。要求 Windows 11 x64、默认安装路径及 WebView2 Runtime。
2. 下载上面的 PecoFence ZIP，核对发行页的 SHA-256，解压到长期保留的文件夹。备份已有桌面文件和布局，正常退出其他 PecoFence 实例。
3. 普通用户双击 `Setup.cmd`，选 **1 检查状态**；确认识别官方 v0.9.1 后选 **2 安装桌面兼容组件**，确认管理员授权及变更，完成后自行重启电脑。
4. 重启后运行 `Open-Settings.cmd`（或选 **3**）。在 **常规 → Windows 桌面图标** 选择 **显示，不显示“桌面”栅栏**。由兼容组件管理重复图标，不要使用全局隐藏图标。正常退出 PecoFence 一次保存配置，再选 **4 关联配置**，最后重新运行 `Open-Settings.cmd`。
5. 可选：选 **5** 注册 WinRust 桌面右键新建围栏菜单。

### 日常使用

- **新建围栏：** 在桌面空白处右键选择已注册的 PecoFence 菜单；也可在常规设置启用拖出矩形显示“新建栅栏”，左键框选后创建。
- **整理图标：** 把桌面快捷方式或文件拖入普通围栏，拖出可取消归类。先用临时快捷方式测试；不会删除原始桌面文件。
- **自定义：** 右键围栏或进入设置 → 栅栏，调整标题、标题与图标名称字体、颜色、透明度、主题、项目数量显示。
- **停靠与缩放：** 开启顶部停靠，鼠标悬停标题区域即可展开；启用按整行整列对齐，缩放时保持图标整齐。
- **开机启动：** 常规设置开启“随 Windows 启动”；以后双击 `Open-Settings.cmd` 打开设置。不要用官方 PecoFence 更新覆盖定制版。

### 回滚与故障排查

在 Setup 选 **6 断开关联**，正常退出 PecoFence；如注册过右键菜单选 **8**，再选 **7 恢复原版 WinRust 组件**并重启。版本或哈希不匹配时请停止，脚本不会覆盖不支持的版本。已正确关联时，退出 PecoFence 应恢复普通桌面图标。不要为解决重复图标而删除桌面文件。

[完整快速使用指南](../../release-tools/docs/QUICK-START.zh-CN.md) · [从源码编译](BUILD.md)

## 编译与使用

1. 准备 Windows 11 x64、Rust stable MSVC（最低版本参见 Cargo.toml）、Visual Studio Build Tools 的 C++ 桌面开发工作负载及 Windows SDK、Microsoft Edge WebView2 Runtime。
2. 根据 [编译及集成说明](BUILD.md) 构建便携版，在可执行文件旁保留 .portable 和 .winrust 标记文件。
3. 在独立的官方 WinRust 源码中应用 [配套桌面补丁](../../compatibility/winrust-v0.9.1/README.md)，编译并测试相同版本的 rust-explorer 后再考虑替换。
4. 按说明设置桥接标记文件，使其指向便携版配置。快捷方式使用 --open-settings 打开已经运行的设置窗口，开机启动使用 --portable。

不公开个人配置、私人路径、运行日志或编译生成目录；上游有许可的 WebView2 loader 为构建依赖，保留其许可。

## 版本与限制

PecoFence v0.5.7 基线为 7301651a6743ce260c88de71e6aef68f2ec4e873；WinRust v0.9.1 基线为 4ff03850167daf2408a3c9e5fb5c513812ba3102。

目前在 Windows 11 电脑上实际使用过该组合；并未测试所有 Windows 版本、多显示器、虚拟桌面、显卡驱动和壁纸引擎。围栏无法可靠识别时会恢复普通图标，以安全优先。使用前请备份，先测试，不要把旧补丁直接覆盖到新版本。官方自动更新可能覆盖定制文件，升级后应先移植并验证相应补丁。

## 文件与许可

- crates/、ui/、locales/、vendor/：源码与依赖。
- patches/pecofence-v0.5.7-winrust.patch：PecoFence 基线修改。
- compatibility/winrust-v0.9.1/：配套桌面补丁、安装说明、许可。
- menu-integration/：可选的右键菜单注册和回滚脚本。
- [修改记录](../../MODIFICATIONS.md)，[Apache-2.0](../../LICENSE)，[NOTICE](../../NOTICE)，[原项目 README](../../README.upstream.md)。

PecoFence 原作者 DayuanJiang 和贡献者保留版权，定制修改继续采用 Apache-2.0。WinRust 补丁保留 HuhDept、Lemxy 和贡献者的 MIT / Apache-2.0 许可与署名。第三方依赖使用其各自许可。本项目不代表原作者背书，请将本定制版的问题与官方上游的问题区分开。

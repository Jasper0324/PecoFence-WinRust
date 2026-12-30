# PecoFence-WinRust

**非官方 WinRust 替换桌面兼容增强版。**

[English](../../README.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

> **原作者与致谢**
>
> - **PecoFence v0.5.7** · 原作者 [DayuanJiang](https://github.com/DayuanJiang) · [DayuanJiang/PecoFence](https://github.com/DayuanJiang/PecoFence)
> - **WinRust v0.9.1** · 原作者 [Lemxy](https://github.com/Lemxy) · [HuhDept/WinRust](https://github.com/HuhDept/WinRust)
>
> 感谢 DayuanJiang、Lemxy、HuhDept 团队以及两个项目的所有贡献者。
>
> 本项目基于 Apache-2.0 许可的 PecoFence v0.5.7 独立修改。本项目并非两个上游项目的官方产品、发布版、背书或签名身份。

## 与官方 PecoFence v0.5.7 相比改了什么

**这是为 WinRust 替换桌面模式改造的桌面整理工具。** 文件和快捷方式可以放进围栏，桌面背景、散落图标和桌面菜单继续由 WinRust 管理。

- **桌面接入**　识别 `rust-explorer.exe` 创建的 `rs-desktop` 窗口。全局图标显隐交给 WinRust，可在桌面右键菜单添加新建围栏入口。
- **图标去重**　只有普通围栏可见、响应正常且标题唯一时，兼容组件才隐藏对应的桌面图标。退出 PecoFence 后图标恢复。多布局、分组标签或重名围栏可能仍显示重复图标。
- **顶部停靠**　鼠标快速移入移出时，顶部围栏可以在展开和收起途中反向切换。原版已有网格吸附，本版调整了边缘缩放和鼠标命中范围。
- **外观**　标题可单独选字体和背景色，支持系统强调色、收起时的标题变暗强度，以及只隐藏数量、保留箭头。调整了液态玻璃高光和动态壁纸处理。
- **安装与配置**　使用独立的 `winrust-enhanced` 实例和本地配置。r4 新配置默认显示散落图标、隐藏重复的“桌面”围栏，并关闭上游更新检查。已有配置保持原设置。

## 下载与安装

**[下载 Windows 11 x64 安装版（EXE）](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64-setup.exe)**

请在 [WinRust v0.9.1](https://github.com/HuhDept/WinRust/releases/tag/v0.9.1) 中安装 **“替换资源管理器”**（`rust-explorer`），让它替换 Windows 原生资源管理器并接管桌面。若已完成替换，直接安装 PecoFence 即可。

安装包未签名，请先核对 SHA-256、备份布局并退出其他 PecoFence 实例。

1. **运行安装包。** 选择空文件夹，安装完成后打开“配置 WinRust 兼容组件”。
2. **检查桌面。** 在兼容工具中输入 `1`。确认显示 `official v0.9.1`、`ReplaceExplorer=True` 和 `NativeDesktop=False`。任一项不符就停止。
3. **安装兼容组件。** 输入 `2`，批准管理员请求并确认替换。成功后关闭管理员窗口，重启电脑。
4. **连接围栏。** 从开始菜单重新打开“配置 WinRust 兼容组件”。选 `3` 打开设置，保留默认图标选项，正常退出 PecoFence。回到兼容工具选 `4` 确认连接，再选 `3` 启动。

选 `5` 可在 WinRust 桌面右键菜单中添加“新建 PecoFence 栅栏”。

<details>
<summary>首次安装 WinRust 或检查桌面模式</summary>

在 WinRust 官方安装器中选择 **“替换资源管理器”**，按提示完成安装。安装器会自动选中所需的任务栏组件。仅选择“文件管理器”会保留 Windows 原生桌面。

使用默认安装路径，关闭“原生桌面”（Native Desktop），注销后重新登录。PecoFence 设置窗口需要 WebView2 运行时。

若显示未知版本或自定义组件，不要强行覆盖。此版本只适配官方 v0.9.1，安装包仅附带改过的桌面组件 `rust-explorer.exe`。WinRust 更新后需重新检查兼容性。

</details>

<details>
<summary>如何校验 SHA-256？</summary>

在下载文件夹中打开 PowerShell，运行下面的命令。将完整哈希值与 [SHA256SUMS.txt](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/SHA256SUMS.txt) 中同名文件的记录比对。不一致时请勿运行。

~~~powershell
Get-FileHash .\PecoFence-WinRust-*-x64* -Algorithm SHA256 |
    Format-List Path, Hash
~~~

</details>

<details>
<summary>使用便携版 ZIP</summary>

[下载便携版 ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r4/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r4-x64.zip)。解压到长期保留的文件夹，以普通用户身份双击 `Setup.cmd`，从上面的第 2 步开始。重启后，第 4 步改用 `Setup.cmd` 打开兼容工具。

两个版本各自使用 `Enhanced/config/`，不会自动迁移配置。切换前请备份布局，断开旧版连接并移除旧菜单。若脚本被阻止，请先核验文件并遵循设备的 PowerShell 执行策略。

</details>

### 日常使用

- **新建围栏：** 在桌面空白处右键选择已注册的 PecoFence 菜单；也可在常规设置启用拖出矩形显示“新建栅栏”，左键框选后创建。
- **整理图标：** 把桌面快捷方式或文件拖入普通围栏，拖出可取消归类。先用临时快捷方式测试；不会删除原始桌面文件。
- **自定义：** 右键围栏或进入设置 → 栅栏，调整标题、标题与图标名称字体、颜色、透明度、主题、项目数量显示。
- **停靠与缩放：** 开启顶部停靠，鼠标悬停标题区域即可展开；启用按整行整列对齐，缩放时保持图标整齐。
- **开机启动：** 常规设置开启“随 Windows 启动”；以后双击 `Open-Settings.cmd` 打开设置。不要用官方 PecoFence 更新覆盖定制版。

### 回滚与故障排查

在 Setup 选 **6 断开关联**，正常退出 PecoFence；如注册过右键菜单选 **8**，再选 **7 恢复原版 WinRust 组件**并重启。版本或哈希不匹配时请停止，脚本不会覆盖不支持的版本。已正确关联时，退出 PecoFence 应恢复普通桌面图标。不要为解决重复图标而删除桌面文件。

安装版可在 Windows 设置 → 应用 → 已安装的应用中卸载。卸载后保留本地配置。便携版请先备份配置，再移除解压目录。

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

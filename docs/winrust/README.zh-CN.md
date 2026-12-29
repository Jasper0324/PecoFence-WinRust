# PecoFence-WinRust

**非官方 WinRust 替换桌面兼容增强版。**

[English](../../README.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

> **原作者：[DayuanJiang](https://github.com/DayuanJiang)，[PecoFence](https://github.com/DayuanJiang/PecoFence) 的创建者，以及原项目贡献者。**
>
> 本项目基于 Apache-2.0 许可的 PecoFence v0.5.7 独立修改。配套补丁适配 [WinRust](https://github.com/HuhDept/WinRust) v0.9.1，感谢 HuhDept、Lemxy 及 WinRust 贡献者。本项目并非两个上游项目的官方产品、发布版、背书或签名身份。

## 下载即用整合包

**[下载 Windows x64 整合 ZIP](https://github.com/Jasper0324/PecoFence-WinRust/releases/download/v0.5.7-winrust-0.9.1-r1/PecoFence-WinRust-v0.5.7-winrust-0.9.1-r1-x64.zip)** · [发行说明及 SHA-256 校验](https://github.com/Jasper0324/PecoFence-WinRust/releases/tag/v0.5.7-winrust-0.9.1-r1)

内含 PecoFence 便携版、WinRust v0.9.1 配套桌面程序、带版本及哈希检查的交互 Setup.cmd 和安装、回滚脚本。无需编译。该包未经官方签名，仅识别确切的官方 WinRust v0.9.1 桌面二进制。请阅读[快速使用指南](../../release-tools/docs/QUICK-START.zh-CN.md)，核对校验值、保存工作后操作。

## 项目目的

WinRust 替换 Windows 桌面后，原 PecoFence 依赖的桌面图标宿主会改变，可能导致围栏不能正常定位。本版旨在保留 WinRust 的替换桌面，而不是切换回 Windows 原生资源管理器桌面。

**必须配合使用两部分：** 本仓库的 PecoFence 定制源码，以及配套 WinRust 桌面补丁。只编译 PecoFence 无法修复未经修改的 WinRust 桌面重复图标问题。

## 主要功能

- 适配 WinRust 桌面锚定及可选原生桌面右键菜单集成。
- 优化自动收起和鼠标悬停展开、屏幕顶部停靠，以及按图标格子尺寸吸附缩放围栏。
- 标题和围栏内项目名称的字体分别设置，支持颜色、字号、项目数量显示开关、透明度和系统强调色。
- 可调节收起时标题区的变暗强度，增强液态玻璃样式，并在兼容设置下支持实时动态壁纸。
- 配套 WinRust 补丁仅隐藏由正常运行、可见且响应的普通围栏管理的图标；围栏退出或无法验证时恢复普通图标，严格网格避免普通桌面图标重叠。
- 不删除真实桌面文件，不包含其他 Oxid 定制内容。

## 编译与使用

1. 准备 Windows 11 x64、Rust stable MSVC（最低版本参见 Cargo.toml）、Visual Studio Build Tools 的 C++ 桌面开发工作负载及 Windows SDK、Microsoft Edge WebView2 Runtime。
2. 根据 [编译及集成说明](BUILD.md) 构建便携版，在可执行文件旁保留 .portable 和 .winrust 标记文件。
3. 在独立的官方 WinRust 源码中应用 [配套桌面补丁](../../compatibility/winrust-v0.9.1/README.md)，编译并测试相同版本的 rust-explorer 后再考虑替换。
4. 按说明设置桥接标记文件，使其指向便携版配置。快捷方式使用 --open-settings 打开已经运行的设置窗口，开机启动使用 --portable。

不公开安装包、个人配置、私人路径、运行日志或编译生成目录；上游有许可的 WebView2 loader 为构建依赖，保留其许可。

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
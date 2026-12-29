# PecoFence-WinRust 整合包快速使用说明

[English](../QUICK-START.md) | 简体中文 | [繁體中文](QUICK-START.zh-TW.md) | [日本語](QUICK-START.ja.md)

**非官方版本：** PecoFence v0.5.7 + WinRust v0.9.1 x64，发行包 r1。

原作者：[DayuanJiang](https://github.com/DayuanJiang) 与 PecoFence 贡献者；配套 WinRust 来源 [HuhDept/WinRust](https://github.com/HuhDept/WinRust)、Lemxy 和贡献者。保留上游及第三方许可证与署名。本包不是上游官方签名或发布版。

## 使用前

目前仅支持 Windows 11 x64、默认安装位置的原版 WinRust v0.9.1 替换桌面组件，并需要 WebView2 Runtime。已有其他修改版或其他 WinRust 版本时，脚本会因版本或哈希不匹配拒绝覆盖。请保存工作、正常退出其他 PecoFence 实例并备份原布局。下载 ZIP 后核对 SHA256SUMS.txt 的压缩包校验值，解压到长期保留的目录。发布的定制程序未经官方签名；请核对源码并自行判断是否信任。不要用官方更新直接覆盖定制程序。

## 快速安装（不需要编译）

1. 正常双击 Setup.cmd，选择 1 检查版本与文件状态，确定 WinRust 是受支持的原版。
2. 选择 2 安装配套 WinRust 桌面补丁，确认管理员授权及变更。脚本会核实版本和哈希、保留原版；安装完成后保存工作，**自行重启电脑**。不会自动关闭桌面或强制重启。
3. 重启后选择 3，或双击 Open-Settings.cmd 启动便携版 PecoFence，使其在 Enhanced/config/ 生成配置。不要删除 .portable 和 .winrust。
4. 在普通用户模式选择 4，关联此便携版配置。若提示设置不符，在 PecoFence 中调整 hideRealIcons=false、hideInboxWhenIconsShown=true，也可用以下命令：
~~~powershell
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideRealIcons false
.\Enhanced\pecofence-cli.exe --instance winrust-enhanced settings set hideInboxWhenIconsShown true
~~~
5. 需要原生桌面右键创建围栏时可选择 5 注册菜单，不需要则跳过。然后正常创建围栏。

如 Windows PowerShell 执行策略限制脚本，请先审阅脚本，并按所在环境允许的策略使用 PowerShell。本包不会修改或绕过执行策略。

## 回滚与故障排查

选择 6 断开此便携版的桥接标记（普通图标应恢复）；从 PecoFence 正常退出。注册过菜单时选择 8 取消注册。选择 7 恢复经验证的官方 WinRust 组件，然后自行重启。未知版本、哈希不匹配及缺少原版备份时拒绝恢复。禁止删除真实桌面文件；保留已有配置与备份。

## 包内文件

Enhanced/ 为便携版 PecoFence，WinRust/ 为指定版本配套桌面补丁程序，release-tools/ 与 menu-integration/ 是可审阅的脚本，release-manifest.json 和 SHA256SUMS.txt 为版本及哈希清单。配置只在用户运行时于本地生成，不包含任何个人布局、快捷方式、私人路径、凭据或使用记录。源码与补丁见 [公开仓库](https://github.com/Jasper0324/PecoFence-WinRust)。
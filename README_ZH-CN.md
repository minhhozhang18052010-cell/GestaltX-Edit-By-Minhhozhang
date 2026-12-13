<p align="center">
  <img src="GestaltX/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="GestaltX" width="112" height="112">
</p>

<h1 align="center">GestaltX - Minhhozhang 编辑版</h1>

[![Version](https://img.shields.io/badge/version-2.1.0-blue)](https://github.com/minhhozhang18052010-cell/GestaltX-Edit-By-Minhhozhang/releases/tag/v2.1.0)
[![Platform](https://img.shields.io/badge/iOS-27.x-black?logo=apple)](#compatibility)
[![SwiftUI](https://img.shields.io/badge/Swift-SwiftUI-orange?logo=swift)](https://github.com/huamidev/GestaltX)
[![License](https://img.shields.io/badge/license-GPLv3-blue)](LICENSE)

[English](README.md) · [Tiếng Việt](README_VI.md) · [简体中文](README_ZH-CN.md) · [日本語](README_JA.md) · [한국어](README_KO.md) · [Türkçe](README_TR.md)

基于 [huamidev](https://github.com/huamidev) 原版的 GestaltX 修改版，由 [Minhhozhang](https://github.com/minhhozhang18052010-cell) 开发。此版本包含错误修复、额外功能和完整的越南语本地化。

## 此版本的新功能

### 混合漏洞引擎
- **在 worse_query 和 hotd0g 之间切换** — 两种沙盒逃逸漏洞
- 自动回退：如果所选引擎无法访问路径，GestaltX 会自动尝试另一个引擎
- Facet 工具仅使用 hotd0g 访问（无需 App Group）
- 引擎选择保存在设置中

### Facet 工具（新标签页）
- **钱包卡面** — 替换 Apple Pay/Wallet 卡面图片
- **自定义应用图标** — 更改应用图标并自动隐藏原始布局
- **应用角标** — 自定义或清除主屏幕红色角标
- **状态栏** — 覆盖运营商名称、电池百分比、蜂窝信号、双 SIM 指示器
- **相机** — 隐藏相机开关
- **系统调整** — SpringBoard 和全局偏好的隐藏开关
- **通话录音提示音** — 静音提示音
- **备份** — 完整备份历史记录，支持恢复
- **会话日志** — 活动日志，支持导出功能

### 越南语本地化
- 全应用支持越南语
- 包含 11 种语言：英语、越南语、简体中文、繁体中文（台湾/香港）、俄语、波斯语、韩语、西班牙语、日语、土耳其语

### 致谢
- 由 [huamidev](https://github.com/huamidev) & [Minhhozhang](https://github.com/minhhozhang18052010-cell) 开发
- Facet 工具改编自 huamidev 的 Facet 项目
- 越南语本地化和 hotd0g 集成由 Minhhozhang 完成

## 功能概览

### 1. 工具标签页（GestaltX 核心）
- **显示** — 灵动岛、常亮显示、AOD Vibrancy、高亮度 AOD、AOD 翻页、HDR 照片显示、壁纸视差、Liquid Glass 低功耗渲染、PWM/DisplayPort 标志
- **设备** — 型号名称、开机/关机音效、充电限制、轻点唤醒、相机控制、操作按钮、碰撞 SOS、音频混合、空间 FaceTime 音频
- **iPad** — Apple Pencil、舞台管理器功能、iPad 应用兼容性
- **智能** — 区域代码、Apple Intelligence 标志、设备端 Siri、音频智能、个人翻译、照片清理、手写合成、始终倾听 Hey Siri、销售区域选项
- **高级** — Apple 内部标志、InternalBuild 标志、内部设置包、安全研究设备标志
- **字段编辑器** — 读取、搜索、添加、编辑、删除 CacheExtra 字段；本地 plist 导入/导出；类型化值（String、Integer、Real、Boolean、Data、Date、Array、Dictionary）
- **更改** — 自动读取、手动重新读取、分阶段前后审查、验证写入、按预设恢复
- **备份** — 设备编辑前自动初始备份、每次写入前备份、原始值记录；打开、导出、恢复、删除
- **日志与重启** — 实际漏洞阶段日志、手动 NeoSpring 重启

### 2. MG Control 标签页
- 带高级 plist 编辑的 MobileGestalt 字段编辑器
- 导入/导出 plist 文件
- 将导入的 plist 恢复到设备
- 搜索和过滤字段

### 3. 备份标签页
- 查看所有备份及时间戳
- 恢复任何备份
- 导出备份文件
- 删除旧备份

### 4. Facet 标签页（新）
- **钱包卡面** — 扫描钱包卡片、更改卡面图片、恢复原始
- **自定义应用图标** — 从照片或应用图标选择器选择，自动隐藏原始、恢复布局
- **应用角标** — 为任何应用设置/清除角标、清除所有角标
- **状态栏** — 自定义运营商名称、电池百分比、蜂窝信号、Wi-Fi 信号、隐藏图标（蓝牙、专注、VPN 等）、双 SIM 支持
- **相机** — 切换隐藏相机开关
- **系统调整** — 切换 SpringBoard 和全局偏好的隐藏开关
- **通话录音提示音** — 静音/恢复三个通话录音提示音
- **备份** — 查看和恢复所有 Facet 备份
- **会话日志** — 查看带时间戳的活动日志、导出为文件

### 5. 关于标签页
- 版本信息
- 兼容性信息
- 致谢和许可证
- GitHub 仓库链接

## 使用指南

### 入门

1. **安装 IPA** — 使用您自己的配置文件签名（SideStore、AltStore、Sideloadly 等）
2. **首次启动** — 应用会引导您完成欢迎屏幕
3. **选择引擎** — 前往设置 → 漏洞引擎和访问说明，选择 worse_query 或 hotd0g（默认启用自动回退）

### GestaltX 核心功能

#### 显示设置
- 前往 **工具 → 显示**
- 切换灵动岛、AOD、HDR 等预设
- 更改会被暂存 — 应用前查看
- 使用 **恢复** 恢复原始值

#### 设备设置
- 前往 **工具 → 设备**
- 修改型号名称、提示音、充电限制等
- 每个预设都有详细描述

#### iPad 设置
- 前往 **工具 → iPad**（仅限 iPad）
- 配置 Apple Pencil、舞台管理器等

#### 智能设置
- 前往 **工具 → 智能**
- 启用 Apple Intelligence 标志、区域代码、Siri 选项
- 注意：结果取决于设备和 OS 版本

#### 高级设置
- 前往 **工具 → 高级**
- 启用内部标志需明确确认
- 安全研究设备标志用于测试

#### 字段编辑器（MG Control）
- 前往 **MG Control**
- 查看所有 MobileGestalt 字段
- 按键名搜索
- 添加、编辑、删除字段
- 导入/导出 plist 文件

#### 备份
- 前往 **备份**
- 所有更改在写入前自动备份
- 恢复任何备份以撤销更改
- 导出备份以妥善保存

#### 日志与重启
- 前往 **设置 → 日志**
- 查看漏洞阶段日志
- 更改后使用 **NeoSpring** 手动重启

### Facet 工具

#### 钱包卡面
1. 前往 **Facet → 钱包卡面**
2. 扫描钱包卡片（可能需要几秒钟）
3. 选择要更改的卡片
4. 选择新图片（从照片或自定义）
5. 裁剪/预览，然后应用
6. 强制退出钱包并重新打开以查看更改
7. 要恢复：在 **Facet → 备份** 中选择备份 → 恢复

#### 自定义应用图标
1. 前往 **Facet → 自定义应用图标**
2. 选择"添加自定义图标"
3. 从主屏幕选择应用或输入 Bundle ID
4. 选择图标图片（从照片）
5. 裁剪和预览，然后应用
6. 刷新 SpringBoard 以查看更改
7. 要恢复：选择备份 → 恢复，或"恢复所有和原始布局"

#### 应用角标
1. 前往 **Facet → 应用角标**
2. 输入目标应用的 Bundle ID
3. 输入角标数字或文本
4. 应用
5. 要清除所有："清除所有应用角标"
6. 刷新 SpringBoard 以应用

#### 状态栏
1. 前往 **Facet → 状态栏**
2. 启用覆盖：
   - 运营商名称/文本（双 SIM 支持）
   - 电池百分比
   - 蜂窝信号
   - Wi-Fi 信号
   - 隐藏图标（蓝牙、专注、VPN、位置等）
3. 为每个启用的覆盖输入值
4. 应用 → 刷新 SpringBoard
5. 要恢复："恢复原始状态栏"

#### 相机
1. 前往 **Facet → 相机**
2. 切换隐藏相机开关
3. 应用 → 刷新 SpringBoard

#### 系统调整
1. 前往 **Facet → 系统调整**
2. 切换 SpringBoard 和全局偏好的隐藏开关
3. 应用 → 刷新 SpringBoard
4. 注意：某些更改需要不重启 SpringBoard 而直接重启设备（cfprefsd 行为）

#### 通话录音提示音
1. 前往 **Facet → 通话录音提示音**
2. 检查当前状态（默认提示音播放中 / 录音提示音已关闭）
3. 点击"静音录音提示音"以禁用
4. 点击"恢复原始提示音"以重新启用
5. 可选锁定提示音文件以防止系统更改

#### Facet 备份
1. 前往 **Facet → 备份**
2. 查看所有备份及时间戳和类型
3. 选择备份 → 恢复
4. 如需要删除旧备份

#### 会话日志
1. 前往 **Facet → 会话日志**
2. 查看所有带时间戳的活动
3. 导出日志为文件以便调试
4. 如需要清除日志

### 漏洞引擎配置

#### worse_query
- 需要在签名配置文件中包含 App Group 权限
- 最适合 iOS 26/27
- 可以访问 SystemGroup 容器
- 用于 MobileGestalt 和系统设置

#### hotd0g
- 无需 App Group
- 需要匹配的 bundle ID（用于 XPC 连接）
- 可以访问 `/private/var/mobile/Containers`、`/Media`、`/Library`
- 在某些设备上可能无法访问 SystemGroup — 自动回退到 worse_query 处理此问题
- 仅由 Facet 工具使用

#### 混合模式（默认）
- 所选引擎先运行
- 如果失败，自动尝试另一个引擎
- 仅当两个都失败时才显示错误
- 兼具两者优点 — 大多数操作无需手动切换

## 兼容性

支持 **iOS / iPadOS 27.x**。**iOS / iPadOS 26.x 不支持设备端 MobileGestalt 访问。** 由 [worse_query](https://github.com/forcequitOS/worse_query) 和 [hotd0g](https://github.com/lostfnm/hotd0g) 提供支持。SystemGroup 访问需要 iOS 27；可用功能取决于设备和 OS。也支持本地 plist 编辑。

### 漏洞引擎说明
- **worse_query**：需要 App Group 权限；最适合 iOS 26/27
- **hotd0g**：无需 App Group；读/写 `/private/var/mobile/Containers`、`/Media`、`/Library`；在某些设备上可能无法访问 SystemGroup（自动回退到 worse_query 处理此问题）
- **hotd0g 需要匹配的 bundle ID** 才能与 siriactionsd 建立 XPC 连接

签名需要具有至少一个可用 App Group 的证书和配置文件。使用至少一个**共同 App Group** 签名应用及其嵌入的分享扩展，并在重新签名时保留扩展。两个进程在运行时检测其实际签名的 App Group。分发的 IPA 携带 ad-hoc 签名并嵌入这些权限，以便 SideStore 和 AltStore 在重新签名时可以检测到它们；它们不是使用开发者证书签名的。

## 下载

从 [Releases](https://github.com/minhhozhang18052010-cell/GestaltX-Edit-By-Minhhozhang/releases/latest) 下载 IPA。
一些用户报告在 iOS 27 上使用 Safari 下载不完整。如果文件被
报告为损坏或无法解压，请重新下载；可能需要多次尝试。
如果仍然存在，请尝试其他浏览器。原因尚未确认。

## 导入 plist

在文件或其他应用中，选择 MobileGestalt plist 文件，点击**分享**，然后选择 **GestaltX**。分享扩展读取提供的文件并通过共享 App Group 将其传递给应用。如果它没有自动打开，请返回 GestaltX。应用检查来自 GestaltX 导出的设备绑定证明，或至少从此设备获得的两个唯一标识符，然后要求您确认导入。无法验证的文件将被拒绝。以前导入的文件永远不会用作设备标识的参考。

某些原始 plist 不包含唯一设备标识符。首先从此设备上的 GestaltX 导出副本：其验证密钥保留在仅限设备的钥匙串中，永远不会包含在文件中。

共享文件在启动和返回前台时进行检查。待处理的编辑会保留，直到您保存或放弃。确认的导入会作为本地文档打开。**MG Control** 支持添加、编辑、重命名和删除类型化键和值。使用**恢复导入的 Plist**将经过验证的文件恢复到此设备；恢复需要匹配的系统缓存布局和额外确认，会备份当前文件并验证写入。之后重启设备。

## 语言支持

GestaltX 遵循您的 iOS 语言设置，英语为默认和回退语言。波斯语支持从右到左布局。

|| 语言 | 区域 |
|| --- | --- |
|| English | `en` |
|| Tiếng Việt — 越南语 | `vi` |
|| 简体中文 — 简体中文 | `zh-Hans` |
|| 繁體中文（台灣）— 繁体中文（台湾） | `zh-Hant-TW` |
|| 繁體中文（香港）— 繁体中文（香港） | `zh-Hant-HK` |
|| Русский — 俄语 | `ru` |
|| فارسی — 波斯语 | `fa` |
|| 한국어 — 韩语 | `ko` |
|| Español — 西班牙语 | `es` |
|| 日本語 — 日语 | `ja` |
|| Türkçe — 土耳其语 | `tr` |

## 致谢

### GestaltX 原版
- [huamidev](https://github.com/huamidev) — GestaltX 原开发者
- [forcequitOS / Taj C — worse_query](https://github.com/forcequitOS/worse_query)
- [neonmodder123](https://github.com/neonmodder123)
- [skadz108](https://github.com/skadz108)
- [rooootdev — NeoSpring](https://github.com/rooootdev/neospring)
- [Nouvborne — Ketamine](https://github.com/Nouvborne/Ketamine)
- [PoomSmart — MGKeys](https://github.com/PoomSmart/MGKeys)
- [leminlimez — Nugget](https://github.com/leminlimez/Nugget)
- [rooootdev — mond](https://github.com/rooootdev/mond)
- [frs0n — GestaltEdit](https://github.com/frs0n/GestaltEdit)

### Facet 工具
- [huamidev](https://github.com/huamidev) — Facet 项目
- Facet 工具由 [Minhhozhang](https://github.com/minhhozhang18052010-cell) 改编和集成

### 此版本
- [Minhhozhang](https://github.com/minhhozhang18052010-cell) — 越南语本地化、hotd0g 集成、混合引擎、Facet 集成

## 免责声明

仅用于安全研究和教育目的。仅在您拥有或被授权管理的设备上使用。

在进行更改之前请备份您的数据。修改 MobileGestalt 可能导致系统不稳定或需要恢复设备。您对自己应用的更改和产生的风险负责。

## 许可证

[GNU GPL v3](LICENSE) · Copyright © 2026 huamidev & Minhhozhang.

这是 GestaltX 的修改版本。原始项目可在 [huamidev/GestaltX](https://github.com/huamidev/GestaltX) 获取。

<p align="center">
  <img src="https://gavinschneestudio.org/images/video2live/logo.png" alt="Video2LivePhoto 应用图标" width="96" height="96">
</p>

<h1 align="center">Video2LivePhoto</h1>

<p align="center">
  <strong>100% 本地离线的 Mac 视频转实况照片（Live Photo）工具 · 系统级零网络权限 · 支持 7 种语言</strong>
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md"><strong>简体中文</strong></a>
</p>

<p align="center">
  <a href="https://apps.apple.com/cn/app/video2livephoto/id6807438162?mt=12"><strong>前往 Mac App Store 购买（US$0.99 一次买断）</strong></a> ·
  <a href="https://gavinschneestudio.org/products/video2live.html"><strong>产品官网</strong></a> ·
  <a href="https://gavinschneestudio.org/privacy.html#video2livephoto">隐私政策</a> ·
  <a href="https://gavinschneestudio.org/contact.html">联系支持</a> ·
  <a href="https://github.com/GavinHarbus/Video2Live/issues">反馈问题</a>
</p>

<p align="center">
  <a href="https://apps.apple.com/cn/app/video2livephoto/id6807438162?mt=12"><img src="https://img.shields.io/badge/Mac_App_Store-US%240.99_%E4%B8%80%E6%AC%A1%E4%B9%B0%E6%96%AD-493696?style=for-the-badge&logo=apple" alt="Mac App Store 一次性买断"></a>
  <img src="https://img.shields.io/badge/macOS-14.0%2B-black?style=for-the-badge&logo=apple" alt="支持 macOS 14.0 及更高版本">
  <img src="https://img.shields.io/badge/%E8%AF%AD%E8%A8%80-7_%E7%A7%8D%E5%8E%9F%E7%94%9F%E8%AF%AD%E8%A8%80-20694f?style=for-the-badge" alt="支持 7 种语言">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue?style=for-the-badge" alt="MIT 开源协议"></a>
  <a href="https://github.com/GavinHarbus/Video2Live/stargazers"><img src="https://img.shields.io/github/stars/GavinHarbus/Video2Live?style=for-the-badge&logo=github" alt="GitHub Stars"></a>
</p>

<p align="center">
  <code>macOS 14.0+ (Sonoma 及以上)</code> ·
  <code>原生 Swift &amp; SwiftUI</code> ·
  <code>零第三方依赖</code> ·
  <code>Apple Silicon &amp; Intel</code> ·
  <code>7 种界面语言</code> ·
  <code>MIT 开源</code>
</p>

<p align="center">
  <img src="https://gavinschneestudio.org/images/video2live/workspace-hero.png" alt="Video2LivePhoto 在 macOS 上的操作界面：实时视频预览、比例构图（原比例 / 9:16 / 3:4 / 1:1）、声音切换、20 帧缩略图时间轴选段与选封面以及一键转换为实况照片按钮" width="100%">
</p>

---

## 效果演示

https://github.com/user-attachments/assets/b5496849-04d7-4657-bd52-f016626d8bed

> 拖入视频 → 挑选最长 3 秒片段与任意封面帧 → 调整裁剪比例与原声/静音 → 点击**「转换为实况照片」** → 直接保存到 Apple「照片」图库（或导出经过元数据校验的 HEIC + MOV 配对文件）。

---

## 为什么选择 Video2LivePhoto？

想把一段航拍、萌宠、相机短片或壁纸素材变成真正的 Apple 实况照片（Live Photo）——用来设 iPhone 锁屏动态壁纸、发小红书/Instagram/iMessage 实况图，或归档到照片图库——不应该被迫把私人视频上传到不明在线网站，也不该忍受丢失原声、带水印或折腾复杂的快捷指令。

**Video2LivePhoto** 是一款轻量、纯原生的 macOS 应用，100% 基于 **Swift、SwiftUI、AVFoundation、ImageIO、CoreMedia 与 Photos** 打造——**零第三方依赖、零云端上传、系统级零网络权限**。

- **在 [Mac App Store](https://apps.apple.com/cn/app/video2livephoto/id6807438162?mt=12) 支持开发**（**US$0.99 一次性买断**，无订阅、无内购），获取 Apple 官方签名公证版本与自动更新。
- **或在此直接审计源码并免费本地编译**（遵循 [MIT 开源协议](LICENSE)）。

| 对比维度 | Video2LivePhoto | 在线视频转实况网站 | 快捷指令 / 命令行脚本 |
| --- | --- | --- | --- |
| **100% 本地离线，绝不上传原片** | **支持（沙盒系统级零网络权限）** | 不支持（需上传私人视频） | 支持 |
| **可视化 3 秒选段与任意封面帧** | **支持（20 帧缩略图 + 实时预览）** | 简陋或固定封面 | 需手动填写时间戳 |
| **多比例构图（原比例 / 9:16 / 4:3·3:4 / 1:1）** | **支持（画布直拖裁剪定位）** | 常带水印或限制分辨率 | 需手写滤镜参数 |
| **原声控制** | **保留 AAC 原声或一键静音** | 经常丢音 | 取决于脚本实现 |
| **输出元数据回读校验** | **支持（内置 `LivePhotoValidator`）** | 不支持 | 不支持 |
| **保存方式** | **仅添加权限直存照片库 + HEIC/MOV 文件夹导出** | 需手动下载再导入 | 流程繁琐 |
| **定价与透明度** | **US$0.99 一次买断 · MIT 开源可审计** | 广告 / 限额 / 高价订阅 | 免费，但折腾成本高 |

---

## 核心功能

| 核心能力 | 实现方式 |
| --- | --- |
| **时间轴选段与自定义封面** | 20 帧缩略图时间轴自由选取最长 **3.0 秒** 片段，并在片段内精确指定任意一帧作为**封面帧**，保存前可直接动态预览。 |
| **多比例构图与画布直拖裁剪** | 保留**原比例**或裁剪为 **9:16**（iPhone 动态壁纸/竖屏分享）、方向自适应 **4:3 / 3:4** 或 **1:1**。支持直接在预览画布上拖拽定位、双击居中与方向键微调。 |
| **保留原声或一键静音** | 默认保留源视频音频并编码为 **AAC**（单声道 96 kbps / 立体声 160 kbps），也可一键切换**静音**。预览与最终导出的 MOV 始终一致。 |
| **直存照片图库或配对导出** | 仅申请「**仅添加**」照片权限直接导入 Apple「照片」（无法读取你的现有照片库），也可点击按钮旁 `⋯` 菜单**「将配对文件导出到文件夹…」**输出防重名 **HEIC + MOV**。 |
| **保存前自动元数据校验** | `LivePhotoValidator` 在保存前自动回读核验两个文件：检查非空、HEIC 与 MOV 共享 UUID 一致性、H.264 视频轨、时长误差（`≤ 0.1s`）与 `still-image-time` 封面帧时间精度（`≤ 1/15s`）。 |
| **广泛的 macOS 原生格式支持** | 支持 macOS `AVFoundation` 原生可解码的视频——包括包含 H.264、HEVC (H.265) 或 ProRes 轨道的 **MOV、MP4、M4V**，并稳定输出苹果照片规范的 HEIC + H.264/AAC MOV。 |
| **内置 7 种原生界面语言** | v1.2 原生支持**简体中文、繁体中文、英语、日语、韩语、德语、法语**，并完整适配 VoiceOver 辅助功能。 |
| **原生轻量无负担** | 纯 Swift + SwiftUI 编写，同时支持 **Apple Silicon 与 Intel Mac**（需 **macOS 14.0 Sonoma 或更高版本**），无 Electron、无内嵌浏览器内核。 |

---

## 安装方式

### 推荐：Mac App Store（最新 v1.2）

[**前往 Mac App Store 购买 Video2LivePhoto**](https://apps.apple.com/cn/app/video2livephoto/id6807438162?mt=12) — **US$0.99 一次性买断**（各地区售价以当地 App Store 显示为准，[美区链接](https://apps.apple.com/us/app/video2livephoto/id6807438162?mt=12)）。

- 包含全部功能，无订阅、无应用内购买、无需注册账号。
- Apple 官方签名与公证，支持自动更新。

> **系统要求：** macOS 14.0 (Sonoma) 或更高版本，兼容 Apple Silicon 与 Intel Mac。

### 从源码自行编译（MIT 开源免费）

无需购买 App Store 版本，可直接拉取最新源码在 Xcode 中审计与编译：

```bash
git clone https://github.com/GavinHarbus/Video2Live.git
cd Video2Live
open Video2Live.xcodeproj
```

1. 在 Xcode 中选中 **Video2Live** Target → **Signing & Capabilities**，选择你自己的 Apple 开发团队（写入照片图库需要签名）。
2. 按 **`⌘R`** 编译运行，或在终端运行完整单元测试与媒体管线集成测试：

```bash
xcodebuild -project Video2Live.xcodeproj -scheme Video2Live -destination 'platform=macOS' test
```

### 早期版本：v1.0.0 GitHub DMG

早期初始版本 [**v1.0.0 DMG**](https://github.com/GavinHarbus/Video2Live/releases/tag/v1.0.0) 仍保留在 Releases 中免费下载。该版本不含后续新增的裁剪构图、元数据校验与 7 语言支持；如需最新 **v1.2**，请通过 [Mac App Store](https://apps.apple.com/cn/app/video2livephoto/id6807438162?mt=12) 获取或直接从 `main` 分支编译。

---

## 可代码审计的系统级离线隐私

Video2LivePhoto 无后端服务、无分析 SDK、无遥测上报。其 App Sandbox **未申请任何网络权限**——由 macOS 内核物理阻断所有出站联网。你可以直接查阅 [`Video2Live/Video2Live.entitlements`](Video2Live/Video2Live.entitlements)：

```xml
<dict>
	<key>com.apple.security.app-sandbox</key>
	<true/>
	<key>com.apple.security.files.user-selected.read-write</key>
	<true/>
	<key>com.apple.security.personal-information.photos-library</key>
	<true/>
</dict>
```

- **照片图库「仅添加」权限**：搭配 `NSPhotoLibraryAddUsageDescription`，仅用于写入生成的实况照片，**无法读取**你已有的照片库。
- **用户选定文件读写**：仅读取你主动拖入或选取的视频，仅向你明确指定的文件夹导出配对文件。
- 阅读完整 [Video2LivePhoto 隐私政策](https://gavinschneestudio.org/privacy.html#video2livephoto)。

---

## 使用步骤与快捷键

1. **载入视频** — 将 MOV、MP4 或 M4V 视频拖入窗口，或按 **`⌘O`** / 点击**「选取文件」**。
2. **构图与声音** — 选择**原比例**、**9:16**、**4:3 / 3:4** 或 **1:1**，在预览画面上直接拖拽调整裁剪位置（双击居中、方向键微调），并按需切换**声音**或**静音**。
3. **选片段与封面** — 超过 3 秒的视频可在**「片段」**标签下拖动选取 3 秒区间；在**「封面」**标签下精确挑选任意一帧作为实况封面。点击预览右上角实况按钮（或原比例下长按预览）即可实时播放预览。
4. **一键转换** — 点击**「转换为实况照片」**直接导入 Apple「照片」，或点击右侧 **`⋯`** 菜单 → **「将配对文件导出到文件夹…」**保存 `.heic` + `.mov` 到 Finder。

| 快捷键 | 操作 |
| --- | --- |
| `⌘O` | 打开视频文件 |
| `Esc` | 取消当前分析或转换 |
| `⌘0` | 重新唤出主窗口 |
| `←` `→` `↑` `↓` | 沿裁剪轴方向微调裁剪位置 |
| 双击预览画面 | 裁剪位置恢复居中 |

---

## 常见问题

- **转换后的实况照片能同步到 iPhone 设为动态壁纸或发小红书吗？** 可以。保存到 Mac 的 Apple「照片」后，开启 iCloud 照片会自动同步到 iPhone / iPad，直接设为锁屏壁纸或发布到小红书、Instagram、iMessage 均保持完整实况动效；若未开 iCloud，也可导出 HEIC + MOV 配对文件或通过隔空投送分享。
- **提示「需要照片访问权限」怎么办？** 前往**系统设置 → 隐私与安全性 → 照片**开启 Video2LivePhoto 权限；或者直接点击**「改为导出」**将配对的 HEIC + MOV 保存到 Finder，完全无需照片库权限。
- **为什么某些 MKV / WebM 文件打不开？** Video2LivePhoto 直接调用 macOS 原生 `AVFoundation` 解码以保持轻量与稳定，建议先将非常见封装转为 H.264/HEVC 编码的 MP4 或 MOV。

仍有疑问？欢迎[提交 GitHub Issue](https://github.com/GavinHarbus/Video2Live/issues) 或前往 [Gavin Schnee Studio 联系页面](https://gavinschneestudio.org/contact.html)。

---

## 来自 Gavin Schnee Studio 的更多原生 Mac 应用

如果 Video2LivePhoto 帮到了你，欢迎给本仓库点一颗 **Star**，或在 [**Mac App Store**](https://apps.apple.com/cn/app/video2livephoto/id6807438162?mt=12) 支持我们持续打磨独立 Mac 工具。

访问 [**gavinschneestudio.org**](https://gavinschneestudio.org) 探索更多隐私优先的原生工具：

- [**BlurReel**](https://gavinschneestudio.org/products/blurreel.html)（[GitHub](https://github.com/GavinHarbus/BlurReel)）— 100% 本地离线的 Mac 4K 10-bit HDR 视频人脸与物体自动追踪打码工具，系统级零网络权限。
- [**FrameKit**](https://gavinschneestudio.org/products/framekit.html) — 免费的 Mac 窗口精准调尺寸与像素级 PNG 截图工具。
- [**NyxAstra**](https://gavinschneestudio.org/products/nyxastra.html) — 本地优先的 GPT-Image 工作室，支持标准化可复用提示词模板。

---

## 开源协议

[MIT](LICENSE) © 2026 [Gavin Schnee Studio](https://gavinschneestudio.org)

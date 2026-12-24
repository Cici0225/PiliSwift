# PiliSwift

PiliPlus 的 Swift 重建（自用侧载，不上架）。Bundle ID `com.cici0225.piliswift`，最低 iOS 26，Swift 6，全 SwiftUI + XcodeGen。

路线（用户定）：慢而仔细；先用 Swift 复刻全部 UI 布局，再逐步补核心功能与细节；参考小满 Swifth 重建步骤——先壳、后塞功能、每批 CI 绿 + IPA 真机验再推进。

## 批次

- 批次0 壳（当前）：工程、原生 TabView 首页/动态/我的 + 搜索圆钮、底栏收缩、首页六 Tab、74 条路由空壳、主题与图标、CI 未签 IPA。能看到壳与导航；还看不到任何真实内容与功能。
- 批次1 UI 复刻-主干：首页六 Tab 卡片、动态卡、我的页、搜索页（假数据）。
- 批次2 UI 复刻-播放：播放页布局、控制层、简介/评论双 Tab、各面板静态复刻。
- 批次3 UI 复刻-其余：空间、消息、直播间、专栏、设置全组、登录页。
- 批次4 核心功能：登录、推荐/热门接口、DASH→本地 HLS + AVPlayer 播放、弹幕、评论。
- 批次5 功能补齐：动态、收藏/历史/稍后、搜索结果、双语字幕、倍速/画质、PiP、DLNA。
- 批次6 细节收尾：直播、专栏、私信、离线缓存、设置逐项接通、统一体验核对、发布。

播放主线参考 cilicili / Swiftlili / ATV-Bilibili-demo 的 DASH→本地 HLS Bridge + AVPlayer 硬解；控件与动画用系统原生（TabView minimize、glassEffect、NavigationStack、searchable），不自绘模拟。

## 构建

CI：`.github/workflows/build-ipa.yml`（权威副本在 `ci/build-ipa.yml`，连接器无 workflow 写权限，网页端同步），macos-15 + Xcode 26.3，出未签名 IPA artifact。

本地：`bash scripts/build-ipa.sh`（需 Xcode + XcodeGen）。

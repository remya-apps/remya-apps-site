#import "/components.typ": *

#title[更新日志]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- Remy'a 应用共享一种界面语言。默认跟随系统语言。选择语言不会更改系统区域设置。缺少的翻译仍显示英文。
- 键盘快捷键可以在按下按键时运行，也可以在松开时运行。单独的左或右 Super 只允许作为松开时触发的快捷键。未带松开标记的现有快捷键仍是按下时触发的快捷键。
- 自动亮度的摄像头读数间隔可以是 1 到 120 的任意整数分钟。默认是 5。原有选项 1、5、15 与 30 仍然有效。
- 暗室会立刻变暗：低于 1 lux 的第一次摄像头读数会使用默认曲线，而不是保持当前亮度。
- 被遮挡的摄像头会停止定时读数，并保持亮度不变。暂停结束时（屏幕开启、盖子打开或唤醒），或再次打开自动亮度时，读数会恢复。若隐私开关已经关闭，则不会启动测量。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[发布说明]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 自动亮度可以在每台受支持的显示器上跟随光线。在您开启之前，它保持关闭。Core 使用环境光传感器或日光估计，并且仅在您选择摄像头时才使用摄像头。
- 手动调节亮度后，该亮度会保持到光线发生变化。您可以重置已学习的亮度，也可以将某台显示器排除在外。
- 更改共享主题或外观后，更不容易在另一次更新之后一直处于阻塞状态。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.6.0")[发布说明]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- 当某项已托管的系统偏好在 Remy'a 之外发生变化时，如果 Core 能够验证新值，它会在刷新时更新已保存的快照。这次更新不会写回桌面。待确认项与失败的写入保持原样。
- 用于语法高亮的共享代码主题、共享的 Material 文件图标，以及包含 SVG 与更多位图格式的图片预览。
- 变更后的应用注册会在下一次请求时被读取。Core 无需重启。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.5.0")[发布说明]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- 为 Remy'a 应用提供共享的时间与日期格式以及字体列表：12 小时或 24 小时时间、短日期、一周的第一天，以及显示字体、等宽字体与表情字体。
- 设置搜索会把精确的名称和 ID 排在最前，其次是前缀，然后是更宽泛的匹配。
- 键盘重复、Num Lock、感知键盘布局的快捷键，以及声音设备的配置文件与端口。
- USB 安全密钥：列出并删除可发现的通行密钥。只运行一个应用的信息亭会话，带有嵌套预览和可选的登录会话。
- 导出并恢复共享的 Material 主题，并为 Remy'a 应用提供共享的文件与文本预览。
- 后台服务在重新加载后占用更少内存。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[发布说明]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 共享 Google 账号服务：基于 PKCE S256 + OpenID Connect 的桌面端 OAuth 流程，令牌存储在 Secret Service 密钥环（`libsecret`）中；支持可选头像同步、只读 Google 日历快照以及 Google Tasks 读写操作。
- 通过 `hyprsunset` 实现按显示器隔离的软件调暗，并为在原始背光 `1` 下已验证可见的面板提供可选的 `REMYA_BACKLIGHT_RAW_ONE` 环境变量。
- 在 `remya_ui` 中提供统一的 MD3E 选项控件（`SettingsSegmentedButton` 与 `SettingChoice`）。
- 新增 NixOS 开发 shell（`shell.nix`、`nix/flutter-shell.nix`）及调试指南。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.3.0")[发布说明]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共享 Material 主题与个人头像，可在任意 Remy'a 应用中编辑。
- 支持选择触摸屏所对应的显示器。
- 显示各磁盘卷是否已加密（只读）。
- 提高可靠性：为等待凭据增加超时限制，且应用会自动重新连接到实时更新流。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.2.0")[发布说明]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 从 Settings 拆分后的首个独立 Beta 版本：包含后台守护服务、`remya` 命令行工具、应用偏好设置存储、稳妥的系统设置托管机制以及可选的系统更新器。
- #link("https://github.com/remya-apps/remya-core/releases/tag/v0.1.0")[发布说明]

#import "/components.typ": *

#title[更新日志]

= v0.7.0 #release-date("2026-12-28") #badge("beta", "Beta")

- *编辑模式*：按住任意胶囊 250 ms，或在快捷设置中按下 *编辑磁贴*。在分组之间拖动胶囊、拖动整个分组、选择哪个分组保持居中，或隐藏某个胶囊。快捷设置胶囊不能隐藏。在同一模式下，可以调整大小、重新排列、添加或移除快捷设置磁贴。快捷设置获得焦点时，#kbd("Ctrl") + #kbd("Z") 撤销，#kbd("Ctrl") + #kbd("Y") 重做。磁贴编辑在 *完成* 或 #kbd("Escape") 之前保持为草稿。关闭侧边栏会丢弃未保存的磁贴编辑。
- *语言*：界面跟随 Core 的共享语言（20 种语言）。*设置 → 语言*（`remya_bar --settings language`）会应用到每一款 Remy'a 应用。
- *任务*：*正在处理*、*今天*、*即将到来* 和 *稍后*。到期日晚于即将到来范围（3、7 或 14 天）的任务会出现在 *稍后* 下。
- *电池*：电源模式显示图标。性能模式的标签为 *Perf*。颜色跟随电量、省电模式或低电量，并使用与天气卡片相同的颜色角色。
- *托盘*：菜单保持紧凑，过长时可以滚动。
- *AI 额度*：即使不在会话 PATH 中也能找到 `codexbar`，包括 Homebrew 与 `~/.local/bin`。
- 需要 Core `v0.7.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.7.0")[发布说明]

= v0.6.0 #release-date("2026-12-22") #badge("beta", "Beta")

- *暂存架*：用 #kbd("Ctrl") + #kbd("V") 粘贴剪贴板图片。在预览中编辑已暂存的文本，并打开文件所在位置。行内按钮不再需要等待双击。
- *快捷设置*：亮度滑块上的图标可打开或关闭自动亮度。自动调节不会显示亮度浮层。
- *天气*：随天气变化的配色跟随天气图标。多云与雾保持应用主题。
- 需要 Core `v0.6.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.6.0")[发布说明]

= v0.5.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *工作区*：将指针指向某个工作区可预览其中的窗口，也可将窗口拖到另一个工作区。
- *暂存架*：空的暂存架保持紧凑。有内容时，列表旁带有预览，包括高亮的代码与图片。
- *天气*：逐小时图表会在温度曲线后方绘制降水量。
- *快捷设置*：屏幕标尺磁贴会打开 #link("/docs/screen-capture")[Screen Capture] 0.6.0 或更新版本中的标尺。
- *升级*：如果 Bar 设置中已有 `[actions]` 表，请添加 `ruler = ""`，以便屏幕标尺磁贴继续使用默认命令。
- 需要 Core `v0.5.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[发布说明]

= v0.4.1 #release-date("2026-12-05") #badge("beta", "Beta")

- 修复了快捷设置中的录屏与取色器入口，以配合 Screen Capture v0.5.0。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.1")[发布说明]

= v0.4.0 #release-date("2026-12-05") #badge("beta", "Beta")

- *计时器*：倒计时、闹钟与秒表，带有时间胶囊与面板，并可将一个计时器固定到桌面。
- *暂存架*：文件、文本与新下载的内容。将项目拖到状态栏、在面板中粘贴，或使用 `remya_bar shelf`。
- *命令*：`remya_bar timer`、`stopwatch` 与 `shelf` 与已经在运行的状态栏通信。它们不会启动状态栏。
- *时间与日期*：时钟使用共享的 Remy'a 时间与日期格式。
- *AI 额度*：不再限制最多固定三个服务商。未固定任何服务商时，状态栏会显示每一个已追踪的服务商。额度偏低时，紧凑胶囊会显示最紧迫时间窗口的重置时间。
- *资源*：资源卡片关闭期间，GPU 利用率历史仍保持填充。可见的小组件会自行更新，系统指标仅在屏幕上有内容需要时才采样。
- 需要 Core `v0.4.0`。#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.4.0")[发布说明]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- *天气*：新增天气状态栏项目与预报面板，支持逐小时和 7 天预报、已保存地点、单位设置及随天气变化的配色。
- *时钟卡片中的日历与任务*：新增只读 Google 日历集成（支持月、周和日程视图及会议链接）以及 Google Tasks 集成（*正在处理*、*今天* 和 *即将到来* 视图，支持完成与撤销任务；完整编辑将在浏览器中打开 Google Tasks）。
- *Google 账号*：在 *设置 → 账号* 中新增可选的 Google 账号登录与头像同步。
- *布局设置*：重新设计了布局设置，支持逐行排列胶囊、实时胶囊预览、按卡片设置悬停或点击触发，以及可配置的系统卡片刷新率和图表历史范围。
- *通知*：重新设计了分组通知历史与桌面提示弹窗，新增左/右侧弹窗位置设置，以及通过“全部清除”一并清除重要通知的选项。
- *OSD 与调暗*：支持通过鼠标拖拽音量和亮度浮层滑块，并将软件调暗限定在所选输出显示器上。
- *快捷设置与键盘*：在快捷设置中新增深色模式、飞行模式、省电模式、麦克风静音与 #link("/docs/launcher")[Launcher] 剪贴板工具，并在屏幕键盘上增加了 Launcher 的 *字符* 与 *剪贴板* 按钮。
- *破坏性变更*：随着任务模块迁入时钟卡片，使用 `remya-bar.tasks-clock` 偏好设置替代了原有的 `remya-bar.tasks`。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.3.0")[发布说明]

= v0.2.1 #release-date("2026-11-18") #badge("beta", "Beta")

- 音量、静音与亮度浮层现可在应用全屏时正常显示。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.1")[发布说明]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 支持选择状态栏停靠在顶部或底部（*设置 → 布局*）。面板、菜单、提示框与弹窗均会随之翻转方向，且布局变化带有动画过渡。
- 共享 Material 主题与个人头像，会在设置窗口打开前预先生效。
- 状态栏、面板与设置现作为同一个应用协同运行，状态栏重建时系统状态图表会保留历史数据。
- 提升了显示器重新连接后的恢复稳定性。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.2.0")[发布说明]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 首个 Beta 版本，现基于 Remy'a Core `v0.1.0` 构建，配备独立设置窗口以及可响应系统事件的弹出浮层。
- #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0")[发布说明]

= 开发预览版

- *`v0.1.0-dev.20261111.0`（2026-11-11）*：重启后保留的通知历史、AI 用量项目与面板，以及显示器断开或电脑休眠唤醒后的恢复能力。（#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[发布说明]）
- *`v0.1.0-dev.20261109.0`（2026-11-09）*：首个开发预览版，包含每台显示器上的状态栏、工作区、媒体、托盘、时钟、系统状态、电池、NVIDIA GPU 状态以及快捷设置。（#link("https://github.com/remya-apps/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[发布说明]）

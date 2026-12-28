#import "/components.typ": *

#title[更新日志]

= v0.8.0 #release-date("2026-12-28") #badge("beta", "Beta")

- 界面跟随共享的 Remy'a 语言。可从 20 种语言中选择，或保持系统语言。语言设置页面会把这一选择应用到每一款 Remy'a 应用。
- 截图、录屏、编辑、文字识别、屏幕标尺、命令行与已保存的偏好设置行为与 `v0.7.1` 相同。
- 需要 Remy'a Core `v0.7.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[GitHub 发布说明]

= v0.7.1 #release-date("2026-12-26") #badge("beta", "Beta")

- 多显示器上的捕获遮罩层打开得更快。
- 快速启动会忽略空闲时发生的显示器布局变化，因此下一次捕获仍能开始。
- 需要 Remy'a Core `v0.6.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.1")[GitHub 发布说明]

= v0.7.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 滚动截图可以手动滚动。按 #kbd("M") 或选择 *手动滚动*，滚动页面，然后选择 *完成*。
- 自动滚动会让指针不进入截图，在您使用指针时暂停，并允许您单击滚轮应转动的位置。
- 区域遮罩层打开更快。快速启动在空闲时占用更少内存。
- 需要 Remy'a Core `v0.6.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.7.0")[GitHub 发布说明]

= v0.6.0 #release-date("2026-12-16") #badge("beta", "Beta")

- *屏幕标尺*：`remya_screen_capture ruler` 测量距离与面积。它会吸附到附近的边缘，在缩放后的显示器上可以报告逻辑像素或物理像素。
- 在录制开始前，于录制准备栏中选择麦克风。
- 截图文件名遵循一种模式。默认值为 `Screenshot_{date}_{time}`。
- 标注编辑器新增聚光灯与圆角矩形。
- 如果某项已保存的设置无效，Screen Capture 会在捕获开始前报告。
- 需要 Remy'a Core `v0.5.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.6.0")[GitHub 发布说明]

= v0.5.0 #release-date("2026-12-05") #badge("beta", "Beta")

- 文字与二维码捕获模式会从区域或窗口复制识别出的文字或解码后的二维码。文字识别离线运行（PP-OCRv6），提供快速、均衡与精确模型。
- `remya_screen_capture screen` 捕获指针所在的屏幕并显示结果栏，不显示选区遮罩层。
- 标注编辑器可从截图中采样颜色，并以每种字体自身的字样预览。
- *破坏性变更：* 截图操作改为子命令。`remya_screen_capture --record` 现为 `remya_screen_capture record`，`remya_screen_capture --color-picker` 现为 `remya_screen_capture color`。请更新脚本和 Hyprland 快捷键绑定。`--settings [page]` 与 `--background` 不变。新命令：`window`、`text`、`qr` 与 `screen`（`region` 仍是默认）。
- 关闭一次捕获会释放其遮罩表面。
- 需要 Remy'a Core `v0.4.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.5.0")[GitHub 发布说明]

= v0.4.2 #release-date("2026-11-28") #badge("beta", "Beta")

- 显示器布局变化会取消进行中的截图并释放捕获锁。
- 关闭选区会在剪贴板工作之前释放锁，因此下一次截图不会被阻塞。
- 原生窗口变更会等到 GTK 完成绘制。
- 捕获后端启动失败后，截图快捷键可以重试。
- 需要 Remy'a Core `v0.3.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.2")[GitHub 发布说明]

= v0.4.1 #release-date("2026-11-27") #badge("beta", "Beta")

- 在常驻模式下，截图快捷键可能会显示上一次截图的选区与操作按钮。
- 需要 Remy'a Core `v0.3.0`。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.1")[GitHub 发布说明]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 通过 `top.remya.screen_capture.gui.service`（`--background`）提供可选的快速启动模式（`resident-startup`，默认开启），让截图遮罩层得以瞬间打开。
- 左键拖拽选区现同时提供 *复制*（`Ctrl+C`）与 *编辑*（`Enter`）；右键拖拽选区与右键点击会打开包含 *扫描二维码*（复制解码文本并支持一键打开 `http`/`https` 链接）的选区工具。
- 更清晰的多显示器预览、独立的取色器模式，以及将区域拖拽限制在起始显示器范围内。
- 区域模式下放大镜旁显示指针操作提示、遮罩层获得焦点时立即响应 `Esc`、编辑器选区手柄显示缩放光标、支持 Hyprland 命名工作区，以及为停靠的录屏工具栏添加拖出手柄。
- 设置界面更新为使用来自 `remya_ui` 的统一 MD3E 选项控件（需要 Remy'a Core `v0.3.0`）。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.4.0")[GitHub 发布说明]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共享 Material 主题现会在截图、编辑器和设置窗口显示前预先生效。
- 更流畅的图像编辑体验，并在视频编辑器时间轴中新增逐帧步进与裁剪手柄。
- 录屏工具栏中的音频开关更清晰直观，工具栏拖拽也更加跟手流畅。
- 当辅助进程停止响应时，截图流程能够更可靠地恢复。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.3.0")[GitHub 发布说明]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 新增独立的设置窗口（`remya_screen_capture --settings`）；录屏与取色器偏好设置现由 Remy'a Core 托管保存。
- 打开截图遮罩时立即冻结屏幕画面。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.2.0")[GitHub 发布说明]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- 首个 Beta 版本：区域、窗口与滚动长截图、标注编辑器、带实时涂鸦的屏幕录制、视频裁剪与导出，以及取色器。
- #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.1.0")[GitHub 发布说明]

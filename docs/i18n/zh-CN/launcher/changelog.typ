#import "/components.typ": *

#title[更新日志]

= v0.5.0 #release-date("2026-12-28") #badge("beta", "Beta")

- 打开 Launcher、剪贴板历史和字符的全局快捷键可以在设置中更改。单独轻按 Super 会记录为松开时触发的快捷键。Launcher 不会自行安装这些绑定。
- Launcher 内部使用的快捷键可以更改、清除或重置。原先的组合仍是默认值。#kbd("Alt") + #kbd("1")–#kbd("9")、作用域前缀、#kbd("Right") 补全以及网页引擎的 #kbd("Tab") 保持固定。
- 界面跟随共享的 Remy'a 语言。语言页面会写入这一共享选择，因此它会应用到每一款 Remy'a 应用。
- 俄语与乌克兰语的剪贴板上限提示会对 1 和 21 这类数量使用正确的复数形式。
- 需要 Remy'a Core `v0.7.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub 发布说明]

= v0.4.0 #release-date("2026-12-22") #badge("beta", "Beta")

- 计算器接受分组与自然语言日期，包括括号、月份名称、`3 days ago` 与 `in 2 weeks` 等短语，以及中文写法。当查询明确是日期运算时，同样的读法也会出现在 *全部* 中。
- 缺失或过期的汇率会在每次会话中刷新一次。货币结果会显示旗帜，在四舍五入后的金额后标出 `approx.`，并将汇率与 ECB 日期分两行列出。更新失败时仍可刷新。
- 使用 #kbd("Ctrl") + 数字键切换作用域时，会保留当前查询。
- 符号可以按日常名称与 LaTeX 命令查找，例如用 `in`、`belong to` 或 `\in` 查找 ∈。精确的符号名称会排在仅包含该词的表情之前。
- 需要 Remy'a Core `v0.6.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.4.0")[GitHub 发布说明]

= v0.3.0 #release-date("2026-12-16") #badge("beta", "Beta")

- 日期运算：加上或减去一段时间、比较两个日期，以及在时区之间转换时间。
- 固定一种计算类型（数学、单位、货币、日期或位运算），使下一次输入保持在该类型。固定的历史记录在关闭再打开 Launcher 后仍然保持固定。
- 文件结果使用共享的 Material 文件图标。预览包括 SVG 与位图。
- 需要 Remy'a Core `v0.5.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.3.0")[GitHub 发布说明]

= v0.2.0 #release-date("2026-12-05") #badge("beta", "Beta")

- 应用、文件、书签与浏览器历史共用同一套排序，因此 *全部* 会把最相关的结果放在最前。
- 右键点击一条结果即可打开它的操作。
- 每种结果都有各自的字形形状。
- 符号与生成的表情目录及其搜索共用同一套机制。
- 复制一个字符或计算器答案时，若剪贴板服务保存了这次复制，Launcher 会关闭。
- 需要 Remy'a Core `v0.4.0`。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[GitHub 发布说明]

= v0.1.1 #release-date("2026-11-27") #badge("beta", "Beta")

- 在常驻模式下，重新打开 Launcher 后的第一个 #kbd("Esc")、#kbd("Enter") 或其他按键不再被丢弃。
- 仍基于 Remy'a Core `v0.3.0` 构建。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.1")[GitHub 发布说明]

= v0.1.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 首个 Beta 版本，基于 Remy'a Core `v0.3.0` 构建。
- 可配置的常驻启动模式（`--background` 与 `top.remya.launcher.gui.service`），可通过设置中的 *启动模式* 控制。
- 直达字符模式的入口（`remya_launcher --characters` 与 #kbd("Ctrl") + #kbd("8")），并提供统一的 *全部*、*表情* 与 *符号* 筛选器。
- 计算器新增化学计算：支持摩尔质量与浓度换算。
- 统一各作用域快捷键与导航操作（#kbd("Ctrl") + #kbd("1") 切换全部、#kbd("Ctrl") + #kbd("2") 切换应用、#kbd("Ctrl") + #kbd("8") 切换字符；#kbd("Right") 自动补全文件路径与 URL；#kbd("Tab") 循环切换网页搜索引擎）。
- 跨会话持久化保留网页历史记录的网站图标。
- 在文件与网页设置中采用统一的 Material Design 3 Expressive 选项控件。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0")[GitHub 发布说明]

= v0.1.0-dev.20261118.0 #release-date("2026-11-18") #badge("dev", "Dev")

- 首个带版本号的开发预览版。
- “全部”与“应用”搜索，以及窗口切换器。
- 文件：文件名与文件内容搜索、实时预览及快捷操作。
- 网页：可选启用的浏览器配置文件与搜索引擎关键词。
- 计算器、离线 Emoji 18 与符号库以及剪贴板历史。
- #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[GitHub 发布说明]

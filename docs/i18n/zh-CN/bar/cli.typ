#import "/components.typ": *

#title[命令行]

可执行文件为 `remya_bar`，安装在 `~/.local/bin` 目录中。

= 命令与参数

#table(
  columns: 2,
  table.header([命令], [行为]),
  [`remya_bar`], [在所有已连接的显示器上启动 Remy'a Bar，或唤醒已经在运行的实例。],
  [`remya_bar --settings [page]`], [打开独立的设置窗口，可选择直接跳转到下方列出的指定页面 ID。],
  [`remya_bar timer`], [列出倒计时，或用一段时长添加计时器、用一个钟点添加闹钟。`pause`、`resume`、`cancel`、`snooze`、`pin` 与 `wait` 控制正在运行的状态栏。],
  [`remya_bar stopwatch`], [启动、切换、记圈或重置秒表。不带动词时，打印它是否正在运行。],
  [`remya_bar shelf`], [列出已暂存的文件与文本。`add`、`copy`、`open`、`rm`、`clear`、`paste` 与 `show` 管理暂存架。`paste` 会暂存文件、文本或剪贴板图片。],
)

计时器、秒表与暂存架命令与已经在运行的状态栏通信。它们不会启动状态栏。如果 Bar 未在运行，它们会以 “Remy'a Bar is not running” 退出。

= 设置页面 ID

#table(
  columns: 2,
  table.header([页面 ID], [页面]),
  [`layout`], [布局],
  [`sidebar`], [快捷设置磁贴与可选的自定义命令],
  [`osd`], [屏幕浮层显示（包含最小 `hyprsunset` 伽马值）],
  [`weather`], [天气],
  [`calendar`], [日历],
  [`notifications`], [通知],
  [`ai-ring`], [AI 额度圆环],
  [`tasks`], [任务（Tasks）],
  [`language`], [共享界面语言],
  [`material-theme`], [共享 Material 主题（通过 Core 同步）],
  [`account`], [Google 账号与共享个人头像],
  [`formats`], [时间与日期格式，与其他 Remy'a 应用共享],
)

= D-Bus 快捷键信号

Bar 会在会话总线的 `/top/remya/bar` 对象路径上监听 `top.remya.bar.Shortcuts` 接口的信号。每个信号均接收 Hyprland 实例签名（`$HYPRLAND_INSTANCE_SIGNATURE`）作为参数：

#table(
  columns: 2,
  table.header([信号], [效果]),
  [`ToggleSidebar`], [切换快捷设置侧边栏],
  [`VolumeUp` / `VolumeDown`], [调节音量并显示屏幕浮层],
  [`VolumeMute`], [切换静音状态并显示屏幕浮层],
  [`BrightnessUp` / `BrightnessDown`], [调节亮度并显示屏幕浮层],
)

示例：

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

请参阅 #link("/docs/bar/install")[安装与更新] 获取可直接使用的 Hyprland 快捷键绑定配置。

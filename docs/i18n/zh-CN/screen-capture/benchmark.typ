#import "/components.typ": *

#title[性能测试]

发布性能测试测量区域遮罩层打开的速度，以及预热进程在空闲时的开销。已安装的程序包未通过时，相应版本不会发布。README 中的 Performance 一行即为此结果。

= 目的

截图快捷键只有在屏幕上的内容变化之前就把遮罩层打开，才真正有用。Screen Capture 可以按需启动，也可以保持常驻。常驻进程同样必须保持小巧，因为它在等待下一次快捷键。这项检查会在每一台已连接的显示器上打开真实的区域遮罩层。它不录制视频，也不运行编辑器。

= 测量方式

Screen Capture 仓库中的 `benchmark/run.py` 负责各项上限。计时与采样代码是共用的，位于 Remy'a Core 的 `tool/benchmark/`。脚本测量已安装的 `~/.local/bin/remya_screen_capture`。

启动时间是丢弃一次预热之后 10 次打开的中位数。计时在命令启动之前开始，在每一台显示器上的区域遮罩层都以最终尺寸提交了 Flutter 内容时停止。该时刻从 Wayland 协议日志读取，因此不包含合成器之后的呈现延迟。一个图层只有在其父表面已映射、且 Flutter 子表面拥有配置尺寸的缓冲区之后才计入。

- *按需启动* 在关闭快速启动的情况下运行 `remya_screen_capture region`。每次打开都是一个新进程。按 Escape 将其关闭。
- *常驻* 是开启快速启动时的同一命令。由预热进程响应。
- *内存* 是该预热进程及其子进程在 60 秒空闲期间的 PSS 中位数，在三次打开并关闭之后采集。
- *CPU* 是同一窗口内 `top.remya.screen_capture.gui.service` cgroup 的 CPU 均值，表示为单个核心的百分比。

运行会切换 `resident-startup`，并在结束时恢复它与预热单元。开始之前请关闭 Screen Capture。遮罩层会打开和关闭数分钟，因此请不要操作键盘和指针。

请在接通交流电源、平时的 Hyprland 会话中运行，使用平时的显示器，并且不要同时进行构建或其他重负载工作。只比较显示器配置相同的各次运行。计时会等待每一路输出，因此不同的显示器布局是不同的测量。

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.7.1

于 2026-12-26 在配备 3 台显示器的 Intel Core Ultra 7 255H 上测得。每项启动数字都是 10 次打开的中位数。本版本的上限为 500 ms、100 MiB 与 1% CPU。

#table(
  columns: 4,
  table.header([指标], [结果], [上限], [含义]),
  [按需启动], [391 ms], [500 ms], [每次打开都是新进程，快速启动关闭。],
  [常驻], [194 ms], [500 ms], [由预热进程响应，覆盖每一台显示器。],
  [内存], [65 MiB], [100 MiB], [预热应用在 60 秒空闲期间的 PSS 中位数。],
  [CPU], [单核的 0.1%], [1%], [该窗口内预热单元的 CPU 均值。],
)

开启快速启动时，区域遮罩层在 194 ms 内打开，空闲时保持 65 MiB 常驻，占用单个 CPU 核心的 0.1%；按需启动则为 391 ms。

已提交的记录是 #link("https://github.com/remya-apps/remya-screen-capture/blob/v0.7.1/benchmark/results/0.7.1.json")[`benchmark/results/0.7.1.json`]，包含每一次样本以及程序包的 SHA-256。

环境准备与其他检查见 #link("/docs/screen-capture/development")[开发] 页面。

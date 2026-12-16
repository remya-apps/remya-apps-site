#import "/components.typ": *

#title[性能测试]

发布性能测试测量 Launcher 打开的速度，以及预热进程在空闲时的开销。已安装的程序包未通过时，相应版本不会发布。README 中的 Performance 一行即为此结果。

= 目的

Launcher 可以按需启动，也可以常驻，以便下一次按键打开一个已经预热的窗口。两种模式都必须保持迅速，常驻进程也必须保持小巧，因为它会在整个会话期间运行。这项检查在 Hyprland 上使用真实的覆盖层。它不是组件测试。

= 测量方式

Launcher 仓库中的 `benchmark/run.py` 负责各项上限。计时与采样代码是共用的，位于 Remy'a Core 的 `tool/benchmark/`。脚本测量已安装发布版中的 `~/.local/bin/remya_launcher`。

启动时间是丢弃一次预热之后 10 次打开的中位数。计时在命令启动之前开始，在启动器窗口以最终尺寸提交 Flutter 内容时停止。该时刻从 Wayland 协议日志（`WAYLAND_DEBUG`）读取，因此不包含合成器之后的呈现延迟。一个图层只有在其父表面已映射、且 Flutter 子表面拥有配置尺寸的缓冲区之后才计入。GTK 的第一个透明父表面，以及仍为旧尺寸的缓冲区，都不会停止计时。

- *按需启动* 在关闭快速启动的情况下运行 `remya_launcher --toggle`。每次打开都是一个新进程。
- *常驻* 是开启快速启动时的同一命令。预热进程作出响应，窗口再用一次 `--toggle` 关闭。
- *内存* 是该预热进程及其子进程在 60 秒空闲期间的 PSS 中位数，在三次打开并关闭之后采集。
- *CPU* 是同一窗口内 `top.remya.launcher.gui.service` cgroup 的 CPU 均值，表示为单个核心的百分比。

运行会切换 `resident-startup` 偏好，并在结束时恢复该偏好与预热单元。开始之前请关闭 Launcher。窗口会打开和关闭数分钟，因此请不要操作键盘和指针。

请在接通交流电源、平时的 Hyprland 会话中运行，使用平时的显示器，并且不要同时进行构建或其他重负载工作。只比较显示器配置相同的各次运行。

#raw("python benchmark/run.py", block: true, lang: "fish")

= v0.3.0

于 2026-12-16 在配备 3 台显示器的 Intel Core Ultra 7 255H 上测得。本次运行通过。每项启动数字都是 10 次打开的中位数。

#table(
  columns: 4,
  table.header([指标], [结果], [上限], [含义]),
  [按需启动], [455 ms], [600 ms], [每次打开都是新进程，快速启动关闭。],
  [常驻], [106 ms], [150 ms], [由预热进程响应。],
  [内存], [136 MiB], [170 MiB], [预热应用在 60 秒空闲期间的 PSS 中位数。],
  [CPU], [单核的 0.1%], [1%], [该窗口内预热单元的 CPU 均值。],
)

开启快速启动时，Launcher 在 106 ms 内打开，空闲时保持 136 MiB 常驻，占用单个 CPU 核心的 0.1%；按需启动则为 455 ms。

已提交的记录是 #link("https://github.com/remya-apps/remya-launcher/blob/v0.3.0/benchmark/results/0.3.0.json")[`benchmark/results/0.3.0.json`]，包含每一次样本以及程序包的 SHA-256。

环境准备与其他检查见 #link("/docs/launcher/development")[开发] 页面。

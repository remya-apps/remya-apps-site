#import "/components.typ": *

#title[性能测试]

发布性能测试检查已安装的 Bar 在真实 Hyprland 会话中空闲时，是否仍处于内存与 CPU 预算之内。该程序包未通过检查时，相应版本不会发布。README 中的 Performance 一行即为此结果。

= 目的

Bar 随图形会话启动并一直运行，因此某个版本若悄悄多用了内存或 CPU，会在这里体现出来。这项检查不计弹出动画，也不计首次启动。状态栏已经在运行，要回答的是您不用它时它的开销。

= 测量方式

Bar 仓库中的 `benchmark/run.py` 负责各项上限。采样代码与其他 Remy'a 应用共用，位于 Remy'a Core 的 `tool/benchmark/`。脚本测量的是已安装的发布命令 `~/.local/bin/remya_bar`，而不是调试构建。

- 它先等待两分钟，以便首次天气、AI 用量与账号刷新能够完成。
- 接下来的五分钟内，它采样状态栏及其子进程的比例集大小（PSS），以及 `top.remya.bar.service` cgroup 的 CPU 时间。
- 内存取 PSS 的中位数，单位为 MiB。无法转储内存的子进程会改用驻留集大小。
- CPU 是该窗口内 cgroup 的均值，表示为单个核心的百分比。100% 表示一个核心在整段时间内都处于忙碌状态。
- 任一数值超过其上限时，本次运行失败。若服务在该窗口期间重启，运行会失败，以免把混杂的样本当成结果。

请在接通交流电源、您实际使用的 Hyprland 会话中运行，使用平时的显示器，并且不要同时进行构建或其他重负载工作。不要去动状态栏及其面板。只比较显示器配置相同的各次运行。

#raw("python benchmark/run.py", block: true, lang: "fish")

`python benchmark/run.py --output result.json` 会写入发布时所提交的同一份记录。

= v0.5.0

于 2026-12-16 在配备 3 台显示器的 Intel Core Ultra 7 255H 上测得。本次运行通过。

#table(
  columns: 4,
  table.header([指标], [结果], [上限], [含义]),
  [内存], [274 MiB], [375 MiB], [状态栏及其子进程在五分钟空闲期间的 PSS 中位数。],
  [CPU], [单核的 5.6%], [16%], [同一窗口内 `top.remya.bar.service` 的 CPU 均值。],
)

常驻状态栏在空闲时占用 274 MiB，以及单个 CPU 核心的 5.6%。

已提交的记录是 #link("https://github.com/remya-apps/remya-bar/blob/v0.5.0/benchmark/results/0.5.0.json")[`benchmark/results/0.5.0.json`]。其中包含所测程序包的 SHA-256，因此该数字始终对应那一份归档。

环境准备与其他检查见 #link("/docs/bar/development")[开发] 页面。

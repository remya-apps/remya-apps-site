#import "/components.typ": *

#title[性能测试]

Core 有两项不同的测量。重新加载检查属于 Core 自身。启动与常驻检查是共用代码，Bar、Launcher 与 Screen Capture 在每次发布时都会运行它。

= 重新加载内存

`benchmark/reload_memory.py` 检查 `remyad` 是否在每次重新加载时都继续增加内存。每次重新加载都在增长的守护进程，单次空闲采样看不出来。

脚本本身不进行构建。请把它指向 `remyad` 与 `remya` 的发布构建（默认是 `target/release`）。每次运行都在 `dbus-run-session` 里、使用临时家目录启动守护进程，因此不会读取或写入您的真实配置。它先执行一次 `remya reload` 作为预热，从 `/proc/<pid>/smaps_rollup` 读取 PSS、匿名 PSS 与文件 PSS，然后重复 `remya reload` 并再次读取。

默认是预热之后再重新加载 3 次。PSS 增长达到 5120 KiB（5 MiB）时，运行失败。`--trend` 改为打印每次重新加载的序列，共 16 次，彼此间隔 0.7 秒。`--json` 打印供对比用的样本。

#raw("cargo build --release\npython benchmark/reload_memory.py --runs 3", block: true, lang: "fish")

这项检查没有带版本号的结果文件。它对照增长上限给出通过或失败，并不是一份公开发布的空闲预算。图形应用各自发布自己的结果。参见 #link("/docs/bar/benchmark")[Bar]、#link("/docs/launcher/benchmark")[Launcher] 与 #link("/docs/screen-capture/benchmark")[Screen Capture]。

= 共用的启动与常驻代码

`tool/benchmark/` 就是这些应用所引入的部分。它做两件事：

- *启动。* 解析 Wayland 调试日志，直到应用的图层表面已经映射，且其 Flutter 子表面拥有所配置尺寸的缓冲区。计时在进程启动之前开始，并在那一次提交时停止。其中不包含合成器的呈现延迟。每种模式的第一次打开会被丢弃。报告的时间是随后 10 次的中位数。
- *常驻。* 对于正在运行的 systemd 用户单元，PSS 按主进程及其子进程求和（某个子进程无法转储时改用驻留集大小）。CPU 取同一窗口内该 cgroup 的 `cpu.stat` 用量，并换算为一个忙碌核心等于 100%。单元若在采样中途重启，运行即失败。

每个应用的 `benchmark/run.py` 选择命令、systemd 单元、上限以及那句摘要。没有该程序包的通过结果，发布候选就不会发布。测量方法与当前数字写在每个应用的性能测试页面上。

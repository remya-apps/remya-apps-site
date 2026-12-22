#import "/components.typ": *

#title[概览]

Remy'a Screen Capture 将截图、滚动长截图、离线文字识别、二维码扫描、标注编辑器、带视频裁剪功能的录屏、取色器以及屏幕标尺整合进一个专为 Hyprland 打造、以键盘为核心的桌面应用中。

#warning[
  Screen Capture 目前处于 *Beta* 阶段。需要同时安装 #link("/docs/core")[Remy'a Core]。
]

#showcase("/showcase/screen-capture/image-editor.svg", "截图上带有绘图工具的标注编辑器", caption: [标注编辑器在截图上绘制，包括聚光灯与圆角矩形。])

= 核心亮点

- *覆盖各类截图场景*：自定义区域、单个窗口、指针所在的屏幕，或通过自动或手动滚动拼接而成的长页面截图。
- *定格瞬间不遗漏*：按下快捷键的瞬间即冻结屏幕画面，因此弹出菜单与悬停状态都能完整保留在截图中。
- *内置工具与编辑器*：标注、裁剪、识别文字或扫描二维码，随后无需离开应用即可直接复制或保存。文字识别在离线状态下运行。
- *屏幕录制*：支持同时录制系统音频与选定的麦克风，录制过程中可在屏幕上实时涂鸦，录制完成后可裁剪并导出为 MP4、WebM、GIF 或 MKV。
- *取色器*：放大查看任意像素，并以九种颜色格式之一复制色值。
- *屏幕标尺*：测量一段距离或一块区域，吸附到附近的边缘，并以逻辑像素或物理像素读取尺寸。

= 快速开始

+ #link("/docs/screen-capture/install")[安装 Screen Capture] 并在 Hyprland 中 #link("/docs/screen-capture/install#set-up-keyboard-bindings")[绑定快捷键]。
+ 了解 #link("/docs/screen-capture/screenshots")[截图与编辑器]、#link("/docs/screen-capture/recording")[屏幕录制]、#link("/docs/screen-capture/color-picker")[取色器] 以及 #link("/docs/screen-capture/ruler")[屏幕标尺] 的用法。
+ #link("/docs/screen-capture/benchmark")[性能测试] 测量本版本区域遮罩层的启动耗时，以及常驻内存。

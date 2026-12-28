#import "/components.typ": *

#title[配置与内部机制]

= 偏好设置

自 `v0.2.0` 起，录屏和取色器的偏好设置通过 Remy'a Core 的 `AppPreferences('remya-screen-capture')` 进行管理。设置窗口（`--settings [page]`）包含以下页面：

#table(
  columns: 2,
  table.header([页面 ID], [配置键]),
  [`screenshot`], [保存的文件名模式（`fileName`，默认为 `Screenshot_{date}_{time}`，最多 200 个字符，不能包含 `/`）。],
  [`recording`], [系统音频、麦克风与光标捕获的默认开关。输入设备在录制准备栏中选择。],
  [`color-picker`], [取色后动作（`copyAndOpen`、`copyOnly`、`openOnly`）、默认格式、启用的格式列表、大写输出与历史记录数量上限（0–128）。],
  [`text-recognition`], [动作（`copyAndShow`、`copyOnly`、`openOnly`）、版式（`auto`、`lines`、`paragraph`、`code`）、符号还原、模型（`tiny`、`small`、`medium`）以及下载源。],
  [`startup`], [启动模式（`resident-startup` 布尔值，默认为 `true`），控制 `top.remya.screen_capture.gui.service` 是否在后台保持预热运行。],
  [`language`], [共享界面语言（20 种语言，默认为系统语言）。这一选择通过 #link("/docs/core")[Remy'a Core] 应用到每一款 Remy'a 应用。],
  [`material-theme`], [通过 #link("/docs/core")[Remy'a Core] 同步的共享 Material 主题。],
)

= 捕获流水线

- *启动即冻结*：每一路输出都会通过 Wayland screencopy 捕获到共享内存；若整批失败则回退到 `grim`。画面在不经过 PNG 往返的情况下显示，从而能够捕获瞬态界面，并提供清晰的多显示器预览。
- *滚动截图*：通过 `zwlr_virtual_pointer_v1` 自动滚动，或在用户滚动时观察画面。PNG 图像拼接在 Rust 中完成。仅悬停引起的变化以及向后滚动不会被重复追加。
- *二维码扫描*：在 Rust 中使用 `rqrr` 解码二维码。
- *文字识别*：Rust `ocr` crate 中的离线 PP-OCRv6。快速覆盖 49 种语言，不含日语。均衡与精确覆盖 50 种语言。模型文件位于 `$XDG_DATA_HOME/remya-screen-capture/ocr`。
- *颜色采样*：取色器使用的冻结画面在 Rust 中解码为 RGBA8。
- *屏幕录制*：基于 GPU Screen Recorder 后端。开启麦克风音频时，准备栏会列出麦克风输入设备。
- *屏幕标尺*：在单个输出上吸附边缘，以逻辑像素（除以输出缩放）或物理像素报告。
- *视频编辑器*：使用 `libmpv` 进行帧级精确预览，并使用 `ffmpeg` 进行裁剪与导出。
- *剪贴板*：通过 `wl-clipboard` 写入 Wayland 剪贴板。

= 依赖项

#table(
  columns: 2,
  table.header([用途], [Arch 软件包]),
  [截图、剪贴板与界面], [`grim`、`wl-clipboard`、`gtk-layer-shell`、`wayland`、`wayland-protocols`、`inter-font`、`fontconfig`],
  [录屏与视频编辑器], [`gpu-screen-recorder`、`ffmpeg`、`mpv`、`libepoxy`],
)

= 后台服务

可选的 `top.remya.screen_capture.gui.service` 用户服务单元会维持一个预热常驻进程（`--background`），使遮罩层能够瞬间弹出。该服务默认启用，并受 `startup` 设置页面中 `resident-startup` 偏好控制。

= 技术栈

Flutter 3.50.2、Rust 2024、GPU Screen Recorder、libmpv 与 FFmpeg。采用 PolyForm Noncommercial 1.0.0 许可证分发。

从源码构建（包括重新生成桥接）见 #link("/docs/screen-capture/development")[开发]。

源码仓库：#link("https://github.com/remya-apps/remya-screen-capture")[remya-apps/remya-screen-capture]。

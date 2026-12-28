#import "/components.typ": *

#title[命令行]

可执行文件为 `remya_screen_capture`，安装在 `~/.local/bin` 目录中。截图操作是子命令。不带命令时，Screen Capture 打开区域模式。`--record`、`--color-picker` 与 `--mode color` 已不再接受。

#table(
  columns: 2,
  table.header([命令], [操作]),
  [`remya_screen_capture` / `region`], [打开区域遮罩层。左键拖拽后可选择复制、编辑或滚动截图。滚动可以自动进行，也可以手动进行。单击则复制整个屏幕。],
  [`remya_screen_capture window`], [以窗口模式打开遮罩层。],
  [`remya_screen_capture text`], [选择一个区域并复制其中的文字，或单击一个窗口。],
  [`remya_screen_capture qr`], [选择一个区域并扫描其中的二维码，或单击一个窗口。],
  [`remya_screen_capture screen`], [捕获指针所在的屏幕并显示结果栏。没有选区遮罩层。],
  [`remya_screen_capture record`], [打开录屏区域选择界面，或切换当前正在进行的录制会话。],
  [`remya_screen_capture color`], [直接以取色器模式启动。],
  [`remya_screen_capture ruler`], [在指针所在的屏幕上测量距离与面积。],
  [`remya_screen_capture --settings [page]`], [打开设置窗口，可选直接跳转到指定页面：`recording`、`color-picker`、`text-recognition`、`screenshot`、`startup`、`language` 或 `material-theme`。],
  [`remya_screen_capture --background`], [在启用快速启动时，启动由 `top.remya.screen_capture.gui.service` 管理的常驻预热进程。],
)

`--background` 不能与命令或 `--settings` 同时使用。未知命令或设置页面会以状态码 64 退出。

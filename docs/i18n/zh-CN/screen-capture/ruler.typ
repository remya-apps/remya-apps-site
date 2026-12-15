#import "/components.typ": *

#title[屏幕标尺]

`remya_screen_capture ruler` 测量屏幕上的一部分。已安装 Screen Capture 时，Bar 的快捷设置也可以打开同一工具。如果您想使用自己的按键，请在 #link("/docs/screen-capture/install#set-up-keyboard-bindings")[安装与更新] 中绑定。

标尺会寻找指针周围最近的边缘，并将选中区域吸附到附近的边缘。一次测量可以留在屏幕上，以便与另一次比较，也可以复制。在缩放后的显示器上，可在逻辑像素（Hyprland 的布局尺寸）与物理像素（屏幕自身的像素）之间切换。

#showcase("/showcase/screen-capture/screen-ruler.svg", "屏幕标尺显示横向测量与一块保留的方形磁贴", caption: [标尺会报告选中区域，并可将先前的一次测量留在屏幕上。])

#import "/components.typ": *

#title[Remy'a Settings]

Remy'a Settings 是面向 Hyprland 桌面的 Material Design 3 Expressive 设置应用。它将显示器、声音、电源、设备、网络、外观等设置汇集于同一窗口，并为您提供一个统一入口来打开所有已安装 Remy'a 应用的专属设置。

#warning[
  Settings 目前处于 *早期开发预览阶段（`Dev`）*。本版本中的页面均已实现。当本机硬件、服务或权限无法使用某项控件时，该控件会保持禁用。
]

= 您可以使用的功能

- 在 13 个分类中调整系统设置：显示器与夜间模式、音频设备与应用独立音量、电池与省电、蓝牙与输入设备、Wi-Fi 与 VPN、壁纸、主题与字体、默认应用、时间与语言以及系统更新。
- 在账号中，设置只运行一个应用的信息亭会话。在隐私与安全中，管理 USB 安全密钥上的通行密钥，并选择要索引的文件夹。
- 在颜色与主题中，选择 Remy'a 应用使用的显示字体、等宽字体与表情字体，以及它们用于语法高亮的浅色与深色代码主题。在语言与区域中，选择它们的时间格式、短日期和一周的第一天。
- 通过一个搜索框全局检索所有设置项。
- 选择一套共享的 Material 主题与个人头像，供所有其他 Remy'a 应用同步使用。
- 从同一列表一键打开每个已安装 Remy'a 应用的独立设置窗口。

Settings 是一个轻量级窗口：关闭它绝不会停止任何后台运行的服务。您的更改均由随每款 Remy'a 应用一同安装的共享后台服务 #link("/docs/core")[Remy'a Core] 负责保存与维护。

= 了解更多

- #link("/docs/settings/install")[安装与更新]
- #link("/docs/settings/using-settings")[使用 Settings] — 各分类介绍及当前已可用的项目
- #link("/docs/settings/changelog")[更新日志]
- #link("/docs/settings/whats-next")[后续计划]
- #link("/docs/settings/development")[开发]，介绍仓库布局以及应运行的检查

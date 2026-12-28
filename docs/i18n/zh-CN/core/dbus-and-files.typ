#import "/components.typ": *

#title[D-Bus 与文件]

= D-Bus

- *接口*：会话总线上的 `top.remya.Core1`，对象路径为 `/top/remya/Core1`。
- *按需激活*：`$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` 会按需启动 `remyad`。
- *systemd*：`$XDG_DATA_HOME/systemd/user/top.remya.core.service` 在 `graphical-session.target` 下启用。
- *Google API*：`GoogleCalendar(request)` 与 `GoogleTasks(request)` 为已关联账号执行受限的 HTTPS 请求；OAuth 令牌、日历日程与任务数据绝不会通过 `Changed` 信号广播。
- *自动亮度*：`Get("auto-brightness")` 以及对 `auto-brightness.enabled`、`.source`、`.interval`、`.output:<output>` 和 `.reset` 的 `Set`。`.interval` 为 1 到 120 的整数分钟。`Changed("auto-brightness", state)` 会发布更新。当上一次写入是自动完成时，硬件亮度观测会包含 `automatic`。
- *界面语言*：`Get("interface")` 与 `Set("interface.language")`。`Changed("interface")` 会发布更新。默认为 `system`。

= 安装文件

- `remyad`、`remya-core-update` 和 `remya` 安装于 `$XDG_DATA_HOME/remya/remya_core/`，并在 `~/.local/bin/remya` 创建符号链接。
- 配置位于 `$XDG_CONFIG_HOME/remya/`（参见 #link("/docs/core/settings-model")[设置模型]）；应用模式文件位于 `$XDG_DATA_HOME/remya/apps/`。
- 可选的 Google 桌面 OAuth 客户端凭据保存在 `$XDG_CONFIG_HOME/remya/shared/google-oauth-client.json`（权限 `0600`）。刷新令牌和已授予的元数据保存在用户的 Secret Service 密钥环（`libsecret`）中。
- 缓存、数据与状态分别保存在 `$XDG_CACHE_HOME/remya/core/`（包含 `google-avatar-*.png` 和 `google-calendar/`）、`$XDG_DATA_HOME/remya/core/`（包含 `code-themes/` 中已下载的代码主题）和 `$XDG_STATE_HOME/remya/core/`。
- 共享界面语言在首次写入后保存在 `$XDG_CONFIG_HOME/remya/shared/interface.toml`。
- 自动亮度将 `auto-brightness.toml` 保存在 `$XDG_CONFIG_HOME/remya/system/` 下。摄像头测量可能会短暂写入 `$XDG_STATE_HOME/remya/core/` 下的 `auto-brightness-camera.json`，并在恢复摄像头后删除它。

= Hyprland 配置文件

Core 仅会写入 `$XDG_CONFIG_HOME/hypr/` 下以下明确记录的文件，并在严格解析失败时拒绝修改任何文件：

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= 背光控制器选择启用

对于已验证在原始亮度 `1` 时依然可见的内置面板，可在 `top.remya.core.service` 的环境变量中将 `REMYA_BACKLIGHT_RAW_ONE` 设为对应的规范 sysfs 控制器路径（`readlink -f /sys/class/backlight/<controller>`）。其他控制器则统一使用保守的 1% 原始亮度下限。

= 系统更新器

- *软件包安装*：`/usr/lib/remya-core/remya-core-update`。
- *源码安装*（`sudo python tool/install_system_updater.py`）：`/usr/local/libexec/remya-core-update`，附带按用户生效的 polkit 规则。

#note[
  Core 不会从拆分前的一体化 Settings 包自动迁移配置。准确的文件路径请参阅 #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[迁移现有配置]。
]

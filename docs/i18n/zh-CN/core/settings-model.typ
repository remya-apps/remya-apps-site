#import "/components.typ": *

#title[设置模型]

= 分层结构

Core 将配置划分为三个层级，确保安装一款应用永远不会静默修改无关的桌面设置：

#table(
  columns: 3,
  table.header([层级], [归属], [持久化路径]),
  [System（系统）], [功能 crate（`display`、`input`、`network`、`power`、`sound` 等）], [`$XDG_CONFIG_HOME/remya/system/`],
  [Shared（共享）], [Material 主题（`theme.toml`）、时间与日期格式（`formats.toml`）、界面语言（`interface.toml`）、字体列表（`typography.toml`）、代码主题（`code-theme.toml`）、壁纸强调色（`accent.toml`）、AI 端点（`ai.toml`）、可选 Google OAuth 客户端（`google-oauth-client.json`）], [`$XDG_CONFIG_HOME/remya/shared/`],
  [App（应用）], [各应用在 `remya/apps/<id>.json` 中的注册文件], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= 按需托管

某项系统功能仅在以下情况下才会变为 *已托管（managed）* 并生成保存的快照文件：执行 `remya manage <feature>`、在 Settings 中打开对应页面，或成功执行一次 `set` 或 `resolve`。在此之前，`remyad` 只会观测实时状态，启动时绝不会写入 Hyprland 或系统配置文件。

当某项已托管的偏好在 Remy'a 之外发生变化，且 Core 能够验证新值时，它会在刷新时更新已保存的快照。这次更新不会写回系统。待确认项与失败的写入保持原样。如果已保存的值与实时桌面仍然不一致，Core 会报告冲突并等待显式决定：`resolve <feature> system`（采用实时系统值）或 `resolve <feature> settings`（应用已保存的值）。

自然实时变化的数值始终跟随实时状态：音量、静音状态、默认音频设备、Wi-Fi 开关、VPN/热点状态、CUPS 打印队列以及自启动条目。

= 自动亮度

自动亮度是一项系统设置，但不使用 Manage 与 Resolve。它默认关闭，并且在第一次成功的 Set 之前不会写入任何内容；这次 Set 会创建 `auto-brightness.toml`。已学习的曲线保存在该文件中。在 Settings 中打开显示器页面不会将其开启。

= 应用自有偏好设置

应用在 `$XDG_DATA_HOME/remya/apps/<id>.json` 中注册严格的 Draft 2020-12 JSON Schema。变更后的注册会在下一次请求时读取，因此升级无需重启 Core。Core 会：

- 以原子方式校验写入内容并拒绝 JSON `null` 值；
- 为每个值计算 SHA-256 修订版本号；
- 支持 `Replace(id, json, revision)`，使并发编辑器能够检测到冲突，避免静默覆盖其他窗口的修改。

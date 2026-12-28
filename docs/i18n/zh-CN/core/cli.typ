#import "/components.typ": *

#title[CLI 参考]

`top.remya.Core1` 上的每个 D-Bus 方法都有对应的 `remya` 子命令，输出格式为 UTF-8 JSON。

#table(
  columns: 2,
  table.header([命令], [用途]),
  [`remya get <key>`], [读取 `theme`、`catalog`、`page:<id>`、`system`、`display`、`display-brightness`、`auto-brightness`、`display-gamma`、`night-light`、`hostname`、`date-time`、`network`、`proxy`、`airplane`、`bluetooth`、`sound`、`power`、`battery-saver`、`battery-history:<json>`、`cameras`、`account-information`、`google-account`、`passkeys`、`kiosk`、`formats`、`interface`、`typography`、`code-theme`、`search-index`、`storage`、`printers`、`cleanup`、`startup`、`background`、`accent`、`fonts`、`system-information`、`updates`、`about` 或 `<app-id>.<key>`。],
  [`remya get auto-brightness`], [读取自动亮度设置、当前光源、最近一次读数以及每台显示器。],
  [`remya set auto-brightness.enabled <true|false>`], [打开或关闭自动亮度。它默认关闭。],
  [`remya set auto-brightness.source <sensor|daylight|camera>`], [选择光源。仅在选中时才使用摄像头。],
  [`remya set auto-brightness.interval <1-120>`], [摄像头读数之间的分钟数。默认为 5。],
  [`remya set auto-brightness.output:<output> <true|false>`], [包含或跳过一台显示器。],
  [`remya set auto-brightness.reset reset`], [忘记已学习的亮度，并从当前亮度重新开始。],
  [`remya get interface`], [读取共享界面语言。默认为 `system`。],
  [`remya set interface.language <language>`], [设置 Remy'a 应用的语言：`system`，或 `en`、`zh-Hans`、`zh-Hant`、`ja`、`ko`、`de`、`fr`、`es`、`pt-BR`、`ru`、`it`、`pl`、`nl`、`tr`、`uk`、`cs`、`sv`、`id`、`vi` 或 `th`。不会更改系统区域设置。缺少的翻译仍显示英文。],
  [`remya highlight`], [使用共享代码主题高亮标准输入中的文本。`--path`、`--language`、`--dark` 与 `--ansi` 分别选择文件提示、语法、深色槽位与终端颜色。],
  [`remya set <id> <value|->`], [校验、原子持久化并应用系统、共享或应用设置（`-` 表示从标准输入读取值）。包含 `google-account.connect`、`google-account.avatar-sync`、`google-account.disconnect` 和 `google-account.cancel`。],
  [`remya google-calendar <json|->`], [为已关联的账号读取 Google 日历与展开后的重复日程（`-` 表示从标准输入读取 JSON）。],
  [`remya google-tasks <json|->`], [执行绑定当前账号的 Google Tasks 操作（`-` 表示从标准输入读取 JSON）。],
  [`remya passkey-list <device-id>` / `remya passkey-delete <device-id> <id>`], [列出或删除某一把 USB 安全密钥上的可发现通行密钥。PIN 会在提示时输入，不会被保存。],
  [`remya get backup.configuration-export` / `remya theme-backup-preview <json|->` / `remya set backup.configuration-restore <json|->`], [导出、审阅并恢复共享的 Material 主题。],
  [`remya replace <app>.<key> <json|-> <rev>`], [对应用偏好设置执行带修订版本校验的写入（`-` 表示从标准输入读取 JSON）。],
  [`remya manage <feature>`], [捕获某个系统功能的当前实时快照并开始托管它。],
  [`remya resolve <feature> <source>`], [使用 `system` 或 `settings` 解决冲突（或对挂起的 `display` 显示模式更改使用 `keep` / `revert`）。],
  [`remya install-appimage <path>`], [安装 AppImage 并在 Settings 中展示安装进度。],
  [`remya list` / `remya search <query>`], [列出目录控件，或搜索它们。每个词都必须匹配。精确的名称和 ID 排在最前，其次是前缀，然后是更宽泛的匹配。],
  [`remya open [page]` / `remya open-app <id> [page]`], [打开 Settings，或使用 `--settings [page]` 启动某款应用的 `[Desktop Action settings]`。],
  [`remya watch [theme|all]`], [以 JSON 行流式输出 `Changed` 信号。],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [刷新实时观测状态、重启系统、关闭 Settings 图形界面或退出 `remyad`。],
)

有关 `manage` 与 `resolve` 的具体含义，请参阅 #link("/docs/core/settings-model")[设置模型]。

#import "/components.typ": *

#title[Расположение данных]

Remy'a следует структуре базовых директорий XDG. Учитываются только абсолютные значения переменных XDG; при относительном значении используется путь по умолчанию внутри `$HOME`.

#table(
  columns: 2,
  table.header([Назначение], [Путь по умолчанию]),
  [Системные настройки], [`~/.config/remya/system/` (включает `auto-brightness.toml` после первого сохранения автоматической яркости)],
  [Общая тема, форматы времени и даты, шрифты, акцент, аккаунт Google и конфигурация ИИ], [`~/.config/remya/shared/`],
  [Параметры приложений (управляются Core)], [`~/.config/remya/<app>/settings.toml`],
  [Регистрации параметров приложений], [`~/.local/share/remya/apps/<id>.json`],
  [Состояние демонов и базы данных SQLite], [`~/.local/state/remya/` (Core может ненадолго хранить `auto-brightness-camera.json`, пока измерение камерой восстанавливает камеру)],
  [Кэш (аватары, превью, Календарь)], [`~/.cache/remya/`],
)

= Резидентные сервисы

Они работают в пользовательской сессии `systemd`, привязанной к `graphical-session.target`:

- `top.remya.core.service` — демон Core, который также предоставляет сервис сессионного D-Bus `top.remya.Core1`.
- `top.remya.bar.service` — Remy'a Bar.
- `top.remya.launcher.apps.service`, `top.remya.launcher.clipboard.service` и `top.remya.launcher.gui.service` — индекс приложений Launcher, история буфера обмена Wayland и опциональный резидентный сервис GUI.

Устанавливайте или обновляйте Core перед любым приложением, чтобы общие схемы и интерфейс `top.remya.Core1` оставались совместимыми. Полную модель настроек и API см. в разделе #link("/docs/core")[Core].

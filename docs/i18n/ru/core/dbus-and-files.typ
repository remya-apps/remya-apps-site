#import "/components.typ": *

#title[D-Bus и файлы]

= D-Bus

- *Интерфейс*: `top.remya.Core1` на сессионной шине, путь объекта `/top/remya/Core1`.
- *Активация*: `$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` запускает `remyad` по требованию.
- *systemd*: `$XDG_DATA_HOME/systemd/user/top.remya.core.service` включён в рамках `graphical-session.target`.
- *Google API*: `GoogleCalendar(request)` и `GoogleTasks(request)` выполняют ограниченные по времени HTTPS-запросы для подключённого аккаунта; токены OAuth, события календаря и данные задач никогда не транслируются через сигнал `Changed`.
- *Автоматическая яркость*: `Get("auto-brightness")` и `Set` для `auto-brightness.enabled`, `.source`, `.interval`, `.output:<output>` и `.reset`. `.interval` — целые минуты от 1 до 120. `Changed("auto-brightness", state)` публикует обновления. Наблюдения аппаратной яркости включают `automatic`, когда последняя запись была автоматической.
- *Язык интерфейса*: `Get("interface")` и `Set("interface.language")`. `Changed("interface")` публикует обновления. По умолчанию `system`.

= Установленные файлы

- `remyad`, `remya-core-update` и `remya` устанавливаются в `$XDG_DATA_HOME/remya/remya_core/`, а в `~/.local/bin/remya` создаётся символическая ссылка.
- Конфигурация хранится в `$XDG_CONFIG_HOME/remya/` (см. #link("/docs/core/settings-model")[Модель настроек]); схемы приложений — в `$XDG_DATA_HOME/remya/apps/`.
- Опциональные учётные данные клиента Google Desktop OAuth хранятся в `$XDG_CONFIG_HOME/remya/shared/google-oauth-client.json` (права `0600`). Токены обновления и метаданные разрешений сохраняются в связке ключей Secret Service пользователя (`libsecret`).
- Кэш, данные и состояние находятся в `$XDG_CACHE_HOME/remya/core/` (включая `google-avatar-*.png` и `google-calendar/`), `$XDG_DATA_HOME/remya/core/` (включая скачанные темы кода в `code-themes/`) и `$XDG_STATE_HOME/remya/core/`.
- Общий язык интерфейса хранится в `$XDG_CONFIG_HOME/remya/shared/interface.toml` после первой записи.
- Автоматическая яркость хранит `auto-brightness.toml` в `$XDG_CONFIG_HOME/remya/system/`. Измерение камерой может ненадолго записать `auto-brightness-camera.json` в `$XDG_STATE_HOME/remya/core/` и удаляет его после восстановления камеры.

= Файлы Hyprland

Core записывает только перечисленные ниже документированные файлы в `$XDG_CONFIG_HOME/hypr/` и отказывается изменять любой файл, не прошедший строгий разбор:

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= Включение поддержки контроллеров подсветки

Для встроенных панелей, для которых подтверждена видимость при сырой яркости `1`, задайте `REMYA_BACKLIGHT_RAW_ONE` в окружении `top.remya.core.service`, указав канонический путь контроллера в sysfs (`readlink -f /sys/class/backlight/<controller>`). Остальные контроллеры используют консервативный нижний предел в 1% сырого значения.

= Системный обновитель

- *Пакетная установка*: `/usr/lib/remya-core/remya-core-update`.
- *Установка из исходников* (`sudo python tool/install_system_updater.py`): `/usr/local/libexec/remya-core-update` с правилом polkit для конкретного пользователя.

#note[
  Core не выполняет автоматической миграции со старого единого пакета Settings до разделения. Точные пути к файлам см. в #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration].
]

#import "/components.typ": *

#title[Справочник CLI]

Каждому методу D-Bus в `top.remya.Core1` соответствует подкоманда `remya`. Вывод — в формате JSON в кодировке UTF-8.

#table(
  columns: 2,
  table.header([Команда], [Назначение]),
  [`remya get <key>`], [Прочитать `theme`, `catalog`, `page:<id>`, `system`, `display`, `display-brightness`, `auto-brightness`, `display-gamma`, `night-light`, `hostname`, `date-time`, `network`, `proxy`, `airplane`, `bluetooth`, `sound`, `power`, `battery-saver`, `battery-history:<json>`, `cameras`, `account-information`, `google-account`, `passkeys`, `kiosk`, `formats`, `interface`, `typography`, `code-theme`, `search-index`, `storage`, `printers`, `cleanup`, `startup`, `background`, `accent`, `fonts`, `system-information`, `updates`, `about` или `<app-id>.<key>`.],
  [`remya get auto-brightness`], [Прочитать настройки автоматической яркости, активный источник света, последнее показание и каждый дисплей.],
  [`remya set auto-brightness.enabled <true|false>`], [Включить или выключить автоматическую яркость. По умолчанию она выключена.],
  [`remya set auto-brightness.source <sensor|daylight|camera>`], [Выбрать источник света. Камера используется только когда выбрана.],
  [`remya set auto-brightness.interval <1-120>`], [Минуты между показаниями камеры. По умолчанию 5.],
  [`remya set auto-brightness.output:<output> <true|false>`], [Включить или пропустить один дисплей.],
  [`remya set auto-brightness.reset reset`], [Забыть выученную яркость и начать снова с текущего уровня.],
  [`remya get interface`], [Прочитать общий язык интерфейса. По умолчанию `system`.],
  [`remya set interface.language <language>`], [Задать язык приложений Remy'a: `system` либо `en`, `zh-Hans`, `zh-Hant`, `ja`, `ko`, `de`, `fr`, `es`, `pt-BR`, `ru`, `it`, `pl`, `nl`, `tr`, `uk`, `cs`, `sv`, `id`, `vi` или `th`. Не меняет системную локаль. Отсутствующие переводы остаются на английском.],
  [`remya highlight`], [Подсветить текст из стандартного ввода общей темой кода. `--path`, `--language`, `--dark` и `--ansi` задают подсказку файла, синтаксис, тёмный вариант и цвета терминала.],
  [`remya set <id> <value|->`], [Проверить, атомарно сохранить и применить системную, общую или прикладную настройку (`-` читает значение из stdin). Включает `google-account.connect`, `google-account.avatar-sync`, `google-account.disconnect` и `google-account.cancel`.],
  [`remya google-calendar <json|->`], [Прочитать календари Google и развёрнутые повторяющиеся события для подключённого аккаунта (`-` читает JSON из stdin).],
  [`remya google-tasks <json|->`], [Выполнить операцию Google Задач, привязанную к аккаунту (`-` читает JSON из stdin).],
  [`remya passkey-list <device-id>` / `remya passkey-delete <device-id> <id>`], [Показать или удалить обнаруживаемые passkey на одном USB-ключе безопасности. PIN запрашивается и не сохраняется.],
  [`remya get backup.configuration-export` / `remya theme-backup-preview <json|->` / `remya set backup.configuration-restore <json|->`], [Экспортировать, просмотреть и восстановить общую тему Material.],
  [`remya replace <app>.<key> <json|-> <rev>`], [Запись параметра приложения с проверкой ревизии (`-` читает JSON из stdin).],
  [`remya manage <feature>`], [Снять текущий живой снимок системной функции и начать управление ею.],
  [`remya resolve <feature> <source>`], [Разрешить конфликт с помощью `system` или `settings` (либо `keep` / `revert` для ожидающих изменений режима `display`).],
  [`remya install-appimage <path>`], [Установить AppImage и показать прогресс в Settings.],
  [`remya list` / `remya search <query>`], [Вывести элементы каталога или выполнить поиск по ним. Каждое слово должно совпасть. Точные имена и идентификаторы идут первыми, затем префиксы, затем более широкие совпадения.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Открыть Settings или запустить `[Desktop Action settings]` приложения с `--settings [page]`.],
  [`remya watch [theme|all]`], [Потоково выводить сигналы `Changed` в виде JSON-строк.],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [Обновить живые наблюдения, перезагрузить систему, закрыть GUI Settings или завершить `remyad`.],
)

Значения `manage` и `resolve` описаны в разделе #link("/docs/core/settings-model")[Модель настроек].

#import "/components.typ": *

#title[Справочник CLI]

Каждому методу D-Bus в `top.remya.Core1` соответствует подкоманда `remya`. Вывод — в формате JSON в кодировке UTF-8.

#table(
  columns: 2,
  table.header([Команда], [Назначение]),
  [`remya get <key>`], [Прочитать `theme`, `catalog`, `page:<id>`, `system`, `display`, `display-brightness`, `display-gamma`, `night-light`, `hostname`, `date-time`, `network`, `proxy`, `airplane`, `bluetooth`, `sound`, `power`, `battery-saver`, `battery-history:<json>`, `cameras`, `account-information`, `google-account`, `passkeys`, `kiosk`, `formats`, `typography`, `code-theme`, `search-index`, `storage`, `printers`, `cleanup`, `startup`, `background`, `accent`, `fonts`, `system-information`, `updates`, `about` или `<app-id>.<key>`.],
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

#import "/components.typ": *

#title[Конфигурация и устройство]

= Стек технологий

Bar построен на Flutter (3.47.9) и Material Design 3 Expressive, с Rust (редакция 2024) и `gtk-layer-shell`. Единый движок Flutter обслуживает панели на каждом мониторе, всплывающие карточки при наведении/клике (`BarPopup`), подсказки и отдельное окно настроек.

Каждая панель резервирует эксклюзивный слой высотой 40 логических пикселей на своём мониторе GDK у края `top` или `bottom`.

= Файлы и сервисы

Установка:

- размещает бандл в `$XDG_DATA_HOME/remya/remya_bar/`;
- добавляет `remya_bar` в `~/.local/bin`;
- регистрирует схему настроек Bar в Core по пути `$XDG_DATA_HOME/remya/apps/remya-bar.json` (параметры читаются через Core как `AppPreferences('remya-bar')`);
- включает пользовательский юнит `top.remya.bar.service` под `graphical-session.target`.

История уведомлений хранится в SQLite. Состояние полки — `$XDG_STATE_HOME/remya/bar/shelf.json`. Вставленные изображения лежат в `shelf-images/` рядом с ним и удаляются после того, как покидают полку и отмена больше не может их восстановить.

= Зависимости

- *Обязательные*: `gtk-layer-shell` (динамически слинкована, LGPL), `wayland`, `libxkbcommon`, `sqlite`, `inter-font`, `noto-fonts-cjk`, `networkmanager`, `bluez` и Remy'a Core.
- *Опциональные*: `nvidia-utils` (`libnvidia-ml.so.1`, используется через NVML для метрик GPU NVIDIA) и `codexbar-cli` (бинарный файл `codexbar` для колец квот ИИ).

Прочие интеграции: медиа использует MPRIS; трей представляет собой нативный хост StatusNotifierItem (SNI) и клиент DBusMenu; программное затемнение использует `hyprsunset`; Google Календарь, Google Задачи и синхронизация фото профиля Google используют интеграцию Google OAuth из Core; Быстрые настройки могут переключать автоматическую яркость Core с ползунка яркости.

= Пространства имён слоёв и CLI

Панель уведомлений и боковая панель используют пространства имён слоёв `top.remya.bar/notifications-panel` и `top.remya.bar/sidebar`; отключите для них анимацию `layersIn` в Hyprland (см. #link("/docs/bar/install")[Установка и обновление]).

Флаги командной строки, идентификаторы страниц настроек и сигналы быстрого доступа D-Bus см. в разделе #link("/docs/bar/cli")[Командная строка]. Сборка из исходников описана на странице #link("/docs/bar/development")[Разработка].

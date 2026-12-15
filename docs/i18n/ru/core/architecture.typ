#import "/components.typ": *

#title[Архитектура]

Core — это общий бэкенд для каждого приложения Remy'a на Hyprland (Rust 2024, D-Bus, Dart CLI). Каждое приложение напрямую обращается к версионированному сессионному D-Bus API `top.remya.Core1` по пути `/top/remya/Core1`, вместо того чтобы зависеть от другого GUI-приложения. Это сохраняет слабую связность между Bar, Screen Capture, Launcher и Settings.

#warning[
  Core находится в статусе Бета. Интерфейсы и ключи конфигурации могут меняться между релизами.
]

= Компоненты

- *`remyad`*: резидентный демон на Rust (без Flutter). Запускается юнитом `top.remya.core.service` в рамках `graphical-session.target` или по требованию через активацию D-Bus (`top.remya.Core1.service`).
- *`remya`*: интерфейс командной строки, скомпилированный из Dart, с полным паритетом операций относительно `top.remya.Core1`. См. #link("/docs/core/cli")[справочник CLI].
- *`remya-core-update`*: выделенный root-обновитель (`upgrade [--include-held]`). Он запускает единственную фиксированную команду `pacman -Syu` через `pkexec` и не допускает произвольных команд или установки отдельных пакетов.
- *Клиентские пакеты*: `packages/remya_client` — чистый Dart-клиент D-Bus; `packages/remya_ui` — общий контроллер темы Material, ресурсы идентичности, элементы управления аккаунтом и аватаром, предпросмотры файлов и изображений и общие элементы настроек; и `packages/remya_file_icons` — общие значки файлов и папок Material.

Core также хранит общую тему Material. О порядке хранения настроек см. в разделе #link("/docs/core/settings-model")[Модель настроек], а о путях — в разделе #link("/docs/core/dbus-and-files")[D-Bus и файлы].

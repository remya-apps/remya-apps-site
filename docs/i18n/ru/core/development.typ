#import "/components.typ": *

#title[Разработка]

Как собрать Core и какие проверки запускать. Части проекта описаны на странице #link("/docs/core/architecture")[Архитектура]. Два измерения — на странице #link("/docs/core/benchmark")[Замер].

= Что вы собираете

Core — это демон без Flutter и скомпилированная команда на Dart. `cargo build --release` собирает `remyad` и `remya-core-update`. `fvm dart compile exe tool/remya_cli.dart` собирает `remya`. Архив релиза содержит эти три бинарных файла, шаблон активации D-Bus, правило polkit обновителя, лицензию и исходные файлы документации. GUI в архиве нет.

Приложения зависят от пакетов Dart в `packages/`: `remya_client` (без Flutter), `remya_ui` (тема и элементы управления настройками) и `remya_file_icons` (значки файлов и папок). Во время разработки эти пакеты подключены по пути. Опубликованное приложение закрепляет тег Core.

Не помещайте в демон логику параметров одного приложения. Приложение добавляет ключи в собственную регистрацию `remya/apps/<id>.json`.

= Подготовка

- Rust из `rustup`, на канале из `rust-toolchain.toml`.
- FVM с SDK Dart, закреплённым в `.fvmrc`, для `remya` и пакетов.
- Обычная пользовательская сессия. Демон работает от обычного пользователя. Привилегированная работа идёт через отдельный обновитель и только после однократной авторизации Settings.

Отладочные запуски с `--debug-root <repo>` читают `<repo>/config/…`. Обычный запуск использует `$XDG_CONFIG_HOME/remya/`.

= NixOS

Оболочка разработки, дымовой тест на приватной шине D-Bus и запуск Core рядом с приложениями в виртуальной машине Hyprland описаны в документе #link("https://github.com/remya-apps/remya-core/blob/v0.6.0/docs/nixos-debug.md")[Отладка NixOS]. Автоматическую яркость можно проверить командой `python tests/auto_brightness_smoke.py`, которая использует поддельный датчик на изолированных шинах.

= Проверки

#raw("(cd packages/remya_client && fvm dart analyze)\n(cd packages/remya_ui && fvm flutter analyze)\n(cd packages/remya_file_icons && fvm flutter analyze && fvm flutter test)\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace", block: true, lang: "fish")

`python tool/check_source_length.py` предупреждает, когда файл на Rust или Dart превышает 800 строк. Тесты записи в систему используют изолированный корень XDG и изолированное состояние GSettings. Они не должны изменять конфигурацию Hyprland на этой машине.

Установка из исходников трёх бинарных файлов, файла активации и пользовательского юнита выполняется командой `python tool/install.py` из релизной сборки. Необязательный обновитель Arch — отдельный явный шаг: `sudo python tool/install_system_updater.py`. Установка или обновление Core не ставит никакой GUI.

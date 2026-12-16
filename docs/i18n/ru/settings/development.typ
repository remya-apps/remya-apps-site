#import "/components.typ": *

#title[Разработка]

Как устроен репозиторий Settings и какие проверки запускать. Что окно делает во время работы, описано на странице #link("/docs/settings/internals")[Устройство]. Флаги — на странице #link("/docs/settings/cli")[Командная строка].

= Что это за процесс

Settings — клиент Flutter для #link("/docs/core")[Remy'a Core], который завершается вместе с окном. Закрытие окна завершает процесс и освобождает движок. `remyad` при этом продолжает работать. Навигация приходит из `Get("catalog")`, содержимое страниц — из `Get("page:<id>")`, поиск — из `Search` в Core. Settings не хранит собственную копию каталога.

Единственный Rust внутри процесса — обёртка предпросмотра камеры в `lib/src/rust/camera_preview/`, подключённая через `flutter_rust_bridge` 2.13.0. Сгенерированный код лежит в `lib/src/rust/camera_bridge/` и перегенерируется, а не правится. Всё остальное, включая запись в систему, остаётся в Core. Запрос от Bar или другого клиента, который в основном читает, не должен приводить к запросу авторизации. Запрашивает авторизацию именно Settings.

Параметры Bar, Launcher и Screen Capture здесь не редактируются. Страница приложений Remy'a перечисляет их регистрации и открывает собственное окно настроек каждого приложения.

= Репозиторий

#raw("Cargo.toml                         Rust workspace\nlib/main.dart, lib/app.dart         startup, composition, theme\nlib/features/<feature>/             one feature's UI, state and data\nlib/src/rust/camera_preview/        camera preview wrapper\nlib/src/rust/camera_bridge/         generated Dart bridge\nassets/                             icons and license notices\nlinux/                              GTK runner and packaging templates\ndocs/                               GUI client notes\ntest/                               controllers, widgets, catalog loader\ntool/                               installer and Rust notice generator", block: true)

= Подготовка

- FVM с SDK Flutter, закреплённым в `.fvmrc`.
- Rust из `rustup`, с rustfmt и Clippy из `rust-toolchain.toml`.
- Соседний checkout `../remya-core` на ревизии, закреплённой в `.github/workflows/linux.yml`, для `remya_client`, `remya_ui` и крейта камеры.
- Инструменты сборки Flutter для Linux: Clang, CMake, Ninja, pkg-config и GTK 3.
- Предпросмотр камеры динамически линкуется с PipeWire и GStreamer 1.28 или новее, вместе с базовыми плагинами.
- Установленный Core для активации D-Bus и системных интеграций. GUI не включает их в свою поставку.

#raw("fvm install\nfvm flutter pub get\nfvm flutter run -d linux", block: true, lang: "fish")

= Проверки

Выбирайте проверки под изменение. Для неочевидной логики оставляйте узкий тест и проверьте затронутую страницу на рабочем столе. Анализ и успешный тест виджетов не показывают, что глиф значка отрисовался. После смены значка перед пересборкой удалите сгенерированные файлы `release_bundle_linux-x64_assets.stamp` в `.dart_tool/flutter_build/`, чтобы шрифт значков в бандле содержал новый глиф, и посмотрите на установленное окно.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\nfvm flutter build linux --debug", block: true, lang: "fish")

Отладочная и релизная сборки делят временные файлы нативного движка, поэтому запускайте их по очереди. После изменения зависимости Rust обновите включённые уведомления:

#raw("python tool/generate_rust_notices.py", block: true, lang: "fish")

Установка релиза записывает бандл, команду `remya_settings`, запись рабочего стола и значок. Работающую копию она не заменяет.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`python tool/check_source_length.py` предупреждает, когда файл на Rust или Dart превышает 800 строк.

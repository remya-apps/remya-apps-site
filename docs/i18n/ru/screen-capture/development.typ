#import "/components.typ": *

#title[Разработка]

Как устроен репозиторий Screen Capture, что нужно для сборки и какие проверки запускать. Параметры и конвейер захвата описаны на странице #link("/docs/screen-capture/internals")[Конфигурация и устройство]. Подкоманды — на странице #link("/docs/screen-capture/cli")[Командная строка]. Измерение релиза — это #link("/docs/screen-capture/benchmark")[замер].

= Стек

- *Flutter* закреплён на 3.50.2 через FVM, интерфейс — Material Design 3 Expressive (`material_ui`).
- *Rust* — редакция 2024, рабочее пространство Cargo в корне репозитория, канал из `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* открывает крейты `capture` и `ocr`. `capture` захватывает кадры Wayland, кодирует PNG, декодирует QR и склеивает прокрутку. `ocr` запускает офлайн PP-OCRv6. Сгенерированный код моста вручную не правят.
- *GTK и `gtk-layer-shell`* отвечают за оверлеи на каждом мониторе, плавающие панели инструментов и окна редактора и настроек без оформления.
- Запись использует GPU Screen Recorder. Видеоредактор использует `libmpv` через `media_kit` для предпросмотра и FFmpeg для миниатюр и экспорта.
- *Remy'a Core* доступен как `top.remya.Core1` через `remya_client` и `remya_ui`: общая тема, шрифты, язык интерфейса и параметры Screen Capture.

#raw("Flutter UI (overlays, editors, ruler, settings)\n        │  flutter_rust_bridge 2.13.0\nRust workspace\n  capture    Wayland frames, PNG, QR, scrolling stitches\n  ocr        offline PP-OCRv6\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, language, preferences", block: true)

= Репозиторий

- `lib/main.dart` и `lib/app.dart` распределяют подкоманды, запускают резидентный процесс и применяют тему.
- `lib/features/` содержит `screenshot`, `image_editor`, `text_recognition`, `recording`, `video_editor`, `color_picker`, `ruler`, `settings` и `capture_controls`.
- `lib/src/rust/` содержит `capture`, `ocr` и `core`. `lib/src/rust_bridge/` — сгенерированная сторона на Dart.
- `linux/` — нативный раннер и упаковка для рабочего стола, включая `remya-screen-capture.json`.
- `showcase/` рисует иллюстрации README. См. `showcase/README.md`.
- `benchmark/run.py` — замер релиза. `tool/install.py` устанавливает бандл.

= Подготовка

- FVM с SDK Flutter, закреплённым в `.fvmrc`.
- Rust из `rustup`.
- Соседний checkout `../remya-core` на Core `v0.7.0` на время разработки, для `remya_client` и `remya_ui`. Релизному бандлу он не нужен.
- Установленный и работающий Remy'a Core для настоящей сессии.

#table(
  columns: 2,
  table.header([Пакеты], [Для чего]),
  [`grim`, `wl-clipboard`], [Запасной захват Wayland и буфер обмена.],
  [`gtk-layer-shell`, `wayland`, `wayland-protocols`], [Оверлеи и нативный раннер.],
  [`fontconfig`], [Список шрифтов редактора.],
  [`gpu-screen-recorder`], [Аппаратная запись экрана.],
  [`ffmpeg`, `mpv`, `libepoxy`], [Предпросмотр, миниатюры шкалы времени и экспорт.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

После изменения API моста перегенерируйте код генератором 2.13.0, затем отформатируйте обе стороны:

#raw("flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\ncargo fmt --all\nfvm dart format lib/src/rust_bridge", block: true, lang: "fish")

= Проверки

Отладочная и релизная сборки Flutter делят временные файлы нативного движка, поэтому запускайте их по очереди.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` предупреждает, когда файл на Rust или Dart превышает 800 строк. Успешный набор тестов не показывает, что оверлей попал на нужный монитор. Проверьте изменённое сочетание клавиш в живой сессии Hyprland.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

Замер многократно открывает оверлей области на каждом дисплее и переключает быстрый запуск. Затем он восстанавливает параметр и юнит прогрева. См. #link("/docs/screen-capture/benchmark")[Замер], прежде чем запускать его на машине, которой вы пользуетесь.

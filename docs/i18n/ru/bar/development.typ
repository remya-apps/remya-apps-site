#import "/components.typ": *

#title[Разработка]

Как устроен репозиторий Bar, что нужно для сборки и какие проверки запускать. Файлы времени выполнения и командная строка описаны на страницах #link("/docs/bar/internals")[Конфигурация и устройство] и #link("/docs/bar/cli")[Командная строка]. Измерение релиза — это #link("/docs/bar/benchmark")[замер].

= Стек

- *Flutter* закреплён на 3.47.9 через FVM, интерфейс — Material Design 3 Expressive (`material_ui`). Flutter 3.50.2 может аварийно завершаться при показе кадра Wayland через Mesa EGL. Не поднимайте закрепление, пока #link("https://github.com/remya-apps/remya-bar/blob/v0.7.0/test/bar_window_smoke.py")[`test/bar_window_smoke.py`] не прогнан в живой сессии Hyprland.
- *Rust* — редакция 2024, рабочее пространство Cargo в корне репозитория, канал из `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* связывает с Flutter два крейта, написанных вручную: `remya_bar_hyprland` (IPC Hyprland) и `remya_bar_system` (кэш `/proc`, sysfs, GPU и MPRIS). Сгенерированный код моста вручную не правят.
- *GTK и `gtk-layer-shell`* отвечают за окна панели на каждом мониторе, плавающие хосты `BarPopup` и отдельное окно `--settings`. Библиотека layer-shell распространяется под LGPL и остаётся динамически слинкованной.
- *Remy'a Core* доступен по сессионной шине как `top.remya.Core1` через `remya_client` и `remya_ui`. Core хранит общую тему и параметры Bar. Один движок Flutter рисует каждый монитор, всплывающие окна и окно настроек.

#raw("Flutter UI (bars, popups, settings)\n        │  flutter_rust_bridge\nRust workspace\n  hyprland   Hyprland socket IPC and events\n  system     /proc, sysfs, GPU, MPRIS, tray\n        │  D-Bus top.remya.Core1\nremyad     theme, preferences, Google account", block: true)

= Репозиторий

- `lib/main.dart` и `lib/app.dart` запускают процесс и собирают корневой виджет.
- `lib/features/<feature>/` держит вместе UI, состояние и доступ к данным каждой возможности. Среди них рабочие пространства, полка, погода, время, уведомления, трей, ресурсы и боковая панель.
- `lib/src/rust/` содержит крейты: `hyprland`, `system`, пустой крейт `core` и сгенерированные крейты моста.
- `linux/` — нативный GTK-раннер, настройка layer-shell и упаковка.
- `linux/packaging/remya-bar.json` — схема параметров, которую устанавливает Core.
- `showcase/` рисует иллюстрации README из настоящих виджетов. См. `showcase/README.md`.
- `benchmark/run.py` — замер релиза. `tool/install.py` устанавливает бандл и пользовательский юнит systemd.
- `assets/icons/` хранит значок приложения и значки возможностей.

= Подготовка

- FVM с SDK Flutter, закреплённым в `.fvmrc`.
- Rust из `rustup`, чтобы применялся файл toolchain рабочего пространства.
- Соседний checkout `../remya-core` на время разработки. Он даёт `packages/remya_client`, `packages/remya_ui` и `packages/remya_file_icons`. Собранному релизному бандлу этот checkout не нужен.
- Установленный и работающий Remy'a Core для настоящей сессии (активация `top.remya.Core1` и `top.remya.core.service`).

Пакеты Arch, нужные для сборки и запуска:

#table(
  columns: 2,
  table.header([Пакеты], [Для чего]),
  [`gtk-layer-shell`, `wayland`, `libxkbcommon`, `wayland-protocols`], [Поверхности layer-shell, ввод и `wayland-scanner`.],
  [`sqlite`], [История уведомлений.],
  [`wl-clipboard`], [Необязательно. Копирование и вставка на полке, включая изображения из буфера обмена.],
  [`inter-font`, `noto-fonts-cjk`], [Шрифт интерфейса и запасной CJK. CJK при сборке необязателен.],
  [`networkmanager`, `bluez`], [Переключатели сети и Bluetooth в Быстрых настройках.],
  [`nvidia-utils`], [Необязательно. `libnvidia-ml.so.1` для метрик GPU NVIDIA.],
  [`codexbar-cli`], [Необязательно. Бинарный файл `codexbar` для квоты ИИ.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

После изменения API моста перегенерируйте оба моста с помощью `flutter_rust_bridge_codegen` 2.13.0 и `cargo-expand` в `PATH`. Используйте SDK Flutter из FVM:

#raw("PATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\nPATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.system.yaml\nfvm dart format lib/src/rust/hyprland_bridge lib/src/rust/system_bridge\ncargo fmt --all", block: true, lang: "fish")

= Проверки

Запускайте проверки, соответствующие изменению. Отладочная и релизная сборки Flutter делят временные файлы нативного движка, поэтому не запускайте их одновременно.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug\ncmake --build build/linux/x64/debug --target bar_lifecycle_test\nbuild/linux/x64/debug/bundle/bar_lifecycle_test\npython test/bar_window_smoke.py", block: true, lang: "fish")

`bar_lifecycle_test` покрывает время жизни нативных окон. Для `bar_window_smoke.py` нужна работающая сессия Hyprland: скрипт проверяет поверхность слоя. `python tool/check_source_length.py` предупреждает, когда файл на Rust или Dart превышает 800 строк.

Установка релиза:

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`tool/install.py` устанавливает файлы в ваш каталог данных XDG, включает `top.remya.bar.service` для графической сессии и перезапускает его. На машине, где этот юнит — ваша повседневная панель, останавливайте только лишние процессы разработки, которые запустили сами.

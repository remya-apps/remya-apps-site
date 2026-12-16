#import "/components.typ": *

#title[Разработка]

Как устроен репозиторий Launcher, что нужно для сборки и какие проверки запускать. Сервисы и ранжирование описаны на странице #link("/docs/launcher/internals")[Конфигурация и устройство]. Флаги — на странице #link("/docs/launcher/cli")[Командная строка]. Измерение релиза — это #link("/docs/launcher/benchmark")[замер].

= Стек

- *Flutter* закреплён на 3.50.2 через FVM. Интерфейс — Material Design 3 Expressive (`material_ui`). Общие элементы управления приходят из `remya_ui`, значки файлов и папок — из `remya_file_icons`.
- *Rust* — редакция 2024, рабочее пространство Cargo в корне репозитория, канал из `rust-toolchain.toml`.
- Крейт `core` — общая модель ранжирования поиска. Он не выполняет ввод-вывод и не имеет зависимостей, поэтому оценки приложений, файлов и веба можно сравнивать напрямую.
- Резидентные помощники и сайдкары по требованию общаются с Flutter через локальные сокеты Unix и структурированный stdio. `remya-launcher-clipboard` и `remya-launcher-apps` — пользовательские сервисы systemd. Калькулятор, файлы и веб запускаются, когда они нужны поиску.
- *GTK и `gtk-layer-shell`* отвечают за оверлей, обработку метода ввода и окно `--settings` без оформления. Библиотека layer-shell остаётся динамически слинкованной.
- *Remy'a Core* доступен как `top.remya.Core1` через `remya_client` и `remya_ui`: общая тема, шрифты и параметры Launcher.

#raw("Flutter UI (overlay, previews, settings)\n        │  Unix sockets and stdio\nRust workspace\n  core         ranking model, no I/O\n  apps         resident application index\n  clipboard    resident Wayland clipboard watcher\n  files, web, calculator    on-demand sidecars\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, preferences", block: true)

= Репозиторий

- `lib/main.dart` и `lib/app.dart` разбирают флаги и собирают корневой виджет.
- `lib/features/` содержит `launcher`, `apps`, `windows`, `files`, `web`, `clipboard`, `calculator`, `emoji` и `preview`.
- `lib/src/rust/` содержит `core`, `apps`, `clipboard`, `calculator`, `files` и `web`.
- `linux/` — GTK-раннер и метаданные рабочего стола.
- `packaging/aur/` хранит рецепты Arch.
- `showcase/` рисует иллюстрации README. См. `showcase/README.md`.
- `benchmark/run.py` — замер релиза. `tool/install.py` устанавливает бандл и пользовательские сервисы.

= Подготовка

- FVM с SDK Flutter, закреплённым в `.fvmrc`.
- Rust из `rustup`.
- Соседний checkout `../remya-core` на время разработки, для `remya_client`, `remya_ui` и `remya_file_icons`. Релизному бандлу он не нужен.
- Установленный и работающий Remy'a Core для настоящей сессии.

#table(
  columns: 2,
  table.header([Пакеты], [Для чего]),
  [`gtk3`, `gtk-layer-shell`, `wayland`, `libxkbcommon`, `fontconfig`], [Оверлей, GTK-раннер, ввод и шрифты.],
  [`ripgrep`], [Поиск по содержимому файлов.],
  [`wl-clipboard`], [Копирование файла или текста из результата.],
  [`clang`, `cmake`, `ninja`, `python`], [Нативный раннер и `tool/install.py`.],
  [`inter-font`, `ttf-jetbrains-mono`, `noto-fonts-emoji`, `noto-fonts-cjk`], [Необязательные шрифты по умолчанию: интерфейс, моноширинный, эмодзи и CJK.],
)

#raw("fvm install\nfvm flutter pub get --enforce-lockfile", block: true, lang: "fish")

= Проверки

Отладочная и релизная сборки Flutter делят временные файлы нативного движка, поэтому запускайте их по очереди.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\npython -m unittest tool.test_install\n\ncargo fmt --all -- --check\ncargo clippy --locked --workspace --all-targets -- -D warnings\ncargo test --locked --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` предупреждает, когда файл на Rust или Dart превышает 800 строк. Поведение установленного приложения на рабочем столе, включая метод ввода и перетаскивание, проверяется на работающем бандле, а не одними тестами виджетов.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

Замер несколько минут открывает и закрывает настоящее окно и переключает быстрый запуск. Затем он восстанавливает параметр и юнит прогрева. См. #link("/docs/launcher/benchmark")[Замер], прежде чем запускать его на машине, которой вы пользуетесь.

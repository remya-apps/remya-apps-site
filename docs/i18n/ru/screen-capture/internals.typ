#import "/components.typ": *

#title[Конфигурация и устройство]

= Параметры

Начиная с `v0.2.0` настройки записи и пипетки цвета хранятся в Remy'a Core под ключом `AppPreferences('remya-screen-capture')`. Окно настроек (`--settings [page]`) предоставляет следующие страницы:

#table(
  columns: 2,
  table.header([ID страницы], [Ключи]),
  [`recording`], [Переключатели по умолчанию для захвата системного звука, микрофона и курсора.],
  [`color-picker`], [Действие при выборе (`copyAndOpen`, `copyOnly`, `openOnly`), формат по умолчанию, список включённых форматов, форматирование в верхнем регистре, размер истории (0–128).],
  [`text-recognition`], [Действие (`copyAndShow`, `copyOnly`, `openOnly`), компоновка (`auto`, `lines`, `paragraph`, `code`), восстановление символов, модель (`tiny`, `small`, `medium`) и источник загрузки.],
  [`startup`], [Режим запуска (булев параметр `resident-startup`, по умолчанию `true`), определяющий, остаётся ли `top.remya.screen_capture.gui.service` прогретым в фоне.],
  [`material-theme`], [Общая тема Material, синхронизируемая через #link("/docs/core")[Remy'a Core].],
)

= Конвейер захвата

- *Заморозка при запуске*: рабочий стол замораживается на время инициализации оверлея, поэтому временные элементы интерфейса попадают в кадр, а превью на нескольких мониторах остаются чёткими.
- *Захват с прокруткой*: автоматическая прокрутка через `zwlr_virtual_pointer_v1` со склейкой PNG на Rust.
- *Сканирование QR*: декодирование QR-кодов на Rust с помощью `rqrr`.
- *Распознавание текста*: офлайн PP-OCRv6 в крейте Rust `ocr`. Быстрая покрывает 49 языков и не включает японский. Сбалансированная и Точная покрывают 50 языков. Файлы моделей лежат в `$XDG_DATA_HOME/remya-screen-capture/ocr`.
- *Образцы цвета*: замороженные кадры для пипетки цвета декодируются в RGBA8 на Rust.
- *Запись*: бэкенд GPU Screen Recorder.
- *Видеоредактор*: `libmpv` для покадрово точного предпросмотра и `ffmpeg` для обрезки и экспорта.
- *Буфер обмена*: буфер обмена Wayland через `wl-clipboard`.

= Зависимости

#table(
  columns: 2,
  table.header([Назначение], [Пакеты Arch]),
  [Скриншоты, буфер обмена, UI], [`grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `wayland-protocols`, `inter-font`, `fontconfig`],
  [Запись и видеоредактор], [`gpu-screen-recorder`, `ffmpeg`, `mpv`, `libepoxy`],
)

= Фоновый сервис

Опциональный пользовательский юнит `top.remya.screen_capture.gui.service` поддерживает прогретый процесс в фоне (`--background`), чтобы оверлеи появлялись мгновенно. Он включён по умолчанию и учитывает параметр `resident-startup` на странице настроек `startup`.

= Стек технологий

Flutter 3.47.9 · Rust 2024 · GPU Screen Recorder · libmpv · FFmpeg. Лицензия: PolyForm Noncommercial 1.0.0.

Исходный код: #link("https://github.com/remya-apps/remya-screen-capture")[remya-apps/remya-screen-capture].

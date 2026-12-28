#import "/components.typ": *

#title[Установка и обновление]

#app-meta("screen-capture")

Для Screen Capture требуется #link("/docs/core")[Remy'a Core] `v0.7.0`. Сначала установите или обновите Core, а затем Screen Capture. Модуль NixOS включает его.

= Установка

#tabs(
  tab("Arch Linux (AUR)", [
    Установите Core и Screen Capture в виде готовых бинарных пакетов:
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
    Или соберите из исходников:
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
    Установите необходимые системные пакеты (вторая строка нужна только для записи экрана и видеоредактора):
    #raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Добавьте релиз Screen Capture во входные параметры `flake.nix` вашей системы и его модуль в список `modules`. Модуль уже включает соответствующий Core, поэтому Core отдельно добавлять не нужно:
    #nix-install("screen-capture")
    Затем пересоберите систему, указав имя своего хоста:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    Инструменты для скриншотов, записи и обрезки видео поставляются вместе с пакетом.
  ]),
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Сначала установите Core, затем скачайте `remya_screen_capture-0.8.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-screen-capture/releases/tag/v0.8.0")[GitHub Releases] и выполните:
    #archive-install("screen-capture")
    Убедитесь, что в вашем дистрибутиве установлены `grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `inter-font` и `fontconfig`, а также `gpu-screen-recorder`, `ffmpeg`, `mpv` и `libepoxy`, если вы используете запись экрана и обрезку видео.
  ]),
)

= Настройка горячих клавиш

Добавьте эти строки в ваш конфиг Hyprland (`~/.config/hypr/hyprland.lua`), чтобы запускать Screen Capture нажатием клавиш:

```lua
-- Screenshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("remya_screen_capture"))

-- Screen recording (press again to stop)
hl.bind("SUPER + R", hl.dsp.exec_cmd("remya_screen_capture record"))

-- Color picker
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("remya_screen_capture color"))

-- Current screen, text and QR
hl.bind("Print", hl.dsp.exec_cmd("remya_screen_capture screen"))
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("remya_screen_capture text"))
hl.bind("SUPER + SHIFT + Q", hl.dsp.exec_cmd("remya_screen_capture qr"))

-- Screen ruler
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("remya_screen_capture ruler"))
```

#tip[
  Если ничего не происходит, возможно, Hyprland не находит приложение. Замените `remya_screen_capture` на полный путь `~/.local/bin/remya_screen_capture`.
]

#table(
  columns: 2,
  table.header([Сочетание], [Действие]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [Сделать снимок экрана.],
  [#kbd("Super") + #kbd("R")], [Выбрать область для записи или остановить текущую запись.],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [Открыть пипетку цвета.],
  [#kbd("Print")], [Снять экран под указателем.],
  [#kbd("Super") + #kbd("Shift") + #kbd("T")], [Скопировать текст из области или окна.],
  [#kbd("Super") + #kbd("Shift") + #kbd("Q")], [Сканировать QR-код в области или окне.],
  [#kbd("Super") + #kbd("Shift") + #kbd("M")], [Измерить экранной линейкой.],
)

Сочетания клавиш внутри самого приложения перечислены на страницах #link("/docs/screen-capture/screenshots")[скриншотов], #link("/docs/screen-capture/recording")[записи], #link("/docs/screen-capture/color-picker")[пипетки цвета] и #link("/docs/screen-capture/ruler")[экранной линейки].

= Обновление

Перед обновлением завершите любую запись и закройте Screen Capture. Если работает быстрый запуск, остановите его командой `systemctl --user stop top.remya.screen_capture.gui.service`. Установщик снова запускает сервис в активной графической сессии. Сначала установите или обновите Core `v0.7.0`.

Обновляйтесь через ваш помощник AUR (например, `paru -Syu`) или повторите установку из архива для нового релиза.

На NixOS измените версию в URL релиза в вашем `flake.nix` и пересоберите систему. Если вы используете несколько приложений Remy'a, обновляйте их вместе, чтобы они использовали один и тот же Core.

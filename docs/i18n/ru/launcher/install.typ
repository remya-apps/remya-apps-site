#import "/components.typ": *

#title[Установка и обновление]

#app-meta("launcher")

Для Launcher требуется #link("/docs/core")[Remy'a Core] `v0.7.0`. Сначала установите или обновите Core, а затем Launcher. Модуль NixOS включает его.

= Установка

#tabs(
  tab("Arch Linux (AUR)", [
    Установите Core и Launcher в виде готовых бинарных пакетов:
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
    Или соберите из исходников:
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
    Установите обязательные системные пакеты и дополнительные утилиты (`ripgrep` позволяет искать по содержимому файлов; `wl-clipboard` включает действие *Копировать файл*):
    #raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Добавьте релиз Launcher во входные параметры `flake.nix` вашей системы и его модуль в список `modules`. Модуль уже включает соответствующий Core, поэтому Core отдельно добавлять не нужно:
    #nix-install("launcher")
    Затем пересоберите систему, указав имя своего хоста:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    `ripgrep`, `wl-clipboard` и остальные утилиты поставляются вместе с пакетом.
  ]),
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Сначала установите Core `v0.7.0`, затем скачайте `remya_launcher-0.5.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.5.0")[GitHub Releases] и выполните:
    #archive-install("launcher")
    Убедитесь, что в вашей системе установлены `gtk-layer-shell` и `inter-font`, а также `ripgrep` и `wl-clipboard`, если вам нужны поиск по содержимому файлов и *Копировать файл*.
  ]),
)

= Включение фоновых помощников

Launcher использует фоновые пользовательские сервисы, чтобы поддерживать актуальный список установленных приложений, записывать историю буфера обмена и при необходимости прогревать окно в памяти, когда в #link("/docs/launcher/settings")[Настройках] включён *Быстрый запуск*. Установщик и модуль NixOS включают их автоматически. В остальных случаях вы можете включить их вручную:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= Настройка горячих клавиш

Откройте *Сочетания клавиш* командой `remya_launcher --settings shortcuts` и запишите там сочетания рабочего стола. Одиночное нажатие Super сохраняется как сочетание по отпусканию. Те же привязки можно добавить вручную в Hyprland (`~/.config/hypr/hyprland.lua`). Одиночное нажатие #kbd("Super") открывает или закрывает Launcher, а #kbd("Super") + #kbd("V") открывает историю буфера обмена:

```lua
local launcher = '"$HOME/.local/bin/remya_launcher"'
local toggle = hl.dsp.exec_cmd(launcher .. " --toggle")

for _, key in ipairs({ "SUPER_L", "SUPER_R" }) do
    hl.unbind("SUPER + " .. key)
    hl.bind(key, toggle, { release = true, description = "Remya: Toggle launcher" })
end

hl.bind("SUPER + V", hl.dsp.exec_cmd(launcher .. " --clipboard"),
    { description = "Remya: Open clipboard history" })
```

#tip[
  На NixOS и в пакетах AUR Launcher находится в `PATH`. Замените первую строку на `local launcher = "remya_launcher"`.
]

Горячие клавиши для навигации внутри Launcher описаны на странице #link("/docs/launcher/search")[Поиск и запуск]. Эти сочетания — значения по умолчанию, и их можно изменить на той же странице сочетаний.

= Обновление

Обновляйтесь через ваш помощник AUR (например, `paru -Syu`) или повторите установку из архива для нового релиза. Всегда обновляйте Core раньше Launcher.

На NixOS измените версию в URL релиза в вашем `flake.nix` и пересоберите систему. Если вы используете несколько приложений Remy'a, обновляйте их вместе, чтобы они использовали один и тот же Core.

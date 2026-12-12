#import "/components.typ": *

#title[Установка и обновление]

#app-meta("launcher")

Для Launcher требуется #link("/docs/core")[Remy'a Core] `v0.4.0`. Сначала установите или обновите Core, а затем Launcher.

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
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Сначала установите Core `v0.4.0`, затем скачайте `remya_launcher-0.2.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-launcher/releases/tag/v0.2.0")[GitHub Releases] и выполните:
    #archive-install("launcher")
    Убедитесь, что в вашей системе установлены `gtk-layer-shell` и `inter-font`, а также `ripgrep` и `wl-clipboard`, если вам нужны поиск по содержимому файлов и *Копировать файл*.
  ]),
)

= Включение фоновых помощников

Launcher использует фоновые пользовательские сервисы, чтобы поддерживать актуальный список установленных приложений, записывать историю буфера обмена и при необходимости прогревать окно в памяти, когда в #link("/docs/launcher/settings")[Настройках] включён *Быстрый запуск*. Установщик включает их автоматически, или вы можете включить их вручную:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= Настройка горячих клавиш

Добавьте это в ваш конфиг Hyprland (`~/.config/hypr/hyprland.lua`). Одиночное нажатие #kbd("Super") открывает или закрывает Launcher, а #kbd("Super") + #kbd("V") открывает историю буфера обмена:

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

Горячие клавиши для навигации внутри Launcher описаны на странице #link("/docs/launcher/search")[Поиск и запуск].

= Обновление

Обновляйтесь через ваш помощник AUR (например, `paru -Syu`) или повторите установку из архива для нового релиза. Всегда обновляйте Core раньше Launcher.

#import "/components.typ": *

#title[Установка и обновление]

#app-meta("settings")

Для Settings требуется #link("/docs/core")[Remy'a Core `v0.4.0`]. Сначала установите или обновите Core.

= Установка

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Сначала установите Core `v0.4.0`. Затем скачайте `remya_settings-0.1.0-dev.20261204.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261204.0")[GitHub Releases] и выполните:
    #archive-install("settings")
  ]),
)

#note[
  Для предпросмотра камеры в разделе *Bluetooth и устройства* требуются `pipewire` и `gstreamer` версии 1.28 или новее с базовыми плагинами.
]

= Запуск Settings

Запустите *Remy'a Settings* из меню приложений или выполните:

#raw("remya_settings", block: true, lang: "fish")

Также можно использовать `gtk-launch top.remya.settings`.

= Настройка горячих клавиш

При желании добавьте сочетание клавиш в `~/.config/hypr/hyprland.lua`, чтобы открывать Settings откуда угодно:

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= Обновление

Если вы устанавливали через AUR, обновляйтесь как обычно с помощью вашего помощника AUR. Всегда обновляйте Core раньше Settings.

#import "/components.typ": *

#title[Установка и обновление]

#app-meta("settings")

Для Settings требуется #link("/docs/core")[Remy'a Core `v0.5.0`]. Сначала установите или обновите Core. Модуль NixOS включает его.

= Установка

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Добавьте релиз Settings во входные параметры `flake.nix` вашей системы и его модуль в список `modules`. Модуль уже включает соответствующий Core, поэтому Core отдельно добавлять не нужно:
    #nix-install("settings")
    Затем пересоберите систему, указав имя своего хоста:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    NixOS управляет обновлениями системы и общесистемными изменениями через вашу конфигурацию, поэтому элементы Settings, которым нужны права администратора, недоступны.
  ]),
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Сначала установите Core `v0.5.0`. Затем скачайте `remya_settings-0.1.0-dev.20261214.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-settings/releases/tag/v0.1.0-dev.20261214.0")[GitHub Releases] и выполните:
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

На NixOS измените версию в URL релиза в вашем `flake.nix` и пересоберите систему. Если вы используете несколько приложений Remy'a, обновляйте их вместе, чтобы они использовали один и тот же Core.

#import "/components.typ": *

#title[Установка и обновление]

#app-meta("bar")

#note[
  Для Bar `v0.5.0` требуется #link("/docs/core")[Remy'a Core] `v0.5.0`. Сначала установите или обновите Core, затем Bar. Модуль NixOS включает его.
]

= Установка

#tabs(
  tab("Arch Linux (AUR)", [
    Установите Core и Bar в виде готовых бинарных пакетов:
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
    Или соберите из исходников:
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Добавьте релиз Bar во входные параметры `flake.nix` вашей системы и его модуль в список `modules`. Модуль уже включает соответствующий Core, поэтому Core отдельно добавлять не нужно:
    #nix-install("bar")
    Затем пересоберите систему, указав имя своего хоста:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Сначала установите Core, затем скачайте `remya_bar-0.5.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[GitHub Releases]. Проверьте архив, распакуйте его и запустите установщик:
    #archive-install("bar")
  ]),
)

На Arch Linux для отображения загрузки видеокарт NVIDIA также установите `nvidia-utils`. Для колец квот ИИ-подписок установите `codexbar-cli`. Оба пакета необязательны.

= Автоматический запуск

После установки Bar запускается сам при входе в графическую сессию. Чтобы отключить автозапуск и остановить Bar прямо сейчас:

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

Чтобы снова включить его:

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

На NixOS сервисы входят в конфигурацию системы. Чтобы Bar не запускался сам, добавьте это в `configuration.nix` (с `lib` среди аргументов) и пересоберите систему:

```nix
systemd.user.services."top.remya.bar".wantedBy = lib.mkForce [ ];
```

= Настройка горячих клавиш

Чтобы управлять Bar с клавиатуры, добавьте приведённые ниже привязки в ваш конфиг Hyprland (`~/.config/hypr/hyprland.lua`) — клавиши будут открывать Быстрые настройки и показывать индикаторы громкости и яркости. Каждая привязка просто сообщает Bar, какая клавиша была нажата.

#note[
  Привязки используют `gdbus`, который NixOS по умолчанию не устанавливает. Сначала добавьте `environment.systemPackages = [ pkgs.glib ];` в `configuration.nix`.
]

#kbd("Super") + #kbd("A") переключает боковую панель Быстрых настроек. Клавиши мультимедиа и яркости на клавиатуре изменяют громкость и яркость и показывают всплывающий индикатор Bar; они работают и при заблокированном экране, а громкость и яркость повторяются при удержании. Ползунки громкости и яркости также можно перетаскивать мышью.

```lua
local barShortcutSignal = 'gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.'

-- Toggle Quick Settings sidebar
hl.bind(
    "SUPER + A",
    hl.dsp.exec_cmd(barShortcutSignal .. 'ToggleSidebar "$HYPRLAND_INSTANCE_SIGNATURE"')
)

-- Volume and brightness keybindings
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeMute "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true }
)
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
```

== Плавные анимации панелей

Панель уведомлений и боковая панель Быстрых настроек анимируются самостоятельно. Добавьте это правило, чтобы собственная анимация открытия Hyprland не накладывалась сверху и не вызывала сжатие или перелёт анимации:

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

Размер шага громкости и яркости можно изменить в #link("/docs/bar/settings")[Настройках].

= Обновление

Если вы устанавливали через AUR, обновляйтесь как обычно с помощью вашего помощника AUR. Всегда обновляйте Core раньше Bar.

На NixOS измените версию в URL релиза в вашем `flake.nix` и пересоберите систему. Если вы используете несколько приложений Remy'a, обновляйте их вместе, чтобы они использовали один и тот же Core.

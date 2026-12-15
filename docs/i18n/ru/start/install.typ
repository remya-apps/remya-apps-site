#import "/components.typ": *

#title[Установка]

Все приложения устанавливаются из Arch User Repository (AUR) на Arch Linux, из flake на NixOS или из архива релиза на других дистрибутивах Linux. Core устанавливается вместе с любым приложением — ставьте и обновляйте его первым, чтобы сохранить совместимость.

= Текущие версии

#release-table()

= Команды установки

#tabs(
  tab("Arch Linux (AUR)", [
    Установите Core, Bar, Screen Capture и Launcher в виде готовых бинарных пакетов:
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin", block: true, lang: "fish")
    Или соберите те же бета-релизы из исходников:
    #raw("paru -S remya-core remya-bar remya-screen-capture remya-launcher", block: true, lang: "fish")
    Чтобы попробовать новейшее превью разработки Settings вместе с Core:
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
    Если вы устанавливаете Launcher, включите его фоновый индекс приложений и историю буфера обмена:
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Каждый релиз включает модуль NixOS для `x86_64`. Добавьте нужные приложения в `flake.nix` вашей системы. Каждый модуль уже включает соответствующий Core:
    #nix-install("bar", "screen-capture", "launcher")
    Затем пересоберите систему, указав имя своего хоста:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
    Фоновые сервисы запустятся со следующей графической сессией. Чтобы обновиться, измените версию во всех URL Remy'a вместе, чтобы приложения по-прежнему использовали один Core, и пересоберите систему. Settings — превью разработки со #link("/docs/settings/install")[своими шагами для NixOS].
  ]),
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Скачайте архив `.tar.zst` и файл `SHA256SUMS` сначала для Core, а затем для каждого приложения по ссылкам в таблице выше. Проверьте контрольные суммы и установите каждый пакет:
    #archive-install("core")
    Вам понадобятся `tar`, `zstd` и `python`. Если вы устанавливаете Core этим способом и хотите также использовать помощник обновления системы, выполните `sudo python tool/install_system_updater.py` из той же директории.
  ]),
)

#tip[
  Пакеты Core в AUR (`remya-core` и `remya-core-bin`) уже включают помощник обновления системы. Некоторым приложениям требуются дополнительные пакеты, такие как `gpu-screen-recorder`, `ffmpeg`, `mpv` или `ripgrep` — они перечислены на странице установки каждого приложения.
]

= Фоновые сервисы

Некоторые компоненты набора продолжают работать в фоне после входа в систему, чтобы приложения открывались быстро и оставались синхронизированными:

- *Core* — работает постоянно; делится темой, аккаунтом и настройками со всеми приложениями.
- *Bar* — сама панель работает как фоновый сервис.
- *Launcher* — дополнительные службы поддерживают список приложений и историю буфера обмена в актуальном состоянии (включаются командой из вкладки *Arch Linux (AUR)* или автоматически на NixOS), а опциональный резидентный сервис GUI ускоряет запуск.
- *Screen Capture* — опциональный резидентный режим (`--background`) держит приложение готовым в фоне.

Они запускаются вместе с графической сессией, поэтому вашей системе требуется обычная пользовательская сессия `systemd` (по умолчанию в Arch Linux и NixOS).

= Настройка горячих клавиш

Горячие клавиши Hyprland для Bar, Screen Capture, Launcher и Settings настраиваются на завершающем этапе руководства по установке каждого приложения:

- #link("/docs/bar/install")[Установка и клавиши Bar]
- #link("/docs/screen-capture/install")[Установка и клавиши Screen Capture]
- #link("/docs/launcher/install")[Установка и клавиши Launcher]
- #link("/docs/settings/install")[Установка и клавиши Settings]

= Страницы установки приложений

- #link("/docs/core/install")[Core]
- #link("/docs/bar/install")[Bar]
- #link("/docs/screen-capture/install")[Screen Capture]
- #link("/docs/launcher/install")[Launcher]
- #link("/docs/settings/install")[Settings]

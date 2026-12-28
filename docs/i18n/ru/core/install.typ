#import "/components.typ": *

#title[Установка и обновление]

#app-meta("core")

= Установка

#tabs(
  tab("Arch Linux (AUR)", [
    Установите готовый бинарный пакет:
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    Или соберите из исходников:
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Каждый модуль NixOS приложения Remy'a уже включает Core, поэтому этот способ нужен, только чтобы установить Core отдельно. Добавьте релиз во входные параметры `flake.nix` вашей системы и его модуль в список `modules`:
    #nix-install("core")
    Затем пересоберите систему, указав имя своего хоста:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Скачайте `remya_core-0.7.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[GitHub Releases]. Проверьте архив, распакуйте его и запустите установщик:
    #archive-install("core")
    Чтобы также установить опциональный помощник обновления системы:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core запускается автоматически вместе с вашей сессией. Больше ничего настраивать не нужно. Для #link("/docs/core/automatic-brightness")[автоматической яркости] по датчику нужен `iio-sensor-proxy`. Яркость внешних мониторов по-прежнему требует `ddcutil`.

= Обновление

Если вы устанавливали через AUR, обновляйтесь как обычно с помощью вашего помощника AUR. Обновляйте Core первым, до любых других приложений Remy'a.

На NixOS измените версию в URL релиза в вашем `flake.nix` и пересоберите систему. Если вы используете несколько приложений Remy'a, обновляйте их вместе, чтобы они использовали один и тот же Core. Опциональный помощник обновления системы предназначен только для Arch Linux.

#note[
  *Переходите со старого единого пакета Settings?* Ваша существующая конфигурация не переносится автоматически. Следуйте инструкции #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration], чтобы перенести файлы вручную.
]

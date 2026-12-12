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
  tab("Другие дистрибутивы Linux (архив релиза)", [
    Скачайте `remya_core-0.4.0-linux-x86_64.tar.zst` и `SHA256SUMS` со страницы #link("https://github.com/remya-apps/remya-core/releases/tag/v0.4.0")[GitHub Releases]. Проверьте архив, распакуйте его и запустите установщик:
    #archive-install("core")
    Чтобы также установить опциональный помощник обновления системы:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core запускается автоматически вместе с вашей сессией. Больше ничего настраивать не нужно.

= Обновление

Если вы устанавливали через AUR, обновляйтесь как обычно с помощью вашего помощника AUR. Обновляйте Core первым, до любых других приложений Remy'a.

#note[
  *Переходите со старого единого пакета Settings?* Ваша существующая конфигурация не переносится автоматически. Следуйте инструкции #link("https://github.com/remya-apps/remya-core/blob/v0.4.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration], чтобы перенести файлы вручную.
]

#import "/components.typ": *

#title[Installation & Updates]

#app-meta("core")

= Installation

#tabs(
  tab("Arch Linux (AUR)", [
    Installiere das vorkompilierte Binärpaket:
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    Oder baue es aus dem Quellcode:
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("NixOS (Flake)", [
    Das NixOS-Modul jeder Remy'a-App enthält Core bereits, du brauchst dies also nur, um Core allein zu installieren. Füge das Release zu den Inputs der `flake.nix` deines Systems und dessen Modul zu deiner `modules`-Liste hinzu:
    #nix-install("core")
    Baue danach neu, mit deinem eigenen Hostnamen:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Lade `remya_core-0.7.0-linux-x86_64.tar.zst` und `SHA256SUMS` von #link("https://github.com/remya-apps/remya-core/releases/tag/v0.7.0")[GitHub Releases] herunter. Prüfe den Download, entpacke das Archiv und führe das Installationsskript aus:
    #archive-install("core")
    Um auch den optionalen System-Updater zu installieren:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core startet automatisch mit deiner Sitzung. Es ist nichts weiter einzurichten. Sensorbasierte #link("/docs/core/automatic-brightness")[automatische Helligkeit] benötigt `iio-sensor-proxy`. Die Helligkeit externer Monitore benötigt weiterhin `ddcutil`.

= Aktualisierung

Wenn du über das AUR installiert hast, aktualisiere wie gewohnt mit deinem AUR-Helper. Aktualisiere Core immer zuerst, vor jeder anderen Remy'a-App.

Unter NixOS änderst du die Version in der Release-URL in deiner `flake.nix` und baust neu. Wenn du mehrere Remy'a-Apps nutzt, aktualisiere sie gemeinsam, damit sie dasselbe Core teilen. Der optionale System-Updater gilt nur für Arch Linux.

#note[
  *Wechselst du vom alten Komplettpaket von Settings?* Deine vorhandene Konfiguration wird nicht automatisch übernommen. Folge #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration], um die Dateien von Hand zu verschieben.
]

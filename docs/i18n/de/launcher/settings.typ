#import "/components.typ": *

#title[Einstellungen]

Öffne die Launcher-Einstellungen über *Settings → Remy'a-Apps* oder führe aus:

#raw("remya_launcher --settings", block: true, lang: "fish")

= Startverhalten

Wähle *Bei Bedarf* (beendet sich beim Schließen, Standard) oder *Schnellstart* (hält Launcher über `top.remya.launcher.gui.service` resident im Hintergrund, sodass er sofort öffnet).

= Tastenkürzel

Ändere die Desktop-Tastenkürzel, die Launcher, den Zwischenablageverlauf und Zeichen öffnen, sowie die Tastenkürzel innerhalb von Launcher. Desktop-Tastenkürzel werden über Remy'a Core gespeichert. Ein Tippen auf Super allein ist ein Loslassen-Kürzel. Das Speichern eines Desktop-Tastenkürzels, das eine andere Aktion bereits nutzt, schaltet diese andere Aktion aus. Tastenkürzel innerhalb der App lassen sich löschen oder zurücksetzen; das Zuweisen eines Kürzels löscht ein anderes Kürzel im selben Bereich. #kbd("Alt") + #kbd("1")–#kbd("9") bleiben reserviert.

= Sprache

Wähle die Oberflächensprache, die jede Remy'a-App teilt, oder belasse sie bei der Systemsprache. Die Wahl ändert nicht die System-Locale.

= Zwischenablage

Schalte den Verlauf ein oder aus, lege die maximale Anzahl nicht angehefteter Einträge (1–5000) fest und wie viele Tage sie aufbewahrt werden (1–365).

= Emojis

Aktiviere das Einfügen per #kbd("Ctrl") + #kbd("Enter") in das vorherige Fenster und verwalte deine zuletzt verwendeten Emojis.

= Dateien

- *Suche*: welche Ordner durchsucht und welche ausgeschlossen werden sollen.
- *Verlauf*: ob der Dateiverlauf die Suche beeinflusst (standardmäßig an), ob Launcher aufzeichnet, was du öffnest, und welche anderen Werkzeuge gelesen werden (`memy` für Dateien und `zoxide` für Ordner, standardmäßig). Die Daten anderer Werkzeuge werden nur gelesen, sofern du den Schreibmodus nicht änderst. Du kannst außerdem festlegen, wie lange der eigene Verlauf von Launcher aufbewahrt wird, oder ihn löschen.
- *Vorschau*: wie viel einer Datei für die Vorschau geladen wird.
- *Aktionen*: deine eigenen Befehle für Editor, Terminal und Dateimanager.

= Weitere Seiten

- *Web*: welche Browserprofile einbezogen werden und welche Standardsuchmaschine verwendet wird.
- *Apps* und *Ausgeblendete Apps*: verwalte, welche Apps in der Suche erscheinen.
- *Design*: das gemeinsame Material-Design, das über #link("/docs/core")[Remy'a Core] mit deinen anderen Remy'a-Apps geteilt wird.

Öffne jede Seite direkt mit `remya_launcher --settings <page>`, zum Beispiel `startup`, `shortcuts`, `language`, `clipboard`, `emoji`, `files-search`, `files-history`, `files-preview`, `files-actions`, `web`, `apps`, `hidden-apps` oder `material-theme`.

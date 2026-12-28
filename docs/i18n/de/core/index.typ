#import "/components.typ": *

#title[Remy'a Core]

Remy'a Core ist der Hintergrunddienst, den jede Remy'a-App benötigt. Einmal installieren und vergessen: Es gibt kein Fenster, das geöffnet werden müsste. Er startet mit deiner Sitzung und hält dein Design, Profilbild und deine Einstellungen zwischen #link("/docs/bar")[Bar], #link("/docs/screen-capture")[Screen Capture], #link("/docs/launcher")[Launcher] und #link("/docs/settings")[Settings] synchron.

#warning[
  Core befindet sich in der *Beta*. Installiere oder aktualisiere Core immer vor jeder anderen Remy'a-App.
]

= Warum es benötigt wird

Jede Remy'a-App kommuniziert mit Core statt direkt mit den anderen Apps. So kannst du nur die Apps installieren, die du möchtest: Bar funktioniert ohne Settings, Screen Capture funktioniert ohne Bar und so weiter — während alle ein gemeinsames Design und denselben Satz an Einstellungen teilen.

= Was es für dich übernimmt

- *Ein Design überall*: Ändere das Material-Design oder dein Profilbild in einer App, und jede Remy'a-App zieht nach.
- *Gemeinsame Schriftarten, Zeitformate, Sprache und Code-Designs*: Anzeige-, Monospace- und Emoji-Schriftarten, 12- oder 24-Stunden-Zeit, ein kurzes Datum, der erste Wochentag, die Oberflächensprache sowie die hellen und dunklen Designs für die Syntaxhervorhebung gelten für jede Remy'a-App und lassen andere Programme unverändert.
- *Gemeinsame Dateisymbole und Vorschauen*: Apps können dieselben Material-Dateisymbole sowie dieselben Vorschauen für Text, SVG und Rasterbilder anzeigen.
- *Automatische Helligkeit (optional)*: dem Licht auf jedem unterstützten Display folgen. Sie bleibt aus, bis du sie einschaltest. Core nutzt einen Lichtsensor oder eine Tageslichtschätzung und eine Kamera nur, wenn du eine auswählst. Kameramessungen können alle 1 bis 120 Minuten laufen. Eine verdeckte Kamera pausiert geplante Messungen. Siehe #link("/docs/core/automatic-brightness")[Automatische Helligkeit].
- *Gemeinsames Google-Konto (optional)*: Einmal verbinden und Anmeldung, Profilbild-Synchronisierung, schreibgeschützte Kalender-Snapshots sowie Tasks über alle Remy'a-Apps hinweg teilen — Tokens werden im System-Schlüsselbund gespeichert.
- *Lässt deinen Desktop in Ruhe*: Core fasst keine Desktop-Einstellung an, bevor du nicht in einer Remy'a-App damit arbeitest, etwa durch Öffnen ihrer Seite in Settings. Wenn diese Einstellung später außerhalb von Remy'a geändert wird und Core den neuen Wert überprüfen kann, aktualisiert es seine gespeicherte Kopie und schreibt die Änderung nicht zurück. Kann es den Wert nicht überprüfen, fragt es dich, welchen du behalten möchtest.
- *Sichere System-Updates (optional)*: Ein optionaler Updater ermöglicht es Remy'a-Apps, nach Passwortabfrage ein vollständiges System-Update auszuführen. Er kann ausschließlich dieses eine Update ausführen, sonst nichts.

= Nächste Schritte

#link("/docs/core/install")[Installiere Core] und danach die gewünschten Apps über die #link("/docs/start")[Startseite]. Die optionale automatische Helligkeit ist unter #link("/docs/core/automatic-brightness")[Automatische Helligkeit] beschrieben. Das Bauen des Daemons und die Prüfung des Speichers beim Neuladen stehen unter #link("/docs/core/development")[Entwicklung] und #link("/docs/core/benchmark")[Benchmark].

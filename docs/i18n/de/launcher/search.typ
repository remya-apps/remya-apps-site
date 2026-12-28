#import "/components.typ": *

#title[Suchen & Starten]

Launcher ist in *Bereiche* unterteilt. Wechsle zwischen ihnen mit #kbd("Ctrl") + einer Ziffer oder beginne deine Eingabe mit einem Präfixzeichen, sodass deine Hände die Grundreihe der Tastatur nie verlassen müssen. Die Tastenkombinationen auf dieser Seite sind die Standards. Du kannst sie unter #link("/docs/launcher/settings")[Tastenkürzel] ändern, außer #kbd("Alt") + #kbd("1")–#kbd("9"), die Präfixzeichen, die Vervollständigung mit #kbd("Right") und #kbd("Tab") für Web-Suchmaschinen.

#table(
  columns: 3,
  table.header([Bereich], [Tastenkürzel], [Präfix]),
  [Alle (Standard)], [#kbd("Ctrl") + #kbd("1")], [—],
  [Apps], [#kbd("Ctrl") + #kbd("2")], [—],
  [Dateien], [#kbd("Ctrl") + #kbd("3")], [`/` oder `~`],
  [Web], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[Taschenrechner]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[Zwischenablage]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [Fenster], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[Zeichen (Emojis & Symbole)]], [#kbd("Ctrl") + #kbd("8")], [`:`],
)

Der Wechsel der Bereiche mit #kbd("Ctrl") + einer Ziffer behält, was du bereits getippt hast. Ein Präfixzeichen wechselt weiterhin den Bereich und bleibt nicht im Feld.

= Alle & Apps

Der Standardbereich *Alle* durchsucht Apps, Dateien, Ordner sowie Lesezeichen und Verlauf deines Browsers in einer Liste, mit dem relevantesten Ergebnis zuerst, unabhängig vom Typ (siehe #link("#how-results-are-ranked")[Wie Ergebnisse eingeordnet werden]). *Apps* konzentriert sich auf installierte Anwendungen; passt keine App, schlägt es Pakete vor, die du aus lokalen Paketmetadaten installieren könntest.

- #kbd("Enter") öffnet das ausgewählte Ergebnis.
- #kbd("Alt") + #kbd("1")–#kbd("9") öffnet eines der ersten neun Ergebnisse.
- #kbd("Ctrl") + #kbd("Right") zeigt die offenen Fenster einer App und zusätzliche Aktionen.
- Schnelle Berechnungen und direkt eingegebene URLs bleiben oben. Eindeutige Datumsberechnungen wie `3 days ago` oder `today - (2 weeks + 3 days)` erscheinen dort ebenfalls. Ein bloßes Datum wie `today` oder `Mar 20` nicht.
- Klicke ein Ergebnis mit der rechten Maustaste, um seine Aktionen zu öffnen. Dasselbe Menü gibt es in den Zeilen von Apps, Dateien, Web, Taschenrechner und Zwischenablage.
- In der gemischten Liste behalten Apps ihre eigenen Symbole. Dateien nutzen ein Quadrat, Webseiten einen Kreis und Befehle eine Keksform.

= Dateien

- Suche nach Dateinamen und drücke #kbd("Right"), um Pfade zu vervollständigen.
- #kbd("Ctrl") + #kbd("G") durchsucht Dateiinhalte.
- Grenze Ergebnisse mit Filtern wie `ext:md` oder `in:~/Documents` ein.
- Sieh eine Live-Vorschau der ausgewählten Datei, einschließlich SVG- und Rasterbildern, und drücke #kbd("Ctrl") + #kbd("K") für Aktionen. Datei- und Ordnersymbole stammen aus dem gemeinsamen Material-Symbolsatz.
- Dateien und Ordner, die du oft nutzt, stehen höher, auch außerhalb deiner Suchordner. Launcher nutzt den eigenen Verlauf plus `memy` für Dateien und `zoxide` für Ordner, falls installiert; die Liste zuletzt genutzter Dateien deines Desktops kannst du in den #link("/docs/launcher/settings#files")[Einstellungen] ergänzen.

#showcase("/showcase/launcher/launcher-files.svg", "Dateibereich mit einer Vorschau neben den Ergebnissen", caption: [Die Dateisuche zeigt eine Vorschau neben dem Ergebnis, einschließlich Bildern.])

= Web

- Durchsuche deine Firefox- und Chromium-Lesezeichen sowie den Verlauf — mit sitzungsübergreifend gespeicherten Favicons. Dies ist deaktiviert, bis du in den #link("/docs/launcher/settings")[Einstellungen] auswählst, welche Browserprofile einbezogen werden sollen.
- Lesezeichen und Verlauf erscheinen in einer gemeinsamen Rangliste. Die Liste bleibt auch bei geöffneten Chromium-Browsern aktuell.
- Öffne häufig besuchte Seiten mit #kbd("Alt") + #kbd("1")–#kbd("6").
- Tippe ein Suchmaschinen-Kürzel gefolgt von einem Leerzeichen, z. B. `gh ` für GitHub, `aw ` für ArchWiki oder `yt ` für YouTube. Ist eine Suchmaschine gewählt, wechselt #kbd("Tab") zwischen den Suchmaschinen und #kbd("Backspace") entfernt das Kürzel, wenn die Eingabe leer ist.
- #kbd("Right") übernimmt die URL-Vervollständigung, #kbd("Enter") öffnet die eingegebene URL oder ausgewählte Zeile und #kbd("Ctrl") + #kbd("Enter") sucht stattdessen im Web.
- #kbd("Ctrl") + #kbd("K") bietet Aktionen: in einem privaten Fenster öffnen, URL oder Markdown-Link kopieren, anheften oder ausblenden.

= Fenster

Filtere offene Hyprland-Fenster nach Titel oder App.

- #kbd("Enter") fokussiert das Fenster.
- #kbd("Ctrl") + #kbd("Enter") verschiebt es auf deinen aktuellen Arbeitsbereich.

#html.elem("h2", attrs: (id: "how-results-are-ranked"))[Wie Ergebnisse eingeordnet werden]

Jede App, jede Datei und jede Seite erhält eine Punktzahl auf derselben Skala, sodass *Alle* sie in eine Liste setzen kann. Apps, Dateien und Web nutzen dieselben Punktzahlen für ihre eigenen Listen. Drei Dinge bestimmen die Reihenfolge:

- *Wie gut es passt.* Ein exakter Name schlägt den Anfang eines Namens, dann den Anfang eines späteren Wortes oder seine Initialen, dann Text in der Mitte. Lose Buchstabe-für-Buchstabe-Treffer kommen zuletzt. Namen zählen mehr als Details wie Beschreibungen oder Ordnernamen.
- *Wie oft du es nutzt.* Häufige, jüngere Nutzung hebt ein Ergebnis. Eine Nutzung zählt nach 14 Tagen nur noch halb. Anheften gibt einem Ergebnis ein solides Minimum.
- *Was du zuvor gewählt hast.* Launcher merkt sich, welches Ergebnis du für eine Suche geöffnet hast. Dieselbe Wahl ein paar Mal kann es über bessere Texttreffer heben, während eine versehentliche Wahl kaum zählt. Wahlen helfen auch kürzeren Varianten derselben Suche: eine App mit `term` zu öffnen hilft ihr bei `te`. Eine Wahl zählt nach 30 Tagen nur noch halb.

Nutzung sortiert nur passende Ergebnisse um; sie fügt nie unpassende hinzu.

== Was in Alle erscheint

#table(
  columns: 2,
  table.header([Ergebnis], [Wo es erscheint]),
  [Apps und ihre Aktionen, Dateien, Ordner, Lesezeichen, Verlauf], [Gemeinsam eingeordnet, bis zu 12 Ergebnisse],
  [Schnelle Berechnungen, eingegebene URLs], [Fest oben],
  [Fenster, Zwischenablage, Emojis, Suchvorschläge, installierbare Pakete], [Nur im eigenen Bereich],
)

Sehr schwache Datei- und Seitentreffer bleiben draußen. Fenster und Zwischenablageeinträge bleiben getrennt, weil sich ihre Titel oft ändern oder du sie nach Zeit statt nach Namen suchst; die offenen Fenster einer App sind weiterhin nur #kbd("Ctrl") + #kbd("Right") entfernt.

Während du tippst, wartet Launcher einen Moment auf alle Quellen (normalerweise höchstens 0.2 Sekunden), bevor die neue Liste erscheint, und hält danach das erste Ergebnis an Ort und Stelle, wenn langsamere eintreffen. Drückst du #kbd("Down") oder #kbd("Enter") früh, gilt das für die neue Liste.

== Dateien und Ordner

- Ein Ordner, den du oft besuchst, wird auch außerhalb deiner Suchordner über den Namen gefunden. Ausgeschlossene Ordner bleiben ausgeschlossen.
- Einträge in einem häufig genutzten Ordner erhalten einen Teil des Schubs dieses Ordners.
- Dateien, die du nie geöffnet hast, stehen etwas niedriger, weil es sehr viele davon geben kann.

== Webseiten

- Mit Lesezeichen versehene Seiten erhalten einen kleinen Schub.
- Suchergebnisseiten stehen niedriger, sodass die besuchte Seite vor der Suche erscheint, die dorthin führte.
- Adressen, die sich nur in Tracking-Parametern oder einem abschließenden Schrägstrich unterscheiden, zählen als eine Seite. Teilen mehrere Adressen denselben Titel und Pfad, etwa Tabs einer Online-Tabelle, wird nur die beste gezeigt. Mit Lesezeichen versehene und angeheftete Seiten bleiben immer, und die Eingabe einer vollständigen URL zeigt jede Variante.

== Deine Daten

Nutzung und Wahlen bleiben auf deinem Computer. Seiten, die in einem privaten Fenster geöffnet wurden, werden nicht aufgezeichnet. Du kannst Ergebnisse anheften, Apps und Seiten ausblenden sowie den Dateiverlauf in den #link("/docs/launcher/settings#files")[Einstellungen] steuern oder löschen.

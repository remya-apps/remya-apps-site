#import "/components.typ": *

#title[Zwischenablageverlauf]

Drücke #kbd("Super") + #kbd("V") (siehe #link("/docs/launcher/install#set-up-keyboard-bindings")[Tastenkombinationen einrichten]), #kbd("Ctrl") + #kbd("6") oder tippe `;`, um alles zu durchsuchen, was du kopiert hast. #kbd("Ctrl") + #kbd("6") ist der Standard und lässt sich unter #link("/docs/launcher/settings")[Tastenkürzel] ändern. Der Verlauf zeichnet im Hintergrund weiter auf, solange sein Helfer aktiviert ist (siehe #link("/docs/launcher/install")[Installation]).

= Was gespeichert wird

- Standardmäßig bis zu 500 Einträge für 30 Tage. Angeheftete Einträge werden niemals entfernt.
- Texte und andere Auswahlen bis zu 64 MiB.
- Bilder (PNG, JPEG, WebP, GIF, BMP) bis zu 24 Megapixeln. Bei Bildern über 20 MB wird nur ein Vorschaubild behalten.

Ändere die Grenzwerte oder schalte den Verlauf in den #link("/docs/launcher/settings")[Einstellungen] aus.

= Datenschutz

- Einträge, die die Quell-App als vertraulich markiert, werden ausgeblendet, höchstens 45 Sekunden im Arbeitsspeicher gehalten und niemals auf den Datenträger geschrieben.
- Läuft #link("/docs/core")[Remy'a Core] nicht, pausiert der Verlauf Aufzeichnung und Bereinigung, bis Core wieder läuft.

= Einschränkungen

Launcher kann nicht erkennen, welche App einen Eintrag kopiert hat. Deshalb tragen Einträge keine App-Kennzeichnung, und du kannst keine bestimmten Apps vom Verlauf ausschließen.

#import "/components.typ": *

#title[Automatische Helligkeit]

Core kann die Hardware-Helligkeit auf jedem unterstützten Display anheben und absenken, um dem Licht um dich herum zu folgen. Sie ist *aus*, bis du sie einschaltest.

= Lichtquellen

Lässt du die Quelle ungesetzt, nutzt Core einen Umgebungslichtsensor, wenn einer verfügbar ist, sonst eine Tageslichtschätzung aus der Tageszeit. Eine Kamera wird nur genutzt, wenn du sie auswählst.

- *Sensor*: benötigt `iio-sensor-proxy`.
- *Tageslicht*: nutzt die Uhr und den Ort deiner Zeitzone. Wetter, Innenbeleuchtung und dein genauer Ort sind unbekannt.
- *Kamera*: eine kurze Messung. Frames bleiben im Speicher und werden zu einer Zahl. Die Kameraleuchte schaltet sich während der Messung ein. Wähle, wie oft: jede ganze Zahl von Minuten von 1 bis 120 (standardmäßig 5). Die bisherigen Optionen 1, 5, 15 und 30 funktionieren weiterhin.

Eine Quelle, die du gewählt hast und die später nicht mehr verfügbar ist, meldet den Fehler. Core wechselt nicht von selbst zu einer anderen Quelle.

Die erste Kameramessung unter 1 Lux nutzt die Standardkurve, statt die aktuelle Helligkeit zu behalten, sodass ein dunkler Raum sofort abgedunkelt wird.

Eine verdeckte Kamera stoppt geplante Messungen und lässt die Helligkeit unverändert. Die Messungen werden fortgesetzt, wenn die Pause endet (Bildschirme an, Deckel offen oder Aufwachen) oder wenn die automatische Helligkeit wieder eingeschaltet wird. Ein bereits geschlossener Datenschutzschalter wird nicht gestartet.

= Manuelle Änderungen

Änderst du die Helligkeit selbst, bleibt dieser Wert, bis sich das Licht wesentlich ändert. *Gelernte Helligkeit zurücksetzen* vergisst diese Anpassungen und beginnt erneut bei der aktuellen Helligkeit.

Du kannst ein Display auslassen. Displays, die getrennt, gespiegelt, ausgeschaltet sind oder keine funktionierende Helligkeitssteuerung haben, werden übersprungen. Externe Monitore benötigen `ddcutil` und I2C-Zugriff.

Die automatische Helligkeit pausiert, während der Deckel geschlossen ist, die Bildschirme aus sind oder der Computer schläft.

= Einschalten

Aus einem Terminal:

#raw("remya set auto-brightness.enabled true", block: true, lang: "fish")

Ab Bar 0.6.0 schaltet das Symbol auf dem Helligkeitsregler der Schnelleinstellungen die automatische Helligkeit ebenfalls ein oder aus.

Die übrigen Befehle zur automatischen Helligkeit findest du in der #link("/docs/core/cli")[CLI-Referenz].

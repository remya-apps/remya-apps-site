import type { Messages } from "../types";

export const de: Messages = {
  meta: {
    siteName: "Remy'a Apps",
    titleTemplate: "%s | Remy'a Apps",
    siteDescription: "Desktop-Apps für Linux und Hyprland.",
    homeTitle: "Remy'a Apps",
    homeDescription: "Desktop-Apps für Linux und Hyprland.",
    docsTitle: "Dokumentation",
    docsDescription:
      "Installationsanleitungen, Benutzerhandbücher und Referenzen für Remy'a-Desktop-Apps.",
    privacyTitle: "Datenschutzerklärung",
    privacyDescription:
      "Wie Remy’a Apps mit Informationen aus Ihrem Google-Konto umgeht.",
    termsTitle: "Nutzungsbedingungen",
    termsDescription:
      "Bedingungen für die Nutzung der Remy’a-Apps-Website und der Desktop-Apps.",
    notFoundTitle: "Seite nicht gefunden",
    notFoundDescription: "Die angeforderte Seite konnte nicht gefunden werden.",
  },
  nav: {
    skipToContent: "Zum Inhalt springen",
    mainAriaLabel: "Hauptnavigation",
    brandName: "Remy'a Apps",
    apps: "Apps",
    install: "Installieren",
    docs: "Doku",
  },
  footer: {
    tagline: "© Remy'a Apps · Gemacht für Hyprland",
    ariaLabel: "Support und rechtliche Hinweise",
    privacy: "Datenschutz",
    terms: "Nutzungsbedingungen",
    contact: "Kontakt",
  },
  theme: {
    legend: "Farbschema",
    system: "Systemdesign",
    light: "Helles Design",
    dark: "Dunkles Design",
  },
  locale: {
    ariaLabel: "Sprache",
    menuAriaLabel: "Sprache auswählen",
  },
  stage: {
    Beta: "Beta",
    Dev: "Dev",
    Preview: "Vorschau",
    Release: "Release",
  },
  copy: {
    button: "Kopieren",
    copied: "Kopiert",
    failed: "Kopieren fehlgeschlagen. Markiere den Befehl zum Kopieren.",
    ariaLabelTemplate: "Befehl für {label} kopieren",
  },
  home: {
    heroBadge: "Material\u00a03 Expressive mit Rust-Kern",
    heroTitlePrefix: "Der Rest deines ",
    heroTitleAccent: "Hyprland-Desktops.",
    heroSubtitle:
      "Hyprland verwaltet deine Fenster. Remy'a ergänzt Statusleiste, Launcher, Bildschirmaufnahme und Einstellungen mit einem gemeinsamen Design. Installiere nur die Apps, die du brauchst.",
    getStarted: "Loslegen",
    browseApps: "Apps durchsuchen",
    previewCaption: "Remy'a Bar, Launcher und Screen Capture",
    appsHeading: "Entdecke die Apps.",
    appsSubtitle:
      "Jede App funktioniert eigenständig. Wähle die aus, die du brauchst, und ergänze später weitere.",
    notReleasedYet: "Design-Vorschau · noch nicht veröffentlicht",
    learnMore: "Mehr erfahren",
    learnMoreAriaTemplate: "Mehr über {name} erfahren",
    installButton: "Installieren",
    installAriaTemplate: "{name} installieren",
    installHeading: "In einer Zeile installieren.",
    installSubtitleBeforeCode: "Verwende einen AUR-Helper wie ",
    installSubtitleAfterCode:
      ". Dieser Befehl enthält Remy'a Core.",
    stepByStepGuide: "Schritt-für-Schritt-Anleitung",
    releaseNotesLink: "Versionshinweise",
    betaInstallLabel: "Bar, Screen Capture und Launcher (Beta)",
    latestReleasesHeading: "Neueste Versionen",
    noPublicReleaseYet: "Noch keine öffentliche Version",
    releaseLabel: "Release",
    releaseAriaTemplate: "Release-Seite für {name} {version}",
    docsAriaTemplate: "Doku zu {name}",
  },
  apps: {
    core: {
      tagline:
        "Der gemeinsame Hintergrunddienst, den jede Remy'a-App benötigt. Einmal installieren, und Design, Konto sowie Einstellungen bleiben synchron.",
    },
    bar: {
      tagline:
        "Eine flüssige Leiste für oben oder unten mit Arbeitsbereichen, Mediensteuerung, Systemwerten, Benachrichtigungen und Schnelleinstellungen.",
    },
    "screen-capture": {
      tagline:
        "Screenshots, Scroll-Aufnahmen, Markierungen, Bildschirmaufnahmen mit Schnittfunktion und Farbwähler in einem Werkzeug.",
    },
    launcher: {
      tagline:
        "Apps, Dateien, Websites und Fenster per Tastatur öffnen, schnell rechnen, Emojis finden und alles zuvor Kopierte wieder einfügen.",
    },
    settings: {
      tagline:
        "Ein zentraler Ort für deine Systemeinstellungen – mit Direktzugriff auf die Einstellungen jeder installierten Remy'a-App.",
    },
    "screen-locker": {
      tagline:
        "Ein ausdrucksstarker Sperrbildschirm für Hyprland. Dies ist eine frühe Design-Vorschau und kann deinen Bildschirm noch nicht sperren.",
    },
  },
  docs: {
    brandLabel: "Remy'a Doku",
    hubTitle: "Dokumentation",
    hubSubtitle:
      "Installiere, nutze und hole mehr aus den Remy'a-Desktop-Apps für Hyprland heraus. Jede App hat ihr eigenes Handbuch – inklusive Änderungsprotokollen und Plänen.",
    appsHeading: "Apps",
    uiPreview: "UI-Vorschau",
    platformHeading: "Plattform",
    platformSubtitle:
      "Der gemeinsame Hintergrunddienst, auf dem die Apps laufen. Du musst diesen Teil nicht lesen, um die Apps zu nutzen; er richtet sich an Entwickler und alle, die wissen möchten, wie alles darunter funktioniert.",
    docsFor: "Dokumentation für",
    switchDocumentation: "Dokumentation wechseln",
    allDocumentationAriaLabel: "Gesamte Dokumentation",
    collectionNavAriaLabel: "Seiten in dieser Sammlung",
    searchButton: "Doku durchsuchen",
    searchDialogAriaLabel: "Dokumentation durchsuchen",
    searchPlaceholder: "Gesamte Dokumentation durchsuchen…",
    closeSearch: "Suche schließen",
    noMatches: "Keine passenden Seiten gefunden. Versuche einen anderen Begriff.",
    breadcrumbAriaLabel: "Brotkrumennavigation",
    breadcrumbDocs: "Doku",
    prevNextAriaLabel: "Vorherige und nächste Seite",
    previous: "Zurück",
    next: "Weiter",
    onThisPage: "Auf dieser Seite",
    codeCopy: "Kopieren",
    codeCopied: "Kopiert!",
    codeCopyFailed: "Kopieren fehlgeschlagen",
    codeCopyAriaTemplate: "{lang}-Code kopieren",
    copyPageSource: "Seite als Typst kopieren",
    pageSource: "Typst-Quelltext",
    dataTableAriaLabel: "Datentabelle",
    tabDefaultTemplate: "Tab {index}",
    translationOutdated: "Diese Übersetzung ist möglicherweise veraltet. Die englische Seite wurde seit der Übersetzung geändert.",
    translationMissing: "Diese Seite wurde noch nicht übersetzt und wird daher auf Englisch angezeigt.",
    readEnglishVersion: "Englische Version lesen",
  },
  privacy: {
    title: "Datenschutzerklärung",
    intro: [
      {
        type: "text",
        value:
          "Diese Datenschutzerklärung gilt für die Website von Remy'a Apps sowie für die optionale Verbindung mit einem Google-Konto in den Remy'a-Desktop-Apps.",
      },
    ],
    sections: [
      {
        heading: "Informationen zum Google-Konto",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Die Verbindung eines Google-Kontos ist optional. Remy'a Core öffnet die Einwilligungsseite von Google in Ihrem Browser. Core verwendet Ihre Google-Konto-ID zur Erkennung des verbundenen Kontos und Ihre E-Mail-Adresse, um anzuzeigen, welches Konto verbunden ist. Wenn Sie die Profilbild-Synchronisierung aktivieren, liest Core außerdem Ihr Google-Profilbild und speichert es lokal auf Ihrem Computer als Ihr lokales Kontobild zwischen.",
            },
          ],
        ],
      },
      {
        heading: "Google Kalender",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Wenn Sie Google Kalender in den Bar-Einstellungen verbinden, fordert Core den Bereich ",
            },
            { type: "code", value: "calendar.readonly" },
            {
              type: "text",
              value:
                " an. Es liest die Kalenderliste und -farben, um die Kalenderauswahl anzuzeigen und die Agenda farblich zu kennzeichnen. Es liest Termintitel, Daten und Uhrzeiten, Orte, Beschreibungen, Besprechungs- und Terminlinks sowie Ihren Antwortstatus, um die Agenda darzustellen, Tage mit Terminen zu markieren und Verknüpfungen zu Besprechungen und Originalterminen bereitzustellen. Core liest sowohl einzelne Termine als auch Instanzen wiederkehrender Termine.",
            },
          ],
          [
            {
              type: "text",
              value:
                "Der Kalenderzugriff ist schreibgeschützt. Um Termine zu erstellen oder zu bearbeiten, öffnet Bar Google Kalender in Ihrem Browser. Core speichert Kalender, Termine und Synchronisierungstoken lokal in einem kontospezifischen Verzeichnis auf Ihrem Computer zwischen, damit Bar die Agenda offline anzeigen und inkrementell aktualisieren kann.",
            },
          ],
        ],
      },
      {
        heading: "Google Tasks",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Builds, die die optionale Google-Tasks-Integration enthalten, fordern den Bereich ",
            },
            { type: "code", value: "tasks" },
            {
              type: "text",
              value:
                " an, wenn Sie die Verbindung in den Tasks-Einstellungen herstellen. Dadurch kann Bar Aufgabenlisten, Titel, Notizen, Fälligkeitsdaten und den Erledigungsstatus anzeigen sowie Änderungen synchronisieren, die Sie an Aufgaben und Listen vornehmen – einschließlich Erstellen, Bearbeiten, Abschließen, Verschieben und Löschen. Bar führt einen lokalen, kontospezifischen Zwischenspeicher, Entwürfe und ausstehende Änderungen, damit Sie offline weiterarbeiten und Änderungen bei bestehender Verbindung synchronisieren können.",
            },
          ],
        ],
      },
      {
        heading: "Speicherung und Weitergabe",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Ihr Desktop-System kommuniziert direkt über HTTPS mit Google. Core speichert das Refresh-Token, die Konto-ID, die E-Mail-Adresse und die gewährten Berechtigungen im Schlüsselbund Ihres Betriebssystems. Bar erhält den Verbindungsstatus und die zur Anzeige der autorisierten Funktionen benötigten Daten von Core auf demselben Computer. Core behält das Refresh-Token innerhalb seines lokalen OAuth-Dienstes.",
            },
          ],
          [
            {
              type: "text",
              value:
                "Remy'a Apps sendet keine Google-Konto-, Kalender- oder Tasks-Daten an diese Website oder an Remy'a-Server. Wir verkaufen diese Daten nicht, verwenden sie nicht für Werbung und geben sie nicht an Werbetreibende oder Datenbroker weiter; außerdem nutzen wir keine Daten aus Google-Workspace-APIs, um generalisierte oder nicht personalisierte KI- oder Machine-Learning-Modelle zu entwickeln, zu verbessern oder zu trainieren. Die Verwendung der von Google-APIs erhaltenen Informationen durch Remy'a Apps entspricht der ",
            },
            {
              type: "link",
              label: "Google API Services User Data Policy",
              href: "https://developers.google.com/terms/api-services-user-data-policy",
              external: true,
            },
            {
              type: "text",
              value: ", einschließlich ihrer Anforderungen zur eingeschränkten Nutzung (Limited Use).",
            },
          ],
        ],
      },
      {
        heading: "Datenschutz und Sicherheit",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Zum Schutz der Vertraulichkeit und Integrität Ihrer Google-Nutzerdaten sind Sicherheitsverfahren und technische Schutzmaßnahmen eingerichtet:",
            },
          ],
        ],
        items: [
          {
            lead: "Verschlüsselung bei der Übertragung:",
            parts: [
              {
                type: "text",
                value:
                  " Die gesamte Kommunikation zwischen Ihrem Desktop und den APIs für Google OAuth, OpenID Connect, Kalender und Tasks wird per HTTPS/TLS direkt zu festen Google-Endpunkten verschlüsselt, ohne über Server von Remy'a Apps geleitet zu werden.",
              },
            ],
          },
          {
            lead: "OAuth-Schutzmechanismen bei der Autorisierung:",
            parts: [
              {
                type: "text",
                value: " Die Desktop-Anmeldung nutzt einen temporären lokalen Loopback-Callback (",
              },
              { type: "code", value: "127.0.0.1" },
              { type: "text", value: "), einen kryptografisch zufälligen " },
              { type: "code", value: "state" },
              { type: "text", value: "-Parameter, PKCE (" },
              { type: "code", value: "S256" },
              { type: "text", value: ") sowie OpenID-Connect-" },
              { type: "code", value: "nonce" },
              {
                type: "text",
                value:
                  " und ID-Token-Überprüfung zum Schutz des Autorisierungsablaufs.",
              },
            ],
          },
          {
            lead: "Verschlüsselte Speicherung von Zugangsdaten und Token-Verarbeitung:",
            parts: [
              {
                type: "text",
                value:
                  " OAuth-Refresh-Tokens, Konto-IDs, E-Mail-Adressen und gewährte Scopes werden im verschlüsselten Secret-Service-Schlüsselbund Ihres Betriebssystems (",
              },
              { type: "code", value: "libsecret" },
              {
                type: "text",
                value:
                  ") gespeichert. Kurzlebige Access-Tokens werden ausschließlich im Arbeitsspeicher gehalten und gelöscht, wenn eine Autorisierung ersetzt oder getrennt wird. Tokens werden niemals in Einstellungsdateien geschrieben, über API-Antworten oder D-Bus-Signale offengelegt oder protokolliert.",
              },
            ],
          },
          {
            lead: "Isolierung des lokalen Zwischenspeichers und Zugriffskontrolle:",
            parts: [
              {
                type: "text",
                value:
                  " Offline-Zwischenspeicher für Kalender-Snapshots, Profilbilder und Tasks werden in privaten, nur dem Benutzer zugänglichen Verzeichnissen (",
              },
              { type: "code", value: "0700" },
              {
                type: "text",
                value:
                  "-Berechtigungen) getrennt nach OAuth-Client und Google-Konto-ID gespeichert. Da Remy'a Apps lokal auf Ihrem Gerät läuft und keine Backend-Server Ihre Google-Daten speichern, haben weder Entwickler von Remy'a Apps noch Dritte Zugriff auf Ihre sensiblen Google-Nutzerdaten.",
              },
            ],
          },
        ],
      },
      {
        heading: "Verbindung trennen und lokale Daten löschen",
        paragraphs: [
          [
            { type: "text", value: "Wählen Sie unter " },
            { type: "strong", value: "Bar-Einstellungen → Konto" },
            { type: "text", value: " die Option " },
            { type: "strong", value: "Verbindung trennen" },
            {
              type: "text",
              value:
                ", um die gemeinsame Google-Autorisierung zu widerrufen und die Verbindung aus Ihrem Schlüsselbund zu entfernen. Core löscht seine lokalen Kalender- und Profilbild-Zwischenspeicher, sofern es in deren Speicherort schreiben kann. Bar kann lokale Tasks-Daten und ausstehende Änderungen behalten. Sie können ausstehende Änderungen beim Trennen verwerfen oder lokale Tasks-Dateien bei geschlossenem Bar aus ",
            },
            { type: "code", value: "remya/bar/tasks" },
            {
              type: "text",
              value:
                " in Ihrem XDG-State-Verzeichnis entfernen. Durch das Trennen werden keine Termine oder Aufgaben bei Google gelöscht.",
            },
          ],
          [
            { type: "text", value: "Sie können den Zugriff auch in Ihren " },
            {
              type: "link",
              label: "Google-Konto-Verbindungen",
              href: "https://myaccount.google.com/connections",
              external: true,
            },
            {
              type: "text",
              value:
                " widerrufen. Um die lokale Verbindung und die Zwischenspeicher zu entfernen, verwenden Sie die Trennen-Aktion von Bar. Kontaktieren Sie uns, wenn Sie Hilfe bei der Datenlöschung oder Fragen zu dieser Richtlinie haben.",
            },
          ],
        ],
      },
      {
        heading: "Website und Support",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Die Website hat keine Benutzerkonten, Analyse-Skripte oder Tracking-Cookies. Ihr Browser speichert Ihre Design-Einstellung lokal. Die Website-Infrastruktur kann übliche Anfragedaten wie IP-Adressen verarbeiten, um die Website auszuliefern und zu schützen. Wenn Sie eine Support-E-Mail senden, verwenden wir die übermittelten Informationen zur Beantwortung Ihrer Anfrage.",
            },
          ],
          [
            {
              type: "text",
              value:
                "Wir aktualisieren diese Datenschutzerklärung, wenn sich unsere Datenverarbeitung ändert. Wenn eine Funktion neue Google-Berechtigungen benötigt, bittet Bar Sie um deren Autorisierung.",
            },
          ],
          [
            { type: "text", value: "Bei Fragen zum Datenschutz wenden Sie sich an " },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: "." },
          ],
        ],
      },
    ],
  },
  terms: {
    title: "Nutzungsbedingungen",
    intro: [
      {
        type: "text",
        value:
          "Diese Nutzungsbedingungen gelten für die Website von Remy'a Apps sowie für die optionale Verbindung mit einem Google-Konto.",
      },
    ],
    sections: [
      {
        heading: "Desktop-Software",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Jede Remy'a-App wird unter der jeweiligen mitgelieferten Lizenz bereitgestellt. Die Lizenz im zugehörigen Projekt-Repository regelt die Bedingungen für Nutzung, Vervielfältigung und Veränderung der Software.",
            },
          ],
        ],
      },
      {
        heading: "Verbindung mit dem Google-Konto",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Die Verbindung ist optional. Sie können in Ihrem Google-Konto auswählen, was Sie autorisieren möchten, und die Verbindung jederzeit in den Bar-Einstellungen trennen. Nutzen Sie die Verbindung nur mit einem Konto und Daten, für die Sie zugriffsberechtigt sind. Google-Dienste unterliegen den ",
            },
            {
              type: "link",
              label: "Nutzungsbedingungen von Google",
              href: "https://policies.google.com/terms",
              external: true,
            },
            { type: "text", value: ". Weitere Informationen zum Umgang von Remy'a Apps mit Google-Kontodaten finden Sie in der " },
            { type: "link", label: "Datenschutzerklärung", href: "/privacy" },
            {
              type: "text",
              value: ".",
            },
          ],
        ],
      },
      {
        heading: "Verfügbarkeit",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Vorschaufunktionen können geändert oder eingestellt werden. Funktionen für das Google-Konto hängen von den Diensten von Google und den von Ihnen erteilten Berechtigungen ab.",
            },
          ],
        ],
      },
      {
        heading: "Kontakt",
        paragraphs: [
          [
            { type: "text", value: "Fragen zu diesen Nutzungsbedingungen können an " },
            {
              type: "link",
              label: "me@remya.top",
              href: "mailto:me@remya.top",
              external: true,
            },
            { type: "text", value: " gesendet werden." },
          ],
        ],
      },
    ],
  },
  notFound: {
    eyebrow: "404",
    title: "Seite nicht gefunden",
    description: "Die gesuchte Seite existiert nicht oder wurde verschoben.",
    backHome: "Zurück zur Startseite",
    browseDocs: "Doku durchsuchen",
  },
};

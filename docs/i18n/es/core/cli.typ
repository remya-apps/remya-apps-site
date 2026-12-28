#import "/components.typ": *

#title[Referencia de CLI]

Cada método D-Bus en `top.remya.Core1` tiene un subcomando `remya` equivalente. La salida es JSON en UTF-8.

#table(
  columns: 2,
  table.header([Comando], [Propósito]),
  [`remya get <key>`], [Lee `theme`, `catalog`, `page:<id>`, `system`, `display`, `display-brightness`, `auto-brightness`, `display-gamma`, `night-light`, `hostname`, `date-time`, `network`, `proxy`, `airplane`, `bluetooth`, `sound`, `power`, `battery-saver`, `battery-history:<json>`, `cameras`, `account-information`, `google-account`, `passkeys`, `kiosk`, `formats`, `interface`, `typography`, `code-theme`, `search-index`, `storage`, `printers`, `cleanup`, `startup`, `background`, `accent`, `fonts`, `system-information`, `updates`, `about` o `<app-id>.<key>`.],
  [`remya get auto-brightness`], [Lee la configuración del brillo automático, la fuente de luz activa, la última lectura y cada pantalla.],
  [`remya set auto-brightness.enabled <true|false>`], [Activa o desactiva el brillo automático. Empieza desactivado.],
  [`remya set auto-brightness.source <sensor|daylight|camera>`], [Elige la fuente de luz. Una cámara se usa solo cuando está seleccionada.],
  [`remya set auto-brightness.interval <1-120>`], [Minutos entre lecturas de la cámara. Predeterminado 5.],
  [`remya set auto-brightness.output:<output> <true|false>`], [Incluye u omite una pantalla.],
  [`remya set auto-brightness.reset reset`], [Olvida el brillo aprendido y empieza de nuevo desde el nivel actual.],
  [`remya get interface`], [Lee el idioma de interfaz compartido. Predeterminado `system`.],
  [`remya set interface.language <language>`], [Establece el idioma de las aplicaciones Remy'a: `system`, o `en`, `zh-Hans`, `zh-Hant`, `ja`, `ko`, `de`, `fr`, `es`, `pt-BR`, `ru`, `it`, `pl`, `nl`, `tr`, `uk`, `cs`, `sv`, `id`, `vi` o `th`. No cambia el locale del sistema. Las traducciones que faltan siguen en inglés.],
  [`remya highlight`], [Resalta texto de la entrada estándar con el tema de código compartido. `--path`, `--language`, `--dark` y `--ansi` eligen la pista de archivo, la sintaxis, la variante oscura y los colores de terminal.],
  [`remya set <id> <value|->`], [Valida, persiste de forma atómica y aplica una configuración del sistema, compartida o de aplicación (`-` lee el valor desde stdin). Incluye `google-account.connect`, `google-account.avatar-sync`, `google-account.disconnect` y `google-account.cancel`.],
  [`remya google-calendar <json|->`], [Lee calendarios de Google y eventos recurrentes expandidos para la cuenta conectada (`-` lee JSON desde stdin).],
  [`remya google-tasks <json|->`], [Ejecuta una operación de Google Tasks vinculada a la cuenta (`-` lee JSON desde stdin).],
  [`remya passkey-list <device-id>` / `remya passkey-delete <device-id> <id>`], [Enumera o elimina las passkeys detectables de una llave de seguridad USB. El PIN se solicita y no se almacena.],
  [`remya get backup.configuration-export` / `remya theme-backup-preview <json|->` / `remya set backup.configuration-restore <json|->`], [Exporta, revisa y restaura el tema Material compartido.],
  [`remya replace <app>.<key> <json|-> <rev>`], [Escritura con comprobación de revisión para una preferencia de aplicación (`-` lee JSON desde stdin).],
  [`remya manage <feature>`], [Captura la instantánea en vivo actual de una función del sistema y comienza a gestionarla.],
  [`remya resolve <feature> <source>`], [Resuelve un conflicto con `system` o `settings` (o `keep` / `revert` para cambios pendientes de modo de `display`).],
  [`remya install-appimage <path>`], [Instala una AppImage y muestra su progreso en Settings.],
  [`remya list` / `remya search <query>`], [Enumera los controles del catálogo o los busca. Cada palabra debe coincidir. Los nombres e IDs exactos van primero, luego los prefijos y después las coincidencias más amplias.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Abre Settings o lanza `[Desktop Action settings]` de una aplicación con `--settings [page]`.],
  [`remya watch [theme|all]`], [Transmite señales `Changed` como líneas JSON.],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [Actualiza observaciones en vivo, reinicia el sistema, cierra la GUI de Settings o apaga `remyad`.],
)

Consulta #link("/docs/core/settings-model")[Modelo de configuración] para saber qué significan `manage` y `resolve`.

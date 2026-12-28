#import "/components.typ": *

#title[Modelo de configuración]

= Niveles

Core divide la configuración en tres niveles para que instalar una aplicación nunca modifique en silencio ajustes del escritorio no relacionados:

#table(
  columns: 3,
  table.header([Nivel], [Propietario], [Ruta de persistencia]),
  [Sistema], [Crates de funciones (`display`, `input`, `network`, `power`, `sound`, ...)], [`$XDG_CONFIG_HOME/remya/system/`],
  [Compartido], [Tema Material (`theme.toml`), formatos de hora y fecha (`formats.toml`), idioma de la interfaz (`interface.toml`), listas de fuentes (`typography.toml`), temas de código (`code-theme.toml`), acento del fondo (`accent.toml`), puntos finales de IA (`ai.toml`), cliente Google OAuth opcional (`google-oauth-client.json`)], [`$XDG_CONFIG_HOME/remya/shared/`],
  [Aplicación], [Registros individuales de aplicaciones en `remya/apps/<id>.json`], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= Gestionado bajo demanda

Una función del sistema pasa a estar *gestionada* solo cuando existe su archivo de instantánea guardado: tras `remya manage <feature>`, tras abrir su página en Settings o tras un `set` o `resolve` exitoso. Hasta entonces, `remyad` solo observa el estado en vivo y nunca escribe archivos de Hyprland o del sistema al arrancar.

Cuando una preferencia gestionada cambia fuera de Remy'a y Core puede verificar el valor nuevo, actualiza la instantánea guardada al refrescar. Esa actualización no vuelve a escribir en el sistema. Las confirmaciones pendientes y las escrituras fallidas se mantienen como están. Si el valor guardado y el escritorio en vivo siguen sin coincidir, Core informa de un conflicto y espera una decisión explícita: `resolve <feature> system` (adoptar el valor vivo del sistema) o `resolve <feature> settings` (aplicar el valor guardado).

Los valores que cambian de forma natural siguen siempre el estado en vivo: volumen, silencio, dispositivos de audio predeterminados, radio Wi-Fi, estado de VPN/punto de acceso, colas CUPS y entradas de inicio automático.

= Brillo automático

El brillo automático es un ajuste del sistema, pero no usa `manage` ni `resolve`. Empieza desactivado y no escribe nada hasta el primer `set` correcto, que crea `auto-brightness.toml`. Las curvas aprendidas viven en ese archivo. Abrir Pantalla en Settings no lo activa.

= Preferencias propias de las aplicaciones

Las aplicaciones registran esquemas JSON estrictos Draft 2020-12 en `$XDG_DATA_HOME/remya/apps/<id>.json`. Un registro modificado se lee en la siguiente solicitud, de modo que una actualización no necesita reiniciar Core. Core:

- valida las escrituras de forma atómica y rechaza valores JSON `null`;
- calcula una revisión SHA-256 para cada valor;
- admite `Replace(id, json, revision)`, para que editores concurrentes detecten conflictos en lugar de sobrescribir en silencio otra ventana.

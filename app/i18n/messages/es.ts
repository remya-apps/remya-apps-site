import type { Messages } from "../types";

export const es: Messages = {
  meta: {
    siteName: "Remy'a Apps",
    titleTemplate: "%s | Remy'a Apps",
    siteDescription: "Aplicaciones de escritorio para Linux e Hyprland.",
    homeTitle: "Remy'a Apps",
    homeDescription: "Aplicaciones de escritorio para Linux e Hyprland.",
    docsTitle: "Documentación",
    docsDescription:
      "Guías de instalación, uso y referencias para las aplicaciones de escritorio Remy'a.",
    privacyTitle: "Política de privacidad",
    privacyDescription:
      "Cómo Remy’a Apps gestiona la información de tu cuenta de Google.",
    termsTitle: "Términos de servicio",
    termsDescription:
      "Términos de uso del sitio web y las aplicaciones de escritorio de Remy’a Apps.",
    notFoundTitle: "Página no encontrada",
    notFoundDescription: "No se pudo encontrar la página solicitada.",
  },
  nav: {
    skipToContent: "Ir al contenido",
    mainAriaLabel: "Principal",
    brandName: "Remy'a Apps",
    apps: "Aplicaciones",
    install: "Instalar",
    docs: "Documentación",
  },
  footer: {
    tagline: "© Remy'a Apps · Hecho para Hyprland",
    ariaLabel: "Soporte y políticas",
    privacy: "Política de privacidad",
    terms: "Términos de servicio",
    contact: "Contacto",
  },
  theme: {
    legend: "Tema de color",
    system: "Tema del sistema",
    light: "Tema claro",
    dark: "Tema oscuro",
  },
  locale: {
    ariaLabel: "Idioma",
    menuAriaLabel: "Seleccionar idioma",
  },
  stage: {
    Beta: "Beta",
    Dev: "Dev",
    Preview: "Vista previa",
    Release: "Versión",
  },
  copy: {
    button: "Copiar",
    copied: "Copiado",
    failed: "Error al copiar. Selecciona el comando para copiarlo.",
    ariaLabelTemplate: "Copiar comando para {label}",
  },
  home: {
    heroBadge: "Material\u00a03 Expressive con motor en Rust",
    heroTitlePrefix: "El resto de tu ",
    heroTitleAccent: "escritorio Hyprland.",
    heroSubtitle:
      "Hyprland gestiona tus ventanas. Remy'a añade barra de estado, lanzador, captura de pantalla y configuración con un mismo tema. Instala solo las que quieras.",
    getStarted: "Comenzar",
    browseApps: "Ver aplicaciones",
    previewCaption: "Remy'a Bar, Launcher y Screen Capture",
    appsHeading: "Conoce las aplicaciones.",
    appsSubtitle:
      "Cada aplicación funciona de forma independiente. Elige las que necesites y añade más después.",
    notReleasedYet: "Vista previa de diseño · sin lanzamiento aún",
    learnMore: "Más información",
    learnMoreAriaTemplate: "Más información sobre {name}",
    installButton: "Instalar",
    installAriaTemplate: "Instalar {name}",
    installHeading: "Instala en una línea.",
    installSubtitleBeforeCode: "Usa un asistente de AUR como ",
    installSubtitleAfterCode:
      ". Este comando incluye Remy'a Core.",
    stepByStepGuide: "Guía paso a paso",
    releaseNotesLink: "Notas de lanzamiento",
    betaInstallLabel: "Bar, Screen Capture y Launcher (Beta)",
    latestReleasesHeading: "Últimos lanzamientos",
    noPublicReleaseYet: "Sin lanzamiento público aún",
    releaseLabel: "Versión",
    releaseAriaTemplate: "Versión {version} de {name}",
    docsAriaTemplate: "Documentación de {name}",
  },
  apps: {
    core: {
      tagline:
        "El servicio en segundo plano compartido que necesita cada aplicación Remy'a. Instálalo una vez y tu tema, cuenta y preferencias se mantendrán sincronizados.",
    },
    bar: {
      tagline:
        "Una barra fluida superior o inferior con tus espacios de trabajo, música, estadísticas del sistema, notificaciones y un panel de Configuración rápida.",
    },
    "screen-capture": {
      tagline:
        "Capturas de pantalla, capturas con desplazamiento, anotaciones, grabación de pantalla con recorte y un selector de color en una sola herramienta.",
    },
    launcher: {
      tagline:
        "Abre aplicaciones, archivos, sitios web y ventanas desde el teclado, haz cálculos rápidos, busca emojis y pega cualquier cosa que hayas copiado antes.",
    },
    settings: {
      tagline:
        "Un solo lugar para las preferencias del sistema, con acceso directo a la configuración de cada aplicación Remy'a que instales.",
    },
    "screen-locker": {
      tagline:
        "Una pantalla de bloqueo expresiva para Hyprland. Es una vista previa de diseño temprana y aún no puede bloquear la pantalla.",
    },
  },
  docs: {
    brandLabel: "Remy'a Docs",
    hubTitle: "Documentación",
    hubSubtitle:
      "Instala, usa y saca el máximo partido a las aplicaciones de escritorio Remy'a para Hyprland. Cada aplicación tiene su propia guía, con registros de cambios y hojas de ruta incluidos.",
    appsHeading: "Aplicaciones",
    uiPreview: "Vista previa de UI",
    platformHeading: "Plataforma",
    platformSubtitle:
      "El servicio compartido en segundo plano sobre el que funcionan las aplicaciones. No necesitas leer esto para usarlas; está pensado para desarrolladores y para quien sienta curiosidad por cómo funciona todo por debajo.",
    docsFor: "Documentación de",
    switchDocumentation: "Cambiar documentación",
    allDocumentationAriaLabel: "Toda la documentación",
    collectionNavAriaLabel: "Páginas de esta colección",
    searchButton: "Buscar en la documentación",
    searchDialogAriaLabel: "Buscar en la documentación",
    searchPlaceholder: "Buscar en toda la documentación…",
    closeSearch: "Cerrar búsqueda",
    noMatches: "No hay páginas coincidentes. Prueba con otro término.",
    breadcrumbAriaLabel: "Ruta de navegación",
    breadcrumbDocs: "Docs",
    prevNextAriaLabel: "Páginas anterior y siguiente",
    previous: "Anterior",
    next: "Siguiente",
    onThisPage: "En esta página",
    codeCopy: "Copiar",
    codeCopied: "¡Copiado!",
    codeCopyFailed: "Error al copiar",
    codeCopyAriaTemplate: "Copiar código {lang}",
    copyPageSource: "Copiar página como Typst",
    pageSource: "Código fuente Typst",
    dataTableAriaLabel: "Tabla de datos",
    tabDefaultTemplate: "Pestaña {index}",
    translationOutdated: "Es posible que esta traducción esté desactualizada. La página en inglés ha cambiado desde que se tradujo.",
    translationMissing: "Esta página aún no se ha traducido, así que se muestra en inglés.",
    readEnglishVersion: "Leer la versión en inglés",
  },
  privacy: {
    title: "Política de privacidad",
    intro: [
      {
        type: "text",
        value:
          "Esta política cubre el sitio web de Remy'a Apps y la conexión opcional con la cuenta de Google en las aplicaciones de escritorio Remy'a.",
      },
    ],
    sections: [
      {
        heading: "Información de la cuenta de Google",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Conectar una cuenta de Google es opcional. Remy'a Core abre la página de consentimiento de Google en tu navegador. Core usa tu identificador de cuenta de Google para reconocer la cuenta conectada y tu dirección de correo electrónico para mostrar qué cuenta está conectada. Si activas la sincronización de la foto de perfil, Core también lee tu foto de perfil de Google y la guarda en caché en tu equipo para usarla como imagen de cuenta local.",
            },
          ],
        ],
      },
      {
        heading: "Google Calendar",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Cuando conectas Calendar en la configuración de Bar, Core solicita ",
            },
            { type: "code", value: "calendar.readonly" },
            {
              type: "text",
              value:
                ". Lee la lista de calendarios y sus colores para mostrar el selector de calendarios y codificar la agenda por color. Lee títulos de eventos, fechas y horas, ubicaciones, descripciones, enlaces de reuniones y eventos, y tu estado de respuesta para mostrar la agenda, marcar fechas con eventos y ofrecer accesos directos a reuniones y a los eventos originales. Core lee tanto instancias de eventos recurrentes como eventos individuales.",
            },
          ],
          [
            {
              type: "text",
              value:
                "El acceso al calendario es de solo lectura. Para crear o editar eventos, Bar abre Google Calendar en tu navegador. Core almacena en caché calendarios, eventos y tokens de sincronización en un directorio específico de la cuenta en tu equipo para que Bar pueda mostrar la agenda sin conexión y actualizarla de forma incremental.",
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
                "Las compilaciones que incluyen la integración opcional con Google Tasks solicitan ",
            },
            { type: "code", value: "tasks" },
            {
              type: "text",
              value:
                " cuando te conectas desde la configuración de Tasks. Esto permite que Bar muestre listas de tareas, títulos, notas, fechas de vencimiento y estado de finalización, y sincronice los cambios que hagas en tareas y listas, incluidos crear, editar, completar, mover y eliminar elementos. Bar mantiene una caché local específica de la cuenta, borradores y cambios pendientes para que puedas seguir trabajando sin conexión y sincronizar los cambios al reconectarte.",
            },
          ],
        ],
      },
      {
        heading: "Almacenamiento y compartición",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Tu escritorio se comunica directamente con Google mediante HTTPS. Core almacena el token de actualización, el identificador de cuenta, la dirección de correo electrónico y los permisos concedidos en el depósito de claves de tu sistema operativo. Bar obtiene el estado de conexión y los datos que necesita para mostrar las funciones que autorizas desde Core en el mismo equipo. Core mantiene el token de actualización dentro de su servicio local de OAuth.",
            },
          ],
          [
            {
              type: "text",
              value:
                "Remy'a Apps no envía datos de cuentas de Google, Calendar o Tasks a este sitio web ni a servidores de Remy'a. No vendemos estos datos, no los usamos para publicidad ni los compartimos con anunciantes o intermediarios de datos, y no utilizamos datos de las API de Google Workspace para desarrollar, mejorar o entrenar modelos de IA o aprendizaje automático generalizados o no personalizados. El uso por parte de Remy'a Apps de la información recibida de las API de Google cumple con la ",
            },
            {
              type: "link",
              label: "Política de Datos de Usuario de los Servicios API de Google",
              href: "https://developers.google.com/terms/api-services-user-data-policy",
              external: true,
            },
            {
              type: "text",
              value: ", incluidos sus requisitos de Uso Limitado.",
            },
          ],
        ],
      },
      {
        heading: "Protección de datos y seguridad",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Existen procedimientos de seguridad y medidas técnicas para proteger la confidencialidad e integridad de tus datos de usuario de Google:",
            },
          ],
        ],
        items: [
          {
            lead: "Cifrado en tránsito:",
            parts: [
              {
                type: "text",
                value:
                  " Toda la comunicación entre tu escritorio y las API de Google OAuth, OpenID Connect, Calendar y Tasks se cifra mediante HTTPS/TLS directamente hacia puntos finales fijos de Google, sin pasar por servidores de Remy'a Apps.",
              },
            ],
          },
          {
            lead: "Salvaguardas de autorización OAuth:",
            parts: [
              {
                type: "text",
                value:
                  " El inicio de sesión de escritorio usa una devolución de llamada local temporal (",
              },
              { type: "code", value: "127.0.0.1" },
              { type: "text", value: "), un parámetro " },
              { type: "code", value: "state" },
              { type: "text", value: " criptográficamente aleatorio, PKCE (" },
              { type: "code", value: "S256" },
              { type: "text", value: ") y verificación de " },
              { type: "code", value: "nonce" },
              {
                type: "text",
                value:
                  " de OpenID Connect y token de ID para proteger el flujo de autorización.",
              },
            ],
          },
          {
            lead: "Almacenamiento cifrado de credenciales y manejo de tokens:",
            parts: [
              {
                type: "text",
                value:
                  " Los tokens de actualización de OAuth, los identificadores de cuenta, las direcciones de correo electrónico y los ámbitos concedidos se almacenan en el depósito de claves cifrado Secret Service de tu sistema operativo (",
              },
              { type: "code", value: "libsecret" },
              {
                type: "text",
                value:
                  "). Los tokens de acceso de corta duración se mantienen solo en memoria y se borran cuando una concesión de autorización se reemplaza o se desconecta. Los tokens nunca se escriben en archivos de configuración, ni se exponen en respuestas de API o señales D-Bus, ni se registran en logs.",
              },
            ],
          },
          {
            lead: "Aislamiento de caché local y control de acceso:",
            parts: [
              {
                type: "text",
                value:
                  " Las cachés sin conexión para instantáneas de Calendar, fotos de perfil y Tasks se almacenan en directorios privados exclusivos del usuario (permisos ",
              },
              { type: "code", value: "0700" },
              {
                type: "text",
                value:
                  ") separados por cliente OAuth e identificador de cuenta de Google. Dado que Remy'a Apps se ejecuta localmente en tu dispositivo sin servidores backend que almacenen tus datos de Google, los desarrolladores de Remy'a Apps y terceros no tienen acceso a tus datos sensibles de usuario de Google.",
              },
            ],
          },
        ],
      },
      {
        heading: "Desconexión y eliminación de datos locales",
        paragraphs: [
          [
            { type: "text", value: "En " },
            { type: "strong", value: "Configuración de Bar → Cuenta" },
            { type: "text", value: ", elige " },
            { type: "strong", value: "Desconectar" },
            {
              type: "text",
              value:
                " para revocar la autorización compartida de Google y eliminar la conexión de tu depósito de claves. Core limpia sus cachés locales de Calendar y foto de perfil cuando puede escribir en su almacenamiento. Bar puede conservar datos locales de Tasks y ediciones pendientes. Puedes descartar los cambios pendientes al desconectar o eliminar los archivos locales de Tasks de ",
            },
            { type: "code", value: "remya/bar/tasks" },
            {
              type: "text",
              value:
                " en tu directorio de estado XDG mientras Bar esté cerrado. Desconectar no elimina eventos ni tareas en Google.",
            },
          ],
          [
            {
              type: "text",
              value: "También puedes revocar el acceso en tus ",
            },
            {
              type: "link",
              label: "conexiones de la cuenta de Google",
              href: "https://myaccount.google.com/connections",
              external: true,
            },
            {
              type: "text",
              value:
                ". Para eliminar la conexión local y las cachés, usa la acción Desconectar de Bar. Contáctanos si necesitas ayuda para eliminar datos o tienes preguntas sobre esta política.",
            },
          ],
        ],
      },
      {
        heading: "Sitio web y soporte",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "El sitio web no tiene cuentas, scripts de analítica ni cookies de seguimiento. Tu navegador guarda localmente tu preferencia de tema. La infraestructura del sitio web puede procesar detalles habituales de las solicitudes, como direcciones IP, para entregar y proteger el sitio. Cuando envías un correo a soporte, usamos la información que nos envías para responder a tu consulta.",
            },
          ],
          [
            {
              type: "text",
              value:
                "Actualizaremos esta política cuando cambien nuestras prácticas de datos. Si una función necesita nuevos permisos de Google, Bar te pedirá que los autorices.",
            },
          ],
          [
            {
              type: "text",
              value: "Para preguntas sobre privacidad, escribe a ",
            },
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
    title: "Términos de servicio",
    intro: [
      {
        type: "text",
        value:
          "Estos términos cubren el sitio web de Remy'a Apps y su conexión opcional con la cuenta de Google.",
      },
    ],
    sections: [
      {
        heading: "Software de escritorio",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Cada aplicación Remy'a se distribuye bajo la licencia incluida con dicha aplicación. La licencia en su repositorio del proyecto describe los términos para usar, copiar o modificar el software.",
            },
          ],
        ],
      },
      {
        heading: "Conexión con cuenta de Google",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "La conexión es opcional. Puedes elegir qué autorizar en tu cuenta de Google y desconectarte en cualquier momento en la configuración de Bar. Usa la conexión únicamente con una cuenta y datos a los que estés autorizado a acceder. Los servicios de Google están sujetos a los ",
            },
            {
              type: "link",
              label: "términos de Google",
              href: "https://policies.google.com/terms",
              external: true,
            },
            { type: "text", value: ". Consulta la " },
            { type: "link", label: "Política de privacidad", href: "/privacy" },
            {
              type: "text",
              value:
                " para saber cómo Remy'a Apps gestiona la información de la cuenta de Google.",
            },
          ],
        ],
      },
      {
        heading: "Disponibilidad",
        paragraphs: [
          [
            {
              type: "text",
              value:
                "Las funciones en vista previa pueden cambiar o retirarse. Las funciones de la cuenta de Google dependen de los servicios de Google y de los permisos que concedas.",
            },
          ],
        ],
      },
      {
        heading: "Contacto",
        paragraphs: [
          [
            {
              type: "text",
              value: "Las preguntas sobre estos términos pueden enviarse a ",
            },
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
  notFound: {
    eyebrow: "404",
    title: "Página no encontrada",
    description: "La página que buscas no existe o ha sido movida.",
    backHome: "Volver al inicio",
    browseDocs: "Explorar documentación",
  },
};

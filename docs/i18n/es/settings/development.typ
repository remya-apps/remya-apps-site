#import "/components.typ": *

#title[Desarrollo]

Cómo está organizado el repositorio de Settings y qué comprobaciones ejecutar. Lo que hace la ventana en ejecución está en #link("/docs/settings/internals")[Detalles internos]. Las opciones están en #link("/docs/settings/cli")[Línea de comandos].

= Qué es este proceso

Settings es un cliente Flutter desechable de #link("/docs/core")[Remy'a Core]. Cerrar la ventana termina el proceso y libera el motor. No detiene `remyad`. La navegación viene de `Get("catalog")`, el contenido de las páginas de `Get("page:<id>")` y la búsqueda del `Search` de Core. Settings no guarda su propia copia del catálogo.

El único Rust dentro del proceso es el envoltorio de la vista previa de cámara en `lib/src/rust/camera_preview/`, conectado mediante `flutter_rust_bridge` 2.13.0. El código generado está en `lib/src/rust/camera_bridge/` y se regenera, sin editarlo a mano. Todo lo demás, incluidas las escrituras en el sistema, se queda en Core. Una petición de Bar o de otro cliente que sobre todo lee no debe ser lo que abra el diálogo de autorización. Settings es el cliente que lo solicita.

Las preferencias de Bar, Launcher o Screen Capture no se editan aquí. La página de aplicaciones Remy'a enumera sus registros y abre la ventana de configuración de cada aplicación.

= Repositorio

#raw("Cargo.toml                         Rust workspace\nlib/main.dart, lib/app.dart         startup, composition, theme\nlib/features/<feature>/             one feature's UI, state and data\nlib/src/rust/camera_preview/        camera preview wrapper\nlib/src/rust/camera_bridge/         generated Dart bridge\nassets/                             icons and license notices\nlinux/                              GTK runner and packaging templates\ndocs/                               GUI client notes\ntest/                               controllers, widgets, catalog loader\ntool/                               installer and Rust notice generator", block: true)

= Preparación

- FVM, con el SDK de Flutter fijado en `.fvmrc`.
- Rust desde `rustup`, con rustfmt y Clippy según `rust-toolchain.toml`.
- Una copia hermana `../remya-core` en la revisión que fija `.github/workflows/linux.yml`, para `remya_client`, `remya_ui` y el crate de la cámara.
- Herramientas de compilación de Flutter en Linux: Clang, CMake, Ninja, pkg-config y GTK 3.
- La vista previa de cámara se enlaza de forma dinámica con PipeWire y GStreamer 1.28 o más reciente, con los complementos base.
- Core instalado, para la activación por D-Bus y las integraciones del sistema. La interfaz no los trae empaquetados.

#raw("fvm install\nfvm flutter pub get\nfvm flutter run -d linux", block: true, lang: "fish")

= Comprobaciones

Elige las comprobaciones que correspondan al cambio. Conserva una prueba acotada para la lógica que no es obvia, y prueba la página afectada en el escritorio. El análisis y una prueba de widgets que pasa no demuestran que se haya dibujado el glifo de un icono. Tras cambiar un icono, borra los archivos generados `release_bundle_linux-x64_assets.stamp` bajo `.dart_tool/flutter_build/` antes de recompilar, para que la fuente de iconos del paquete incluya el glifo nuevo, y luego mira la ventana instalada.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\nfvm flutter build linux --debug", block: true, lang: "fish")

Las compilaciones de depuración y de lanzamiento comparten archivos efímeros del motor nativo, así que ejecútalas de una en una. Tras un cambio en una dependencia de Rust, actualiza los avisos empaquetados:

#raw("python tool/generate_rust_notices.py", block: true, lang: "fish")

Una instalación de lanzamiento escribe el paquete, el comando `remya_settings`, la entrada de escritorio y el icono. Rechaza sustituir una copia que está en ejecución.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`python tool/check_source_length.py` avisa cuando un archivo de Rust o de Dart pasa de 800 líneas.

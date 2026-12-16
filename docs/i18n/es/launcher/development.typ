#import "/components.typ": *

#title[Desarrollo]

Cómo está organizado el repositorio de Launcher, qué necesitas para compilarlo y qué comprobaciones ejecutar. Los servicios y la clasificación están en #link("/docs/launcher/internals")[Configuración y detalles internos]. Las opciones están en #link("/docs/launcher/cli")[Línea de comandos]. La medición del lanzamiento es la #link("/docs/launcher/benchmark")[evaluación].

= Pila

- *Flutter* está fijado en 3.50.2 con FVM. La interfaz es Material Design 3 Expressive (`material_ui`). Los controles compartidos vienen de `remya_ui`, y los iconos de archivos y carpetas de `remya_file_icons`.
- *Rust* es la edición 2024, en un espacio de trabajo de Cargo en la raíz del repositorio, en el canal de `rust-toolchain.toml`.
- El crate `core` es el modelo compartido de clasificación de la búsqueda. No hace E/S y no tiene dependencias, así que las puntuaciones de aplicaciones, archivos y web se pueden comparar directamente.
- Los asistentes residentes y los auxiliares bajo demanda hablan con Flutter por sockets Unix locales y por stdio estructurado. `remya-launcher-clipboard` y `remya-launcher-apps` son servicios de usuario de systemd. La calculadora, los archivos y la web arrancan cuando una búsqueda los necesita.
- *GTK y `gtk-layer-shell`* se encargan de la superposición, del método de entrada y de la ventana `--settings` sin decoración. La biblioteca layer-shell sigue enlazada de forma dinámica.
- A *Remy'a Core* se llega como `top.remya.Core1` a través de `remya_client` y `remya_ui`, para el tema compartido, las fuentes y las preferencias de Launcher.

#raw("Flutter UI (overlay, previews, settings)\n        │  Unix sockets and stdio\nRust workspace\n  core         ranking model, no I/O\n  apps         resident application index\n  clipboard    resident Wayland clipboard watcher\n  files, web, calculator    on-demand sidecars\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, preferences", block: true)

= Repositorio

- `lib/main.dart` y `lib/app.dart` interpretan las opciones y componen el widget raíz.
- `lib/features/` contiene `launcher`, `apps`, `windows`, `files`, `web`, `clipboard`, `calculator`, `emoji` y `preview`.
- `lib/src/rust/` contiene `core`, `apps`, `clipboard`, `calculator`, `files` y `web`.
- `linux/` es el ejecutor de GTK y los metadatos de escritorio.
- `packaging/aur/` contiene las recetas de Arch.
- `showcase/` genera las figuras del README. Consulta `showcase/README.md`.
- `benchmark/run.py` es la evaluación del lanzamiento. `tool/install.py` instala el paquete y los servicios de usuario.

= Preparación

- FVM, con el SDK de Flutter fijado en `.fvmrc`.
- Rust desde `rustup`.
- Una copia hermana `../remya-core` mientras desarrollas, para `remya_client`, `remya_ui` y `remya_file_icons`. Un paquete de lanzamiento no la necesita.
- Remy'a Core instalado y en ejecución para una sesión real.

#table(
  columns: 2,
  table.header([Paquetes], [Para qué]),
  [`gtk3`, `gtk-layer-shell`, `wayland`, `libxkbcommon`, `fontconfig`], [La superposición, el ejecutor de GTK, la entrada y las fuentes.],
  [`ripgrep`], [Buscar dentro del contenido de los archivos.],
  [`wl-clipboard`], [Copiar un archivo o un texto desde un resultado.],
  [`clang`, `cmake`, `ninja`, `python`], [El ejecutor nativo y `tool/install.py`.],
  [`inter-font`, `ttf-jetbrains-mono`, `noto-fonts-emoji`, `noto-fonts-cjk`], [Valores predeterminados opcionales de pantalla, monoespaciada, emoji y CJK.],
)

#raw("fvm install\nfvm flutter pub get --enforce-lockfile", block: true, lang: "fish")

= Comprobaciones

Las compilaciones de depuración y de lanzamiento de Flutter comparten archivos efímeros del motor nativo, así que ejecútalas de una en una.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\npython -m unittest tool.test_install\n\ncargo fmt --all -- --check\ncargo clippy --locked --workspace --all-targets -- -D warnings\ncargo test --locked --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` avisa cuando un archivo de Rust o de Dart pasa de 800 líneas. El comportamiento del escritorio instalado, incluido el método de entrada y arrastrar y soltar, se comprueba en el paquete en ejecución. Las pruebas de widgets no bastan.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

La evaluación abre y cierra la ventana real durante varios minutos y alterna el inicio rápido. Después restaura la preferencia y la unidad de precalentamiento. Consulta #link("/docs/launcher/benchmark")[Evaluación] antes de ejecutarla en un equipo que estés usando.

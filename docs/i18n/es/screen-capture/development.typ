#import "/components.typ": *

#title[Desarrollo]

Cómo está organizado el repositorio de Screen Capture, qué necesitas para compilarlo y qué comprobaciones ejecutar. Las preferencias y la canalización de captura están en #link("/docs/screen-capture/internals")[Configuración y detalles internos]. Los subcomandos están en #link("/docs/screen-capture/cli")[Línea de comandos]. La medición del lanzamiento es la #link("/docs/screen-capture/benchmark")[evaluación].

= Pila

- *Flutter* está fijado en 3.50.2 con FVM, y la interfaz es Material Design 3 Expressive (`material_ui`).
- *Rust* es la edición 2024, en un espacio de trabajo de Cargo en la raíz del repositorio, en el canal de `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* expone los crates `capture` y `ocr`. `capture` hace la captura de fotogramas de Wayland, la codificación PNG, la decodificación de QR y las uniones de la captura con desplazamiento. `ocr` ejecuta PP-OCRv6 sin conexión. El código generado del puente no se edita a mano.
- *GTK y `gtk-layer-shell`* se encargan de las superposiciones de cada monitor, de las barras de herramientas flotantes y de las ventanas de editor y de configuración sin decoración.
- La grabación usa GPU Screen Recorder. El editor de vídeo usa `libmpv` a través de `media_kit` para la vista previa, y FFmpeg para las miniaturas y la exportación.
- A *Remy'a Core* se llega como `top.remya.Core1` a través de `remya_client` y `remya_ui`, para el tema compartido, las fuentes, el idioma de la interfaz y las preferencias de Screen Capture.

#raw("Flutter UI (overlays, editors, ruler, settings)\n        │  flutter_rust_bridge 2.13.0\nRust workspace\n  capture    Wayland frames, PNG, QR, scrolling stitches\n  ocr        offline PP-OCRv6\n        │  D-Bus top.remya.Core1\nremyad     theme, fonts, language, preferences", block: true)

= Repositorio

- `lib/main.dart` y `lib/app.dart` lanzan el subcomando que corresponda, inician el proceso residente y aplican el tema.
- `lib/features/` contiene `screenshot`, `image_editor`, `text_recognition`, `recording`, `video_editor`, `color_picker`, `ruler`, `settings` y `capture_controls`.
- `lib/src/rust/` contiene `capture`, `ocr` y `core`. `lib/src/rust_bridge/` es el lado Dart generado.
- `linux/` es el ejecutor nativo y el empaquetado de escritorio, incluido `remya-screen-capture.json`.
- `showcase/` genera las figuras del README. Consulta `showcase/README.md`.
- `benchmark/run.py` es la evaluación del lanzamiento. `tool/install.py` instala el paquete.

= Preparación

- FVM, con el SDK de Flutter fijado en `.fvmrc`.
- Rust desde `rustup`.
- Una copia hermana `../remya-core` en Core `v0.7.0` mientras desarrollas, para `remya_client` y `remya_ui`. Un paquete de lanzamiento no la necesita.
- Remy'a Core instalado y en ejecución para una sesión real.

#table(
  columns: 2,
  table.header([Paquetes], [Para qué]),
  [`grim`, `wl-clipboard`], [Una captura de Wayland de reserva, y el portapapeles.],
  [`gtk-layer-shell`, `wayland`, `wayland-protocols`], [Superposiciones y el ejecutor nativo.],
  [`fontconfig`], [La lista de fuentes del editor.],
  [`gpu-screen-recorder`], [Grabación de pantalla por hardware.],
  [`ffmpeg`, `mpv`, `libepoxy`], [Vista previa, miniaturas de la línea de tiempo y exportación.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

Después de un cambio en la API del puente, regenera con codegen 2.13.0 y luego da formato a los dos lados:

#raw("flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\ncargo fmt --all\nfvm dart format lib/src/rust_bridge", block: true, lang: "fish")

= Comprobaciones

Las compilaciones de depuración y de lanzamiento de Flutter comparten archivos efímeros del motor nativo, así que ejecútalas de una en una.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug", block: true, lang: "fish")

`python tool/check_source_length.py` avisa cuando un archivo de Rust o de Dart pasa de 800 líneas. Que la batería de pruebas pase no demuestra que una superposición haya aparecido en el monitor correcto. Comprueba en una sesión de Hyprland en vivo el atajo que hayas cambiado.

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

La evaluación abre la superposición de región en cada pantalla, una y otra vez, y alterna el inicio rápido. Después restaura la preferencia y la unidad preparada. Consulta #link("/docs/screen-capture/benchmark")[Evaluación] antes de ejecutarla en un equipo que estés usando.

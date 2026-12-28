#import "/components.typ": *

#title[Desarrollo]

Cómo está organizado el repositorio de Bar, qué necesitas para compilarlo y qué comprobaciones ejecutar. Los archivos de ejecución y la línea de comandos están en #link("/docs/bar/internals")[Configuración y detalles internos] y #link("/docs/bar/cli")[Línea de comandos]. La medición del lanzamiento es la #link("/docs/bar/benchmark")[evaluación].

= Pila

- *Flutter* está fijado en 3.47.9 con FVM, y la interfaz es Material Design 3 Expressive (`material_ui`). Flutter 3.50.2 puede fallar al presentar un fotograma de Wayland con Mesa EGL. No subas la versión fijada hasta haber ejecutado #link("https://github.com/remya-apps/remya-bar/blob/v0.7.0/test/bar_window_smoke.py")[`test/bar_window_smoke.py`] en una sesión de Hyprland en vivo.
- *Rust* es la edición 2024, en un espacio de trabajo de Cargo en la raíz del repositorio, en el canal de `rust-toolchain.toml`.
- *`flutter_rust_bridge` 2.13.0* conecta con Flutter dos crates escritos a mano: `remya_bar_hyprland` (IPC de Hyprland) y `remya_bar_system` (`/proc`, sysfs, GPU y MPRIS en caché). El código generado del puente no se edita a mano.
- *GTK y `gtk-layer-shell`* se encargan de las ventanas de barra de cada monitor, de los anfitriones flotantes de `BarPopup` y de la ventana independiente `--settings`. La biblioteca layer-shell es LGPL y sigue enlazada de forma dinámica.
- A *Remy'a Core* se llega por el bus de sesión como `top.remya.Core1`, a través de `remya_client` y `remya_ui`. Core guarda el tema compartido y las preferencias de Bar. Un solo motor Flutter dibuja cada monitor, las ventanas emergentes y la ventana de configuración.

#raw("Flutter UI (bars, popups, settings)\n        │  flutter_rust_bridge\nRust workspace\n  hyprland   Hyprland socket IPC and events\n  system     /proc, sysfs, GPU, MPRIS, tray\n        │  D-Bus top.remya.Core1\nremyad     theme, preferences, Google account", block: true)

= Repositorio

- `lib/main.dart` y `lib/app.dart` arrancan el proceso y componen el widget raíz.
- `lib/features/<feature>/` mantiene juntas la interfaz, el estado y el acceso a datos de cada función. Entre las funciones están espacios de trabajo, estante, clima, hora, notificaciones, bandeja, recursos y la barra lateral.
- `lib/src/rust/` contiene los crates: `hyprland`, `system`, un crate `core` vacío y los crates generados del puente.
- `linux/` es el ejecutor nativo de GTK, la configuración de layer-shell y el empaquetado.
- `linux/packaging/remya-bar.json` es el esquema de preferencias que instala Core.
- `showcase/` genera las figuras del README a partir de widgets reales. Consulta `showcase/README.md`.
- `benchmark/run.py` es la evaluación del lanzamiento. `tool/install.py` instala el paquete y la unidad de usuario de systemd.
- `assets/icons/` contiene el icono de la aplicación y los iconos de las funciones.

= Preparación

- FVM, con el SDK de Flutter fijado en `.fvmrc`.
- Rust desde `rustup`, para que se aplique el archivo de cadena de herramientas del espacio de trabajo.
- Una copia hermana `../remya-core` mientras desarrollas. Aporta `packages/remya_client`, `packages/remya_ui` y `packages/remya_file_icons`. Un paquete de lanzamiento ya compilado no necesita esa copia.
- Remy'a Core instalado y en ejecución para una sesión real (activación de `top.remya.Core1` y `top.remya.core.service`).

Paquetes de Arch usados para compilar y ejecutar:

#table(
  columns: 2,
  table.header([Paquetes], [Para qué]),
  [`gtk-layer-shell`, `wayland`, `libxkbcommon`, `wayland-protocols`], [Superficies de layer-shell, entrada y `wayland-scanner`.],
  [`sqlite`], [Historial de notificaciones.],
  [`wl-clipboard`], [Opcional. Copiar y pegar en el estante, incluidas imágenes del portapapeles.],
  [`inter-font`, `noto-fonts-cjk`], [Tipografía de la interfaz y reserva CJK. El CJK es opcional al compilar.],
  [`networkmanager`, `bluez`], [Interruptores de red y Bluetooth de Configuración rápida.],
  [`nvidia-utils`], [Opcional. `libnvidia-ml.so.1` para métricas de GPU NVIDIA.],
  [`codexbar-cli`], [Opcional. El binario `codexbar` para la cuota de IA.],
)

#raw("fvm install\nfvm flutter pub get", block: true, lang: "fish")

Después de un cambio en la API del puente, regenera los dos puentes con `flutter_rust_bridge_codegen` 2.13.0 y `cargo-expand` en el `PATH`. Usa el SDK de Flutter de FVM:

#raw("PATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.yaml\nPATH=\"$PWD/.fvm/flutter_sdk/bin:$PATH\" flutter_rust_bridge_codegen generate --config-file flutter_rust_bridge.system.yaml\nfvm dart format lib/src/rust/hyprland_bridge lib/src/rust/system_bridge\ncargo fmt --all", block: true, lang: "fish")

= Comprobaciones

Ejecuta las comprobaciones que correspondan al cambio. Las compilaciones de depuración y de lanzamiento de Flutter comparten archivos efímeros del motor nativo, así que no las ejecutes al mismo tiempo.

#raw("fvm dart format --output=none --set-exit-if-changed lib test\nfvm flutter analyze\nfvm flutter test\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace\n\nfvm flutter build linux --debug\ncmake --build build/linux/x64/debug --target bar_lifecycle_test\nbuild/linux/x64/debug/bundle/bar_lifecycle_test\npython test/bar_window_smoke.py", block: true, lang: "fish")

`bar_lifecycle_test` cubre el ciclo de vida de las ventanas nativas. `bar_window_smoke.py` necesita una sesión de Hyprland en ejecución y comprueba la superficie de capa. `python tool/check_source_length.py` avisa cuando un archivo de Rust o de Dart pasa de 800 líneas.

Una instalación de lanzamiento es:

#raw("fvm flutter build linux --release\npython tool/install.py", block: true, lang: "fish")

`tool/install.py` instala bajo tu directorio de datos XDG, activa `top.remya.bar.service` para la sesión gráfica y lo reinicia. En un equipo donde esa unidad es la barra de cada día, detén solo los procesos de desarrollo extra que hayas iniciado.

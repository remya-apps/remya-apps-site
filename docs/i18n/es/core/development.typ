#import "/components.typ": *

#title[Desarrollo]

Cómo compilar Core y qué comprobaciones ejecutar. Las piezas del proyecto están en #link("/docs/core/architecture")[Arquitectura]. Las dos mediciones están en #link("/docs/core/benchmark")[Evaluación].

= Qué se compila

Core es un demonio sin Flutter y un comando de Dart compilado. `cargo build --release` produce `remyad` y `remya-core-update`. `fvm dart compile exe tool/remya_cli.dart` produce `remya`. El archivo de lanzamiento contiene esos tres binarios, la plantilla de activación de D-Bus, la regla de polkit del actualizador, la licencia y las fuentes de la documentación. No incluye una interfaz gráfica.

Las aplicaciones dependen de los paquetes Dart de `packages/`: `remya_client` (sin Flutter), `remya_ui` (tema y controles de configuración) y `remya_file_icons` (iconos de archivos y carpetas). Durante el desarrollo, esos paquetes son dependencias por ruta. Una aplicación publicada fija una etiqueta de Core.

No metas en el demonio la lógica de preferencias de una sola aplicación. Cada aplicación añade claves a su propio registro, en `remya/apps/<id>.json`.

= Preparación

- Rust desde `rustup`, en el canal de `rust-toolchain.toml`.
- FVM, con el SDK de Dart fijado en `.fvmrc`, para `remya` y los paquetes.
- Una sesión de usuario corriente. El demonio no corre como root. El trabajo privilegiado pasa por el actualizador separado, y solo después de autorizar Settings una vez.

Las ejecuciones de depuración que se inician con `--debug-root <repo>` leen `<repo>/config/…`. Una ejecución normal usa `$XDG_CONFIG_HOME/remya/`.

= NixOS

El shell de desarrollo, una prueba de humo de D-Bus privada y cómo ejecutar Core junto a las aplicaciones en una máquina virtual de Hyprland se describen en #link("https://github.com/remya-apps/remya-core/blob/v0.7.0/docs/nixos-debug.md")[depuración en NixOS]. El brillo automático se puede comprobar con `python tests/auto_brightness_smoke.py`, que usa un sensor falso en buses aislados.

= Comprobaciones

#raw("(cd packages/remya_client && fvm dart analyze)\n(cd packages/remya_ui && fvm flutter analyze)\n(cd packages/remya_file_icons && fvm flutter analyze && fvm flutter test)\n\ncargo fmt --all -- --check\ncargo clippy --workspace --all-targets -- -D warnings\ncargo test --workspace", block: true, lang: "fish")

`python tool/check_source_length.py` avisa cuando un archivo de Rust o de Dart pasa de 800 líneas. Las pruebas de escritura en el sistema usan una raíz XDG aislada y un estado de GSettings aislado. No deben modificar la configuración de Hyprland del equipo.

La instalación desde el código de los tres binarios, el archivo de activación y la unidad de usuario es `python tool/install.py`, a partir de una compilación de lanzamiento. El actualizador opcional de Arch es un paso aparte y explícito: `sudo python tool/install_system_updater.py`. Instalar o actualizar Core no instala ninguna interfaz gráfica.

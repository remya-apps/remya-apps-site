#import "/components.typ": *

#title[Instalar y actualizar]

#app-meta("bar")

#note[
  Bar `v0.5.0` requiere #link("/docs/core")[Remy'a Core] `v0.5.0`. Instala o actualiza Core primero y luego Bar. El módulo de NixOS lo incluye.
]

= Instalar

#tabs(
  tab("Arch Linux (AUR)", [
    Instala Core y Bar como paquetes binarios precompilados:
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
    O compila desde el código fuente:
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("NixOS (flake)", [
    Añade el lanzamiento de Bar a las entradas del `flake.nix` de tu sistema y su módulo a la lista `modules`. El módulo ya incluye el Core correspondiente, así que no añades Core por tu cuenta:
    #nix-install("bar")
    Luego reconstruye, usando tu propio nombre de host:
    #raw("sudo nixos-rebuild switch --flake .#my-host", block: true, lang: "fish")
  ]),
  tab("Otros Linux (Archivo de lanzamiento)", [
    Instala Core primero y luego descarga `remya_bar-0.5.0-linux-x86_64.tar.zst` y `SHA256SUMS` desde #link("https://github.com/remya-apps/remya-bar/releases/tag/v0.5.0")[GitHub Releases]. Comprueba la descarga, descomprímela y ejecuta el instalador:
    #archive-install("bar")
  ]),
)

En Arch Linux, para ver el uso de GPU en tarjetas NVIDIA, instala también `nvidia-utils`. Para los anillos de uso de suscripciones de IA, instala `codexbar-cli`. Ambos son opcionales.

= Iniciar automáticamente

Después de instalarlo, Bar se inicia por sí solo cada vez que inicias sesión en tu entorno gráfico. Para desactivar eso y detener Bar ahora:

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

Para volver a activarlo:

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

En NixOS, los servicios forman parte de la configuración del sistema. Para que Bar no se inicie por sí solo, añade esto a `configuration.nix` (con `lib` entre sus argumentos) y reconstruye:

```nix
systemd.user.services."top.remya.bar".wantedBy = lib.mkForce [ ];
```

= Configurar atajos de teclado

Para controlar Bar desde el teclado, añade los atajos siguientes a tu configuración de Hyprland (`~/.config/hypr/hyprland.lua`) para que tus teclas abran Configuración rápida y muestren las ventanas emergentes de volumen y brillo. Cada atajo simplemente le indica a Bar qué tecla se ha pulsado.

#note[
  Los atajos usan `gdbus`, que NixOS no instala de forma predeterminada. Añade primero `environment.systemPackages = [ pkgs.glib ];` a `configuration.nix`.
]

#kbd("Super") + #kbd("A") alterna la barra lateral de Configuración rápida. Las teclas multimedia y de brillo de tu teclado cambian el volumen y el brillo y muestran la ventana emergente de Bar; también funcionan con la pantalla bloqueada, y el volumen y el brillo se repiten mientras mantienes pulsada la tecla. También puedes arrastrar directamente con el ratón los deslizadores emergentes de volumen y brillo.

```lua
local barShortcutSignal = 'gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.'

-- Toggle Quick Settings sidebar
hl.bind(
    "SUPER + A",
    hl.dsp.exec_cmd(barShortcutSignal .. 'ToggleSidebar "$HYPRLAND_INSTANCE_SIGNATURE"')
)

-- Volume and brightness keybindings
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeMute "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true }
)
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
```

== Animaciones fluidas de paneles

El panel de notificaciones y la barra lateral de Configuración rápida se animan por sí mismos. Añade esta regla para que la animación de apertura propia de Hyprland no se reproduzca encima y los deforme o sobrepase:

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

Puedes cambiar el tamaño de paso del volumen y el brillo en #link("/docs/bar/settings")[Configuración].

= Actualizar

Si instalaste desde el AUR, actualiza con tu asistente de AUR como de costumbre. Actualiza siempre Core antes que Bar.

En NixOS, cambia la versión en la URL del lanzamiento de tu `flake.nix` y reconstruye. Si usas varias aplicaciones Remy'a, actualízalas juntas para que compartan el mismo Core.

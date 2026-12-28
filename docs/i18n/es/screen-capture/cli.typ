#import "/components.typ": *

#title[Línea de comandos]

El ejecutable es `remya_screen_capture`, instalado en `~/.local/bin`. Las acciones de captura son subcomandos. Sin comando, Screen Capture abre el modo región. `--record`, `--color-picker` y `--mode color` ya no se aceptan.

#table(
  columns: 2,
  table.header([Comando], [Acción]),
  [`remya_screen_capture` / `region`], [Abre la superposición de región. Arrastra con el botón izquierdo y luego Copiar, Editar o Desplazamiento. El desplazamiento puede ser automático o a mano. Un clic copia la pantalla completa.],
  [`remya_screen_capture window`], [Abre la superposición en modo ventana.],
  [`remya_screen_capture text`], [Selecciona una región y copia su texto, o haz clic en una ventana.],
  [`remya_screen_capture qr`], [Selecciona una región y escanea sus códigos QR, o haz clic en una ventana.],
  [`remya_screen_capture screen`], [Captura la pantalla bajo el puntero y muestra la barra de resultado. Sin superposición de selección.],
  [`remya_screen_capture record`], [Abre la configuración de región de grabación o alterna la sesión de grabación activa.],
  [`remya_screen_capture color`], [Inicia directamente en el modo de selector de color.],
  [`remya_screen_capture ruler`], [Mide distancias y áreas en la pantalla bajo el puntero.],
  [`remya_screen_capture --settings [page]`], [Abre la configuración, opcionalmente en una página: `recording`, `color-picker`, `text-recognition`, `screenshot`, `startup`, `language` o `material-theme`.],
  [`remya_screen_capture --background`], [Inicia el proceso residente preparado utilizado por `top.remya.screen_capture.gui.service` cuando el inicio rápido está activado.],
)

`--background` no se puede combinar con un comando ni con `--settings`. Un comando o una página de configuración desconocidos termina con el estado 64.

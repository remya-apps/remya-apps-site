#import "/components.typ": *

#title[Remy'a Core]

Remy'a Core es el servicio en segundo plano que necesita cada aplicación Remy'a. Instálalo una vez y olvídate de él: no hay ninguna ventana que abrir. Se inicia con tu sesión y mantiene sincronizados tu tema, foto de perfil y configuración entre #link("/docs/bar")[Bar], #link("/docs/screen-capture")[Screen Capture], #link("/docs/launcher")[Launcher] y #link("/docs/settings")[Settings].

#warning[
  Core está en *Beta*. Instala o actualiza siempre Core antes que cualquier otra aplicación Remy'a.
]

= Por qué es necesario

Cada aplicación Remy'a habla con Core en lugar de hablar con las demás aplicaciones. Esto significa que puedes instalar solo las aplicaciones que quieras: Bar funciona sin Settings, Screen Capture funciona sin Bar, y así sucesivamente, mientras todas comparten un mismo tema y un mismo conjunto de preferencias.

= Qué hace por ti

- *Un tema en todas partes*: cambia el tema Material o tu foto de perfil en una aplicación y todas las aplicaciones Remy'a la siguen.
- *Fuentes, formatos de hora, idioma y temas de código compartidos*: fuentes de pantalla, monoespaciada y de emoji, hora de 12 o 24 horas, una fecha corta, el primer día de la semana, el idioma de la interfaz y los temas de resaltado de sintaxis claro y oscuro se aplican a todas las aplicaciones Remy'a y dejan sin cambios los demás programas.
- *Iconos de archivo y vistas previas compartidos*: las aplicaciones pueden mostrar los mismos iconos de archivo Material y las mismas vistas previas de texto, SVG e imágenes de mapa de bits.
- *Brillo automático (opcional)*: sigue la luz en cada pantalla compatible. Permanece desactivado hasta que lo actives. Core usa un sensor de luz o una estimación de luz diurna, y usa una cámara solo si seleccionas una. Las lecturas de la cámara pueden ejecutarse cada 1 a 120 minutos. Una cámara cubierta pausa las lecturas programadas. Consulta #link("/docs/core/automatic-brightness")[Brillo automático].
- *Cuenta de Google compartida (opcional)*: conéctala una vez y comparte tu sesión iniciada, la sincronización de foto de perfil, las instantáneas de solo lectura de Calendar y Tasks entre las aplicaciones Remy'a, con tokens almacenados en el depósito de claves de tu sistema.
- *Deja tu escritorio tranquilo*: Core no toca un ajuste del escritorio hasta que trabajas con él en una aplicación Remy'a, por ejemplo abriendo su página en Settings. Si ese ajuste cambia más adelante fuera de Remy'a y Core puede verificar el valor nuevo, actualiza su copia guardada y no vuelve a escribir el cambio. Si no puede verificar el valor, te pregunta cuál conservar.
- *Actualizaciones seguras del sistema (opcional)*: un actualizador opcional permite que las aplicaciones Remy'a ejecuten una actualización completa del sistema tras pedir tu contraseña. Solo puede ejecutar esa única actualización, nada más.

= Siguientes pasos

#link("/docs/core/install")[Instala Core], y luego instala las aplicaciones que quieras desde la #link("/docs/start")[página de inicio]. El brillo automático opcional se describe en #link("/docs/core/automatic-brightness")[Brillo automático]. Compilar el demonio y la comprobación de memoria al recargar se explican en #link("/docs/core/development")[Desarrollo] y #link("/docs/core/benchmark")[Evaluación].

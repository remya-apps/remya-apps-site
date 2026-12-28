#import "/components.typ": *

#title[Brillo automático]

Core puede subir y bajar el brillo del hardware en cada pantalla compatible para seguir la luz a tu alrededor. Está *desactivado* hasta que lo actives.

= Fuentes de luz

Si dejas la fuente sin definir, Core usa un sensor de luz ambiental cuando hay uno disponible; si no, una estimación de luz diurna a partir de la hora del día. Una cámara se usa solo si la seleccionas.

- *Sensor*: necesita `iio-sensor-proxy`.
- *Luz diurna*: usa el reloj y la ubicación de tu zona horaria. El clima, las luces de interior y tu lugar exacto son desconocidos.
- *Cámara*: una medición breve. Los fotogramas permanecen en memoria y se convierten en un solo número. La luz de la cámara se enciende mientras mide. Elige con qué frecuencia: cualquier número entero de minutos de 1 a 120 (5 de forma predeterminada). Las opciones anteriores 1, 5, 15 y 30 siguen funcionando.

Una fuente que seleccionaste y que luego deja de estar disponible informa del error. Core no cambia a otra fuente por su cuenta.

La primera lectura de la cámara por debajo de 1 lux usa la curva predeterminada en lugar de conservar el brillo actual, así que una habitación oscura se atenúa de inmediato.

Una cámara cubierta detiene las lecturas programadas y deja el brillo sin cambios. Las lecturas se reanudan cuando termina la pausa (pantallas encendidas, tapa abierta o al despertar) o cuando el brillo automático se vuelve a activar. Un interruptor de privacidad que ya está cerrado no se inicia.

= Cambios manuales

Si cambias el brillo tú mismo, ese nivel se mantiene hasta que la luz cambia de forma sustancial. *Restablecer brillo aprendido* olvida esos ajustes y empieza de nuevo desde el brillo actual.

Puedes dejar una pantalla fuera. Se omiten las pantallas desconectadas, duplicadas, apagadas o sin un control de brillo que funcione. Los monitores externos necesitan `ddcutil` y acceso I2C.

El brillo automático se pausa mientras la tapa está cerrada, las pantallas están apagadas o el equipo está en reposo.

= Actívalo

Desde una terminal:

#raw("remya set auto-brightness.enabled true", block: true, lang: "fish")

En Bar 0.6.0 o posterior, el icono del deslizador de brillo de Configuración rápida también activa o desactiva el brillo automático.

Consulta la #link("/docs/core/cli")[referencia de CLI] para los demás comandos de brillo automático.

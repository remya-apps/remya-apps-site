#import "/components.typ": *

#title[Automatic brightness]

Core can raise and lower hardware brightness on each supported display to follow the light around you. It is *off* until you turn it on.

= Light sources

If you leave the source unset, Core uses an ambient light sensor when one is available, otherwise a daylight estimate from the time of day. A camera is used only if you select it.

- *Sensor*: needs `iio-sensor-proxy`.
- *Daylight*: uses the clock and the location of your time zone. Weather, indoor lights and your exact place are unknown.
- *Camera*: a short measurement. Frames stay in memory and become one number. The camera light turns on while it measures. Choose how often: any whole number of minutes from 1 to 120 (5 by default). The old choices 1, 5, 15 and 30 still work.

A source you selected that later becomes unavailable reports the error. Core does not switch to another source on its own.

The first camera reading under 1 lux uses the default curve instead of keeping the current brightness, so a dark room dims at once.

A covered camera stops scheduled readings and leaves brightness unchanged. Readings resume when the pause ends (screens on, lid open, or wake) or when automatic brightness is turned on again. A privacy switch that is already closed is not started.

= Manual changes

If you change brightness yourself, that level stays until the light changes substantially. *Reset learned brightness* forgets those adjustments and starts again from the current brightness.

You can leave a display out. Displays that are disconnected, mirrored, turned off, or have no working brightness control are skipped. External monitors need `ddcutil` and I2C access.

Automatic brightness pauses while the lid is closed, the screens are off, or the computer is asleep.

= Turn it on

From a terminal:

#raw("remya set auto-brightness.enabled true", block: true, lang: "fish")

On Bar 0.6.0 or newer, the icon on the Quick Settings brightness slider also turns automatic brightness on or off.

See the #link("/docs/core/cli")[CLI reference] for the other automatic brightness commands.

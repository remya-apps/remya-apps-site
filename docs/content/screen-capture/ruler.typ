#import "/components.typ": *

#title[Screen ruler]

`remya_screen_capture ruler` measures part of the screen. Bar's Quick Settings can open the same tool when Screen Capture is installed. Bind it from #link("/docs/screen-capture/install#set-up-keyboard-bindings")[Install & update] if you want a key of your own.

The ruler finds the nearest edges around the pointer and snaps a selected area to nearby edges. A measurement can stay on screen so you can compare it with another, or be copied. On a scaled display, switch between logical pixels (Hyprland's layout size) and physical pixels (the screen's own pixels).

#showcase("/showcase/screen-capture/screen-ruler.svg", "Screen ruler showing a landscape measurement and a saved square tile", caption: [The ruler reports a selected area and can keep an earlier measurement on screen.])

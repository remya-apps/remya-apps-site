#import "/components.typ": *

#title[Record your screen]

= Start and stop

Press your recording shortcut, choose the area to record, and start. Press the same shortcut again to stop. Recording is designed to have little impact on performance.

You can record system audio, your microphone, and the mouse cursor. Set the defaults in #link("/docs/screen-capture/settings")[Settings] and switch them in the recording toolbar. Before recording starts, pick which microphone to use. When docked, the toolbar shows a handle so you can drag it back out.

#showcase("/showcase/screen-capture/recording-hud.svg", "Recording toolbar with timer, drawing tools and audio switches", caption: [The recording toolbar shows the timer, drawing tools, and separate switches for system audio, the microphone and the cursor.])

= Draw while recording

While recording, you can draw on top of the screen to point things out:

- *Marker pen*: strokes stay until you clear them.
- *Laser pointer*: strokes fade away on their own.

Use #kbd("[") / #kbd("]") to change the stroke width and #kbd("Ctrl") + #kbd("Backspace") to clear the drawing.

= Trim and export

The video editor lets you:

- Step through the video frame by frame and set exact start and end points.
- Export to *MP4*, *WebM*, *GIF* or *MKV*. System audio and microphone are mixed together in MP4, WebM and MKV.

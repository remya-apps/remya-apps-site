#import "/components.typ": *

#title[Configuration & internals]

= Preferences

Since `v0.2.0`, recording and color picker preferences live in Remy'a Core under `AppPreferences('remya-screen-capture')`. The settings window (`--settings [page]`) exposes these pages:

#table(
  columns: 2,
  table.header([Page ID], [Keys]),
  [`screenshot`], [Saved file name pattern (`fileName`, default `Screenshot_{date}_{time}`, at most 200 characters, no `/`).],
  [`recording`], [Default toggles for system audio, microphone, and cursor capture. The input device is chosen in the recording setup bar.],
  [`color-picker`], [Pick action (`copyAndOpen`, `copyOnly`, `openOnly`), default format, enabled formats list, uppercase formatting, history size (0–128).],
  [`text-recognition`], [Action (`copyAndShow`, `copyOnly`, `openOnly`), layout (`auto`, `lines`, `paragraph`, `code`), symbol restoration, model (`tiny`, `small`, `medium`) and download source.],
  [`startup`], [Startup mode (`resident-startup` boolean, default `true`), controlling whether `top.remya.screen_capture.gui.service` stays warm in the background.],
  [`language`], [Shared interface language (20 languages, default system language). The choice applies to every Remy'a app through #link("/docs/core")[Remy'a Core].],
  [`material-theme`], [Shared Material theme synced through #link("/docs/core")[Remy'a Core].],
)

= Capture pipeline

- *Freeze on launch*: every output is captured with Wayland screencopy into shared memory, falling back to `grim` for the whole batch, and shown without a PNG round trip, so transient UI is captured, with sharp multi-output previews.
- *Scrolling capture*: automatic scrolling through `zwlr_virtual_pointer_v1`, or observation while the user scrolls. PNG stitching is done in Rust. Hover-only changes and backward scrolls are not appended twice.
- *QR scanning*: QR code decoding in Rust using `rqrr`.
- *Text recognition*: offline PP-OCRv6 in the Rust `ocr` crate. Fast covers 49 languages and omits Japanese. Balanced and Accurate cover 50 languages. Model files live in `$XDG_DATA_HOME/remya-screen-capture/ocr`.
- *Color samples*: frozen frames for the color picker are decoded to RGBA8 in Rust.
- *Recording*: GPU Screen Recorder backend. The setup bar lists microphone input devices while microphone audio is on.
- *Screen ruler*: edge snapping on one output, reported in logical pixels (divided by the output scale) or physical pixels.
- *Video editor*: `libmpv` for frame-accurate preview and `ffmpeg` for trimming and export.
- *Clipboard*: Wayland clipboard via `wl-clipboard`.

= Dependencies

#table(
  columns: 2,
  table.header([Purpose], [Arch packages]),
  [Screenshots, clipboard, UI], [`grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `wayland-protocols`, `inter-font`, `fontconfig`],
  [Recording and video editor], [`gpu-screen-recorder`, `ffmpeg`, `mpv`, `libepoxy`],
)

= Background service

An optional `top.remya.screen_capture.gui.service` user unit keeps a warm process running (`--background`) so overlays appear immediately. It is enabled by default and respects the `resident-startup` preference on the `startup` settings page.

= Tech stack

Flutter 3.50.2 · Rust 2024 · GPU Screen Recorder · libmpv · FFmpeg. Licensed under PolyForm Noncommercial 1.0.0.

Building from source, including bridge regeneration, is on #link("/docs/screen-capture/development")[Development].

Source: #link("https://github.com/remya-apps/remya-screen-capture")[remya-apps/remya-screen-capture].

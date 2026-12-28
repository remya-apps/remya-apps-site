#import "/components.typ": *

#title[Clipboard history]

Press #kbd("Super") + #kbd("V") (see #link("/docs/launcher/install#set-up-keyboard-bindings")[Set up keyboard bindings]), #kbd("Ctrl") + #kbd("6"), or type `;` to browse everything you copied. #kbd("Ctrl") + #kbd("6") is the default and can be changed in #link("/docs/launcher/settings")[Shortcuts]. History keeps recording in the background as long as its helper is turned on (see #link("/docs/launcher/install")[Install]).

= What is kept

- Up to 500 items for 30 days by default. Pinned items are never removed.
- Text and other selections up to 64 MiB.
- Images (PNG, JPEG, WebP, GIF, BMP) up to 24 megapixels. For images over 20 MB, only a thumbnail is kept.

Change the limits or turn history off in #link("/docs/launcher/settings")[Settings].

= Privacy

- Items that the source app marks as sensitive are hidden, kept in memory for at most 45 seconds, and never saved to disk.
- If #link("/docs/core")[Remy'a Core] is not running, history pauses recording and cleanup until it is back.

= Limitations

Launcher cannot tell which app copied an item. Because of this, entries are not labeled by app, and you cannot exclude specific apps from history.

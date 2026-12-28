#import "/components.typ": *

#title[Search & launch]

Launcher is split into *scopes*. Switch between them with #kbd("Ctrl") + a number, or start typing with a prefix character, so your hands never leave the main typing row. The key combinations on this page are the defaults. You can change them in #link("/docs/launcher/settings")[Shortcuts], except #kbd("Alt") + #kbd("1")–#kbd("9"), the prefix characters, #kbd("Right") completion and #kbd("Tab") for web engines.

#table(
  columns: 3,
  table.header([Scope], [Shortcut], [Prefix]),
  [All (default)], [#kbd("Ctrl") + #kbd("1")], [—],
  [Apps], [#kbd("Ctrl") + #kbd("2")], [—],
  [Files], [#kbd("Ctrl") + #kbd("3")], [`/` or `~`],
  [Web], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[Calculator]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[Clipboard]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [Windows], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[Chars (Emoji & symbols)]], [#kbd("Ctrl") + #kbd("8")], [`:`],
)

Switching scopes with #kbd("Ctrl") + a number keeps what you already typed. A prefix character still switches scope and does not stay in the field.

= All & Apps

The default *All* scope searches apps, files, folders, and your browser bookmarks and history in one list, with the most relevant result first, whatever its type (see #link("#how-results-are-ranked")[How results are ranked]). *Apps* focuses on installed applications; if no app matches, it suggests packages you could install from local package metadata.

- #kbd("Enter") opens the selected result.
- #kbd("Alt") + #kbd("1")–#kbd("9") opens one of the first nine results.
- #kbd("Ctrl") + #kbd("Right") shows an app's open windows and extra actions.
- Quick calculations and URLs you type directly stay at the top. Clear date calculations such as `3 days ago` or `today - (2 weeks + 3 days)` appear there too. A bare date such as `today` or `Mar 20` does not.
- Right-click a result to open its actions. The same menu is on Apps, Files, Web, Calculator and Clipboard rows.
- In the mixed list, apps keep their own icons. Files use a square, web pages a circle, and commands a cookie shape.

= Files

- Search by file name, and press #kbd("Right") to complete paths.
- #kbd("Ctrl") + #kbd("G") searches inside file contents.
- Narrow results with filters such as `ext:md` or `in:~/Documents`.
- See a live preview of the selected file, including SVG and raster images, and press #kbd("Ctrl") + #kbd("K") for actions. File and folder icons come from the shared Material icon set.
- Files and folders you use often rank higher, including ones outside your search folders. Launcher uses its own history plus `memy` for files and `zoxide` for folders, if you have them installed; you can add your desktop's recent files list in #link("/docs/launcher/settings#files")[Settings].

#showcase("/showcase/launcher/launcher-files.svg", "Files scope with a preview beside the results", caption: [Files search shows a preview beside the result, including images.])

= Web

- Search your Firefox and Chromium bookmarks and history, with favicons preserved across sessions. This is off until you choose which browser profiles to include in #link("/docs/launcher/settings")[Settings].
- Bookmarks and history appear in one ranked list. The list keeps up with Chromium browsers even while they are open.
- Open frequent sites with #kbd("Alt") + #kbd("1")–#kbd("6").
- Type an engine keyword followed by a space, such as `gh ` for GitHub, `aw ` for ArchWiki, or `yt ` for YouTube. With an engine selected, #kbd("Tab") cycles engines and #kbd("Backspace") removes the token when the query is empty.
- #kbd("Right") accepts URL completion, #kbd("Enter") opens the typed URL or selected row, and #kbd("Ctrl") + #kbd("Enter") searches the web instead.
- #kbd("Ctrl") + #kbd("K") offers actions: open in a private window, copy the URL or a Markdown link, pin, or hide.

= Windows

Filter open Hyprland windows by title or app.

- #kbd("Enter") focuses the window.
- #kbd("Ctrl") + #kbd("Enter") moves it to your current workspace.

= How results are ranked

Every app, file and page gets a score on the same scale, so *All* can put them in one list. Apps, Files and Web use the same scores for their own lists. Three things decide the order:

- *How well it matches.* An exact name beats the start of a name, then the start of a later word or its initials, then text in the middle. Loose letter-by-letter matches come last. Names count more than details such as descriptions or folder names.
- *How much you use it.* Frequent, recent use raises a result. A use counts half as much after 14 days. Pinning gives a result a solid minimum.
- *What you chose before.* Launcher remembers which result you opened for a search. Choosing the same one a few times can lift it above better text matches, while one accidental choice barely matters. Choices also help shorter versions of the same search: opening an app with `term` helps it for `te`. A choice counts half as much after 30 days.

Usage only reorders results that match; it never adds unrelated ones.

== What appears in All

#table(
  columns: 2,
  table.header([Result], [Where it appears]),
  [Apps and their actions, files, folders, bookmarks, history], [Ranked together, up to 12 results],
  [Quick calculations, typed URLs], [Fixed at the top],
  [Windows, clipboard, emoji, search suggestions, installable packages], [Only in their own scope],
)

Very weak file and page matches are left out. Windows and clipboard items are kept separate because their titles change often or you look for them by time rather than by name; an app's open windows are still one #kbd("Ctrl") + #kbd("Right") away.

While you type, Launcher waits a moment for all sources (normally no more than 0.2 seconds) before showing the new list, and then keeps the first result in place if slower ones arrive. If you press #kbd("Down") or #kbd("Enter") early, it applies to the new list.

== Files and folders

- A folder you visit often is found by name even outside your search folders. Excluded folders stay excluded.
- Items inside a frequently used folder get part of that folder's boost.
- Files you have never opened rank a little lower, because there can be very many of them.

== Web pages

- Bookmarked pages get a small boost.
- Search engine result pages rank lower, so the page you visited comes before the search that led to it.
- Addresses that differ only in tracking parameters or a trailing slash count as one page. When several addresses share the same title and path, such as tabs of one online spreadsheet, only the best one is shown. Bookmarked and pinned pages always stay, and typing a full URL shows every variant.

== Your data

Usage and choices stay on your computer. Pages opened in a private window are not recorded. You can pin results, hide apps and pages, and control or clear file history in #link("/docs/launcher/settings#files")[Settings].

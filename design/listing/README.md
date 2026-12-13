# Listing screenshot

`run.sh OUTDIR` starts a headless GNOME Shell with GhostShot and a text editor.
It writes `desk.png` (no UI) and `ui.png` (screenshot UI open, selection drawn).

The headless shell paints the selection area blank white.
Paste the matching pixels from `desk.png` into it with ImageMagick, then save the result as `capture.png`.

`a.html` and `b.html` lay out the two options at 1280 x 720.
They need `real.png` (the capture), `archivo.woff2`, `space-grotesk.woff2`, `jetbrains-mono.woff2` and `mark-180.png` next to them.
Render with headless Chrome: `--window-size=1280,720 --screenshot`.

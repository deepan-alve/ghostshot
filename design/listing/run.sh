#!/usr/bin/env bash
# Usage: run.sh OUTDIR  (CAP_WIN / CAP_SEL env pass through)
set -uo pipefail
ROOT=/home/deepan/code/ghostshot; S=$(cd "$(dirname "$0")" && pwd); OUT=$1
T=$(mktemp -d -p "$S"); EXT="$T/home/.local/share/gnome-shell/extensions"
mkdir -p "$EXT/auto-capture@deepan" "$EXT/ghostshot-cap@local" "$T/run" "$T/home/Pictures"; chmod 700 "$T/run"
cp $ROOT/extension.js $ROOT/metadata.json "$EXT/auto-capture@deepan/"; cp $S/driver/* "$EXT/ghostshot-cap@local/"
cp $S/notes.md "$T/home/notes.md"
export HOME="$T/home" XDG_RUNTIME_DIR="$T/run" XDG_CONFIG_HOME="$T/home/.config" XDG_DATA_HOME="$T/home/.local/share" XDG_CACHE_HOME="$T/home/.cache"
unset DISPLAY WAYLAND_DISPLAY DBUS_SESSION_BUS_ADDRESS
dbus-run-session -- bash -c '
  gsettings set org.gnome.shell disable-user-extensions false
  gsettings set org.gnome.shell enabled-extensions "[\"auto-capture@deepan\", \"ghostshot-cap@local\"]"
  gsettings set org.gnome.shell welcome-dialog-last-shown-version "999"
  gsettings set org.gnome.desktop.interface color-scheme prefer-light
  gsettings set org.gnome.desktop.background picture-uri "''"
  gsettings set org.gnome.desktop.background picture-uri-dark "''"
  gsettings set org.gnome.desktop.background picture-options none
  gsettings set org.gnome.desktop.background color-shading-type vertical
  gsettings set org.gnome.desktop.background primary-color "#e6dfd4"
  gsettings set org.gnome.desktop.background secondary-color "#cbc2b5"
  gsettings set org.gnome.TextEditor use-system-font false
  gsettings set org.gnome.TextEditor custom-font "Monospace 17"
  gsettings set org.gnome.TextEditor show-line-numbers false
  gsettings set org.gnome.TextEditor spellcheck false
  gnome-shell --headless --virtual-monitor 1920x1080 --no-x11 > "$HOME/shell.log" 2>&1 & pid=$!
  for i in $(seq 1 40); do [ -S "$XDG_RUNTIME_DIR/wayland-0" ] && break; sleep 0.25; done
  WAYLAND_DISPLAY=wayland-0 GDK_BACKEND=wayland gnome-text-editor --standalone "$HOME/notes.md" > "$HOME/app.log" 2>&1 &
  for i in $(seq 1 80); do [ -f "$HOME/done" ] && break; sleep 0.5; done
  kill $pid 2>/dev/null; wait $pid 2>/dev/null' >/dev/null 2>&1
mkdir -p "$OUT"; cp "$HOME"/{desk.png,ui.png,cap.log} "$OUT/" 2>/dev/null
cat "$HOME/cap.log" 2>/dev/null; grep -iE "JS ERROR|cap@" "$HOME/shell.log" | tail -5
rm -rf "$T"

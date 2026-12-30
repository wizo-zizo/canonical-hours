#!/usr/bin/env bash
# Canonical Hours installer. Writes only inside your home folder; no root needed.
#
#   ./install.sh              the horae command, plus the widget for KDE Plasma 6 and/or Cinnamon
#   ./install.sh --angelus    also a notification at 6, 12 and 18 o'clock
#   ./install.sh --uninstall  remove everything
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
data="${XDG_DATA_HOME:-$HOME/.local/share}"; conf="${XDG_CONFIG_HOME:-$HOME/.config}"; bin="$HOME/.local/bin"
angelus=0 remove=0
for a in "$@"; do case "$a" in --angelus) angelus=1;; --uninstall) remove=1;; -h|--help) sed -n '2,6p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0;; *) echo "Unknown option: $a (try --help)" >&2; exit 2;; esac; done
say() { printf '  %s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }
units="$conf/systemd/user"
if (( remove )); then
  have systemctl && systemctl --user disable --now scriptorium-angelus.timer >/dev/null 2>&1 || true
  rm -f "$units"/scriptorium-angelus.{timer,service} "$bin/horae" "$bin/horae-reader" "$data"/scriptorium/{horae.db,prayers.json,LICENSE-divinum-officium.txt} "$data"/icons/hicolor/scalable/apps/scriptorium{,-symbolic}.svg
  rm -rf "$data/plasma/plasmoids/org.scriptorium.horae" "$data/cinnamon/desklets/horae@scriptorium" "$data/fonts/scriptorium"
  rmdir "$data/scriptorium" 2>/dev/null || true
  echo "Canonical Hours removed. Your settings in $conf/scriptorium were left alone."; exit 0
fi
have python3 || { echo "python3 is needed." >&2; exit 1; }
put() { rm -rf "$2"; mkdir -p "$(dirname "$2")"; cp -r "$1" "$2"; }
echo "Canonical Hours"
mkdir -p "$bin" "$data/scriptorium" "$data/fonts/scriptorium" "$data/icons/hicolor/scalable/apps"
install -m755 "$here"/bin/horae "$here"/bin/horae-reader "$bin/"
cp "$here"/data/* "$data/scriptorium/"; cp "$here"/icons/*.svg "$data/icons/hicolor/scalable/apps/"
cp "$here"/fonts/* "$data/fonts/scriptorium/"; have fc-cache && fc-cache "$data/fonts" >/dev/null 2>&1 || true
say "the horae command, its texts and fonts installed"
case ":$PATH:" in *":$bin:"*) ;; *) say "note: add $bin to your PATH to type 'horae' in a terminal";; esac
if have plasmashell; then put "$here/plasma/org.scriptorium.horae" "$data/plasma/plasmoids/org.scriptorium.horae"; say "KDE Plasma: right-click the desktop > Add Widgets > Canonical Hours"; fi
if have cinnamon; then put "$here/cinnamon/horae@scriptorium" "$data/cinnamon/desklets/horae@scriptorium"; say "Cinnamon: right-click the desktop > Add Desklets > Canonical Hours"; fi
have plasmashell || have cinnamon || say "No Plasma or Cinnamon found, so only the command was installed. See the README for Waybar and Conky."
if (( angelus )); then
  mkdir -p "$units"
  printf '[Unit]\nDescription=The Angelus at six, noon and six\n\n[Service]\nType=oneshot\nExecStart=%%h/.local/bin/horae notify\n' > "$units/scriptorium-angelus.service"
  printf '[Unit]\nDescription=The Angelus at six, noon and six\n\n[Timer]\nOnCalendar=*-*-* 06,12,18:00:00\nAccuracySec=10s\n\n[Install]\nWantedBy=timers.target\n' > "$units/scriptorium-angelus.timer"
  if have systemctl && systemctl --user daemon-reload 2>/dev/null; then systemctl --user enable --now scriptorium-angelus.timer >/dev/null 2>&1 || true; fi
  say "Angelus notifications on"
fi

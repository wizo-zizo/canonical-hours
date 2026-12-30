# Canonical Hours

The eight hours of the Church and the Mass of the day, on your desktop, in Latin, English and Portuguese. Click an hour to read it, in up to three languages side by side.

![The widget and the reading window on Cinnamon, light](docs/widget.jpg)

![The same, dark](docs/widget-dark.jpg)

- Works offline. The texts for every day from 30 December 2026 to 31 December 2028 are in one 5 MB file.
- Light. It is a small widget over a Python script with no dependencies; each refresh takes about 40 ms and nothing stays running in between.
- The current hour, the feast, its rank and its colour are always in view.
- Light and dark. It follows your desktop, or stays as you set it.

It follows the traditional Roman Office and Mass under the **1960 rubrics**, not the present-day Liturgy of the Hours. The current translations of that are under copyright, so they can't be bundled.

## Install

```sh
git clone https://github.com/williamdasilvazoia8-blip/canonical-hours
cd canonical-hours
./install.sh
```

| Desktop | Format | Add it with |
|---|---|---|
| KDE Plasma 6 | plasmoid (QML) | right-click the desktop, Add Widgets, "Canonical Hours" |
| Cinnamon | desklet (JavaScript) | right-click the desktop, Add Desklets, "Canonical Hours" |
| Anything else | the `horae` command | see below |

It needs Python 3. The Cinnamon reading window also uses GTK 3 for Python (`python3-gi`), which Cinnamon already has. Add `--angelus` for a notification at 6, 12 and 18 o'clock. `./install.sh --uninstall` removes everything.

## From the keyboard

Press **Super+H** anywhere to bring the hours up over your windows, on the present one.

| Key | |
|---|---|
| arrows, Tab, Home, End | move through the hours, the Mass and the languages |
| Enter or Space | open the hour, or turn a language on or off |
| 1 to 8, and 9 | open that hour at once, 9 being the Mass |
| Escape | close |

In the reading window, Space and the arrows scroll, Ctrl with + or - changes the size, and Escape closes. On KDE you can also click the widget and use the same keys there. To change the shortcut, right-click the widget and choose Configure; on KDE it is under Keyboard Shortcuts.

## In the terminal

```
horae                  what the Church is praying now
horae read vespers     read an hour; names work in all three languages
horae mass             readings and propers of the day
horae week             the week's feasts, ranks and colours
horae verse            one psalm verse (Vulgate numbering)
horae rosary           the rosary, one key per bead
horae angelus          the Angelus, or the Regina Caeli in Eastertide
horae candle 30        a votive candle that burns for 30 minutes
```

Add `-l la,en,pt` to choose languages and `-d 2027-03-28` for another date.

## In a status bar

```jsonc
// Waybar
"custom/horae": { "exec": "horae line", "interval": 60 }
```

```
# Conky
${execi 60 horae line}
```

`horae json now` gives everything the widget shows, for writing your own.

## Settings

The widget turns light or dark with your desktop. To fix it, right-click it, choose Configure, and pick Light or Dark.

`~/.config/scriptorium/horae.json` holds the default languages and the time each hour begins. The language links on the widget apply to that widget only.

```json
{ "languages": ["la", "pt"], "starts": { "laudes": "06:00", "vesperae": "18:30" } }
```

## Extending the texts

`tools/texts-generate.py` typesets any range of dates with the Divinum Officium engine, and `tools/texts-pack.py` compresses it. The steps are at the top of the first script.

## Good to know

- On Good Friday, a few Portuguese passages appear in English because no Portuguese text exists in the source.
- Tested on Plasma 6.6 and Cinnamon 6.0.
- This widget is also part of [medieval-desktop](https://github.com/williamdasilvazoia8-blip/medieval-desktop), a full theme in the same style. They share files, so install one or the other.

## Credits

The texts come from [Divinum Officium](https://github.com/DivinumOfficium/divinum-officium), begun by Laszlo Kiss and kept up by its volunteers (MIT licence, in `data/`). The blackletter is made from Missaali by Tommi Syrjänen and the text face from EB Garamond by Georg Duffner (SIL Open Font License, in `fonts/OFL.txt`). The code is under the MIT licence.

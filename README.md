# Canonical Hours

The eight hours of the Church and the Mass of the day, on your desktop, in Latin, English and Portuguese. Click an hour to read it, in up to three languages side by side.

![The widget and the reading window on Cinnamon, light](docs/widget.jpg)

![The same, dark](docs/widget-dark.jpg)

![The calendar, with Easter Sunday chosen](docs/calendar.jpg)

![The Vulgate with English beside it, the table of books, and a verse passing over the desktop](docs/bible.jpg)

- Works offline. The texts for every day from 30 December 2026 to 31 December 2028 are in one 5 MB file.
- Light. It is a small widget over a Python script with no dependencies; each refresh takes about 40 ms and nothing stays running in between.
- The current hour, the feast and its rank are always in view, with a ribbon in the liturgical colour. It changes by itself when an hour begins, so a feast turns up at its first Vespers. White is shown as gold.
- A **calendar** as a second widget: click a date to see its feast, rank and colour.
- The **Bible** as a third widget: the Clementine Vulgate with English (Douay-Rheims) or Portuguese (Figueiredo) beside it. Now and then a verse is written in small letters on a free part of the screen and fades again.
- Light and dark, in black and red, blue and gold, violet for Lent, or black and silver. It follows your desktop, or stays as you set it.

It follows the traditional Roman Office and Mass under the **1960 rubrics**, not the present-day Liturgy of the Hours. The current translations of that are under copyright, so they can't be bundled.

## Install

```sh
git clone https://github.com/williamdasilvazoia8-blip/canonical-hours
cd canonical-hours
./install.sh
```

To update later, run `scriptorium-update` (installed with it), or `git pull && ./install.sh`. The widgets now have the engraved borders of the full theme, [medieval-desktop](https://github.com/wizo-zizo/medieval-desktop).


| Desktop | Format | Add it with |
|---|---|---|
| KDE Plasma 6 | plasmoid (QML) | right-click the desktop, Add Widgets, "Canonical Hours", "Liturgical Calendar" or "Bible" |
| Cinnamon | desklet (JavaScript) | right-click the desktop, Add Desklets, "Canonical Hours", "Liturgical Calendar" or "Bible" |
| Anything else | the `horae` and `biblia` commands | see below |

It needs Python 3. The Cinnamon reading window also uses GTK 3 for Python (`python3-gi`), which Cinnamon already has. Add `--angelus` for a notification at 6, 12 and 18 o'clock. `./install.sh --uninstall` removes everything.

## Updating

```sh
git pull
./install.sh
```

Then log out and in, or restart the desktop: `systemctl --user restart plasma-plasmashell` on KDE, Ctrl+Alt+Esc on Cinnamon. Until then it keeps showing the old widgets, without their new settings.

## The calendar

Click a date and its feast and rank take the place of today's above the calendar. The line under each date has the liturgical colour. The arrows turn the months, and a click on the name of the month comes back to today. It can show a clock as well: right-click it and choose Configure.

## The Bible

Press the name of the book, or the number of the chapter, to choose another from a table; the arrows turn the leaf. The numbering is the Vulgate's, so "The Lord is my shepherd" is Psalm 22. It is all on your computer, in one 4 MB file.

**Passing verses:** the first comes about a minute after the widget is loaded, then one about every 20 minutes. It looks for a place clear of your widgets and windows, stays for some seconds, takes no clicks, and keeps away while something is full-screen. One in three is a remark on what is happening instead: the hour, the feast, a battery running low. Right-click the widget to see one now or to turn them off, and set how often they come in its settings.

In a terminal: `biblia Jo 3:16`, `biblia Ps 22`, `biblia search lumen lucet`, `biblia -l pt Gn 1`.

## From the keyboard

Press **Super+H** anywhere to bring the hours up over your windows, on the present one.

| Key | |
|---|---|
| arrows, Tab, Home, End | move through the hours, the Mass and the languages |
| Enter or Space | open the hour, or turn a language on or off |
| 1 to 8, and 9 | open that hour at once, 9 being the Mass |
| Escape | close |

In the reading window, Space and the arrows scroll, Ctrl with + or - changes the size, and Escape closes. On KDE you can also click the widget and use the same keys there. To change the shortcut, right-click the widget and choose Configure; on KDE it is under Keyboard Shortcuts.

## Size and transparency

Every widget can be made larger, smaller, tall or wide. The lettering grows and shrinks with it, and the layout follows the shape: wide hours turn into three columns, and the calendar moves beside the clock if you show one.

- **KDE:** hold the left button on the widget for a second and drag one of its handles.
- **Cinnamon:** point at the widget and drag its bottom right corner. "Normal size" in its right-click menu undoes it.

**Transparent**, in the right-click menu, lets the wallpaper show through the paper. How much paper is left is set under Configure, down to none. If the lettering is hard to read over your wallpaper, pick Light or Dark there too.

## In the terminal

```
horae                  what the Church is praying now
horae read vespers     read an hour; names work in all three languages
horae mass             readings and propers of the day
horae week             the week's feasts, ranks and colours
horae colour           the liturgical colour now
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

- About 2% of the Portuguese lines appear in English, because the source has no Portuguese for them. Most are in Matins and the Mass, and they are more frequent in Holy Week.
- Tested on Plasma 6.6 and Cinnamon 6.0.
- This widget is also part of [medieval-desktop](https://github.com/williamdasilvazoia8-blip/medieval-desktop), a full theme in the same style. It has the calendar too, with the clock. The two share files, so uninstalling one takes parts of the other with it; run the other's `./install.sh` again if that happens.

## Credits

The texts come from [Divinum Officium](https://github.com/DivinumOfficium/divinum-officium), begun by Laszlo Kiss and kept up by its volunteers (MIT licence, in `data/`). The Vulgate and the Douay-Rheims come from [scrollmapper/bible_databases](https://github.com/scrollmapper/bible_databases) (public domain). The Portuguese is the Bíblia Figueiredo, edição Toma e Lê ([tomaele.com.br](https://tomaele.com.br)), CC BY 4.0, packed without changes to the text; about 4% of its verses are still being checked against the printed page by its editors. The engraved borders and capitals are Frederic Goudy's, digitised by Dieter Steffmann, from the CTAN package [initials](https://ctan.org/pkg/initials) (LPPL 1.3). The blackletter is made from Missaali by Tommi Syrjänen and the text face from EB Garamond by Georg Duffner (SIL Open Font License, in `fonts/OFL.txt`). The code is under the MIT licence.

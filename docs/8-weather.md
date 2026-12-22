# 8. Optional: weather

[← Back to the guide](../README.md) · [Leer en castellano](es/8-tiempo.md)

Homestead has two weather sources, and both are off until you set a place.

## Anywhere: Open-Meteo (from the official Homestead)

Settings → Background → **Live weather**: type a city. The place, temperature and condition
show at the top, and the landscape background follows the weather. **Weather on every
background** shows that line with any other background too. Data from
[Open-Meteo](https://open-meteo.com/), with no account or key. Finding the place from your
internet address is a separate switch, off by default.

## Galicia: MeteoGalicia (our copy)

TV Health → Screensaver → **Weather**: pick a province and a town. Today's sky, lowest and
highest temperature and chance of rain show under the screensaver's clock and in the top bar.
Yellow, orange and red **warnings** for that town show on their own line, with the reasons.
Data from [MeteoGalicia](https://www.meteogalicia.gal/)'s public forecast, read again once it is
over an hour old.

## Your own provider

To use another national weather service, or one with warnings for your area, the code to
change is in [`Weather.java`](https://github.com/braisbrg/Homestead/blob/homestead-custom/src/com/homestead/launcher/Weather.java)
of our Homestead. These are the parts, and what each must give back:

| Part | Gives back |
|---|---|
| The two addresses at the top (`FEED`, `WARN_FEED`) | Where today's forecast and warnings are read from. |
| `refresh()` | Reads both, then saves the line and the values. |
| `format()` | The text line (place · sky · low/high · rain), and four numbers: a sky code, low, high, rain chance. |
| `warning()` | `"<level>|<reasons>"` with level 1–3, or empty; and when the warning ends. |
| `sky()` | The text for each sky code. |
| `townName()`, `provinces()`, `towns()` | The place list and the picker. MeteoGalicia's town ids are in `res/values/weather.xml`. |
| `WeatherIcons.render()` | The icon for each sky code. Its codes follow MeteoGalicia's table. |

The rest of Homestead only reads the saved line, the four numbers and the warning, so the
screensaver and the top bar need no change. If your provider has no warnings, `warning()` can
always give back an empty text.

If you build one, a pull request to [our copy](https://github.com/braisbrg/Homestead) is welcome.

[← TV channels](7-channels.md) · [Back to the guide](../README.md)

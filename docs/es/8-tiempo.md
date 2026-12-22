# 8. Opcional: el tiempo

[← Volver a la guía](../../README.es.md) · [Read in English](../8-weather.md)

Homestead tiene dos fuentes del tiempo, y las dos están desactivadas hasta que indiques un lugar.

## En cualquier sitio: Open-Meteo (del Homestead oficial)

Ajustes → Fondo → **Tiempo en directo**: escribe una ciudad. El lugar, la temperatura y el
estado del cielo aparecen arriba, y el fondo de paisaje sigue el tiempo que hace. **Tiempo en
todos los fondos** muestra esa línea también con cualquier otro fondo. Datos de
[Open-Meteo](https://open-meteo.com/), sin cuenta ni clave. Buscar el lugar a partir de tu
dirección de internet es un interruptor aparte, desactivado por defecto.

## Galicia: MeteoGalicia (nuestra copia)

Estado del televisor → Salvapantallas → **Tiempo**: elige una provincia y un concello. El cielo
de hoy, las temperaturas mínima y máxima y la probabilidad de lluvia aparecen bajo el reloj del
salvapantallas y en la barra superior. Los **avisos** amarillos, naranjas y rojos para ese
concello aparecen en su propia línea, con los motivos. Datos de la predicción pública de
[MeteoGalicia](https://www.meteogalicia.gal/), que se vuelve a leer cuando tiene más de una hora.

## Tu propio proveedor

Para usar otro servicio meteorológico nacional, o uno con avisos para tu zona, el código que hay
que cambiar está en [`Weather.java`](https://github.com/braisbrg/Homestead/blob/homestead-custom/src/com/homestead/launcher/Weather.java)
de nuestro Homestead. Estas son las partes y lo que debe devolver cada una:

| Parte | Devuelve |
|---|---|
| Las dos direcciones del principio (`FEED`, `WARN_FEED`) | De dónde se leen la predicción de hoy y los avisos. |
| `refresh()` | Lee las dos y después guarda la línea y los valores. |
| `format()` | La línea de texto (lugar · cielo · mínima/máxima · lluvia) y cuatro números: un código de cielo, mínima, máxima y probabilidad de lluvia. |
| `warning()` | `"<level>|<reasons>"` con nivel 1–3, o vacío; y cuándo termina el aviso. |
| `sky()` | El texto de cada código de cielo. |
| `townName()`, `provinces()`, `towns()` | La lista de lugares y el selector. Los identificadores de concellos de MeteoGalicia están en `res/values/weather.xml`. |
| `WeatherIcons.render()` | El icono de cada código de cielo. Sus códigos siguen la tabla de MeteoGalicia. |

El resto de Homestead solo lee la línea guardada, los cuatro números y el aviso, así que el
salvapantallas y la barra superior no necesitan cambios. Si tu proveedor no tiene avisos,
`warning()` puede devolver siempre un texto vacío.

Si haces uno, un pull request a [nuestra copia](https://github.com/braisbrg/Homestead) es
bienvenido.

[← Canales de televisión](7-canales.md) · [Volver a la guía](../../README.es.md)

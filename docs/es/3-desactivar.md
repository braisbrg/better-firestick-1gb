# 3. Desactivar los extras de Amazon

[← Volver a la guía](../../README.es.md) · [Read in English](../3-debloat.md)

Un stick de 1 GB se queda sin memoria con facilidad. Los servicios de publicidad, telemetría y
asistente de Amazon ocupan parte de ella. La página **Apps innecesarias** de Homestead
(Ajustes → Apps innecesarias) los desactiva con `pm disable-user`: no se desinstala nada, no se
borran datos y cada uno se puede volver a activar desde la misma página.

## Lo que hicimos

1. **Desactivar todos los marcados como seguros.** Las entradas marcadas como *seguras* no
   tienen ningún efecto visible en un stick que se usa para aplicaciones y vídeo. Si pulsaste
   **Desactivar la lista segura** en la configuración de Homestead (paso 2), ya está hecho.
   Algunas siguen activas: Fire OS las protege, y la página dice cuántas.
2. Las entradas marcadas con **precaución**, una a una, leyendo la nota de cada una:
   - **Alexa**: desactiva el grupo solo si nunca usas el botón de voz. Sin él no hay búsqueda
     por voz ni temporizadores por voz, y el botón del micrófono no hace nada.
   - **Déjalos activados** si usas la guía de canales del paso 7: *Pestaña En directo y guía*
     (`com.amazon.tv.livetv`) y *Fire TV Channels* (`com.amazon.hedwig`). También dejamos
     activado *Datos de canales de TV en directo* (`com.amazon.livedeviceservice`), aunque en un
     stick la guía seguía mostrando sus canales sin él.
3. Deja activado **Volver a aplicar tras reiniciar** (Ajustes → Configuración), para que los que
   vuelven solos se desactiven otra vez tras un reinicio.

## Lo que comprobamos

Las últimas siete entradas añadidas a nuestra copia se probaron en un Fire TV Stick (`AFTSSS`,
Fire OS 7.7.1.8): todas desactivadas y el stick reiniciado, después todas reactivadas y
reiniciado otra vez (Volver a aplicar tras reiniciar las desactivó de nuevo durante ese
arranque). Las dos veces arrancó en unos 70 segundos, se conectó la Wi-Fi y el sistema no
registró ningún cierre inesperado ni ningún «no responde». Algunos resultados cambiaron la
lista:

- `com.amazon.neo.minerva` y `com.amazon.neo.minerva.logcat` los arranca el sistema
  (`neo-init`, como root) incluso estando desactivados. Desactivarlos no hace nada, así que ya
  no están en la lista.
- `com.amazon.csm.htmlruntime` ejecuta skills de Alexa que muestran una página web, como dice su
  manifiesto, no publicidad. Ahora es una entrada de Alexa, marcada con precaución.
- `com.amazon.connectivitydiag` contiene pantallas ocultas de estado de la Wi-Fi para el
  soporte. Ajustes → Red funciona igual con él desactivado.

## Una nota sobre los reinicios

Después de un reinicio, el stick puede mostrar una pantalla que dice *No se ha podido detectar el
mando*. En los nuestros apareció
después de cada uno de los tres reinicios que observamos, en los que nadie tocó el mando,
estuvieran estos paquetes activados o desactivados al reiniciar. OK la cerraba y el mando
funcionaba como antes.

## Deshacer

Apps innecesarias → **Deshacer todo lo que ha desactivado esta app** vuelve a activar todos los
paquetes que Homestead desactivó, incluidos los que una versión posterior haya quitado de la
lista.

[← Homestead](2-homestead.md) · [Siguiente: Cloudflare WARP →](4-warp.md)

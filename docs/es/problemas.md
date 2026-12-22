# Problemas que encontramos y sus soluciones

[← Volver a la guía](../../README.es.md) · [Read in English](../problems.md)

Todos vistos en Fire TV Sticks `AFTSSS` (Fire OS 7.7.1.7 y 7.7.1.8, Amazon WebView 138). Cada
uno dice qué vimos, por qué y qué lo arregló. Cuando no se conoce la causa, lo dice.

## El stick

**Una pantalla dice que no se ha podido detectar el mando, después de un reinicio.**
Apareció después de cada uno de los tres reinicios que observamos en los que nadie tocó el
mando. OK la cerraba y el mando funcionaba como antes.

**Algunos paquetes de Amazon siguen ejecutándose estando desactivados.**
`com.amazon.neo.minerva` y `com.amazon.neo.minerva.logcat` los arranca el `neo-init` del sistema,
como root, sea cual sea su estado. Desactivarlos no hace nada; nuestro Homestead ya no los
muestra en la lista.

**Algunos paquetes de Amazon se vuelven a activar solos tras un reinicio.**
**Volver a aplicar tras reiniciar** de Homestead (activado por defecto, necesita la depuración
ADB activada) los desactiva otra vez alrededor de un minuto después del arranque.

**Mientras una página reproduce vídeo, el mando va lento.**
En nuestros sticks, una página con vídeo dejaba unos 120 MB de memoria libre y el swap casi
lleno. Es el límite de un stick de 1 GB, no un fallo de una aplicación.

## Pantalla de inicio

**¿Inicio muestra brevemente la pantalla de inicio de Amazon, o ni eso?**
Con Homestead configurado, Inicio lo mostraba en 188 a 260 ms, y en 0,6 a 1 segundo en los dos
primeros minutos tras un reinicio. El inicio de Amazon no se vio en las grabaciones de pantalla.
El lanzador de Amazon sigue ejecutándose por debajo, así que `dumpsys activity` lo nombra
durante unos segundos: fíate de la pantalla, no de esa línea.

**Un OK pulsado en los primeros ~45 segundos tras arrancar Homestead se puede perder**, por una
recarga puntual de la cuadrícula. El Homestead oficial tiene el mismo código.

## WARP

**El interruptor de Homestead no levanta WARP la primera vez.**
Android deniega el aviso de permiso de VPN a una aplicación en segundo plano. Activa el túnel
una vez en el propio WireGuard y acepta el aviso; después, el interruptor funciona.

**WireGuard no tiene en el televisor ningún ajuste para que Homestead lo controle.**
*Allow remote control apps* solo está en su pantalla de móvil:
`adb shell am start -n com.wireguard.android/.activity.MainActivity`.

## Navegador

**TV Bro 3.0.7 y 3.1.1 se cierran nada más abrirse.**
En el WebView 138 de Amazon paraban con un `UnsupportedOperationException` en
`WebViewWebEngine.applySiteView` ([incidencia #308 de TV Bro](https://github.com/truefedex/tv-bro/issues/308)).
Una compilación del código de TV Bro de diciembre de 2026 se abría con normalidad.

**Los archivos APK no se descargan, sin ningún mensaje.**
El WebView 138 de Amazon los descarta: mantiene una lista de extensiones bloqueadas
(`AwContentsClientBridge.DOWNLOAD_BLACKLIST`: `.apk`, `.dex`, `.class`, `.pem` y otras) y
registra `Dropping new download request`. Navegador saca `.apk` de esa lista. Si los APK dejan
de descargarse tras una actualización del WebView, comprueba primero si Amazon ha cambiado el
nombre de ese campo.

**La primera tecla tras abrir el navegador no hace nada.**
Justo después de arrancar, ninguna vista de la ventana tiene el foco, así que Android gasta la
primera tecla en dárselo a la página: una flecha no mueve el cursor, y un OK mantenido después no
abre el menú del cursor. Navegador da el foco a la página cuando se muestra.

**Mantener OK sobre un enlace abre o descarga otro enlace.**
Después de cualquier ventana sobre la página (el menú de enlace, una pregunta de descarga), el
WebView 138 no envía a la página más movimientos del ratón, y TV Bro usaba el último elemento
sobre el que se había movido el cursor. Navegador pregunta a la página qué hay bajo el cursor en
el momento de la pulsación.

**El primer OK del cursor solo muestra el cursor.**
Tras 5 segundos sin moverse, el cursor se oculta, y el siguiente OK solo lo vuelve a mostrar. Es
a propósito, no un fallo.

## Nuvio

**La pantalla de inicio va a tirones.**
**Fondo destacado a pantalla completa** es lo que más cuesta: 70 % de fotogramas con tirones solo
con él, frente a un 50–54 % con todos los extras visuales desactivados. Ver
[paso 6](6-nuvio.md).

**La caché P2P podía llenar el stick.**
Por defecto es una caché de 2 GB en disco, y nuestros sticks tenían unos 1,6 GB libres. Elige
**Sin caché persistente**.

## Guía de canales

**Los canales en directo salen en negro en las capturas de pantalla.**
Con el televisor apagado, el stick no ve señal HDMI y el reproductor de Amazon para el canal.
Haz la prueba con el televisor encendido.

**Las horas de los programas de RTVE fueron 5 horas adelantadas, una vez.**
Está en los propios datos de RTVE Play; las horas de Atresplayer coincidían. En una prueba posterior también coincidían.

**RTVE Play no llega a ser una fuente en la guía** en uno de nuestros sticks: al añadirla solo
abre la aplicación en un aviso de «nueva versión». Abrir la aplicación, reiniciar la guía y
reiniciar el stick no lo cambió. No se ha encontrado la causa.

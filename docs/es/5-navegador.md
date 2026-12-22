# 5. Navegador, el navegador (por llegar)

[← Volver a la guía](../../README.es.md) · [Read in English](../5-browser.md)

**Navegador** es nuestro navegador para estos sticks, basado en
[TV Bro](https://github.com/truefedex/tv-bro). Su código y su APK todavía no están publicados:
lleva arreglos de problemas de seguridad que comunicamos en privado a TV Bro, y publicarlos
mostraría dónde están esos problemas antes de que los usuarios de TV Bro tengan un arreglo. Se
publicará cuando TV Bro los arregle, o en marzo de 2027 como muy tarde. Entonces esta página
explicará cómo instalarlo.

Lo que añade a TV Bro, todo probado en nuestros sticks:

- **Las descargas de APK funcionan.** El WebView 138 de Amazon descarta sin decir nada las
  descargas de archivos `.apk`, en cualquier navegador construido sobre él; Navegador pregunta
  por ellas como por cualquier otra descarga.
- **Mantener OK sobre un enlace** actúa sobre el enlace que está bajo el cursor. TV Bro podía
  actuar sobre el último enlace por encima del cual la página había visto el cursor.
- **La primera tecla funciona** justo después de abrir el navegador. En TV Bro, la primera
  flecha no mueve el cursor y un OK mantenido después no abre el menú del cursor.
- **Modo de poca RAM**: por debajo de 1,5 GB, las pestañas en segundo plano conservan solo su
  estado guardado.
- **Send to this TV** (enviar a este televisor) funciona solo en tu propia red, sin ningún
  servidor externo: un código QR abre una página que sirve el propio televisor, para enviar
  enlaces y archivos desde el móvil.
- Listas de bloqueo de anuncios activadas por defecto: EasyList, EasyPrivacy, Fanboy's Cookie
  List y la lista de filtros de FMHY.

Preparamos pull requests con los arreglos que ayudan al propio TV Bro, pero TV Bro solo los
acepta de sus colaboradores. Están en ramas de
[nuestro fork](https://github.com/braisbrg/tv-bro/branches) para quien quiera compilarlo.

## Hasta entonces

**TV Bro** de [sus versiones](https://github.com/truefedex/tv-bro/releases), la compilación que
usa el WebView del sistema. Lo que sabemos sobre el WebView 138 de Amazon:

- Sus versiones 3.0.7 y 3.1.1 se cerraban al arrancar en nuestro stick
  ([incidencia #308](https://github.com/truefedex/tv-bro/issues/308)). Una compilación de su
  código actual (diciembre de 2026) funcionó; la propia versión 3.2.1 no se probó.
- Las descargas de APK se descartan (ver arriba), y la primera tecla tras abrirlo se pierde.

**Silk**, de Amazon, también funciona con el mando, sin las listas de bloqueo de anuncios.

## Para qué lo usamos

Ajustes que nos funcionan bien, en TV Bro y en Navegador:

- **Listas de filtros**: EasyList, EasyPrivacy, Fanboy's Cookie List, la lista de FMHY y
  EasyList Spanish.
- **Página de inicio**: la del propio navegador, que muestra los marcadores.
- **Marcadores** a las secciones de [FMHY](https://fmhy.net/) que usamos (vídeo, anime,
  deportes en directo). FMHY es una wiki que enumera sitios de contenido gratuito. Lo que
  ofrecen esos sitios, y si es legal donde vives, te toca juzgarlo a ti.

[← Cloudflare WARP](4-warp.md) · [Siguiente: Nuvio →](6-nuvio.md)

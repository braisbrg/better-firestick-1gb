# 6. Nuvio

[← Volver a la guía](../../README.es.md) · [Read in English](../6-nuvio.md)

[Nuvio](https://github.com/NuvioMedia/NuvioTV) es un centro multimedia que usa complementos,
como Stremio, con su propio reproductor, su propio motor P2P y una cuenta opcional que mantiene
sincronizados los complementos y los ajustes. Lo instalamos en los dos sticks junto a Stremio y
lo usamos como principal.

Los ajustes de abajo se nombran como en Nuvio 1.1.1 en español.

## Instalar

Desde [sus versiones](https://github.com/NuvioMedia/NuvioTV/releases), el APK **armeabi-v7a**
(el de estos sticks). Comprueba su SHA-256 con el resumen que aparece en la página de la versión
y después instálalo.

## Cuenta y perfiles (opcional)

Sin cuenta, Nuvio funciona por sí solo. Con ella, inicia sesión en el televisor escaneando su
código QR con el móvil, y los complementos y ajustes se sincronizan por perfil (no en directo:
llegan cuando se reinicia la aplicación). Un perfil puede **Usar complementos del perfil
principal**; entonces toma también el orden de catálogos y las filas ocultas del perfil
principal.

## Ajustes para un stick de 1 GB

Elige la experiencia **Avanzado** para verlos todos. P2P y Avanzado valen para todo el
dispositivo. Diseño y Apariencia son de cada perfil: ponlos en todos los perfiles (en una
prueba, el modo ambiente apagado en un perfil seguía encendido en el otro).

**Reproducción → Fuentes P2P** (todo el dispositivo):
- Perfil **Suave**.
- Caché **Sin caché persistente**. Por defecto es una caché de 2 GB en disco, y nuestros sticks
  tenían unos 1,6 GB libres.
- El P2P está desactivado hasta que lo actives, lo que muestra un aviso: tu dirección IP es
  visible para otros pares y eres responsable de lo que reproduces. Esa decisión es tuya.

**Avanzado** (todo el dispositivo):
- **Informes de fallos de Sentry** desactivado.
- **Recordar último perfil** activado: el televisor entra directamente en tu perfil.
- **Salida completa al cerrar** activado: dos pulsaciones de Atrás cierran Nuvio del todo y
  liberan su memoria.

**Layout** (diseño, por perfil):
- Modern home (inicio moderno) y **Fondo destacado a pantalla completa** desactivado. Es lo que
  más cuesta. Medimos el mismo recorrido por la pantalla de inicio con cada ajuste, tras un
  arranque en frío:
  | Ajustes | Fotogramas con tirones | Fotograma mediano |
  |---|---|---|
  | Todos los extras visuales activados | 89 % | 24 ms |
  | Todos desactivados | 50–54 % | 16–17 ms |
  | Solo el fondo destacado a pantalla completa | 70 % | 23 ms |
  | Nuestra elección (TMDB solo en el inicio moderno) | 59 % | 18 ms |
- **Ocultar contenido no estrenado** activado.

**Apariencia** (por perfil): **Modo ambiente** desactivado. Es el salvapantallas propio de
Nuvio, que llena la pantalla de carátulas tras un rato sin tocar el mando.

**Integraciones → Enriquecimiento de TMDB** activado, y **Habilitar en inicio moderno**. El audio en **Idioma
original** lo necesita.

**Audio y subtítulos**: audio preferido Idioma original; los subtítulos siguen el idioma del
sistema.

## Complementos

Añádelos desde la web [nuvio.tv](https://nuvio.tv/), o en el televisor con Complementos →
**Administrar desde teléfono**, que muestra un código QR de una página que el televisor sirve en
tu propia red. Cada cambio pide confirmación en el televisor.

Lo que usamos, como punto de partida (cada uno tiene su propia página para configurarlo):

- **AIOMetadata**: catálogos y metadatos, incluidas listas de anime.
- **Cinemeta**: el catálogo de Stremio. Su fila *Popular* coincidía mejor que la de TMDB con lo
  que la gente ve de verdad: del top 10 de Netflix en España una semana, sus primeros 20
  incluían 3 películas y 3 series; TMDB Popular tenía 3 y 0.
- Un complemento de streams hecho con **AIOStreams**.
- **One Pace**, de [onepace.e6ip.com](https://onepace.e6ip.com/).

Qué complementos usas, y lo que encuentran, es tu elección y tu responsabilidad. Los nuestros
llevan ajustes personales en sus direcciones, así que no los publicamos.

También ocultamos las filas que nunca usábamos (Ajustes → catálogos, o la página del móvil).

Algunas funciones necesitan tus propias claves o cuentas: valoraciones de MDBList, Anime-Skip,
Trakt, Simkl. Ninguna es necesaria.

## Stremio al lado

Stremio 1.10.4 (armeabi-v7a de [stremio.com](https://www.stremio.com/downloads)) también
funciona en estos sticks. En los ajustes de su servidor de streaming usamos el perfil de torrent
**Soft** (suave) y **Run in background** (ejecutar en segundo plano) desactivado, para que no
quede ningún servidor en marcha al cerrar la aplicación.

[← El navegador](5-navegador.md) · [Siguiente: canales de televisión →](7-canales.md)

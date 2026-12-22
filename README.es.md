# better-firestick-1gb

Una guía paso a paso para convertir un viejo **Fire TV Stick con 1 GB de RAM** en un aparato
de tele más rápido y tranquilo: una pantalla de inicio sin anuncios, un navegador que funciona
con el mando y bloquea anuncios, un interruptor de Cloudflare WARP y Nuvio configurado para un
stick con poca memoria. Cada problema que nos encontramos por el camino está apuntado con su
causa y su solución, para que no tengas que descubrirlos otra vez.

[Read in English](README.md)

<img src="docs/img/home-es.jpg" alt="Homestead en uno de nuestros sticks: el reloj, el tiempo de hoy y cuatro botones en la barra de arriba (Enviar, temporizador, más ajustes, ajustes) sobre un paisaje de montaña, y una fila con TV en directo y cuatro aplicaciones de vídeo.">

> **Estado, diciembre de 2026.** Los pasos 1–4 y 6–8 están listos. El navegador (paso 5) está
> por llegar: su código espera a que se arregle un problema en el proyecto en el que se basa,
> como muy tarde hasta marzo de 2027 (ver [paso 5](docs/es/5-navegador.md)).

## Qué consigues

- **[Homestead](https://github.com/braisbrg/Homestead)**, una pantalla de inicio con tus
  aplicaciones y entradas y nada más, que además se queda con el botón Inicio. Nuestra copia
  añade:
  - un **interruptor de WARP** que además vuelve a levantar el túnel solo si se cae;
  - un botón **Enviar** en la barra de arriba: un código QR para que el móvil mande enlaces y
    archivos a la tele (con Navegador, paso 5);
  - un **temporizador de suspensión** y un **salvapantallas de reloj**;
  - **Liberar memoria** y **Liberar espacio**, con una pulsación cada uno;
  - más paquetes de Amazon que desactivar, cada uno comprobado en un stick;
  - el **tiempo y los avisos** de hoy para concellos gallegos;
  - un aviso al mes cuando sale un Homestead oficial nuevo, en vez de uno diario.
- **Los extras de Amazon desactivados**: publicidad, telemetría y servicios que un stick sin
  dispositivos Alexa no necesita, cada uno se puede volver a activar.
- **Cloudflare WARP** mediante la aplicación oficial de WireGuard, que se activa y desactiva
  desde la pantalla de inicio. Pensado para cuando un proveedor de internet bloquea direcciones
  de Cloudflare (en España, durante los partidos de fútbol).
- **Navegador** (por llegar), un navegador basado en TV Bro: cursor cómodo con el mando, listas
  de bloqueo de anuncios, descargas de APK que el WebView de Amazon descarta, envío de enlaces y
  archivos desde el móvil.
- **Nuvio**, un centro multimedia, con los ajustes que medimos como los más ligeros en un stick
  de 1 GB.
- Opcional, para España: canales de televisión gratuitos en la guía de Amazon, y el tiempo y
  avisos para concellos gallegos.

## Probado en

| Dispositivo | Modelo | Fire OS | RAM |
|---|---|---|---|
| Fire TV Stick (3rd gen, 2020) | `AFTSSS` | 7.7.1.7 y 7.7.1.8 | 1 GB |

Dos sticks, en uso desde noviembre de 2026. Nada de esto se ha probado en otros modelos.
Debería servir para otros sticks y televisores con Fire OS (Fire OS 7 u 8), pero no está
probado; los sticks más nuevos de Amazon llevan **Vega OS**, que no ejecuta aplicaciones de
Android, y esta guía no les sirve (el sistema aparece en Ajustes → Mi Fire TV → Acerca de).

## Qué necesitas

- El stick, su mando y el televisor en la misma red Wi-Fi que un ordenador.
- Un ordenador con Windows, macOS o Linux, para ADB (la conexión de depuración del stick). La
  mayoría de los pasos también se pueden hacer solo desde el televisor; la guía dice cuándo.
- Una hora más o menos la primera vez.
- Opcional: [Docker Desktop](https://www.docker.com/products/docker-desktop/), para compilar
  tú las aplicaciones en lugar de instalar las ya hechas. Si ya lo tienes, un asistente de IA
  también puede usar adb dentro de él, sin instalar nada en el ordenador.

## Los pasos

1. [Preparar el stick y el ordenador](docs/es/1-preparar.md): opciones para desarrolladores,
   ADB, la dirección del stick.
2. [Homestead, la pantalla de inicio](docs/es/2-homestead.md): instalarlo y configurar el botón
   Inicio.
3. [Desactivar los extras de Amazon](docs/es/3-desactivar.md): qué desactivar y qué dejar.
4. [Cloudflare WARP](docs/es/4-warp.md): tu propio perfil de WARP, WireGuard y el interruptor.
5. [Navegador, el navegador](docs/es/5-navegador.md) (por llegar) y qué usar hasta entonces.
6. [Nuvio](docs/es/6-nuvio.md): instalación, cuenta y ajustes para 1 GB.
7. [Opcional para España: canales de televisión en la guía](docs/es/7-canales.md), y cómo
   funciona en otros sitios.
8. [Opcional: el tiempo](docs/es/8-tiempo.md): en todo el mundo, Galicia o tu propio proveedor.

[Problemas que encontramos y sus soluciones](docs/es/problemas.md) merece una lectura antes de
empezar.

## Con un asistente de IA

Los pasos están escritos para que un asistente de programación con IA que tenga un terminal
(por ejemplo, Claude Code) pueda hacerlos contigo por ADB: [AGENTS.md](AGENTS.md) le indica el
orden, las comprobaciones y qué debe preguntarte antes. Cada aviso del televisor lo sigues
aceptando tú.

Va más rápido con un asistente que ejecuta sus comandos en tu propio ordenador, como Claude
Code: llega al stick por tu Wi-Fi. Un asistente de chat cuyos comandos se ejecutan en otra
máquina puede no llegar; entonces te da cada comando para que lo ejecutes tú y lee lo que le
pegas, que también sirve, solo que más despacio.

Abre el asistente en un ordenador conectado a la misma Wi-Fi que el stick, con la depuración ADB
activada (paso 1), y pega esto con la dirección de tu stick:

```text
Ayúdame a configurar mi Fire TV Stick con la guía de https://github.com/braisbrg/better-firestick-1gb.
Clónala o lee sus archivos en bruto: README.es.md, AGENTS.md y todas las páginas de docs/es/,
todo antes de hacer nada, y sigue AGENTS.md. Háblame en castellano.
La dirección IP de mi stick es: <dirección del stick>
Partes que quiero: <todas / o una lista: Homestead, desactivar extras de Amazon, WARP, Nuvio,
canales de TV (España), tiempo (en cualquier sitio, o Galicia)>
Si este ordenador no tiene adb, dime cómo lo vas a conseguir y hazlo tú cuando te diga que sí.
Ejecuta tú los comandos; pásamelos solo si no llegas al stick.
Ve paso a paso. Antes de cada cambio, dime qué vas a hacer y espera a que te diga que sí.
Avísame cuando tenga que aceptar algo en la tele con el mando.
Al final, dime qué has comprobado y qué me queda por hacer a mí.
```

## Instalar las aplicaciones: ya hechas o compiladas

Cada aplicación se puede instalar de dos formas:

- **APK ya hecho** desde la página de versiones de la aplicación. Es lo más rápido. Está firmado
  con nuestra clave, así que las versiones posteriores solo se instalan encima si vienen de la
  misma página. Un Homestead oficial que ya esté en el stick tiene otra firma: desinstálalo
  antes.
- **Compilado por ti**, con Docker y los comandos del README de cada aplicación. Se firma con tu
  propia clave y puedes cambiar lo que quieras.

## Créditos y licencias

- [Homestead](https://github.com/Sarg338/Homestead) de Sarg338, GPL-3.0. Nuestra copia:
  [braisbrg/Homestead](https://github.com/braisbrg/Homestead).
- [TV Bro](https://github.com/truefedex/tv-bro) de truefedex, BSD-3-Clause, la base de
  Navegador.
- [WireGuard](https://www.wireguard.com/) para Android, [wgcf](https://github.com/ViRb3/wgcf)
  (una herramienta no oficial para perfiles de WARP), [Nuvio](https://github.com/NuvioMedia/NuvioTV).
- Listas de paquetes contrastadas con [cleanyourtv](https://github.com/Gathin23/cleanyourtv) y [firetv-glass-launcher](https://github.com/ivantrj/firetv-glass-launcher)
  y con nuestras propias pruebas.

Esta guía tiene licencia MIT. No está afiliada a Amazon, Cloudflare ni a ninguno de los
proyectos anteriores. Desactivar paquetes del sistema e instalar aplicaciones de fuera de la
Appstore es bajo tu responsabilidad; todo lo de la guía se puede deshacer, y cada paso dice
cómo.

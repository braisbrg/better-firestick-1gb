# 2. Homestead, la pantalla de inicio

[← Volver a la guía](../../README.es.md) · [Read in English](../2-homestead.md)

[Homestead](https://github.com/Sarg338/Homestead) sustituye la pantalla de inicio de Amazon: tus
aplicaciones y entradas, sin filas de publicidad ni tráileres. También se queda con el botón
Inicio, algo que Fire OS no permite normalmente. Usamos [nuestra copia](https://github.com/braisbrg/Homestead),
que añade lo que necesita esta guía:

- el **interruptor de WARP** del paso 4, que además pide a WireGuard que vuelva a levantar el
  túnel si lo encuentra caído estando activado;
- un **temporizador de suspensión** en la barra de arriba (de 15 a 120 minutos, con un aviso un
  minuto antes) y un **salvapantallas de reloj** sobre el propio fondo de la pantalla de inicio;
- **Liberar memoria** y **Liberar espacio** en Estado del televisor;
- más paquetes de Amazon en Apps innecesarias (paso 3), cada uno comprobado;
- un botón **Enviar** para el navegador del paso 5;
- el tiempo y avisos para concellos gallegos (paso 8);
- un aviso una vez al mes cuando sale un Homestead oficial nuevo, en vez del aviso diario de
  actualización (esta copia no puede instalar las versiones oficiales encima de sí misma).

Si no necesitas nada de eso, el Homestead oficial está bien y tiene sus propias versiones.

## Instalar

**Ya hecho:** descarga `homestead.apk` de
[las versiones](https://github.com/braisbrg/Homestead/releases) e instálalo
(`adb install -r homestead.apk`, o con Downloader).

**Compilado por ti:** sigue [Install](https://github.com/braisbrg/Homestead#install) en su README
(Docker Desktop, tres comandos). Tu copia se firma con tu propia clave.

Un Homestead oficial que ya esté en el stick tiene otra firma: abre su página de Apps
innecesarias, ejecuta **Deshacer todo lo que ha desactivado esta app**, desinstálalo y después
instala el nuestro.

## Configurarlo

Abre Homestead desde la fila de aplicaciones de Amazon (desde un ordenador:
`adb shell am start -n com.homestead.launcher/.MainActivity`). Su configuración del primer
arranque tiene estas páginas, en este orden:

1. **¿Qué quieres configurar?** Elige **Sustituir la pantalla de inicio** y **Limpiar mi
   televisor**. Deja apagado el **Modo sencillo**: es para una tele configurada para otra
   persona, oculta los Ajustes y desactiva la lista segura de golpe.
2. **Activar la depuración ADB**, solo si aún está apagada (paso 1).
3. **Activar la pantalla de inicio**: pulsa **Configurar**. Salen dos avisos: el de VPN de
   Android (el túnel propio de Homestead hacia la tele, no WARP) y el de la clave ADB de la
   tele, donde marcas **Permitir siempre**. En los dos, pulsa Abajo para llegar a OK.
4. **Permitir que la app limpie tu televisor**: cuando diga que está listo, **Desactivar la
   lista segura** es la primera parte del [paso 3](3-desactivar.md). Púlsalo aquí o déjalo para
   el paso 3; de las dos formas Homestead recuerda lo que ha desactivado.
5. **Elige un diseño** (nosotros usamos Dock) y **Elige un fondo**.

La explicación completa, y los comandos para hacerlo desde un ordenador, están en
[Setup](https://github.com/braisbrg/Homestead#setup).

Después pulsa Inicio. En nuestros sticks, Homestead estaba en pantalla entre 188 y 260 ms
después de pulsar Inicio, y entre 0,6 y 1 segundo durante los dos primeros minutos tras un
reinicio. La pantalla de inicio de Amazon no apareció.

## Lo que elegimos

Nada de esto es obligatorio; es lo que nos ha funcionado en dos sticks.

- **Diseño: Dock**, con **5 mosaicos** en el dock (Ajustes → Pantalla de inicio → Diseño,
  Mosaicos en el dock). En un stick de 1 GB, la primera pantalla tiene así las aplicaciones que
  más usas.
- **TV en directo primero**: la guía de canales es el primer mosaico (paso 7).
- **Estado del televisor → Aplicar todo lo anterior**: la velocidad de las animaciones, la
  reproducción automática de avances, el seguimiento publicitario y los datos de uso, con una
  sola pulsación. No cambia el salvapantallas.
- **Volver a aplicar tras reiniciar: activado** (por defecto). Algunos paquetes de Amazon se
  vuelven a activar solos al reiniciar; Homestead los desactiva otra vez alrededor de un minuto
  después. Necesita que la depuración ADB siga activada.
- **Salvapantallas de reloj**: Estado del televisor → Salvapantallas → **En uso** → **Reloj
  Homestead**, con el tiempo debajo del reloj (paso 8). La lista segura de Apps innecesarias
  desactiva el salvapantallas de Amazon, así que sin esto la tele se queda sin uno que funcione.
- **Sin PIN.** Homestead puede bloquear una aplicación con un PIN; es un bloqueo de cortesía, no
  un control parental, y no queríamos que nadie se quedara fuera.

## Deshacer

Ajustes → Apps innecesarias → **Deshacer todo lo que ha desactivado esta app** y después
desinstala Homestead como cualquier aplicación. El botón Inicio vuelve a la pantalla de inicio
de Amazon.

[← Preparar](1-preparar.md) · [Siguiente: desactivar los extras de Amazon →](3-desactivar.md)

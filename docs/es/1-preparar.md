# 1. Preparar el stick y el ordenador

[← Volver a la guía](../../README.es.md) · [Read in English](../1-prepare.md)

## Comprueba el sistema

Ajustes → Mi Fire TV → Acerca de (Settings → My Fire TV → About). Tiene que decir **Fire OS**
(cualquier versión a partir de la 7). Si dice Vega OS, esta guía no sirve: Vega OS no ejecuta
aplicaciones de Android.

Apunta el nombre del modelo (por ejemplo, *Fire TV Stick (3rd Gen)*) y, en Acerca de → Red
(About → Network), la **dirección IP** del stick. Una dirección fija para el stick en tu router
evita tener que buscarla otra vez; es opcional.

## Opciones para desarrolladores y ADB

1. Ajustes → Mi Fire TV → Acerca de. Pulsa **Seleccionar** sobre el nombre del dispositivo
   siete veces, hasta que diga que eres desarrollador.
2. De vuelta en Mi Fire TV, abre **Opciones para desarrolladores** (Developer options) y activa
   **Depuración ADB** (ADB debugging).
3. En la misma página, permite las aplicaciones de origen desconocido. En Fire OS 7 es por
   aplicación (**Instalar aplicaciones desconocidas**, Install unknown apps): permítelo solo
   para la aplicación desde la que instalas y quítaselo después.

ADB es la conexión de depuración del stick. Cualquiera de tu red puede pedir conectarse, pero
el stick muestra un aviso con la huella de la clave del ordenador y solo se conecta si lo
aceptas en el televisor. Déjalo activado: Homestead lo necesita después de cada reinicio para
mantener desactivados los extras de Amazon (paso 3).

## En el ordenador

Instala las [platform tools](https://developer.android.com/tools/releases/platform-tools) de
Google (incluyen `adb`) y, con el stick y el ordenador en la misma red:

```sh
adb connect <stick address>:5555
```

El televisor pregunta si permites el ordenador: marca **Always allow from this computer**
(permitir siempre desde este ordenador) y acepta. Después, `adb devices` debería mostrar el
stick como `device`.

Instala un APK con:

```sh
adb install -r <file>.apk
```

`-r` actualiza una aplicación ya instalada y conserva sus datos.

## Sin ordenador

La mayoría de los pasos funcionan solo desde el televisor:

- La aplicación **Downloader** (de la Appstore de Amazon) abre una dirección e instala el APK
  que encuentra allí. Dale *Instalar aplicaciones desconocidas* solo mientras instalas.
- Homestead tiene un **túnel en el propio dispositivo** que hace las partes de ADB desde el
  mando (paso 2).

En cada paso se dice qué necesita un ordenador: crear el perfil de WARP (paso 4) y compilar tú
las aplicaciones.

## Antes de enviar teclas o comandos

Si tú o un asistente de IA enviáis pulsaciones por ADB, comprueba antes que no se esté
reproduciendo nada: una vez un script sacó de una película a quien la estaba viendo.

```sh
adb shell dumpsys media_session | grep -c "state=3"
```

`0` significa que no se está reproduciendo nada mediante una sesión multimedia. Un canal abierto
desde la guía de Amazon no mostró ninguna sesión multimedia, así que mira también la pantalla.

[Siguiente: Homestead →](2-homestead.md)

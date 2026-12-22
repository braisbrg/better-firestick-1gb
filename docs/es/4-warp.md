# 4. Cloudflare WARP

[← Volver a la guía](../../README.es.md) · [Read in English](../4-warp.md)

[WARP](https://one.one.one.one/) envía el tráfico del stick a través de Cloudflare. Lo usamos
cuando un proveedor de internet bloquea direcciones de Cloudflare: en España, durante los
partidos de fútbol, muchos sitios que están detrás de Cloudflare dejan de cargar, y WARP sortea
esos bloqueos.

Las piezas:

- la aplicación oficial de **WireGuard**, que mantiene el túnel;
- un **perfil de WARP** para ese túnel, creado en un ordenador con
  [wgcf](https://github.com/ViRb3/wgcf), una herramienta no oficial;
- el **interruptor de Homestead** (Ajustes → WARP de Cloudflare), que activa y desactiva el
  túnel.

## 1. Instalar WireGuard

Descarga el APK de [download.wireguard.com/android-client](https://download.wireguard.com/android-client/)
(usamos 1.0.20260315) e instálalo. Tiene su propia pantalla para televisor.

## 2. Crear tu perfil de WARP (en el ordenador)

Descarga wgcf para tu sistema de [sus versiones](https://github.com/ViRb3/wgcf/releases)
(usamos 2.3.1). En una carpeta vacía:

```sh
wgcf register --accept-tos
wgcf generate
```

`register` crea un dispositivo WARP anónimo en Cloudflare y acepta para él las
[condiciones de Cloudflare](https://www.cloudflare.com/application/terms/). `generate` escribe
`wgcf-profile.conf`. Cámbiale el nombre a **`WARP.conf`**: Homestead busca un túnel llamado
exactamente `WARP`.

Crea **un perfil por stick**. El archivo y `wgcf-account.toml` contienen una clave privada: no
los pongas en chats, capturas de pantalla ni repositorios.

## 3. Importarlo en WireGuard

```sh
adb push WARP.conf /sdcard/Download/WARP.conf
adb shell pm grant com.wireguard.android android.permission.READ_EXTERNAL_STORAGE
```

Abre WireGuard en el televisor, añade un túnel con **Import from file or archive** (importar
desde un archivo) y elige `Download/WARP.conf`. Después quita la copia y el permiso:

```sh
adb shell rm /sdcard/Download/WARP.conf
adb shell pm revoke com.wireguard.android android.permission.READ_EXTERNAL_STORAGE
```

## 4. Dejar que Homestead lo controle

WireGuard solo obedece a otras aplicaciones con **Allow remote control apps** (permitir
aplicaciones de control remoto) activado, y ese ajuste solo está en su pantalla de móvil, que la
pantalla de televisor no abre:

```sh
adb shell am start -n com.wireguard.android/.activity.MainActivity
```

Allí: el botón de los tres puntos de arriba a la derecha (la tecla Menú del mando no abre nada),
Settings y después **Allow remote control apps** (en nuestro stick, entre los ajustes avanzados).

## 5. El primer arranque, a mano

Activa el túnel `WARP` **una vez en el propio WireGuard** y acepta el aviso de VPN de Android
(pulsa Abajo para llegar a OK). Android deniega ese aviso a una aplicación en segundo plano, así
que el interruptor de Homestead por sí solo no pudo levantar el túnel la primera vez en nuestro
stick.

Después de eso, Homestead → Ajustes → **WARP de Cloudflare** lo activa y desactiva. La primera
vez que lo enciendes, la tele pregunta si permites a Homestead controlar los túneles de
WireGuard: permítelo. Sin ese permiso el interruptor no puede hacer nada.

## Compruébalo

En un navegador del stick (Silk, el de Amazon, está salvo que lo desactivaras en el paso 3), abre
`https://www.cloudflare.com/cdn-cgi/trace`: la línea `warp=on`
significa que el tráfico pasa por WARP.

## Cómo se comporta

- **Tras un reinicio**, WARP volvió solo en nuestro stick.
- **Una VPN cada vez.** Android solo permite una. El túnel en el dispositivo de Homestead (su
  enlace ADB) pausa WARP mientras trabaja y lo recupera después.
- **Si WARP se cae** estando activado, Homestead pide a WireGuard que lo levante de nuevo.
  Apagamos el túnel en WireGuard y pulsamos Inicio: volvió en unos 6 segundos.
- **No es un kill switch.** Si el túnel deja de funcionar mientras la Wi-Fi sigue funcionando
  (dos comprobaciones separadas por 10 segundos), Homestead apaga WARP para que el televisor no
  se quede sin conexión. Entonces el tráfico sale directamente.

## DNS con bloqueo de anuncios (recomendado, con o sin WARP)

Pusimos el DNS de AdGuard como DNS privado del stick, y lo recomendamos aunque te saltes WARP:
bloquea direcciones de publicidad y rastreo para todas las aplicaciones. Fire OS 7 no tiene
pantalla para ello, así que desde el ordenador:

```sh
adb shell settings put global private_dns_mode hostname
adb shell settings put global private_dns_specifier dns.adguard-dns.com
```

Con WARP activado, una dirección de publicidad (`doubleclick.net`) seguía resolviendo a
`127.0.0.1` en nuestro stick, así que las dos cosas funcionan juntas. No elimina los anuncios de
dentro de Prime Video.

Android pasa a usar solo ese servidor para los nombres: si no lo alcanza, las aplicaciones dejan
de encontrar sus servidores hasta que vuelva o se desactive el DNS privado (abajo). Si una
aplicación deja de cargar, mira aquí primero.

## Deshacer

Apaga WARP en Homestead y desinstala WireGuard. DNS privado desactivado:
`adb shell settings put global private_dns_mode off`.

[← Desactivar los extras de Amazon](3-desactivar.md) · [Siguiente: el navegador →](5-navegador.md)

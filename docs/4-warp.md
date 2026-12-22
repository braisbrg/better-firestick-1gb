# 4. Cloudflare WARP

[← Back to the guide](../README.md) · [Leer en castellano](es/4-warp.md)

[WARP](https://one.one.one.one/) sends the stick's traffic through Cloudflare. We use it where
an internet provider blocks Cloudflare addresses: in Spain, during football matches, many
sites behind Cloudflare stop loading, and WARP gets around those blocks.

The pieces:

- the official **WireGuard** app, which holds the tunnel;
- a **WARP profile** for that tunnel, made on a computer with
  [wgcf](https://github.com/ViRb3/wgcf), an unofficial tool;
- **Homestead's switch** (Settings → Cloudflare WARP), which turns the tunnel on and off.

## 1. Install WireGuard

Download the APK from [download.wireguard.com/android-client](https://download.wireguard.com/android-client/)
(we use 1.0.20260315) and install it. It has its own TV screen.

## 2. Make your WARP profile (on the computer)

Download wgcf for your system from [its releases](https://github.com/ViRb3/wgcf/releases)
(we used 2.3.1). In an empty folder:

```sh
wgcf register --accept-tos
wgcf generate
```

`register` creates an anonymous WARP device with Cloudflare, accepting
[Cloudflare's terms](https://www.cloudflare.com/application/terms/) for it. `generate` writes
`wgcf-profile.conf`. Rename it **`WARP.conf`**: Homestead looks for a tunnel named exactly
`WARP`.

Make **one profile per stick**. The file and `wgcf-account.toml` hold a private key: keep
them out of chats, screenshots and repositories.

## 3. Import it into WireGuard

```sh
adb push WARP.conf /sdcard/Download/WARP.conf
adb shell pm grant com.wireguard.android android.permission.READ_EXTERNAL_STORAGE
```

Open WireGuard on the TV, add a tunnel with **Import from file or archive**, and pick
`Download/WARP.conf`. Then remove
the copy and the permission:

```sh
adb shell rm /sdcard/Download/WARP.conf
adb shell pm revoke com.wireguard.android android.permission.READ_EXTERNAL_STORAGE
```

## 4. Let Homestead control it

WireGuard only obeys other apps with **Allow remote control apps** on, and that setting is
only in its phone screen, which the TV screen does not open:

```sh
adb shell am start -n com.wireguard.android/.activity.MainActivity
```

There: the three-dot button at the top right (the remote's Menu key opens nothing), Settings,
then **Allow remote control apps** (on our stick, among the advanced settings).

## 5. The first start, by hand

Turn the `WARP` tunnel on **once in WireGuard itself** and accept Android's VPN prompt (press
Down to reach OK). Android refuses that prompt to an app in the background, so Homestead's
switch alone could not bring the tunnel up the first time on our stick.

After that, Homestead → Settings → **Cloudflare WARP** turns it on and off. The first time you
switch it on, the TV asks whether to allow Homestead to control WireGuard tunnels: allow it.
Without that permission the switch cannot do anything.

## Check it

In a browser on the stick (Amazon's Silk is there unless you switched it off in step 3), open
`https://www.cloudflare.com/cdn-cgi/trace`: the line `warp=on` means traffic goes through WARP.

## How it behaves

- **After a restart** WARP came back by itself on our stick.
- **One VPN at a time.** Android allows only one. Homestead's on-device tunnel (its ADB link)
  pauses WARP while it works and brings it back afterwards.
- **If WARP goes down** while switched on, Homestead asks WireGuard to bring it back. We turned
  the tunnel off in WireGuard and pressed Home: it was back in about 6 seconds.
- **It is not a kill switch.** If the tunnel stops working while Wi-Fi still does (two checks
  10 seconds apart), Homestead turns WARP off so the TV is not left offline. Traffic then goes
  out directly.

## Ad-blocking DNS (recommended, with or without WARP)

We set AdGuard's DNS as the stick's private DNS, and recommend it even if you skip WARP: it
blocks advertising and tracking addresses for every app. Fire OS 7 has no screen for it, so
from the computer:

```sh
adb shell settings put global private_dns_mode hostname
adb shell settings put global private_dns_specifier dns.adguard-dns.com
```

With WARP on, an advertising address (`doubleclick.net`) still resolved to `127.0.0.1` on our
stick, so the two work together. It does not stop the ads inside Prime Video.

Android then uses only that server for names: if it cannot be reached, apps stop finding
their servers until it is back or private DNS is switched off (below). If an app stops loading,
look here first.

## Undo

Switch WARP off in Homestead and uninstall WireGuard. Private DNS off:
`adb shell settings put global private_dns_mode off`.

[← Switch off Amazon's extras](3-debloat.md) · [Next: the browser →](5-browser.md)

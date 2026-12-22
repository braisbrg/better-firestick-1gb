# Problems we met, and their fixes

[← Back to the guide](../README.md) · [Leer en castellano](es/problemas.md)

All seen on Fire TV Sticks `AFTSSS` (Fire OS 7.7.1.7 and 7.7.1.8, Amazon WebView 138). Each
says what we saw, why, and what fixed it. Where the cause is not known, it says so.

## The stick

**A screen says the remote could not be detected, after a restart.**
It came after each of the three restarts we watched in which nobody touched the remote. OK
closed it and the remote worked as before.

**Some Amazon packages keep running while switched off.**
`com.amazon.neo.minerva` and `com.amazon.neo.minerva.logcat` are started by the system's
`neo-init`, as root, whatever their state. Switching them off does nothing; our Homestead no
longer lists them.

**Some Amazon packages switch themselves back on after a restart.**
Homestead's **Re-apply after reboot** (on by default, needs ADB debugging on) switches them off
again about a minute after the start.

**While a page plays video, the remote is slow.**
On our sticks a page with video left about 120 MB of memory free and the swap nearly full.
That is the limit of a 1 GB stick, not a fault of one app.

## Home screen

**Home briefly shows Amazon's home screen, or not at all?**
With Homestead set up, Home brought it up in 188 to 260 ms, and in 0.6 to 1 second in the
first two minutes after a restart. Amazon's home was not seen in screen recordings. Amazon's
launcher keeps running underneath, so `dumpsys activity` names it for a few seconds: trust the
screen, not that line.

**An OK pressed in the first ~45 seconds after Homestead starts can be lost**, to a one-off
reload of the grid. The official Homestead has the same code.

## WARP

**Homestead's switch does not bring WARP up the first time.**
Android refuses the VPN permission prompt to an app in the background. Turn the tunnel on once
in WireGuard itself and accept the prompt; after that the switch works.

**WireGuard has no setting to let Homestead control it on the TV.**
*Allow remote control apps* is only in its phone screen:
`adb shell am start -n com.wireguard.android/.activity.MainActivity`.

## Browser

**TV Bro 3.0.7 and 3.1.1 close as soon as they open.**
On Amazon's WebView 138 they stopped with an `UnsupportedOperationException` in
`WebViewWebEngine.applySiteView` ([TV Bro issue #308](https://github.com/truefedex/tv-bro/issues/308)).
A build of TV Bro's code from December 2026 opened normally.

**APK files do not download, with no message.**
Amazon's WebView 138 drops them: it keeps a list of blocked extensions
(`AwContentsClientBridge.DOWNLOAD_BLACKLIST`: `.apk`, `.dex`, `.class`, `.pem` and others) and
logs `Dropping new download request`. Navegador takes `.apk` out of that list. If APKs stop
downloading after a WebView update, check first whether Amazon renamed that field.

**The first key after opening the browser does nothing.**
Right after the start no view of the window has the focus, so Android spends the first key on
giving it to the page: an arrow does not move the cursor, and a held OK after it does not open
the cursor menu. Navegador gives the page the focus when it is shown.

**Holding OK on a link opens or downloads a different link.**
After any window over the page (the link menu, a download question), WebView 138 sends the page
no more mouse movements, and TV Bro used the last element the cursor had moved over.
Navegador asks the page what is under the cursor at the moment of the press.

**The cursor's first OK only shows the cursor.**
After 5 seconds without moving, the cursor hides, and the next OK only shows it again. That is
on purpose, not a fault.

## Nuvio

**The home screen stutters.**
*Fullscreen Hero Backdrop* costs most: 70 % janky frames with it alone against 50–54 % with
every visual extra off. See [step 6](6-nuvio.md).

**The P2P cache could fill the stick.**
The default is a 2 GB cache on disk, and our sticks had about 1.6 GB free. Choose *No
persistent cache*.

## Channel guide

**Live channels go black in screenshots.**
With the TV off the stick sees no HDMI signal and Amazon's player stops the channel. Test with
the TV on.

**RTVE's programme times were 5 hours early, once.**
That is in RTVE Play's own data; Atresplayer's times matched. In a later test they matched too.

**RTVE Play does not become a source in the guide** on one of our sticks: adding it only opens
the app on a "new version" banner. Opening the app, restarting the guide and restarting the
stick did not change it. Cause not found.

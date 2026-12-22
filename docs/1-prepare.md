# 1. Prepare the stick and the computer

[← Back to the guide](../README.md) · [Leer en castellano](es/1-preparar.md)

## Check the system

Settings → My Fire TV → About. It must say **Fire OS** (any version from 7). If it says Vega
OS, this guide does not apply: Vega OS does not run Android apps.

Note the model name (for example *Fire TV Stick (3rd Gen)*) and, under About → Network, the
stick's **IP address**. A fixed address for the stick in your router saves looking it up again;
optional.

## Developer options and ADB

1. Settings → My Fire TV → About. Press **Select** on the device name seven times, until it
   says you are a developer.
2. Back in My Fire TV, open **Developer options** and switch on **ADB debugging**.
3. In the same page, allow apps from unknown sources. On Fire OS 7 this is per app (**Install
   unknown apps**): allow it only for the app you install from, and take it back afterwards.

ADB is the stick's debugging connection. Anyone on your network can ask to connect, but the
stick shows a prompt with the computer's key fingerprint and connects only if you accept it on
the TV. Leave it on: Homestead needs it after every restart to keep Amazon's extras switched
off (step 3).

## On the computer

Install Google's [platform tools](https://developer.android.com/tools/releases/platform-tools)
(they contain `adb`), then, with the stick and the computer on the same network:

```sh
adb connect <stick address>:5555
```

The TV asks whether to allow the computer: tick **Always allow from this computer** and
accept. `adb devices` should then list the stick as `device`.

Install an APK with:

```sh
adb install -r <file>.apk
```

`-r` updates an app already installed and keeps its data.

## Without a computer

Most steps work from the TV alone:

- The **Downloader** app (from Amazon's Appstore) opens an address and installs the APK it
  finds there. Give it *Install unknown apps* only while you install.
- Homestead has an **on-device tunnel** that does the ADB parts from the remote (step 2).

What needs a computer is said in each step: making the WARP profile (step 4) and building the
apps yourself.

## Before sending keys or commands

If you or an AI assistant send key presses over ADB, check first that nothing is playing:
a script once threw the person watching out of a film.

```sh
adb shell dumpsys media_session | grep -c "state=3"
```

`0` means nothing is playing through a media session. A channel opened from Amazon's guide
showed no media session at all, so also look at the screen.

[Next: Homestead →](2-homestead.md)

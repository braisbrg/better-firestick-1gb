# better-firestick-1gb

A step-by-step guide to turn an old **Fire TV Stick with 1 GB of RAM** into a quicker, quieter
TV box: a home screen without ads, a browser that works with the remote and blocks ads, a
Cloudflare WARP switch, and Nuvio set up for a stick with little memory. Every problem we met
on the way is written down with its cause and its fix, so you do not have to find them again.

[Leer en castellano](README.es.md)

<img src="docs/img/home.jpg" alt="Homestead on one of our sticks: the clock, today's weather and four buttons in the top bar (Send, sleep timer, more settings, settings) over a mountain landscape, and a dock with Live TV and four streaming apps.">

> **Status, December 2026.** Steps 1–4 and 6–8 are ready. The browser (step 5) is coming:
> its code waits for a fix in the project it is based on, at the latest until March 2027
> (see [step 5](docs/5-browser.md)).

## What you get

- **[Homestead](https://github.com/braisbrg/Homestead)**, a home screen with your apps and
  inputs and nothing else, that also takes over the Home button. Our copy adds:
  - a **WARP switch** that also brings the tunnel back by itself if it drops;
  - a **Send** button in the top bar: a QR code for your phone to send links and files to the
    TV (with Navegador, step 5);
  - a **sleep timer** and a **clock screensaver**;
  - **Free up memory** and **Free up space**, one press each;
  - more Amazon packages to switch off, each one checked on a stick;
  - today's **weather and warnings** for Galician towns;
  - a monthly note when a new official Homestead is out, instead of a daily prompt.
- **Amazon's extras switched off**: advertising, telemetry and services a stick without
  Alexa devices does not need, each one switchable back on.
- **Cloudflare WARP** through the official WireGuard app, switched on and off from the home
  screen. Meant for where an internet provider blocks Cloudflare addresses (in Spain, during
  football matches).
- **Navegador** (coming), a TV Bro based browser: remote-friendly cursor, ad blocking lists,
  APK downloads that Amazon's WebView drops, send links and files from a phone.
- **Nuvio**, a media centre, with the settings we measured as the lightest on a 1 GB stick.
- Optional, for Spain: free TV channels in Amazon's guide, and weather and warnings for
  Galician towns.

## Tested on

| Device | Model | Fire OS | RAM |
|---|---|---|---|
| Fire TV Stick (3rd gen, 2020) | `AFTSSS` | 7.7.1.7 and 7.7.1.8 | 1 GB |

Two sticks, in use since November 2026. Nothing here was tried on other models. It
should suit other Fire OS sticks and TVs (Fire OS 7 or 8), but that is not tested; the
newest Amazon sticks run **Vega OS**, which does not run Android apps at all, and this guide
does not apply to them (Settings → My Fire TV → About names the system).

## What you need

- The stick, its remote, and the TV on the same Wi-Fi as a computer.
- A computer with Windows, macOS or Linux, for ADB (the stick's debugging connection). Most
  steps can also be done from the TV alone; the guide says when.
- About an hour the first time.
- Optional: [Docker Desktop](https://www.docker.com/products/docker-desktop/), to build the
  apps yourself instead of installing the ready-made ones. If you already have it, an AI
  assistant can also run adb in it, so nothing is installed on the computer.

## The steps

1. [Prepare the stick and the computer](docs/1-prepare.md): developer options, ADB, the
   stick's address.
2. [Homestead, the home screen](docs/2-homestead.md): install it and set the Home button.
3. [Switch off Amazon's extras](docs/3-debloat.md): what to switch off, what to leave.
4. [Cloudflare WARP](docs/4-warp.md): your own WARP profile, WireGuard, and the switch.
5. [Navegador, the browser](docs/5-browser.md) (coming) and what to use until then.
6. [Nuvio](docs/6-nuvio.md): install, account, and settings for 1 GB.
7. [Optional for Spain: TV channels in the guide](docs/7-channels.md), and how it works
   elsewhere.
8. [Optional: weather](docs/8-weather.md): worldwide, Galicia, or your own provider.

[Problems we met, and their fixes](docs/problems.md) is worth a read before you start.

## With an AI assistant

The steps are written so an AI coding assistant with a terminal (for example Claude Code)
can carry them out over ADB with you: [AGENTS.md](AGENTS.md) tells it the order, the checks
and what it must ask you first. You still accept every prompt on the TV yourself.

It goes quickest with an assistant that runs its commands on your own computer, such as
Claude Code: it reaches the stick over your Wi-Fi. A chat assistant whose commands run on
another machine may not reach it; then it gives you each command to run and reads what you
paste back, which also works, only slower.

Open the assistant on a computer on the same Wi-Fi as the stick, with ADB debugging on (step 1),
and paste this, with your stick's address:

```text
Help me set up my Fire TV Stick with the guide at https://github.com/braisbrg/better-firestick-1gb.
Clone it or read its raw files: README.md, AGENTS.md and every page in docs/ (not docs/es/),
all of them before doing anything, and follow AGENTS.md.
My stick's IP address is: <stick address>
Parts I want: <all / or a list: Homestead, Amazon's extras off, WARP, Nuvio,
TV channels (Spain), weather (anywhere, or Galicia)>
If this computer has no adb, tell me how you will get it, and do it yourself once I say yes.
Run the commands yourself; give them to me only if you cannot reach the stick.
Go one step at a time. Before each change, tell me what you will do and wait for my yes.
Tell me when I have to accept something on the TV with the remote.
At the end, tell me what you checked and what is left for me to do.
```

## Installing the apps: ready-made or built

Each app can be installed two ways:

- **Ready-made APK** from the app's release page. Quickest. It is signed with our key, so
  later versions install over it only from the same release page. An official Homestead
  already on the stick has another signature: uninstall it first.
- **Built by you**, with Docker and the commands in each app's README. It is signed with your
  own key, and you can change anything.

## Credits and licences

- [Homestead](https://github.com/Sarg338/Homestead) by Sarg338, GPL-3.0. Our copy:
  [braisbrg/Homestead](https://github.com/braisbrg/Homestead).
- [TV Bro](https://github.com/truefedex/tv-bro) by truefedex, BSD-3-Clause, the base of
  Navegador.
- [WireGuard](https://www.wireguard.com/) for Android, [wgcf](https://github.com/ViRb3/wgcf)
  (an unofficial tool for WARP profiles), [Nuvio](https://github.com/NuvioMedia/NuvioTV).
- Package lists checked against [cleanyourtv](https://github.com/Gathin23/cleanyourtv) and [firetv-glass-launcher](https://github.com/ivantrj/firetv-glass-launcher)
  and our own tests.

This guide is MIT licensed. It is not affiliated with Amazon, Cloudflare or any of the
projects above. Switching system packages off and installing apps from outside the
Appstore is done at your own risk; everything in the guide can be undone, and each step says
how.

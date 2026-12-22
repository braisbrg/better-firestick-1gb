# 2. Homestead, the home screen

[← Back to the guide](../README.md) · [Leer en castellano](es/2-homestead.md)

[Homestead](https://github.com/Sarg338/Homestead) replaces Amazon's home screen: your apps
and inputs, no advertising rows, no trailers. It also takes the Home button, which Fire OS
does not normally allow. We use [our copy](https://github.com/braisbrg/Homestead), which adds
what this guide needs:

- the **WARP switch** of step 4, which also asks WireGuard to bring the tunnel back if it finds
  it down while switched on;
- a **sleep timer** in the top bar (15 to 120 minutes, with a message a minute before) and a
  **clock screensaver** over the home screen's own background;
- **Free up memory** and **Free up space** in TV Health;
- more Amazon packages in Debloat (step 3), each one checked;
- a **Send** button for the browser of step 5;
- weather and warnings for Galician towns (step 8);
- a note once a month when a new official Homestead is out, instead of the daily update prompt
  (this copy cannot install the official releases over itself).

If you need none of that, the official Homestead is fine and has its own releases.

## Install

**Ready-made:** download `homestead.apk` from
[the releases](https://github.com/braisbrg/Homestead/releases) and install it
(`adb install -r homestead.apk`, or with Downloader).

**Built by you:** follow [Install](https://github.com/braisbrg/Homestead#install) in its README
(Docker Desktop, three commands). Your copy is signed with your own key.

An official Homestead already on the stick has another signature: open its Debloat page, run
**Undo everything this app switched off**, uninstall it, then install ours.

## Set it up

Open Homestead from Amazon's app row (from a computer:
`adb shell am start -n com.homestead.launcher/.MainActivity`). Its first-run setup has these
pages, in this order:

1. **What should we set up?** Choose **Replace the home screen** and **Clean up my TV**.
   Leave **Simple mode** off: it is for a TV set up for someone else, hides Settings, and
   switches the safe list off at once.
2. **Turn on ADB debugging**, only if it is still off (step 1).
3. **Turn on the home screen**: press **Set it up**. Two prompts follow: Android's VPN notice
   (Homestead's own tunnel to the TV, not WARP) and the TV's ADB key prompt, where you tick
   **Always allow**. In both, press Down to reach OK.
4. **Let the app clean up your TV**: when it says it is ready, **Switch off the safe list**
   is the first part of [step 3](3-debloat.md). Press it here, or leave it for step 3; either
   way Homestead remembers what it switched off.
5. **Choose a design** (we use Dock) and **Choose a background**.

The full explanation, and the commands to do it from a computer instead, are in
[Setup](https://github.com/braisbrg/Homestead#setup).

Then press Home. On our sticks Homestead was on screen 188 to 260 ms after Home, and 0.6 to 1
second during the first two minutes after a restart. Amazon's home screen did not show.

## What we chose

None of this is required; it is what has worked for us on two sticks.

- **Design: Dock**, with **5 tiles** in the dock (Settings → Home screen → Design, Tiles in
  the dock). On a 1 GB stick the first screen then holds the apps you use most.
- **Live TV first**: the channel guide is the first tile (step 7).
- **TV Health → Apply all of the above**: animation speed, trailer autoplay, ad tracking and
  usage data set with one press. It does not change the screensaver.
- **Re-apply after reboot: on** (the default). Some Amazon packages switch themselves back on
  at a restart; Homestead switches them off again about a minute later. It needs ADB debugging
  left on.
- **Clock screensaver**: TV Health → Screensaver → **In use** → **Homestead clock**, with the
  weather under the clock (step 8). Debloat's safe list switches Amazon's screensaver off, so
  without this the TV has none that works.
- **No PIN.** Homestead can lock an app with a PIN; it is a courtesy lock, not parental
  control, and we did not want anyone locked out.

## Undo

Settings → Debloat → **Undo everything this app switched off**, then uninstall Homestead like
any app. The Home button goes back to Amazon's home screen.

[← Prepare](1-prepare.md) · [Next: switch off Amazon's extras →](3-debloat.md)

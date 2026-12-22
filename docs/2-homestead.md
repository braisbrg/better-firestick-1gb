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

Open Homestead from Amazon's app row. The first-run setup turns on the Home button through
the on-device tunnel: accept Android's VPN prompt and the ADB key prompt (tick **Always
allow**). In both prompts, press Down to reach OK. The full explanation, and the commands to
do it from a computer instead, are in
[Setup](https://github.com/braisbrg/Homestead#setup).

Then press Home. On our sticks Homestead was on screen 188 to 260 ms after Home, and 0.6 to 1
second during the first two minutes after a restart. Amazon's home screen did not show.

## What we chose

None of this is required; it is what has worked for us on two sticks.

- **Design: Dock**, with **5 tiles** in the dock (Settings → Home screen → Design, Tiles in
  the dock). On a 1 GB stick the first screen then holds the apps you use most.
- **Live TV first**: the channel guide is the first tile (step 7).
- **TV Health → Apply all of the above**: animation speed, ad tracking and the screensaver set with one press.
- **Re-apply after reboot: on** (the default). Some Amazon packages switch themselves back on
  at a restart; Homestead switches them off again about a minute later. It needs ADB debugging
  left on.
- **Clock screensaver**, with the weather under the clock (step 8).
- **No PIN.** Homestead can lock an app with a PIN; it is a courtesy lock, not parental
  control, and we did not want anyone locked out.

## Undo

Settings → Debloat → **Undo everything this app switched off**, then uninstall Homestead like
any app. The Home button goes back to Amazon's home screen.

[← Prepare](1-prepare.md) · [Next: switch off Amazon's extras →](3-debloat.md)

# Instructions for AI assistants

You are helping someone set up a Fire TV Stick with this guide, over ADB, from their computer.
Read [README.md](README.md) and the step pages in `docs/` first. Follow the steps in order and
do one step at a time.

## Ask first, every time

- Before sending any key press or opening any app on the stick: ask whether someone is
  watching, and check `adb shell dumpsys media_session` for `state=3`. A channel opened from
  Amazon's guide shows no media session, so also ask.
- Before switching packages off, installing or uninstalling anything, changing a setting, or
  restarting the stick: say what you will do and wait for a yes.
- Anything that creates an account or accepts terms (`wgcf register --accept-tos`, Nuvio's
  account, P2P's notice): the person decides and does it, or tells you to.
- Prompts on the TV (ADB key, VPN permission, install unknown apps): the person accepts them
  with the remote. Never try to accept them yourself.

## Never

- Print, paste, commit or upload a WARP profile, `wgcf-account.toml`, a signing key, an add-on
  address with settings in it, or the person's account details.
- Leave a stick with *Install unknown apps* allowed for an app that does not need it, or with
  files you pushed to `/sdcard` or `/data/local/tmp`.
- State that something works without having seen it: say what you checked and how.

## How to work with the stick

- `adb connect <address>:5555`, then `adb devices` must show `device`.
- **Keys, not taps.** `adb shell input tap` puts apps into touch mode, and then the browser's
  bar opens without focus and the next OK can close it. Use `adb shell input keyevent`
  (`DPAD_UP`, `DPAD_CENTER`, `BACK`, `HOME`…).
- **Look with screenshots:** `adb exec-out screencap -p > shot.png`. Nothing is written on the
  stick. `uiautomator dump` fails on Homestead's home screen and hangs on Nuvio (Compose).
- `dumpsys activity` names Amazon's launcher for a few seconds after Home even though
  Homestead is on screen: trust the screenshot.
- `input keyevent` cannot hold a key. To hold OK (long press), a virtual remote through
  `adb shell hid` is needed; most steps do not need it.
- **Windows Git Bash** rewrites arguments that look like paths (`/sdcard/...`) before adb sees
  them. Run adb from PowerShell or cmd, or inside `sh -c '...'` on the stick.
- After a restart, wait for `adb shell getprop sys.boot_completed` to be `1`, then about a
  minute for Homestead's re-apply. A "remote not detected" screen may show; it needs only OK.

## Checks after each step

- Step 2: Home brings Homestead (screenshot after `input keyevent HOME`).
- Step 3: `adb shell pm list packages -d` lists what is off; compare with the Debloat page.
- Step 4: with WARP on, `adb shell ip addr show tun0` exists, and
  `https://www.cloudflare.com/cdn-cgi/trace` says `warp=on` in a browser on the stick.
- Step 6: Nuvio's settings as in the page; a cold start goes into the chosen profile.

Then remove anything you pushed, take back permissions you granted for the step, and leave the
stick on Homestead's home screen.

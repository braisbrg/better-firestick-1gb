# Instructions for AI assistants

You are helping someone set up a Fire TV Stick with this guide, over ADB, from their computer.
Read [README.md](README.md) and the step pages in `docs/` first (`docs/es/` is the same in
Spanish). Follow the steps in order and do one step at a time.

## Before you start

- **You do the work; the person decides.** Say what you will do, wait for the yes, then run it
  yourself. Hand the person commands only for what you cannot do (see below).
- **No adb on the computer?** Offer to get it yourself, in this order:
  1. **Docker already there** (`docker version` answers): run adb in a container, so nothing
     is installed on the computer. The volume keeps the ADB key, so the TV asks only once:
     ```sh
     docker run -d --name firestick-adb -v homestead-adb:/root/.android -v "<work folder>:/w" alpine:3 sleep 86400
     docker exec firestick-adb apk add -q android-tools
     docker exec firestick-adb adb connect <address>:5555
     ```
     The key volume has the name Homestead's own `tools\docker-build.ps1 install` uses, so a
     person who built and installed Homestead that way is not asked again. Files in the work
     folder are `/w/...` inside. On Windows run these from PowerShell: Git Bash rewrites
     `/w/...` into a Windows path. At the end, `docker rm -f firestick-adb`;
     `docker volume rm homestead-adb` also forgets the key.
  2. **Otherwise** Google's platform tools
     (`https://dl.google.com/android/repository/platform-tools-latest-<windows|darwin|linux>.zip`)
     unpacked into the work folder: no installer and no administrator. Use that copy by its path.
  3. A package manager (`winget install Google.PlatformTools`, Homebrew, apt), if the person
     prefers.

- **Step 1 happens on the TV**, with the remote: developer options and ADB debugging. If
  `adb connect` fails or the stick shows no prompt, walk the person through step 1.
- **Ask which parts they want.** Steps 2 and 3 are the base. WARP (step 4) is for where a
  provider blocks Cloudflare; Nuvio, channels and weather are each optional.
- **AdGuard DNS** (end of step 4) is part of the default plan, also for someone who skips
  WARP: propose it with the others and leave it out only if the person says no.
- **Step 2's "What we chose"** (Dock with 5 tiles, Live TV first, TV Health → Apply all, the
  clock screensaver) is part of the default plan: propose it, and leave out what the person
  declines.
- **Step 5 is not published yet.** Say so, and offer what the page offers until then (TV Bro
  or Silk), with its caveats: TV Bro's 3.2.1 release was not tried.
- **Downloads** only from the pages the guide links: Homestead's releases, WireGuard's site,
  wgcf's and Nuvio's releases. Check the SHA-256 where the release page gives one. Keep them
  in one folder on the computer and tell the person where, since the WARP files must stay
  private.

## Ask first, every time

- Before sending any key press or opening any app on the stick: ask whether someone is
  watching, and check `adb shell dumpsys media_session` for `state=3`. A channel opened from
  Amazon's guide shows no media session, so also ask.
- Before switching packages off, installing or uninstalling anything, changing a setting, or
  restarting the stick: say what you will do and wait for a yes.
- Anything that creates an account or accepts terms (`wgcf register --accept-tos`, Nuvio's
  account, P2P's notice): the person decides and does it, or tells you to.
- Prompts on the TV (ADB key, VPN permission, install unknown apps, Homestead controlling
  WireGuard's tunnels the first time WARP is switched on): the person accepts them with the
  remote. Never try to accept them yourself. In the ADB and VPN prompts no button has the focus
  at first: tell the person to press Down to reach OK. The WireGuard one opens with Allow
  already focused, so one stray OK accepts it: **never send several OKs in a row**; take a
  screenshot before each OK that may open a prompt.

## Never

- Print, paste, commit or upload a WARP profile, `wgcf-account.toml`, a signing key, an add-on
  address with settings in it, or the person's account details. Do not open those files to
  read them either: only rename, push and delete them.
- Switch Amazon's packages off yourself with `pm disable-user`. Do it in Homestead's Debloat
  page (by keys, or the person with the remote): Homestead remembers what it switched off,
  and only that is covered by **Re-apply after reboot** and **Undo**.
- Switch ADB debugging off at the end: Homestead needs it after every restart.
- Leave a stick with *Install unknown apps* allowed for an app that does not need it, or with
  files you pushed to `/sdcard` or `/data/local/tmp`.
- State that something works without having seen it: say what you checked and how.

## How to work with the stick

- **Open apps with `am start`**: `adb shell am start -n com.homestead.launcher/.MainActivity`,
  or `adb shell monkey -p <package> -c android.intent.category.LEANBACK_LAUNCHER 1`. Plain
  `monkey -p <package> 1` looks for a phone launcher entry, which TV apps such as Homestead do
  not have.
- **Homestead's first-run setup can already do part of step 3** (its cleanup page offers to
  switch off the safe list). Expect the person to go through all its pages; afterwards, check
  `pm list packages -d` rather than assume step 3 is untouched.

- **If your commands run on a machine that cannot reach the stick** (a chat's sandbox, a cloud
  machine), say so, then give the person one command at a time to run on their computer and
  read what they paste back. Never ask them to paste a WARP file or `wgcf-account.toml`.

- `adb connect <address>:5555`, then `adb devices` must show `device`.
- **The connection drops often.** Run `adb connect` again before each command or batch. It
  dropped when uninstalling WireGuard took the tunnel down, and right after private DNS and
  other settings were changed; once the stick refused it for about 10 seconds, then took it.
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

- Step 2: Home brings Homestead (screenshot after `input keyevent HOME`). If it does not:
  `adb shell settings get secure enabled_accessibility_services` must name Homestead's
  service, and `adb logcat -s Homestead` shows `Home pressed` for each press. Homestead pauses
  the Home button while one of its setup screens or a system prompt is open. More in the
  *AI assistants* section of [Homestead's README](https://github.com/braisbrg/Homestead#ai-assistants).
- Step 3: `adb shell pm list packages -d` lists what is off; every one should be an entry the
  person chose on the Debloat page.
- Step 4: with WARP on, `adb shell ip addr show tun0` exists, and
  `https://www.cloudflare.com/cdn-cgi/trace` says `warp=on` in a browser on the stick. Silk is
  there unless it was switched off in step 3:
  `adb shell am start -a android.intent.action.VIEW -d https://www.cloudflare.com/cdn-cgi/trace`,
  then a screenshot.
- Step 6: Nuvio's settings as in the page; a cold start goes into the chosen profile. Nuvio's
  screens are set by keys and screenshots, or by the person while you read the page out. The
  page names the section of each setting: go straight there instead of walking every menu,
  and send a short run of moves before each screenshot rather than one key per look. Set
  Layout and Appearance in every profile.

Your screenshots can show the person's account (Nuvio's showed an email): keep them in the work
folder, never share them, and offer to delete them at the end.

Then remove anything you pushed, take back permissions you granted for the step, and leave the
stick on Homestead's home screen.

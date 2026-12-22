# 3. Switch off Amazon's extras

[← Back to the guide](../README.md) · [Leer en castellano](es/3-desactivar.md)

A 1 GB stick runs out of memory easily. Amazon's advertising, telemetry and assistant
services take some of it. Homestead's **Debloat** page (Settings → Debloat) switches them off
with `pm disable-user`: nothing is uninstalled, no data is deleted, and each one can be
switched back on from the same page.

## What we did

1. **Switch off everything marked safe.** Entries marked *safe* have no visible effect on a
   stick used for apps and video. If you pressed **Switch off the safe list** in Homestead's
   setup (step 2), this is done. Some stay on: Fire OS protects them, and the page says how
   many.
2. Entries marked **caution** one by one, reading the note beside each:
   - **Alexa**: switch the group off only if you never use the voice button. Without it there
     is no voice search, no voice timers, and the microphone button does nothing.
   - **Keep on** if you use the channel guide of step 7: *Live tab and guide*
     (`com.amazon.tv.livetv`) and *Fire TV Channels* (`com.amazon.hedwig`). We also keep *Live
     TV channel data* (`com.amazon.livedeviceservice`) on, although on one stick the guide still
     showed its channels without it.
3. Leave **Re-apply after reboot** on (Settings → Setup), so the ones that come back by
   themselves are switched off again after a restart.

## What we checked

The last seven entries added to our copy were tested on a Fire TV Stick (`AFTSSS`, Fire OS
7.7.1.8): all switched off and the stick restarted, then all switched back on and restarted
again (Re-apply after reboot switched them off once more during that start). Both times
it started in about 70 seconds, Wi-Fi connected, and the system logged no crash and no "not
responding". Some findings changed the list:

- `com.amazon.neo.minerva` and `com.amazon.neo.minerva.logcat` are started by the system
  (`neo-init`, as root) even while switched off. Switching them off does nothing, so they are
  no longer in the list.
- `com.amazon.csm.htmlruntime` runs Alexa skills that show a web page, as its manifest says,
  not advertising. It is now an Alexa entry, marked caution.
- `com.amazon.connectivitydiag` holds hidden Wi-Fi status screens for support. Settings →
  Network works the same with it off.

## A note on restarts

After a restart the stick may show a screen saying the remote could not be detected. On ours
it came after each of the three restarts we watched, in which nobody touched the remote,
whether these packages were on or off at the restart. OK closed it and the remote worked as
before.

## Undo

Debloat → **Undo everything this app switched off** switches every package Homestead switched
off back on, including any that a later version removed from the list.

[← Homestead](2-homestead.md) · [Next: Cloudflare WARP →](4-warp.md)

# 6. Nuvio

[← Back to the guide](../README.md) · [Leer en castellano](es/6-nuvio.md)

[Nuvio](https://github.com/NuvioMedia/NuvioTV) is a media centre that uses add-ons, like
Stremio, with its own player, its own P2P engine and an optional account that keeps add-ons
and settings in sync. We set it up on both sticks next to Stremio and use it as the main one.

The settings below are named as in Nuvio 1.1.1 in English.

## Install

From [its releases](https://github.com/NuvioMedia/NuvioTV/releases), the **armeabi-v7a** APK
(the one for these sticks). Check its SHA-256 against the digest shown on the release page,
then install it.

## Account and profiles (optional)

Without an account Nuvio works on its own. With one, sign in on the TV by scanning its QR
code with a phone, and add-ons and settings sync per profile (not live: they arrive when the
app restarts). A profile can **Use primary profile's addons**; it then also takes the main
profile's catalog order and hidden rows.

## Settings for a 1 GB stick

Choose the **Advanced** experience to see all of them. P2P and Advanced apply to the whole
device. Layout and Appearance belong to each profile: set them in every profile (in a test,
Ambient Mode switched off in one profile was still on in the other).

**Playback → P2P Streaming** (whole device):
- Profile **Soft**.
- Cache **No persistent cache**. The default is a 2 GB cache on disk, and our sticks had about
  1.6 GB free.
- P2P itself is off until you switch it on, which shows a notice: your IP address is visible to
  other peers and you are responsible for what you play. That is your decision.

**Advanced** (whole device):
- **Sentry crash reports** off.
- **Remember Last Profile** on: the TV goes straight into your profile.
- **Full exit on close** on: two presses of Back close Nuvio completely and free its memory.

**Layout** (per profile):
- Modern home, and **Fullscreen Hero Backdrop off**. That is the one that costs most. We
  measured the same walk through the home screen with each setting, after a cold start:
  | Settings | Janky frames | Median frame |
  |---|---|---|
  | All visual extras on | 89 % | 24 ms |
  | All off | 50–54 % | 16–17 ms |
  | Only the fullscreen hero | 70 % | 23 ms |
  | Our choice (TMDB on the modern home only) | 59 % | 18 ms |
- **Hide Unreleased Content** on.

**Appearance** (per profile): **Ambient Mode** off. It is Nuvio's own screensaver, which fills
the screen with artwork after a while without the remote.

**Integrations → TMDB Enrichment** on, and **Enable on Modern Home**. Audio in the **Original language** needs it.

**Audio and subtitles**: preferred audio Original language; subtitles follow the system
language.

## Add-ons

Add them from the [nuvio.tv](https://nuvio.tv/) website, or on the TV with Add-ons → **Manage
from phone**, which shows a QR code for a page the TV serves on your own network. Each change
asks for a confirmation on the TV.

What we use, as a starting point (each one has its own page to configure it):

- **AIOMetadata**: catalogs and metadata, including anime lists.
- **Cinemeta**: Stremio's catalog. Its *Popular* row matched what people actually watch
  better than TMDB's: of Netflix's top 10 in Spain one week, its first 20 had 3 films and 3
  series; TMDB Popular had 3 and 0.
- A stream add-on built with **AIOStreams**.
- **One Pace**, from [onepace.e6ip.com](https://onepace.e6ip.com/).

Which add-ons you use, and what they find, is your choice and your responsibility. Ours carry
personal settings in their addresses, so we do not publish them.

We also hid the rows we never used (Settings → catalogs, or the phone page).

Some features need your own keys or accounts: MDBList ratings, Anime-Skip, Trakt, Simkl.
None is needed.

## Stremio alongside

Stremio 1.10.4 (armeabi-v7a from [stremio.com](https://www.stremio.com/downloads)) also
works on these sticks. In its streaming server settings we use the torrent profile **Soft** and
**Run in background** off, so no server stays running once the app is closed.

[← The browser](5-browser.md) · [Next: TV channels →](7-channels.md)

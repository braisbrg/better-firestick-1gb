# 5. Navegador, the browser (coming)

[← Back to the guide](../README.md) · [Leer en castellano](es/5-navegador.md)

**Navegador** is our browser for these sticks, based on
[TV Bro](https://github.com/truefedex/tv-bro). Its code and APK are not published yet: it
carries fixes for security problems we reported privately to TV Bro, and publishing them would
show where those problems are before TV Bro's users have a fix. It will be published when TV
Bro fixes them, or in March 2027 at the latest. This page will then explain how to install it.

What it adds to TV Bro, all tried on our sticks:

- **APK downloads work.** Amazon's WebView 138 drops downloads of `.apk` files without a word,
  in any browser built on it; Navegador asks about them like any other download.
- **Holding OK on a link** acts on the link under the cursor. TV Bro could act on the last link
  the page had seen the cursor over.
- **The first key works** right after the browser opens. In TV Bro the first arrow does not move
  the cursor and a held OK after it does not open the cursor menu.
- **Low-RAM mode**: under 1.5 GB, tabs in the background keep only their saved state.
- **Send to this TV** works only on your own network, with no outside server: a QR code opens
  a page the TV serves itself, to send links and files from a phone.
- Ad-blocking lists on by default: EasyList, EasyPrivacy, Fanboy's Cookie List and FMHY's
  filter list.

We prepared pull requests for the fixes that help TV Bro itself, but TV Bro accepts them only
from its collaborators. They are in branches of
[our fork](https://github.com/braisbrg/tv-bro/branches) for anyone who builds it.

## Until then

**TV Bro** from [its releases](https://github.com/truefedex/tv-bro/releases), the build that
uses the system WebView. What we know on Amazon's WebView 138:

- Its 3.0.7 and 3.1.1 releases closed at start on our stick
  ([issue #308](https://github.com/truefedex/tv-bro/issues/308)). A build of its current code
  (December 2026) worked; the 3.2.1 release itself was not tried.
- APK downloads are dropped (see above), and the first key after opening it is lost.

Amazon's **Silk** also works with the remote, without the ad-blocking lists.

## What we use it for

Settings that work well for us, in TV Bro and in Navegador:

- **Filter lists**: EasyList, EasyPrivacy, Fanboy's Cookie List, FMHY's list and EasyList
  Spanish.
- **Home page**: the browser's own, showing the bookmarks.
- **Bookmarks** to the sections of [FMHY](https://fmhy.net/) we use (video, anime, live
  sports). FMHY is a wiki that lists free media sites. What those sites offer, and whether it is
  legal where you live, is for you to judge.

[← Cloudflare WARP](4-warp.md) · [Next: Nuvio →](6-nuvio.md)

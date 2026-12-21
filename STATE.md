# STATE

Updated 2026-12-13.

## Goal
GhostShot v2 on extensions.gnome.org, and a product site at ghostshot.deepanalve.dev.

## Facts
- extensions.gnome.org lists GhostShot as extension 9786 with ID `auto-capture@deepan`. It shows version 1, which has auto-capture and the hidden selection only. It had 149 downloads on 2026-11-16.
- GitHub repo is `deepan-alve/ghostshot`, renamed from `screenshot-pro` on 2026-11-16. Its old code set `_isCapturing` and never reset it, so it captured once per session.
- Deepan's installed copy (`~/.local/share/gnome-shell/extensions/auto-capture@deepan`) has `DEBUG = true` and writes `~/.cache/auto-capture-debug.log` (2.8 MB on 2026-11-16).
- v2 merges both copies: one name, no file logging, no wl-copy or bash, tracked GLib sources, and patches that are undone on disable.
- GNOME already puts the image on the clipboard. v2 replaces it with text (R) or the path (F).
- GNOME 50 bug: `MessageList.Source.iconName` reads `gicon`, but the constructor sets `icon`. v2 reads `icon.get_names()`.
- `test/run-headless.sh` passes 15 of 15 checks on GNOME Shell 50.1.
- `*.deepanalve.dev` already points at biriyani through Cloudflare. A site needs only a Dokploy compose with Traefik labels, like postsound-site.

- Site: Deepan rejected directions A (Darkroom) and B (Contact sheet) as boring to look at. He picked C (instant camera) over D (flatbed scanner) on 2026-11-16. All four stay in `site/concepts/` and are left out of the Docker image.
- The site passes drag, R, F and keyboard checks at 320, 375, 414, 768, 1024 and 1440 px, with no console errors, under the real nginx CSP in a local Docker run.
- Dokploy reads the repo through its GitHub app.

- ghostshot.deepanalve.dev is live on 2026-11-16. Dokploy project `ghostshot`, compose `ghostshot-site` (id `bqI9k91NT4ZFRYFP0iTR8`), branch `master`. Redeploy with `POST /api/compose.deploy {"composeId": ...}`. Evidence: / returns 200, /concepts returns 404, the origin has a Let's Encrypt cert, and Playwright found no console errors at 1440 and 390 px.
- Cloudflare injects its Web Analytics beacon into every deepanalve.dev page for browsers. The site sends `Cache-Control: no-transform` on HTML, which stops it. Postsound and the guestbook still get the beacon.
- v2 is installed in Deepan's session from `dist/`. The v1 copy is backed up in `~/.local/share/gnome-shell/extension-backups/auto-capture@deepan-v1-2026-11-16`.

- 2026-11-16: the site and README have "Buy me a sticker" (guestbook `?product=ghostshot`) with a GhostShot sticker made by the guestbook generator. README has photos in `docs/`. Evidence: live page checked in Chromium at 1440 and 390 px, no console errors.

- 2026-11-17: launch videos on YouTube @deepanalve, both saved as Private until Deepan says publish. Trailer https://youtu.be/LB6PlehBhOA "Screenshot on Linux in One Drag (Free GNOME Extension)" with how-to thumbnail. Short https://youtube.com/shorts/El-htgJs-kI "How to Screenshot on Linux in One Drag #shorts". Both: SEO description, tags, Launch trailers playlist, not for kids, AI No. Sources in brag-output-launch/, brag-output-short/ and youtube/ (git-ignored). Audio -13.9 LUFS, drop at 4.5 s on the release.
- 2026-11-17 v2 at Deepan's request: light, polished desktop (no black), chat contact Anu, hook headline clear of the window. Now Public: trailer https://youtu.be/aj_5micm2Ss, Short https://youtube.com/shorts/7rZP_t7S8qk (its description links the new trailer). Deepan approved: v1 uploads deleted forever, v2 published. The Short links the trailer as its related video.

## Uncertain
- v2 is installed but loads only after Deepan logs out and back in. Nobody has checked it in his real session yet.
- v2 is not tested on GNOME 45 to 49. The code avoids APIs that changed, but no shell of those versions ran it.

## Next
1. Wait for review 79928 (version 2.0 (3), the timeout fix). Version 1 stays active until it passes.
- 2026-12-12: JustPerfection rejected 2.0 on review 78518. The timeout at extension.js line 153 was not removed before a new one was made, or in disable.
- 2026-12-13: fixed. Each GLib source has its own field (`_timeoutId`, `_clickId`, `_unlockId`). Each is removed before it is made again and in `disable()`. Headless test: 15 of 15 pass. Deepan uploaded the zip as 2.0 (3), review /review/79928. Its extension.js matches commit 0257d45 (St.Clipboard at line 235). The fix reply is posted on 79928.
- Shexli flags EGO-A-005 (direct St.Clipboard use) on 79928 for manual review. The description already explains the clipboard use.
- 2026-12-13: the listing screenshot is option B (`docs/listing/option-b-card.png`), live on /extension/9786/. Option A and the headless capture tooling are kept in `docs/listing/` and `design/listing/`.
- 2026-12-13: the site's social image is option B at 1200 x 630, `site/img/og-2.png`. Every meta tag, the JSON-LD and the sitemap point at it. The old `og.png` is still served. Pushing master auto-deploys the site. Evidence: the live og-2.png sha256 matches the repo file.
3. Deepan mentioned earlier reviewer notes on 2026-11-16, then said to leave them. Nothing was found on the review pages.
4. Ask Deepan before removing `screenshot-pro.zip`.
- SEO (2026-11-16): robots.txt names this site's sitemap and https://www.deepanalve.dev/sitemap.xml, which lists every tool (cross-host sitemap). The page has SoftwareApplication JSON-LD and a "More tools" footer line linking the other tools. The portfolio shows the tools as P6 to P8.
- EGO listing screenshot: docs/listing/option-b-card.png, uploaded 2026-12-13. The old docs/hero.png was removed on 2026-12-13 (still in git history).
- Search engines (2026-11-16): Google Search Console (domain property), Bing Webmaster (imported from Google) and Yandex Webmaster all have this site. Yandex verifies by the `yandex-verification` meta tag in the page head. Do not remove it. Yandex sitemap upload was read-only during an outage; robots.txt names the sitemap, so Yandex finds it anyway.
- SEO pass (2026-12-20/21, from the `seo` project): build log live at https://blog.deepanalve.dev/gnome-screenshot-to-clipboard-in-one-drag/. The site lede says screenshot, clipboard and "No Capture button". A "Questions" sheet (Manual page 3) answers the common searches. The footer links the build log (commit 39dce9b). AI search bots (OAI-SearchBot, PerplexityBot, Claude-SearchBot and similar) can now read the site; training bots still get 403. Launch texts (Reddit, Show HN, news tips, forum replies, AUR PKGBUILD) are in the `seo` repo under `launch/`.

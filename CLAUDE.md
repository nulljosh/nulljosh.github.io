# Claude Notes

## Project

Static portfolio for `jaybulb.com`. v4.1.0.

## Important files

- `projects.json` - every project: shelf, name, link, blurb, icon, App Store id
- `scripts/page.html` + `scripts/build.py` - the template and the build. `index.html` is generated, never edit it
- `CNAME` - custom domain
- `robots.txt` - crawler directives
- `sitemap.xml` - search engine sitemap

## Directories

- `pwa/` - installability only: manifest, favicon, apple-touch-icon, maskable icons, og-image
- `notes/` - redirect stub to brain.jaybulb.com (the old notes repo now lives in Brain)
- `echo/` - redirect stub to echo.heyitsmejosh.com (Voxprint privacy policy)
- `themes/` - retired token files (Fez, Fredrika, 30s, Sage, Bending Spoons), kept for reference, not loaded
- `scripts/` - maintenance scripts
- `ios/`, `watchos/` - dev-only companion wrappers, not shipped to the App Store

## Style

Two systems, kept apart:
- `tokens.css` is the shared Jaybulb system every app site loads (Orchard edition: clay accent, cream paper, 12px radius). Never repaint it for a portfolio look; it changes 30 sites.
- The portfolio runs on `brand/tokens.css` (white and cool greys, dark mode follows the system; bulb yellow for the headline highlight, facts, heatmap and footer) with the kit in `brand/BRAND.md`. Bump its `?v=` in `index.html` when it changes, Cloudflare caches CSS.

System font only. No webfonts, no serif. `tokens-lovefrom.css` is legacy, only `docs.html` still loads it. Retired themes sit in `themes/`.

## Project list

The page matches things.jaybulb.com: floating hero, facts band, find box, shelves of icon tiles, commit heatmap, yellow footer.
Edit `projects.json` or `scripts/page.html`, then `python3 scripts/build.py`. Counts come from the data.
Similar projects share one card on the page: give the smaller one `"with": "<main project's name>"`, on the same shelf. It keeps its own link and still counts. The iOS app ignores `with` and shows every project on its own.
Shelves after the first show four cards and a "Show all" button (`SHOWN` in `scripts/build.py`, `nth-child(n+5)` in the template).
The first shelf keeps its `projects.json` order; the build ranks every other shelf by commits in the past 30 days (`cadence/data.json`).
Before deploying run `python3 scripts/sync-projects.py` (`--dry` to preview). It keys every project to its GitHub repo or labs
folder, so renames can't add dupes, drops ones that are archived, gone, or quiet for 120 days (App Store apps stay),
and adds new public repos with a jaybulb.com homepage to the last shelf. Names and blurbs are hand-curated; it never rewrites them.
Icons live in `images/apps/` as 320px WebP (or SVG), from each repo's `brand/icon-1024.png`. CSS rounds the corners.
No prices anywhere, and never "free or 99 cents". Apps are free to download with a Pro subscription inside (Joshua, 2026-12-18). Journal and Labs live in the footer.

## Working rules

- Preview by opening `index.html`
- Deploy with `sh scripts/deploy-jaybulb.sh` (Cloudflare Pages `jaybulb`). A push deploys nothing to jaybulb.com.
- Keep edits lightweight unless asked otherwise

## Open
- [ ] Animated Animoji avatar, BLOCKED, needs user to export and provide an actual Animoji file (video/sticker/Lottie); no usable asset exists in repo.

## iOS app icon, regeneration rule (2026-07-12)
The recurring TestFlight icon scaling glitch came from hand-exporting `icon.svg` (intrinsic 200×200, rounded corners) into the 1024 slot, sometimes at intrinsic size, always double-masked by iOS. Never export by hand: run `scripts/make-appicon.sh`, renders at 1024, flattens corners onto bg, asserts 1024×1024/no-alpha.

## The loop

A `/loop` runs `/mobbin` against the landing until it reads as A+. Handoff, current state and the restart prompt live in `docs/LOOP-HANDOFF.md`.

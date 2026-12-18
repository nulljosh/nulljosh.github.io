# Portfolio Roadmap

> Priority tier 4 (2026-10-17): portfolio and meta. Order: live blockers, ship pushes, active features, portfolio, exploratory. See ~/Documents/Code/LOOP-HANDOFF.md.

## Landing (mobbin pass 2026-11-30, vs sindresorhus.com/apps and plank)
4.0 (2026-12-18): rebuilt to match things.jaybulb.com, with app icons, shelves, live counts, find box and dark mode. No prices.
4.1 (2026-12-18, vs sindresorhus.com/apps, panic.com, Plank): painted Joshua Tree icon, store buttons line up along each row, Cartons and Mailbag corners trimmed, full-height logo tap target, hero motion and tile glows rest when unseen.
- [x] 4.1 `apple` checks over desktop and phone: 8pt grid, type scale, focus, tap targets.

## DECISION 2026-08-11: Nullfolio is not shipping to the App Store
App 6788180394 stays rejected under **4.2 Minimum Functionality** and will not be
resubmitted. The app is a hardcoded mirror of `index.html` whose rows open Safari, Apple's
read is correct, and the only route past 4.2 is inventing app-only features (widget,
offline cache, notifications) for a personal résumé with no App Store audience. Resubmitting
a thin app while four apps sit under the Guideline 5.6 conduct review is exactly the
"same or similar issues" Apple's letter warns leads to Developer Program removal.

Consequence: every Nullfolio ASC/TestFlight/icon item below is **closed, not deferred**.
Keep the Xcode target as a personal build only. Decided 2026-08-11: the ASC record
6788180394 STAYS (not deleted), deletion is irreversible, a rejected never-live record is
publicly invisible, and pulling records mid-conduct-review is a bad optic. Nothing open here.

## Fleet design (2026-09-25)

## From icons-bugs.pdf (imported 2026-06-30)
Icons across all apps shipping to the App Store, portfolio page + ASC.
- [ ] Redesign icons that don't match the set's style, rule: icons mostly black/white, color sprinkled in only. Not actionable without a per-icon visual audit; blocked. (Also applies to ASC listing icons, not this repo's orphaned `images/icons/*.svg`, ignore those, they're unused.)

## Someday / Explore
- [ ] "Null folio" idea (from Null folio.pdf, imported 2026-07-21): a folio/resume variant needing a better name, should mirror the main site's style more closely, and wants Animoji-style avatars with animations. Not scoped/actionable yet, needs a naming + design pass before starting.

## Deferred (2026-07-21)
- [ ] Custom SVG piece-level animation of the Animoji (e.g. animate.css-style or custom)
- [ ] Port the Animoji float/animation to iOS app

## App Store submission freeze, LIFTED 2026-08-18
Freeze lifted 2026-08-18 (Guideline 5.6 suspension expired). Submitted that day and now
WAITING_FOR_REVIEW: Curvely iOS 1.2.0, Wiretext iOS 1.1.0, Wordroot iOS 1.0, Healstack iOS 2.3.4.
**Held pending those four verdicts, never a batch:** Sparkjar iOS+Mac, BCGD iOS+Mac, Wordroot Mac,
Lexly Mac. All six are `asc validate` clean (0 errors, 0 blocking) with a VALID build attached, so
each is one `asc review submit` away. Do not submit until the in-flight verdicts land.

## Braindump 2026-08-19

## Braindump 2026-08-19
- [ ] Vibe-clone https://cmux.com/, run /vibe on it, extract tokens, apply to portfolio

## Ingested 2026-08-22
- **CLOSED 2026-08-25** (the Nullfolio App Store track was abandoned 2026-08-11, the record 6788180394 is one of three orphans slated for deletion via Apple Support, not a product to fix. Its iOS 1.0 is still REJECTED and will stay that way). Was: **Nullfolio App Store rejection, Guideline 2.3.8 Accurate Metadata** (submission 0ebad2f8-da32-4727-9be0-a00dce3719e5, reviewed 2026-08-04, iPhone 17 Pro Max, v1.0 build 202607211542). Marketplace name is "Nullfolio" but the name displayed on device is "Joshua Trommel". One-line fix: set `CFBundleDisplayName`/`CFBundleName` to Nullfolio. Do not change the bundle identifier.
### DECIDED 2026-08-22: Nullfolio App Store app is abandoned.
A personal portfolio cannot pass Guideline 4.2, Apple names repackaged personal
sites as not app-like, so there is no build that fixes it while it stays a
portfolio. Retrying it also spends review goodwill on a zero-reach app record
while Healstack, Lexly and Sparkjar sit in the same queue, on an account that was
already suspended once under 5.6. The portfolio is already live on the web at
heyitsmejosh.com, so the app adds nothing but a rejection record.
The only version worth building is a different product: a portfolio *builder*
other people use. That is a new app, not a resubmit.
- [ ] Manual step (Joshua, ASC dashboard): remove the Nullfolio app record (id 6788180394). No API exists for deleting an app record.
- [ ] Vibe-clone Nous Research's site aesthetic into the portfolio (from Notes: "Nous research / Portfolio / Vibe clone nous into our portfolio").

## Rename: heyitsmejosh.com → jaybulb.com

`jaybulb.com` and `joybulb.com` are both unregistered as of 2026-08-24. Jaybulb it is.
Slow migration, nothing breaks at any step:

1. Register `jaybulb.com`, add the zone to Cloudflare (same account as heyitsmejosh.com).
2. Point `jaybulb.com` at the same GitHub Pages / Pages deploy. Both domains serve the site.
3. Move app subdomains one at a time (`epiphany.jaybulb.com`, …), keeping the old ones
   as 301s. ~20 subdomains, so do these in batches when touching each app anyway.
4. Update `CNAME`, canonical/OG URLs, `sitemap.xml`, ASC support/marketing URLs, resume.
5. Once App Store metadata is all on jaybulb.com, 301 the apex heyitsmejosh.com → jaybulb.com.
6. Keep heyitsmejosh.com renewed indefinitely, old App Store listings link to it.

## Link audit 2026-08-24


## From Apple Notes (imported 2026-08-25)


## Avatar restored 2026-08-28

The memoji is back in the header. Dropping it (2b6b5bc) left the LoveFrom serif page reading
too corporate, the avatar was the only thing on it with a personality. LoveFrom tokens, type
and layout are unchanged; only the avatar returns. The animated-Animoji item stays open (this
is still the static PNG with a CSS bob, not an Animoji export).

## Font rolled back to sans 2026-08-28

The EB Garamond serif from the LoveFrom restyle is gone, system sans stack instead
(`-apple-system` → San Francisco on Apple, Helvetica Neue/Helvetica/Arial elsewhere). It was
the single change from the past week that read wrong. Body metrics and the h1 go back to the
Fredrika treatment (.875rem/1.7, h1 1.625rem/600), and the italic section labels drop with the
serif, italic is a serif mannerism that doesn't carry to Helvetica. Everything else from the
LoveFrom pass stays: #fafafa/#000, no radius, no shadows, underline-on-hover links. No webfont
is loaded on the portfolio now; the Google Fonts <link> and preconnect are gone.

## Ingested 2026-10-01
  (#341), full-screen face with glass chat bar and typing fix (#343), his voice (#345), face at full rate,
  Escape to desktop, edges, dock colors, Portfolio icon, phone fills the screen. Open: #351 (voice on by
  default with mute, phone face uncropped) is draft; chat answering as Joshua (persona + JOSHUA_DOCS) unverified.

## Ingested 2026-10-05

## Ingested 2026-10-16

## Ingested 2026-10-17

## Ingested 2026-11-06
- [ ] Jaybulb needs redesign (more original, custom).

## Ingested 2026-11-13
- [ ] Check listed projects. Some are $.99, some are $1. They should all be $1. Or $99, what's better? (Standing rule is $1.)
- [ ] Portfolio keeps approaching 20 listed projects. See the cleanup item in the labs root roadmap.

## Ingested 2026-11-14

## Ingested 2026-11-16
- [ ] (Note "Cadence") Add the Cadence activity graph at the bottom of the portfolio as GitHub green blocks, replacing the standalone Cadence page.
- [ ] (Note "Brain") Remove Brain from the portfolio: "I don't even know what it is, probably stale."
- [ ] (Note "Portfolio") Make the portfolio more mobile friendly. Also map it out as an iOS app (not that it needs to be one, just curious). Run a /mobbin pass. Screenshot of jaybulb.com on iPhone: notes/attachments/2026-11-16/22100-1.png.
- [ ] (Portfolio) More original UI/UX; it is too close to the actual source right now.
- [ ] (Portfolio) Every list item needs accurate pricing. The screenshot shows Epiphany $1.00, Nimble Answers $0.99, Bugle $0.99, but Epiphany is a $5/month subscription. Make a skill for keeping prices accurate. Merge with the older $.99 vs $1 line above.
- [ ] (Note "Cleanup") Slim the portfolio the same way as the repos: combine similar projects.

## Ingested 2026-11-23

- [ ] **Portfolio**: Needs GitHub activity type shit
  - Using cadence
  - Bump or delete that project?
  - Screenshots (not yet read): `notes/attachments/2026-11-23/22650-1.png`

## Ingested 2026-11-29
- [ ] Refresh theme: less maybulb, more Joshua Tree

## Ingested 2026-12-07
- [ ] Projects need to sync. Names are getting stale: Icelus is Davey now, Plaintxt is Plain.

## Ingested 2026-12-13
- [ ] (Note "Portfolio") "Direction and inspiration. What's this missing. Research other portfolio pages across web."

## Ingested 2026-12-14
- [ ] (Note "Portfolio") "Redesign to look like things and Joshua tree". Goes with #54 and #60.

## Ingested 2026-12-17
- [ ] (Note "Jaybulb") Add the BC Garage Doors work to the portfolio.

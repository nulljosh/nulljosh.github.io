# Portfolio loop handoff (2026-11-30, evening)

## What the loop is

A `/loop` that runs `/mobbin` over and over on the jaybulb.com landing, comparing it against the best project lists it can find (sindresorhus.com/apps, plank) and fixing the gaps until the page reads as A+ quality. Each pass reads the roadmap Landing section, picks the next open item, makes the change, checks it at desktop and phone width, and ticks the item off.

## Where things stand

- v3.1.0 is tagged and live at https://jaybulb.com: price and button columns line up, one sidebar line, bigger list headline, duplicate footer line and bulb-and-pencil line removed, phone rows put the price under the button.
- The rule is a white page with yellow only as an accent: logo, 2 px link underlines, the footer commit heatmap, text selection and button hover. Sidebar, buttons and footer stay white.
- The GitHub Pages deploy workflow is gone. It published to the lapsed heyitsmejosh.com domain and kept failing. jaybulb.com is Cloudflare. Tests are green.
- Still open in roadmap.md, Landing section: the proof line with live counts (3.2), filter chips (3.2), and the `apple` checks over desktop and phone (4.0).

## Next, in order

1. Proof line under the headline: projects, App Store count, commits this year, counted live.
2. Filter chips over the one list: All, App Store, Web, Open source, Paid.
3. `apple` pass at desktop and phone: 8pt grid, type scale, focus, tap targets.
4. Then run `/mobbin` again for anything new it finds.

## Restart prompt

```
/loop /mobbin until A+ quality landing page / portfolio ultrathink
```

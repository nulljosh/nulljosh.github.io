# Portfolio loop handoff (2026-11-30, evening)

## What the loop is

A `/loop` that runs `/mobbin` over and over on the jaybulb.com landing, comparing it against the best project lists it can find (sindresorhus.com/apps, plank) and fixing the gaps until the page reads as A+ quality. Each pass reads the roadmap Landing section, picks the next open item, makes the change, checks it at desktop and phone width, and ticks the item off.

## Where things stand

- v4.0.0: jaybulb.com now matches things.jaybulb.com. The list is `projects.json`, the template is `scripts/page.html`, and `scripts/build.py` writes `index.html`.
- The proof line and filter items are done (facts band and find box). No prices on the page.

## Next

1. `apple` pass at desktop and phone: 8pt grid, type scale, focus, tap targets.
2. Then run `/mobbin` again for anything new it finds.

## Restart prompt

```
/loop /mobbin until A+ quality landing page / portfolio ultrathink
```

# Architecture

Lantern Jack is a small pixel survivors game made with Godot 4.7 and no plugins. You move, your weapons fire by themselves, and you try to last ten minutes and then beat the boss. There are three fields, five heroes, and weapons that evolve when paired with the right item.

The whole game is a simulation with no drawing in it, and a separate script that draws it. The same seed and the same input give the same run, which is what makes it testable without a screen.

## How it runs

`main.tscn` starts `scripts/main.gd`, which reads input, steps the simulation in `scripts/sim.gd` and draws the result. The simulation reports what happened as events, and the drawing side turns those into effects and sound. Random numbers are used only inside the simulation.

Desktop: Godot exports for Mac, Windows and Linux. Keyboard, mouse and game pad work.

Browser: a web export, played at `lanternjack.jaybulb.com/play/`. A finger drags to move.

iPhone and iPad: an iOS export builds an Xcode project, with layout that keeps clear of the notch.

## Files

| File | What it does |
|---|---|
| `scripts/sim.gd` | The game: hero, enemies, bosses, weapons, pickups, level ups, and a bot that plays it |
| `scripts/rules.gd` | Numbers for items, enemies, perks, heroes and fields |
| `scripts/main.gd` | Window, input, saves, music, menus and all drawing |
| `scripts/night.gd` | Field colours as the clock moves from sunset to the boss |
| `scripts/lesson.gd` | The one minute tutorial |
| `scripts/deeds.gd` | Achievements |
| `scripts/sound.gd` | Sound effect playback with a limit on how often each can repeat |
| `scripts/atlas.gd` | Sprite positions and palette, written by the art script |
| `scripts/check.gd` | Self-check that plays runs with no window |
| `scripts/film.gd` + `scripts/guide.gd` | Bot runs recorded for the trailer and the how-to video |
| `tools/art.py` | Draws every sprite, the icon and `atlas.gd` |
| `tools/sfx.py` | Synthesizes every sound effect |
| `tools/web.html` | Page shell for the web export |
| `tools/guide/` | Voice script, narration clips and video cutting |
| `export_presets.cfg` | Export settings for each platform |
| `site/` | Landing page, plus `worker.js` which serves the guide video in byte ranges |

## Art and sound

Art is code: `tools/art.py` draws each sprite from text grids and shapes with a fixed palette, and sound effects come from plain waveforms in `tools/sfx.py`. CI redraws the art and fails if the checked-in files differ.

## Where data lives

Progress and settings are in `save.cfg` in Godot's user folder (named Lantern Jack). The game also keeps a short local log of recent runs, `runs.log`, for looking at balance and frame rate. In the browser, the same files live in the browser's storage. There is no account or server.

## Build and deploy

Run from a checkout with `godot --path .`. The self-check is `godot --headless --path . -- --check`.

GitHub Actions does the heavy work:

- `check.yml` runs the self-check in parts, verifies the art, and draws every screen in desktop and phone sizes.
- `release.yml` runs on a version tag: exports Mac, Windows, Linux and web, checks the browser game on an emulated phone, opens the Windows and Linux builds on their own systems, then publishes a release.
- `film.yml`, `guide.yml` and `bench.yml` record videos and pictures and time a full crowd.
- `ios.yml` builds the iOS app and plays it in simulators; `store.yml` builds unsigned App Store packages and pictures.

The site is deployed with `tools/site_deploy.sh`, by hand or from `site.yml`. It downloads the latest web build and videos from those workflow runs, splits the large video into pieces, and runs Wrangler. The Mac zip is signed separately with `tools/mac_release.sh`.

<p class="src">Source: <a href="https://github.com/nulljosh/lantern-jack/blob/HEAD/docs/ARCHITECTURE.md">docs/ARCHITECTURE.md</a> in the lantern-jack repo.</p>

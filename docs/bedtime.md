# Architecture

Bedtime is a time management game about getting a household through five days before a school play. It is plain JavaScript with no libraries and no build step. It draws every pixel itself and makes every sound from numbers, so the same files run in a web page, in a Mac app and in the tools that film it.

## How it runs

- Web: `site/` is served as static files at bedtime.jaybulb.com. Mouse, touch, keyboard and game pad all work.
- Mac: a small Swift app with one web view showing the same files from inside the app. It uses no network.

## How a frame works

`sim.js` holds the rules and the state, with no drawing. `game.js` turns input into orders for it. `draw.js` reads the state and paints into a plain pixel buffer from `gfx.js`, which the page copies to a canvas. Because the rules and the picture are separate, Node can play and render the game with no window. Random numbers are used only in the rules, so one seed always gives the same day.

## Files

| File | What it does |
|---|---|
| `site/sim.js` | Rules, rooms, jobs and the five days |
| `site/script.js` | Every line anybody says |
| `site/bot.js` | Plays the game, and points a new player to the next job |
| `site/draw.js` | Draws every screen |
| `site/gfx.js` | Pixel buffer, fonts and logo |
| `site/art.js` | Every sprite, written as text |
| `site/audio.js` | The two tunes and all noises |
| `site/game.js` | Input, the game loop and saving |
| `site/index.html`, `footer.js` | The page and its animated footer |
| `shells/mac/main.swift`, `app.html` | The Mac app |
| `tools/check.mjs` | Plays many weeks headless to check they can be won |
| `tools/shot.mjs`, `film.mjs`, `site.mjs` | Screenshots, films and site pictures drawn by the game |
| `tools/web_test.py` | Plays the live page in a hidden browser |
| `tools/guide/` | Script and voice recording for the walkthrough video |

## Where data lives

The week you have reached is saved in the browser's local storage. There is no account and no server code.

## Build and test

There is nothing to compile for the web. `python3 -m http.server -d site` serves it locally, and `sh tools/mac.sh` builds the Mac app.

`check.yml` runs on each push: it plays the week, checks the sound and draws every screen. `platforms.yml` is run by hand and plays the page in Chrome and Firefox on Linux and Windows.

## Deploy

Run `wrangler deploy` inside `site/`, then point `tools/web_test.py` at the live address.

<p class="src">Source: <a href="https://github.com/nulljosh/bedtime/blob/HEAD/docs/ARCHITECTURE.md">docs/ARCHITECTURE.md</a> in the bedtime repo.</p>

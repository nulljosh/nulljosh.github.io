# Architecture

Crimecouver is an open world crime game set in the real Vancouver and the Lower Mainland, with the map built from OpenStreetMap data. The main game is written in Godot 4.7, with almost every object created in code. The repo also keeps the earlier three.js version, small native wrappers for it, and an Unreal experiment.

## How it runs

- Mac, Windows, Linux: Godot exports attached to GitHub releases.
- Browser: the same Godot game exported to the web, served under `/native/`.
- Android and the other wrappers in `apps/`: a web view that loads the earlier three.js game, `site/play.html`. An ordinary browser visit to that page is sent to the downloads instead.
- Online play, off by default: everyone joins one shared world. A Durable Object in `worker.js` relays positions.

## The city

Python tools turn OpenStreetMap (and Overture building footprints) into one JSON file per area: buildings, roads, parks, water and places. `city.gd` turns that into ground, roads and buildings, and only builds the chunks near you. Each town is its own map. Driving off the edge writes your car and state to a small handoff file and loads the next town.

## Files

| File | What it does |
|---|---|
| `godot/scripts/main.gd` | Game states, heroes, saves, sky, weather and the test harness |
| `godot/scripts/city.gd`, `props.gd` | Streets and buildings, trees, lamps and landmarks |
| `godot/scripts/action.gd` | People, cars, shooting, police and missions |
| `godot/scripts/player.gd`, `pad.gd`, `touch.gd` | The hero and camera, controllers and touch |
| `godot/scripts/traffic.gd`, `damage.gd`, `shops.gd`, `loot.gd` | Traffic, car damage, shops and pickups |
| `godot/scripts/ui.gd`, `minimap.gd`, `audio.gd` | Menus, map and sound |
| `godot/scripts/net.gd`, `web.gd` | Online play and browser loading |
| `tools/osm.py`, `overture.py`, `corridor.py`, `godot_data.py` | Make and copy the map data |
| `site/` | Landing page, map data and the three.js game |
| `worker.js`, `wrangler.toml` | Website, large file joining and the online relay |
| `apps/` | Wrappers for each platform and the first top down prototype |
| `unreal/` | Scripts for the Unreal build |
| `tests/` | Browser, map and wrapper tests |

## Where data lives

Map data is committed under `site/data/`. Saves and settings stay on your device. The online relay only passes messages between players.

## Build and test

Run `godot --path godot` to play, or `sh tools/godot_app.sh` for a Mac app. The game tests itself headless with `--qa`, and `ci.yml` runs that with the web and map tests.

## Deploy

A version tag runs `release.yml`, which exports the desktop builds, packages the wrappers and publishes a release. `web.yml` exports the browser game, and `sh tools/web_deploy.sh` downloads it, splits the big files to fit Cloudflare's limit and deploys the Worker.

<p class="src">Source: <a href="https://github.com/nulljosh/crimecouver/blob/HEAD/docs/ARCHITECTURE.md">docs/ARCHITECTURE.md</a> in the crimecouver repo.</p>

# Architecture

Tocks is a clock app: world clocks, alarms, a sleep schedule, a stopwatch, timers and a nightstand screen. The web version is plain HTML, CSS and JavaScript with no build step and no dependencies. A SwiftUI version runs on iPhone, Mac and Apple Watch with widgets.

## How it runs

- Web: `index.html` is the landing page and `app.html` is the app, served as `/app`. A service worker caches it, so it installs and works offline. `/embed` is a small clock or countdown for other pages.
- Linux: a GTK window that opens the web app, packaged as a Flatpak and a `.deb`.
- iPhone and Mac: the SwiftUI app. iPhone alarms use AlarmKit, so they ring with the app closed. Mac and Watch use notifications.

## Files

| File | What it does |
|---|---|
| `lib.js` | Pure time helpers, shared with the tests |
| `core.js` | Saved state, tabs and the demo mode |
| `world.js`, `alarms.js`, `timers.js`, `stopwatch.js` | One file for each part of the app |
| `app.js` | Nightstand and the single frame loop |
| `wake.js` | Sleep sounds made on the device, and the wake up sum |
| `i18n.js`, `lang/`, `cities/` | Twelve languages and translated city names |
| `sw.js` | Offline cache |
| `apple/Shared/Clockwork.swift` | `lib.js` ported to Swift |
| `apple/Shared/Store.swift`, `Models.swift` | App state, in the same shapes as the web |
| `apple/Shared/AlarmScheduler.swift` | Schedules alarms and notifications |
| `apple/App/`, `apple/Widgets/`, `apple/Watch/` | Screens, widgets and the watch app |
| `apple/App/AppPro.swift`, `TocksPro.swift` | The Pro subscription through StoreKit |
| `scripts/` | Generate coordinates, city names, coastlines, art and the app's string catalog |

## Where data lives

The web app keeps everything in the browser's local storage. The native app keeps the same data as JSON in an app group, so widgets can read it. A backup file uses one format, so web and app can import each other. There is no account and no server.

## Build and test

`python3 -m http.server` serves the web app. `node --test` checks the helpers and that every language has every string. For the native app, run `xcodegen generate` in `apple/`.

`test.yml` runs the web tests on every push. On pull requests it also runs the Swift tests, a test purchase on a simulator and a Mac build.

## Deploy

`./deploy.sh` publishes the folder as static assets on a Cloudflare Worker for tocks.jaybulb.com. `.assetsignore` keeps the native source and scripts off the site. A push does not deploy.

<p class="src">Source: <a href="https://github.com/nulljosh/tocks/blob/HEAD/docs/ARCHITECTURE.md">docs/ARCHITECTURE.md</a> in the tocks repo.</p>

# Architecture

Dowser is a small desert platformer written in C as an app for Joshua Tree, an operating system built from scratch. This repo holds the game itself in `game/`, the web page with it compiled to WebAssembly, and a thin SwiftUI app for iPhone, iPad and Mac. Both builds compile the same C.

## How it runs

The game presents itself to a host through a few calls: start (hands back a pixel buffer), key press, clock tick, resize, and a flag for touch screens. It draws into that buffer and the host puts it on screen. The clock runs at 100 ticks a second.

Web: `landing/game.js` loads `landing/dowser.wasm`, calls those functions, converts the pixel buffer and draws it on a canvas. The only thing the module asks of the page is a system call import, which the page stubs out. Keyboard input repeats like a held key, and touch screens get an on-screen pad.

iPhone, iPad and Mac: `app/App/Game.swift` calls the same C functions through a bridging header and turns the buffer into an image. `GameView.swift` shows it, takes keyboard input, and on iOS draws a D-pad and two buttons over the game in portrait or landscape.

## Files

| File | What it does |
|---|---|
| `game/` | The C: world, drawing, sprites, and the check that plays it to the end |
| `landing/index.html` | Page and story |
| `landing/game.js` | Game loop, input, sound and finish time for the browser |
| `landing/dig.js` | The find-the-water toy at the bottom |
| `landing/dowser.wasm` | The compiled game, checked in so a deploy needs no other checkout |
| `landing/route.txt` | Duke's winning run; the page plays it until someone takes over |
| `landing/rooms/` | One picture a room, taken from the game |
| `landing/privacy.html` | Privacy page |
| `landing/tokens.css` | Colours and spacing, copied from `brand/` by the build |
| `landing/ad.mp4` | Short trailer, off the page until it is recut with the new icon |
| `app/App/DowserApp.swift` | App entry |
| `app/App/Game.swift` | Bridge to the C game: start, tick, keys, frame to image |
| `app/App/GameView.swift` | Screen, keyboard handling and touch controls |
| `app/App/Dowser-Bridging-Header.h` | The C functions Swift calls |
| `app/project.yml` | XcodeGen project; lists the two C files it pulls from `game/` |
| `app/Dowser.icon` | App icon |
| `build.sh` | Compiles the game to WebAssembly and copies the tokens and icon |
| `deploy.sh` | Builds, then deploys the page |
| `wrangler.toml` | Serves `landing/` at `dowser.jaybulb.com` |

## The game

The compiled module holds five places (Dry Creek, Red Canyon, the Cholla Caves, the Salt Flats and the Mesa) as tile maps, with its dialogue. It also has a step mode that stops the clock and advances a few ticks at a time, which lets a program play it reliably.

## Where data lives

The game keeps its state in memory. Neither the web page nor the app writes a save, so closing it starts over. The page keeps your best time in the browser. There is no account or server.

## Build and deploy

`./build.sh` uses Homebrew's LLVM clang with the `wasm32` target, warnings treated as errors, to build the game and Joshua Tree's text drawing into `landing/dowser.wasm`.

For the native app, run XcodeGen on `app/project.yml` (the generated project is also checked in) and build with Xcode. It targets iOS 17 and macOS 14.

`./deploy.sh` rebuilds the module and runs `npx wrangler deploy`. A push does not deploy.

<p class="src">Source: <a href="https://github.com/nulljosh/dowser/blob/HEAD/docs/ARCHITECTURE.md">docs/ARCHITECTURE.md</a> in the dowser repo.</p>

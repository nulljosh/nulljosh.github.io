# Architecture

Mirage is a small desert platformer written in C as an app for Joshua Tree, an operating system built from scratch. This repo holds the parts that run it outside that system: the web page with the game compiled to WebAssembly, and a thin SwiftUI app for iPhone, iPad and Mac. The game's C source is not copied here; both builds take it from a Joshua Tree checkout next to this one.

## How it runs

The game presents itself to a host through a few calls: start (hands back a pixel buffer), key press, clock tick, resize, and a flag for touch screens. It draws into that buffer and the host puts it on screen. The clock runs at 100 ticks a second.

Web: `landing/index.html` loads `landing/mirage.wasm`, calls those functions, converts the pixel buffer and draws it on a canvas. The only thing the module asks of the page is a system call import, which the page stubs out. Keyboard input repeats like a held key, and touch screens get an on-screen pad.

iPhone, iPad and Mac: `app/App/Game.swift` calls the same C functions through a bridging header and turns the buffer into an image. `GameView.swift` shows it, takes keyboard input, and on iOS draws a D-pad and two buttons over the game in portrait or landscape.

## Files

| File | What it does |
|---|---|
| `landing/index.html` | Page, story, game loop and input for the browser |
| `landing/mirage.wasm` | The compiled game, checked in so a deploy needs no other checkout |
| `landing/privacy.html` | Privacy page |
| `landing/tokens.css` | Colours and spacing, copied from `brand/` by the build |
| `landing/ad.mp4` | Short trailer shown on the page |
| `app/App/MirageApp.swift` | App entry |
| `app/App/Game.swift` | Bridge to the C game: start, tick, keys, frame to image |
| `app/App/GameView.swift` | Screen, keyboard handling and touch controls |
| `app/App/Mirage-Bridging-Header.h` | The C functions Swift calls |
| `app/project.yml` | XcodeGen project; lists the two C files it pulls from Joshua Tree |
| `app/Mirage.icon` | App icon |
| `build.sh` | Compiles the game to WebAssembly and copies the tokens and icon |
| `deploy.sh` | Builds, then deploys the page |
| `wrangler.toml` | Serves `landing/` at `mirage.jaybulb.com` |

## The game

The compiled module holds five places (Dry Creek, Red Canyon, the Cholla Caves, the Salt Flats and the Mesa) as tile maps, with its dialogue. It also has a step mode that stops the clock and advances a few ticks at a time, which lets a program play it reliably.

## Where data lives

The game keeps its state in memory. Neither the web page nor the app writes a save, so closing it starts over. There is no account or server.

## Build and deploy

`./build.sh` uses Homebrew's LLVM clang with the `wasm32` target, warnings treated as errors, to build the game and Joshua Tree's text drawing into `landing/mirage.wasm`. Set `JT` if the checkout is somewhere else.

For the native app, run XcodeGen on `app/project.yml` (the generated project is also checked in) and build with Xcode. It targets iOS 17 and macOS 14.

`./deploy.sh` rebuilds the module and runs `npx wrangler deploy`. A push does not deploy.

<p class="src">Source: <a href="https://github.com/nulljosh/mirage/blob/HEAD/docs/ARCHITECTURE.md">docs/ARCHITECTURE.md</a> in the mirage repo.</p>

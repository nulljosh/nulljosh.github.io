<img src="icon.svg" width="80">

![version](https://img.shields.io/badge/version-v4.0.0-blue) ![license](https://img.shields.io/badge/license-MIT-green)

Me, on the internet. Portfolio and project hub at [jaybulb.com](https://jaybulb.com).

<img src="progress.svg" width="460">

## Projects

| Path | Description |
|------|-------------|
| `/` | Homepage |

## Stack

Static HTML, CSS and JavaScript. System font. `python3 scripts/build.py` writes `index.html` from `projects.json` and `scripts/page.html`. The list syncs from GitHub with `scripts/sync-projects.py`; brand kit in `brand/`. Native iOS companion app (`ios/`) plus an Apple Watch companion (`watchos/`) with the work list and bio ported for the wrist.

## Deploy

`sh scripts/deploy-jaybulb.sh` puts it on Cloudflare Pages. A push alone deploys nothing.

## License

MIT 2026 Joshua Trommel

## Whitepaper

[Technical whitepaper](WHITEPAPER.md)

## Architecture

<img src="architecture.svg" width="600">

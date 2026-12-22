# Jaybulb brand kit (portfolio)

A bulb for the idea, a pencil for the work. That's the whole brand: one yellow, black ink, white paper.

## The mark
A light bulb whose base turns into a pencil tip.

- `brand/mark.svg`: the mark on its own, yellow bulb with black line. Same file as `pwa/logo.svg`.
- `icon.svg`: the tile. White bulb, black line, on a yellow gradient. `brand/icon-1024.png` is the 1024 render.
- Favicons and install icons live in `pwa/`.

**Use it like this**
- Black line, always. The bulb is yellow on paper and white on a yellow tile.
- Smallest size: 16 px for the mark, 29 px for the tile.
- No text in the icon, no outline around the tile, no drop shadow on the mark.

## Color
The bulb yellow in `brand/tokens.css` belongs to the mark. The page itself uses Joshua Tree's colours, set with its dark mode in `scripts/page.html`.

| Role | Light | Dark |
|---|---|---|
| Bulb (logo) | `#ffca30` | `#ffca30` |
| Paper | `#f4f3ec` | `#17110d` |
| Ink | `#261a13` | `#f4f3ec` |
| Blurbs, meta | `#6b5f57` | `#b8ada4` |
| Tiles, footer card | `#eae8df` | `#261a13` |
| Accent (headline, selection, button hover) | `#0062cc` | `#4da3ff` |

Paper page, warm tiles, ink bands. Blue marks the headline, the big numbers, the commit heatmap, text selection and hover.

## Type
System font only: SF Pro, then Lato, then Helvetica. No webfonts, no serif.

## Layout
Same as things.jaybulb.com: a floating nav pill, a hero card with app icons drifting behind the headline, a facts band, shelves of icon tiles, the commit heatmap and a footer card. 28 px card corners, pill buttons.

## Not this file
`/tokens.css` is the shared system every app site loads (clay accent, cream paper). Don't copy the portfolio's yellow into it, and don't pull its clay into here.

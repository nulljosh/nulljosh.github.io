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
Defined in `brand/tokens.css`. The page adds its own cool greys and dark mode in `scripts/page.html`, same as things.jaybulb.com.

| Role | Value |
|---|---|
| Bulb (logo, link underlines, heatmap, selection, button hover) | `#ffca30` |
| Ink | `#000` |
| Footer body | `#333` |
| Blurbs, prices, footer meta | `#555` |
| Paper | `#fff` |
| Hairline (borders, rules) | `#eee` |
| Button / hover | `#f4f4f4` / `#e8e8e8` |

White page, cool grey tiles, one dark band. Yellow marks the headline, the big numbers, the commit heatmap, text selection, hover and the footer card. The colour comes from the app icons.

## Type
System font only: SF Pro, then Lato, then Helvetica. No webfonts, no serif. Small labels and counts use the system monospace in capitals, over a faint ruled grid in the hero, a nod to Nous Research's site.

## Layout
Same as things.jaybulb.com: a floating nav pill, a hero card with app icons drifting behind the headline, a facts band, shelves of icon tiles, the commit heatmap and a yellow footer card. The footer ends on the bulb set in moving dots, after Joshua Tree's. 28 px card corners, pill buttons.

## Not this file
`/tokens.css` is the shared system every app site loads (clay accent, cream paper). Don't copy the portfolio's yellow into it, and don't pull its clay into here.

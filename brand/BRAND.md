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
Defined in `brand/tokens.css`. Light only, on purpose.

| Role | Value |
|---|---|
| Bulb (logo, link underlines, heatmap, selection, button hover) | `#ffca30` |
| Ink | `#000` |
| Footer body | `#333` |
| Blurbs, prices, footer meta | `#555` |
| Paper | `#fff` |
| Hairline (borders, rules) | `#eee` |
| Button / hover | `#f4f4f4` / `#e8e8e8` |

White page, yellow as an accent only: the logo, 2 px link underlines, the commit heatmap, text selection and button hover. No yellow fills on the sidebar, buttons or footer. No dots, dither, landscape or footer art.

## Type
System font only: SF Pro, then Lato, then Helvetica. No webfonts, no serif.

## Layout
White sidebar with a hairline on the left, one project list on the right, plain footer at the bottom. Buttons are flat light grey blocks with square corners. Links get a 2 px bulb underline.

## Not this file
`/tokens.css` is the shared system every app site loads (clay accent, cream paper). Don't copy the portfolio's yellow into it, and don't pull its clay into here.

#!/usr/bin/env python3
"""Build index.html from projects.json and scripts/page.html: python3 scripts/build.py

Every count on the page (projects, App Store, commits) comes from the data, never typed by hand."""
import hashlib, html, json, os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
at = lambda *p: os.path.join(ROOT, *p)
e = lambda t: html.escape(t, quote=True)
slug = lambda t: ''.join(c if c.isalnum() else '-' for c in t.lower()).strip('-')
# Cloudflare and browsers keep images for hours; the hash makes a swapped icon show at once
ver = lambda p: f'{p}?v={hashlib.md5(open(at(p), "rb").read()).hexdigest()[:8]}'
FALLBACK = 'icon.svg'  # a new repo added by sync-projects.py shows the bulb until it gets its own icon

# the icons that float around the headline: (icon, x%, y%, depth 1-3, size px, tilt deg)
SKY = [('joshuatree.webp', 9, 15, 3, 112, -8), ('flamingo.webp', 89, 20, 3, 120, 8), ('patois.webp', 16, 70, 3, 108, 6),
       ('hormuz.webp', 86, 66, 2, 96, -8), ('turing.webp', 4, 44, 1, 84, 10), ('costanza.webp', 96, 45, 1, 76, -12),
       ('nimble.webp', 29, 11, 1, 72, 6), ('trippy.webp', 71, 87, 2, 84, 10), ('cartons.webp', 31, 89, 2, 84, -10),
       ('elah.webp', 69, 10, 1, 76, -6), ('grouse.webp', 50, 94, 1, 70, 4), ('hamurapi.webp', 94, 88, 3, 100, -6),
       ('tether.webp', 5, 92, 1, 76, -8)]

def also(it):
    """A similar project, listed on the card of the one it names in "with"."""
    return (f'<a class="also" href="{e(it["url"])}"><img src="{e(ver(it.get("icon", FALLBACK)))}" alt="" width="32" height="32" loading="lazy" decoding="async">'
            f'<span><strong>{e(it["name"])}</strong> {e(it["blurb"])}</span></a>')

def card(it, similar):
    if it.get('store'): get = f'<a class="get" href="https://apps.apple.com/app/id{it["store"]}" aria-label="{e(it["name"])} on the App Store">App Store</a>'
    elif it.get('source'): get = f'<a class="get" href="{e(it["source"])}" aria-label="{e(it["name"])} on GitHub">GitHub</a>'
    else: get = ''
    icon = e(ver(it.get('icon', FALLBACK)))
    return (f'<li><a class="card" href="{e(it["url"])}"><span class="tile"><img class="glow" src="{icon}" alt="" width="96" height="96" loading="lazy" decoding="async">'
            f'<img class="icon" src="{icon}" alt="" width="96" height="96" loading="lazy" decoding="async"></span>'
            f'<b>{e(it["name"])}</b><span class="blurb">{e(it["blurb"])}</span></a>{get}{"".join(map(also, similar))}</li>')

SHOWN = 4  # a long shelf opens on its busiest few, and a button shows the rest

def shelf(i, sh):
    s, n, cards = slug(sh['shelf']), len(sh['items']), sum('with' not in it for it in sh['items'])
    fold = i > 1 and cards > SHOWN
    return '\n'.join([f'<section class="shelf{" first" if i == 1 else " fold" if fold else ""}" id="{s}" aria-labelledby="h-{s}">',
                      f'<header class="shelf-head"><span class="num">{i:02d}</span><h2 id="h-{s}">{e(sh["shelf"])}</h2>'
                      f'<span class="count">{n} {"project" if n == 1 else "projects"}</span></header>', f'<ul class="grid" id="g-{s}">',
                      *(card(it, [p for p in sh['items'] if p.get('with') == it['name']]) for it in sh['items'] if 'with' not in it), '</ul>',
                      *([f'<button class="more" type="button" aria-expanded="false" aria-controls="g-{s}" aria-label="Show all {cards} in {e(sh["shelf"])}">Show all {cards}</button>'] if fold else []), '</section>'])

def main():
    data = json.load(open(at('projects.json')))
    items = [it for s in data for it in s['items']]
    missing = [it['icon'] for it in items if it.get('icon') and not os.path.exists(at(it['icon']))]
    assert not missing, f'missing icons: {missing}'
    cadence = json.load(open(at('cadence', 'data.json')))
    commits = sum(cadence['heatmap'].values())
    # busiest first by commits in the past 30 days; ties keep the projects.json order, and so does the hand-picked first shelf
    recent = {p['name']: p['commits30'] for p in cadence['projects']}
    for s in data[1:]:
        s['items'].sort(key=lambda it: -recent.get(it['url'].split('//')[1].split('.')[0], 0))
    sky = '\n'.join(f'<img class="float d{d}{" mid" if 20 < y < 80 else ""}" src="{ver("images/apps/" + n)}" alt="" width="{w}" height="{w}" '
                    f'style="--x:{x}%;--y:{y}%;--w:{w}px;--r:{r}deg;--dl:-{i * 1.7 % 6:.1f}s">' for i, (n, x, y, d, w, r) in enumerate(SKY))
    page = open(at('scripts', 'page.html')).read()
    for k, v in {'TOTAL': len(items), 'STORE': sum('store' in it for it in items), 'COMMITS': commits, 'COMMITS_TEXT': f'{commits:,}',
                 'NAV': ''.join(f'<a href="#{slug(s["shelf"])}">{e(s["shelf"])}</a>' for s in data),
                 'SKY': sky, 'LIST': '\n'.join(shelf(i + 1, s) for i, s in enumerate(data))}.items():
        page = page.replace('{{' + k + '}}', str(v))
    open(at('index.html'), 'w').write(page)
    print(f'index.html: {len(items)} projects on {len(data)} shelves')

if __name__ == '__main__':
    main()

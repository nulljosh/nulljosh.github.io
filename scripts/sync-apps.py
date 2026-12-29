#!/usr/bin/env python3
"""Keep the page in step with the App Store and the repos: python3 scripts/sync-apps.py

- A new app on the App Store is added to the Projects shelf.
- An icon is redrawn when its source changes (the repo's brand/icon-1024.png, else the store artwork).
scripts/sync-apps.json remembers what was last seen, so a hand-picked icon or a removed app stays that way.
The first run only records. Needs cwebp."""
import hashlib, json, os, re, subprocess, tempfile, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
at = lambda *p: os.path.join(ROOT, *p)
ARTIST = 6779522177
PATHS = {'crimecouver': 'brand/app-icon.png', 'lantern-jack': 'docs/brand/icon-1024.png', 'hohohorde': 'launch/icon-1024.png',
         'jmux': 'site/brand/icon-1024.png', 'talli': 'web/icon-512.png'}
REPOS = {'lanternjack': 'lantern-jack'}  # site name -> repo name, where they differ

def get(url):
    try:
        with urllib.request.urlopen(url, timeout=30) as r: return r.read()
    except urllib.error.HTTPError as e:
        if e.code == 404: return None
        raise

def store():
    out = {}
    for kind in ('software', 'macSoftware'):
        for r in json.loads(get(f'https://itunes.apple.com/lookup?id={ARTIST}&entity={kind}&country=ca&limit=200'))['results']:
            if 'trackId' in r: out.setdefault(str(r['trackId']), r)
    return out

def repo_icon(item):
    m = re.search(r'//([a-z0-9-]+)\.jaybulb\.com', item['url'])
    if not m: return None
    repo = REPOS.get(m.group(1), m.group(1))
    return get(f'https://raw.githubusercontent.com/nulljosh/{repo}/HEAD/{PATHS.get(repo, "brand/icon-1024.png")}')

def draw(data, dest):
    with tempfile.NamedTemporaryFile() as f:
        f.write(data); f.flush()
        subprocess.run(['cwebp', '-quiet', '-resize', '320', '320', '-q', '90', f.name, '-o', dest], check=True)

def main():
    shelves = json.load(open(at('projects.json')))
    lock_path = at('scripts', 'sync-apps.json')
    first = not os.path.exists(lock_path)
    lock = {'apps': [], 'icons': {}} if first else json.load(open(lock_path))
    apps = store()
    assert apps, 'the App Store returned nothing'
    items = [it for s in shelves for it in s['items']]

    shown = {it.get('store') for it in items}
    for i, r in apps.items():
        if not first and i not in lock['apps'] and i not in shown:
            slug = re.sub(r'[^a-z0-9]', '', r['trackName'].lower())
            it = {'name': r['trackName'], 'url': r.get('sellerUrl') or r['trackViewUrl'],
                  'blurb': r['description'].split('\n')[0].split('. ')[0].rstrip('.'),
                  'store': i, 'icon': f'images/apps/{slug}.webp'}
            draw(get(r['artworkUrl512']), at(it['icon']))
            next(s for s in shelves if s['shelf'] == 'Projects')['items'].append(it)
            items.append(it)
            print('+', it['name'])
    lock['apps'] = sorted(set(lock['apps']) | set(apps))

    for it in items:
        data = repo_icon(it)
        if data is None and it.get('store') in apps: data = get(apps[it['store']]['artworkUrl512'])
        if data is None: continue
        sha = hashlib.sha256(data).hexdigest()[:16]
        was = lock['icons'].get(it['name'])
        if was and was != sha and it.get('icon', '').endswith('.webp'):
            draw(data, at(it['icon']))
            print('~', it['name'], 'icon')
        lock['icons'][it['name']] = sha

    json.dump(shelves, open(at('projects.json'), 'w'), indent=1, ensure_ascii=False)
    json.dump(lock, open(lock_path, 'w'), indent=1, sort_keys=True, ensure_ascii=False)

if __name__ == '__main__':
    main()
